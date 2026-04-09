import 'dart:convert';

import 'package:church_vitals/core/di/injection.dart';
import 'package:church_vitals/core/theme/app_colors.dart';
import 'package:church_vitals/core/ui/responsive_layout.dart';
import 'package:church_vitals/features/admin/data/models/report_view_config.dart';
import 'package:church_vitals/features/admin/data/repositories/report_view_repository.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_schema.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_template.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:universal_html/html.dart' as html;

class AdminReportsBuilderTab extends StatefulWidget {
  const AdminReportsBuilderTab({required this.template, super.key});
  final CmsFormTemplate template;

  @override
  State<AdminReportsBuilderTab> createState() => _AdminReportsBuilderTabState();
}

class _AdminReportsBuilderTabState extends State<AdminReportsBuilderTab> {
  final ReportViewRepository _repo = getIt<ReportViewRepository>();
  
  bool _isLoading = true;
  List<ReportViewConfig> _savedViews = [];
  ReportViewConfig? _activeView;
  
  // Builder state
  String _editingTitle = '';
  int? _editingYear;
  int? _editingQuarter;
  List<ReportColumn> _editingColumns = [];
  
  // Results
  List<Map<String, dynamic>> _reportResults = [];
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    _loadSavedViews();
  }

  Future<void> _loadSavedViews() async {
    final views = await _repo.getAll();
    setState(() {
      _savedViews = views;
      _isLoading = false;
    });
  }

  void _createNewView() {
    setState(() {
      _activeView = null;
      _editingTitle = 'Untitled Report';
      _editingYear = null;
      _editingQuarter = null;
      _editingColumns = [];
      _reportResults = [];
    });
  }

  void _editExistingView(ReportViewConfig view) {
    setState(() {
      _activeView = view;
      _editingTitle = view.title;
      if (view.period != null) {
        _editingYear = view.period!.year;
        _editingQuarter = view.period!.quarter;
      } else {
        _editingYear = null;
        _editingQuarter = null;
      }
      _editingColumns = List.from(view.columns);
      _reportResults = [];
    });
  }

  Future<void> _saveView() async {
    if (_editingColumns.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one column to save.')),
      );
      return;
    }
    
    final config = ReportViewConfig(
      id: _activeView?.id ?? '',
      title: _editingTitle.trim().isEmpty ? 'Untitled Report' : _editingTitle,
      period: _editingYear != null && _editingQuarter != null 
          ? ReportPeriod(year: _editingYear!, quarter: _editingQuarter!) 
          : null,
      columns: _editingColumns,
    );
    
    try {
      final newId = await _repo.save(config);
      await _loadSavedViews(); // Reload list
      
      // Update active view to point to the newly saved one
      setState(() {
        _activeView = _savedViews.firstWhere((v) => v.id == newId);
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Report view saved successfully!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving: $e')),
      );
    }
  }

  Future<void> _deleteActiveView() async {
    if (_activeView == null || _activeView!.id.isEmpty) return;
    
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Report View?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      )
    );
    
    if (confirm == true) {
      try {
        await _repo.delete(_activeView!.id);
        setState(() {
          _activeView = null;
          _reportResults = [];
        });
        await _loadSavedViews();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting: $e')),
        );
      }
    }
  }

  Future<void> _runReport() async {
    if (_editingColumns.isEmpty) return;
    
    setState(() => _isRunning = true);
    
    final config = ReportViewConfig(
      id: _activeView?.id ?? '',
      title: _editingTitle,
      period: _editingYear != null && _editingQuarter != null 
          ? ReportPeriod(year: _editingYear!, quarter: _editingQuarter!) 
          : null,
      columns: _editingColumns,
    );
    
    try {
      final results = await _repo.runReport(config);
      setState(() {
        _reportResults = results;
        _isRunning = false;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error running report: $e')),
        );
        setState(() => _isRunning = false);
      }
    }
  }

  void _exportCsv() {
    if (_reportResults.isEmpty || _editingColumns.isEmpty) return;
    
    final buffer = StringBuffer();
    // Headers
    buffer.write('Church ID,');
    buffer.writeln(_editingColumns.map((c) => '"${c.fieldLabel}"').join(','));
    
    // Rows
    for (final report in _reportResults) {
      buffer.write('"${report['churchId'] ?? 'Unknown'}",');
      final rowData = _extractRowValues(report, _editingColumns);
      buffer.writeln(rowData.map((val) => '"$val"').join(','));
    }
    
    // Aggregation row
    buffer.write('"TOTAL / AVG",');
    final aggs = _calculateAggregations(_reportResults, _editingColumns);
    buffer.writeln(aggs.map((val) => '"$val"').join(','));
    
    final csvData = buffer.toString();
    
    if (kIsWeb) {
      final bytes = utf8.encode(csvData);
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute('download', "${_editingTitle.replaceAll(' ', '_')}.csv")
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      // In a real mobile app we'd use path_provider and share_plus
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('CSV export only fully supported on Web currently.')),
      );
    }
  }

  List<dynamic> _extractRowValues(Map<String, dynamic> report, List<ReportColumn> columns) {
    return columns.map((col) {
      final sectionData = report[col.sectionKey] as Map<String, dynamic>? ?? {};
      final val = sectionData[col.fieldKey];
      if (val == null) return '-';
      if (val is bool) return val ? 'YES' : 'NO';
      return val;
    }).toList();
  }

  List<String> _calculateAggregations(List<Map<String, dynamic>> reports, List<ReportColumn> columns) {
    return columns.map((col) {
      if (col.aggregation == 'none') return '-';
      
      if (col.fieldType == 'boolean' && col.aggregation == 'count') {
        var yesCount = 0;
        var noCount = 0;
        for (final r in reports) {
          final sData = r[col.sectionKey] as Map<String, dynamic>? ?? {};
          final v = sData[col.fieldKey];
          if (v == true) yesCount++;
          if (v == false) noCount++;
        }
        return '$yesCount YES / $noCount NO';
      }
      
      if (col.fieldType == 'number' && (col.aggregation == 'sum' || col.aggregation == 'avg')) {
        double sum = 0;
        var count = 0;
        for (final r in reports) {
          final sData = r[col.sectionKey] as Map<String, dynamic>? ?? {};
          final v = sData[col.fieldKey];
          if (v != null) {
            final numVal = double.tryParse(v.toString());
            if (numVal != null) {
              sum += numVal;
              count++;
            }
          }
        }
        if (col.aggregation == 'sum') return sum.toStringAsFixed(0);
        if (col.aggregation == 'avg') {
          return count > 0 ? (sum / count).toStringAsFixed(1) : '0';
        }
      }
      
      return '-';
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    
    return ResponsiveLayout(
      mobile: const Center(child: Text('Report Builder is optimized for Tablet/Desktop.')),
      tablet: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left panel: Saved views list
          SizedBox(
            width: 280,
            child: Container(
              decoration: const BoxDecoration(
                border: Border(right: BorderSide(color: AppColors.surfaceVariant)),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton.icon(
                      onPressed: _createNewView,
                      icon: const Icon(Icons.add),
                      label: const Text('New Report'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 44),
                        backgroundColor: AppColors.primaryDark,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _savedViews.length,
                      itemBuilder: (context, index) {
                        final view = _savedViews[index];
                        final isSelected = view.id == _activeView?.id;
                        return ListTile(
                          title: Text(view.title, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                          subtitle: Text(view.period?.label ?? 'Current Quarter'),
                          selected: isSelected,
                          selectedTileColor: AppColors.primaryDark.withValues(alpha: 0.1),
                          onTap: () => _editExistingView(view),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Right panel: Editor & Results
          Expanded(
            child: Column(
              children: [
                // Editor controls
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: AppColors.surfaceVariant)),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              initialValue: _editingTitle,
                              decoration: const InputDecoration(
                                labelText: 'Report Title',
                                border: OutlineInputBorder(),
                              ),
                              onChanged: (v) => _editingTitle = v,
                            ),
                          ),
                          const SizedBox(width: 16),
                          DropdownButton<int?>(
                            value: _editingYear,
                            hint: const Text('Year (Auto)'),
                            items: [
                              const DropdownMenuItem(child: Text('Current Year')),
                              ...List.generate(5, (i) => DateTime.now().year - i).map(
                                (y) => DropdownMenuItem(value: y, child: Text(y.toString()))
                              )
                            ],
                            onChanged: (v) => setState(() => _editingYear = v),
                          ),
                          const SizedBox(width: 16),
                          DropdownButton<int?>(
                            value: _editingQuarter,
                            hint: const Text('Qtr (Auto)'),
                            items: const [
                              DropdownMenuItem(child: Text('Current Qtr')),
                              DropdownMenuItem(value: 1, child: Text('Q1')),
                              DropdownMenuItem(value: 2, child: Text('Q2')),
                              DropdownMenuItem(value: 3, child: Text('Q3')),
                              DropdownMenuItem(value: 4, child: Text('Q4')),
                            ],
                            onChanged: (v) => setState(() => _editingQuarter = v),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Add Column Button
                      Row(
                        children: [
                          OutlinedButton.icon(
                            onPressed: _showAddColumnDialog,
                            icon: const Icon(Icons.view_column),
                            label: const Text('Add Column'),
                          ),
                          const Spacer(),
                          if (_activeView != null)
                            TextButton.icon(
                              onPressed: _deleteActiveView,
                              icon: const Icon(Icons.delete, color: Colors.red),
                              label: const Text('Delete', style: TextStyle(color: Colors.red)),
                            ),
                          const SizedBox(width: 8),
                          ElevatedButton.icon(
                            onPressed: _saveView,
                            icon: const Icon(Icons.save),
                            label: const Text('Save View'),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton.icon(
                            onPressed: _runReport,
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Run Report'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.accent,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      
                      // Active Columns List
                      if (_editingColumns.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 48,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _editingColumns.length,
                            itemBuilder: (ctx, i) {
                              final col = _editingColumns[i];
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: Chip(
                                  label: Text('${col.fieldLabel} (${col.aggregation})'),
                                  onDeleted: () {
                                    setState(() => _editingColumns.removeAt(i));
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                
                // Results Table
                Expanded(
                  child: _isRunning 
                      ? const Center(child: CircularProgressIndicator())
                      : _reportResults.isEmpty 
                          ? const Center(child: Text('Run the report to see results', style: TextStyle(color: AppColors.textDisabled)))
                          : _buildResultTable(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildResultTable() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          color: AppColors.surfaceVariant,
          child: Row(
            children: [
              Text(' ${_reportResults.length} records found', style: const TextStyle(fontWeight: FontWeight.bold)),
              const Spacer(),
              TextButton.icon(
                onPressed: _exportCsv,
                icon: const Icon(Icons.download),
                label: const Text('Export CSV'),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(AppColors.primaryDark.withValues(alpha: 0.05)),
                columns: [
                  const DataColumn(label: Text('Church ID', style: TextStyle(fontWeight: FontWeight.bold))),
                  ..._editingColumns.map((c) => DataColumn(
                    label: Tooltip(
                      message: c.sectionTitle,
                      child: Text(c.fieldLabel, style: const TextStyle(fontWeight: FontWeight.bold)),
                    )
                  )),
                ],
                rows: [
                  // Data Rows
                  ..._reportResults.map((r) {
                    final vals = _extractRowValues(r, _editingColumns);
                    return DataRow(
                      cells: [
                        DataCell(Text(r['churchId']?.toString() ?? '-')),
                        ...vals.map((v) => DataCell(Text(v.toString()))),
                      ],
                    );
                  }),
                  // Aggregation Row
                  DataRow(
                    color: WidgetStateProperty.all(AppColors.accent.withValues(alpha: 0.1)),
                    cells: [
                      const DataCell(Text('TOTAL / AVG', style: TextStyle(fontWeight: FontWeight.bold))),
                      ..._calculateAggregations(_reportResults, _editingColumns).map((v) => 
                        DataCell(Text(v, style: const TextStyle(fontWeight: FontWeight.bold)))
                      ),
                    ]
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showAddColumnDialog() {
    // Flatten schema into pickable list
    final pickable = <_PickableField>[];
    for (final section in widget.template.sections) {
      void recurse(List<CmsFormField> fields) {
        for (final f in fields) {
          if (f.type != 'group') {
            pickable.add(_PickableField(
              sectionKey: section.moduleKey,
              sectionTitle: section.title,
              field: f,
            ));
          }
          if (f.subFields.isNotEmpty) recurse(f.subFields);
        }
      }
      recurse(section.fields);
    }

    showDialog(
      context: context,
      builder: (ctx) {
        return _AddColumnDialog(
          pickableFields: pickable,
          onAdd: (col) {
            setState(() {
              _editingColumns.add(col);
              _reportResults = []; // clear results when columns change
            });
            Navigator.pop(ctx);
          },
        );
      }
    );
  }
}

class _PickableField {
  _PickableField({required this.sectionKey, required this.sectionTitle, required this.field});
  final String sectionKey;
  final String sectionTitle;
  final CmsFormField field;
}

class _AddColumnDialog extends StatefulWidget {

  const _AddColumnDialog({required this.pickableFields, required this.onAdd});
  final List<_PickableField> pickableFields;
  final void Function(ReportColumn) onAdd;

  @override
  State<_AddColumnDialog> createState() => _AddColumnDialogState();
}

class _AddColumnDialogState extends State<_AddColumnDialog> {
  _PickableField? _selectedField;
  String _agg = 'none';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Column'),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<_PickableField>(
              decoration: const InputDecoration(labelText: 'Select Field'),
              isExpanded: true,
              initialValue: _selectedField,
              items: widget.pickableFields.map((pf) {
                return DropdownMenuItem(
                  value: pf,
                  child: Text('${pf.sectionTitle} › ${pf.field.label}'),
                );
              }).toList(),
              onChanged: (v) {
                setState(() {
                  _selectedField = v;
                  // reset agg
                  _agg = ReportColumn(
                    sectionKey: '', sectionTitle: '', fieldKey: '', fieldLabel: '', fieldType: v?.field.type ?? '',
                  ).validAggregations.first;
                });
              },
            ),
            const SizedBox(height: 16),
            if (_selectedField != null)
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Aggregation'),
                initialValue: _agg,
                items: ReportColumn(
                    sectionKey: '', sectionTitle: '', fieldKey: '', fieldLabel: '', fieldType: _selectedField!.field.type,
                  ).validAggregations.map((a) {
                  return DropdownMenuItem(value: a, child: Text(a.toUpperCase()));
                }).toList(),
                onChanged: (v) => setState(() => _agg = v!),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: _selectedField == null ? null : () {
            widget.onAdd(ReportColumn(
              sectionKey: _selectedField!.sectionKey,
              sectionTitle: _selectedField!.sectionTitle,
              fieldKey: _selectedField!.field.key,
              fieldLabel: _selectedField!.field.label,
              fieldType: _selectedField!.field.type,
              aggregation: _agg,
            ));
          },
          child: const Text('Add Column'),
        ),
      ],
    );
  }
}

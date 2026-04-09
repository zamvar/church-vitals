import 'package:auto_route/auto_route.dart';
import 'package:church_vitals/core/theme/app_colors.dart';
import 'package:church_vitals/core/ui/dynamic_form/dynamic_form_widget.dart';
import 'package:church_vitals/core/ui/responsive_layout.dart';
import 'package:church_vitals/features/admin/presentation/widgets/admin_reports_builder_tab.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_template.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

CmsFormTemplate _parseTemplate(Map<String, dynamic> data) {
  return CmsFormTemplate.fromJson(data);
}

@RoutePage()
class AdminReportsViewPage extends StatefulWidget {
  const AdminReportsViewPage({super.key});

  @override
  State<AdminReportsViewPage> createState() => _AdminReportsViewPageState();
}

class _AdminReportsViewPageState extends State<AdminReportsViewPage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isLoading = true;
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _reports = [];
  CmsFormTemplate? _template;
  // Selected report for master-detail (tablet+)
  Map<String, dynamic>? _selectedReport;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final templateDoc = await _firestore
          .collection('templates')
          .doc('standard_report_v1')
          .get();
      if (templateDoc.exists) {
        _template = await compute(_parseTemplate, templateDoc.data()!);
      }

      final snapshot = await _firestore.collection('reports').get();
      setState(() {
        _reports = snapshot.docs;
        _isLoading = false;
        // Auto-select first report on wide screens
        if (_reports.isNotEmpty) {
          _selectedReport = _reports.first.data();
        }
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
        setState(() => _isLoading = false);
      }
    }
  }

  void _openReport(Map<String, dynamic> reportData, {required bool isWide}) {
    if (isWide) {
      // Master-detail: show inline
      setState(() => _selectedReport = reportData);
    } else {
      // Mobile: bottom sheet
      if (_template == null) return;
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (context) => _ReportDetailSheet(
          reportData: reportData,
          template: _template!,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Reports & Analytics'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Submitted Reports'),
              Tab(text: 'Report Builder'),
            ],
          ),
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _reports.isEmpty && _template == null
                ? const Center(child: Text('No data found.'))
                : TabBarView(
                    physics: const NeverScrollableScrollPhysics(), // Don't swipe since builder has scroll areas
                    children: [
                      // Tab 1: Existing Reports
                      ResponsiveLayout(
                        mobile: _MobileReportList(
                          reports: _reports,
                          onTap: (data) => _openReport(data, isWide: false),
                        ),
                        tablet: _WideReportLayout(
                          reports: _reports,
                          selectedReport: _selectedReport,
                          template: _template,
                          onSelect: (data) => _openReport(data, isWide: true),
                        ),
                      ),
                      // Tab 2: Builder
                      if (_template != null)
                        AdminReportsBuilderTab(template: _template!)
                      else
                        const Center(child: Text('Template not loaded')),
                    ],
                  ),
      ),
    );
  }
}


// ─── Mobile list ─────────────────────────────────────────────────────────────

class _MobileReportList extends StatelessWidget {
  const _MobileReportList({required this.reports, required this.onTap});

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> reports;
  final void Function(Map<String, dynamic>) onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: reports.length,
      itemBuilder: (context, index) {
        final data = reports[index].data();
        return _ReportListTile(data: data, onTap: () => onTap(data));
      },
    );
  }
}

// ─── Tablet / Desktop: Master-Detail ─────────────────────────────────────────

class _WideReportLayout extends StatelessWidget {
  const _WideReportLayout({
    required this.reports,
    required this.selectedReport,
    required this.template,
    required this.onSelect,
  });

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> reports;
  final Map<String, dynamic>? selectedReport;
  final CmsFormTemplate? template;
  final void Function(Map<String, dynamic>) onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Master: report list
        SizedBox(
          width: context.isDesktop ? 360 : 280,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(color: AppColors.surfaceVariant),
              ),
            ),
            child: ListView.builder(
              itemCount: reports.length,
              itemBuilder: (context, index) {
                final data = reports[index].data();
                final isSelected = data == selectedReport;
                return _ReportListTile(
                  data: data,
                  onTap: () => onSelect(data),
                  highlighted: isSelected,
                );
              },
            ),
          ),
        ),
        // Detail panel
        Expanded(
          child: selectedReport != null && template != null
              ? _ReportDetailPanel(
                  reportData: selectedReport!,
                  template: template!,
                )
              : const Center(
                  child: Text(
                    'Select a report to view details',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
        ),
      ],
    );
  }
}

// ─── Shared: report list tile ──────────────────────────────────────────────

class _ReportListTile extends StatelessWidget {
  const _ReportListTile({
    required this.data,
    required this.onTap,
    this.highlighted = false,
  });

  final Map<String, dynamic> data;
  final VoidCallback onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor:
          highlighted ? AppColors.primaryDark.withValues(alpha: 0.08) : null,
      leading: CircleAvatar(
        backgroundColor: highlighted ? AppColors.primaryDark : null,
        child: Icon(
          Icons.description,
          color: highlighted ? Colors.white : null,
        ),
      ),
      title: Text(
        'Church: ${data['churchId']}',
        style: TextStyle(
          fontWeight: highlighted ? FontWeight.w700 : FontWeight.normal,
        ),
      ),
      subtitle: Text(
        'Year: ${data['year']} Q${data['quarter']} — ${data['status']}',
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

// ─── Detail panel (inline, for wide) ─────────────────────────────────────────

class _ReportDetailPanel extends StatelessWidget {
  const _ReportDetailPanel({
    required this.reportData,
    required this.template,
  });

  final Map<String, dynamic> reportData;
  final CmsFormTemplate template;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: template.sections.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TabBar(
            isScrollable: true,
            labelColor: AppColors.primaryDark,
            indicatorColor: AppColors.primaryDark,
            tabs: template.sections.map((s) => Tab(text: s.title)).toList(),
          ),
          Expanded(
            child: TabBarView(
              children: template.sections.map((section) {
                final sectionData =
                    (reportData[section.moduleKey] as Map<String, dynamic>?) ??
                    {};
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: AbsorbPointer(
                    child: DynamicFormWidget(
                      schema: section,
                      currentData: sectionData,
                      onChanged: (_, _) {},
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Bottom sheet (mobile detail) ────────────────────────────────────────────

class _ReportDetailSheet extends StatelessWidget {
  const _ReportDetailSheet({
    required this.reportData,
    required this.template,
  });

  final Map<String, dynamic> reportData;
  final CmsFormTemplate template;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: template.sections.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Report Details'),
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabs: template.sections.map((s) => Tab(text: s.title)).toList(),
          ),
        ),
        body: TabBarView(
          children: template.sections.map((section) {
            final sectionData =
                (reportData[section.moduleKey] as Map<String, dynamic>?) ?? {};
            return AbsorbPointer(
              child: DynamicFormWidget(
                schema: section,
                currentData: sectionData,
                onChanged: (_, _) {},
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

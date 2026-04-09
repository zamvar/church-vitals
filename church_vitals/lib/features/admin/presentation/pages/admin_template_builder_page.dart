import 'package:auto_route/auto_route.dart';
import 'package:church_vitals/core/theme/app_colors.dart';
import 'package:church_vitals/core/ui/responsive_layout.dart';
import 'package:church_vitals/features/admin/presentation/widgets/field_editor_dialog.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_schema.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_template.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

@RoutePage()
class AdminTemplateBuilderPage extends StatefulWidget {
  const AdminTemplateBuilderPage({super.key});

  @override
  State<AdminTemplateBuilderPage> createState() =>
      _AdminTemplateBuilderPageState();
}

class _AdminTemplateBuilderPageState extends State<AdminTemplateBuilderPage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isLoading = true;
  CmsFormTemplate? _template;
  // Desktop master-detail: which section is open in the right panel
  int _selectedSectionIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadTemplate();
  }

  Future<void> _loadTemplate() async {
    try {
      final doc = await _firestore
          .collection('templates')
          .doc('standard_report_v1')
          .get();

      if (doc.exists && doc.data() != null) {
        _template = CmsFormTemplate.fromJson(doc.data()!);
      } else {
        _template = const CmsFormTemplate(
          id: 'standard_report_v1',
          title: 'Standard ChurchVitals Report',
          version: 1,
          sections: [],
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading template: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _publishTemplate() async {
    if (_template == null) return;
    setState(() => _isLoading = true);
    try {
      final updatedTemplate = _template!.copyWith(
        version: _template!.version + 1,
      );
      await _firestore
          .collection('templates')
          .doc(updatedTemplate.id)
          .set(updatedTemplate.toJson());

      if (mounted) {
        setState(() => _template = updatedTemplate);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Template Published Successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error publishing template: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _addSection() async {
    final titleController = TextEditingController();
    final keyController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text(
          'Add Section',
          style: TextStyle(color: AppColors.primaryDark),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: keyController,
              decoration: const InputDecoration(
                labelText: 'Module Key (e.g. youth_ministry)',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Module Title (e.g. Youth Ministry)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDark,
            ),
            child: const Text('Create', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (result == true && _template != null) {
      final newSection = CmsFormSchema(
        moduleKey: keyController.text.trim(),
        title: titleController.text.trim(),
        version: 1,
        fields: [],
      );
      setState(() {
        _template = _template!.copyWith(
          sections: [..._template!.sections, newSection],
        );
      });
    }
  }

  void _editSection(int index, CmsFormSchema updatedSection) {
    final newSections = List<CmsFormSchema>.from(_template!.sections);
    newSections[index] = updatedSection;
    setState(() {
      _template = _template!.copyWith(sections: newSections);
    });
  }

  void _deleteSection(int index) {
    final newSections = List<CmsFormSchema>.from(_template!.sections);
    newSections.removeAt(index);
    setState(() {
      _template = _template!.copyWith(sections: newSections);
    });
  }

  void _reorderSections(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final sections = List<CmsFormSchema>.from(_template!.sections);
    final moved = sections.removeAt(oldIndex);
    sections.insert(newIndex, moved);
    setState(() {
      _template = _template!.copyWith(sections: sections);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primaryDark),
        ),
      );
    }

    if (_template == null) {
      return const Scaffold(
        body: Center(child: Text('Failed to load template')),
      );
    }

    return context.isDesktop ? _buildDesktopLayout() : _buildMobileLayout();
  }

  // Clamp index as a computed getter — never mutate during build
  int get _safeSelectedIndex {
    if (_template == null || _template!.sections.isEmpty) return 0;
    if (_selectedSectionIndex >= _template!.sections.length) {
      return _template!.sections.length - 1;
    }
    return _selectedSectionIndex;
  }

  // ─── Desktop: Scaffold(appBar, body: Row) ────────────────────────────────────
  // body: Row(...) is the canonical Flutter master-detail pattern.
  // Avoids the Column→Expanded bug that causes size:MISSING + mouse_tracker assert.

  Widget _buildDesktopLayout() {
    final idx = _safeSelectedIndex;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: Material(
          color: AppColors.background,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 63,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.tune_rounded,
                        color: AppColors.primaryDark,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'TEMPLATE BUILDER',
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          letterSpacing: -0.5,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'v${_template!.version}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                      const Spacer(),
                      FilledButton.icon(
                        icon: const Icon(Icons.cloud_upload_rounded, size: 18),
                        label: const Text(
                          'Publish Changes',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primaryDark,
                        ),
                        onPressed: _publishTemplate,
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 1),
            ],
          ),
        ),
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(width: 280, child: _buildSectionRail()),
          const VerticalDivider(width: 1, thickness: 1),
          Expanded(
            child: _template!.sections.isEmpty
                ? _buildEmptyDesktopPanel()
                : _buildDesktopFieldPanel(_template!.sections[idx], idx),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionRail() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Text(
            'SECTIONS',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
              color: AppColors.textSecondary.withValues(alpha: 0.7),
            ),
          ),
        ),
        Expanded(
          child: ReorderableListView.builder(
            padding: const EdgeInsets.only(bottom: 16),
            buildDefaultDragHandles: false,
            onReorder: (oldIndex, newIndex) {
              _reorderSections(oldIndex, newIndex);
              final effectiveNew = newIndex > oldIndex
                  ? newIndex - 1
                  : newIndex;
              if (oldIndex == _selectedSectionIndex) {
                setState(() => _selectedSectionIndex = effectiveNew);
              }
            },
            itemCount: _template!.sections.length,
            itemBuilder: (context, i) {
              final section = _template!.sections[i];
              final isSelected = i == _safeSelectedIndex;
              return _SectionRailTile(
                key: ValueKey(section.moduleKey),
                title: section.title,
                fieldCount: section.fields.length,
                isSelected: isSelected,
                index: i,
                onTap: () => setState(() => _selectedSectionIndex = i),
              );
            },
          ),
        ),
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.all(16),
          child: OutlinedButton.icon(
            icon: const Icon(Icons.add, size: 16),
            label: const Text(
              'Add Section',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primaryDark,
              side: const BorderSide(color: AppColors.primaryDark),
            ),
            onPressed: _addSection,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyDesktopPanel() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.view_module_outlined,
            size: 56,
            color: AppColors.textDisabled,
          ),
          SizedBox(height: 16),
          Text(
            'No sections yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Add a section from the left panel.',
            style: TextStyle(color: AppColors.textDisabled),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopFieldPanel(CmsFormSchema section, int sectionIndex) {
    return _DesktopSectionPanel(
      key: ValueKey(section.moduleKey),
      section: section,
      sectionIndex: sectionIndex,
      onUpdate: (updated) => _editSection(sectionIndex, updated),
      onDelete: () => _deleteSection(sectionIndex),
      onEditInfo: _editSectionInfoByIndex,
      availableSections: _template!.sections.where((s) => s.moduleKey != section.moduleKey).toList(),
      onMoveFieldToSection: (field, targetKey) => _moveFieldBetweenSections(sectionIndex, field, targetKey),
    );
  }


  void _moveFieldBetweenSections(
    int fromSectionIdx,
    CmsFormField field,
    String targetSectionKey,
  ) {
    if (_template == null) return;
    final sections = List<CmsFormSchema>.from(_template!.sections);

    final src = sections[fromSectionIdx];
    sections[fromSectionIdx] = src.copyWith(
      fields: src.fields.where((f) => f.key != field.key).toList(),
    );

    final toIdx = sections.indexWhere((s) => s.moduleKey == targetSectionKey);
    if (toIdx >= 0) {
      final dst = sections[toIdx];
      sections[toIdx] = dst.copyWith(fields: [...dst.fields, field]);
    }

    final newLen = sections[fromSectionIdx].fields.length;
    if (_selectedSectionIndex >= newLen && newLen > 0) {
      setState(() {
        _template = _template!.copyWith(sections: sections);
        _selectedSectionIndex = newLen - 1;
      });
    } else {
      setState(() => _template = _template!.copyWith(sections: sections));
    }
  }

  void _editSectionInfoByIndex(int index) async {
    final section = _template!.sections[index];
    final titleController = TextEditingController(text: section.title);
    final keyController = TextEditingController(text: section.moduleKey);

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text(
          'Edit Section',
          style: TextStyle(color: AppColors.primaryDark),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: keyController,
              decoration: const InputDecoration(labelText: 'Module Key'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Module Title'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDark,
            ),
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (result == true && mounted) {
      _editSection(
        index,
        section.copyWith(
          moduleKey: keyController.text.trim(),
          title: titleController.text.trim(),
        ),
      );
    }
  }

  // ─── Mobile/Tablet: single-column CustomScrollView ───────────────────────────

  Widget _buildMobileLayout() {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            pinned: true,
            backgroundColor: AppColors.background,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
              title: Text(
                'TEMPLATE BUILDER (v${_template!.version})',
                style: const TextStyle(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                  fontSize: 18,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.cloud_upload_rounded,
                  color: AppColors.primaryDark,
                ),
                tooltip: 'Publish Changes',
                onPressed: _publishTemplate,
              ),
              const SizedBox(width: 16),
            ],
          ),
          if (_template!.sections.isEmpty)
            const SliverFillRemaining(
              child: Center(child: Text('No Sections defined. Add one below.')),
            )
          else
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: ReorderableListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  onReorder: _reorderSections,
                  buildDefaultDragHandles: true,
                  proxyDecorator: (child, index, animation) => Material(
                    elevation: 8,
                    shadowColor: AppColors.primaryDark.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(24),
                    child: child,
                  ),
                  itemCount: _template!.sections.length,
                  itemBuilder: (context, index) {
                    final section = _template!.sections[index];
                    return KeyedSubtree(
                      key: ValueKey(section.moduleKey),
                      child: _SectionEditorCard(
                        section: section,
                        onUpdate: (s) => _editSection(index, s),
                        onDelete: () => _deleteSection(index),
                      ),
                    );
                  },
                ),
              ),
            ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 120)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addSection,
        backgroundColor: AppColors.accent,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'ADD SECTION',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

// ─── Section rail tile (desktop left panel) ───────────────────────────────────
// Uses GestureDetector + MouseRegion instead of InkWell to avoid the
// flutter/mouse_tracker.dart:199 `!_debugDuringDeviceUpdate` assertion on web.

class _SectionRailTile extends StatefulWidget {
  const _SectionRailTile({
    super.key,
    required this.title,
    required this.fieldCount,
    required this.isSelected,
    required this.index,
    required this.onTap,
  });

  final String title;
  final int fieldCount;
  final bool isSelected;
  final int index;
  final VoidCallback onTap;

  @override
  State<_SectionRailTile> createState() => _SectionRailTileState();
}

class _SectionRailTileState extends State<_SectionRailTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.isSelected
        ? AppColors.primaryDark.withValues(alpha: 0.08)
        : _hovered
        ? AppColors.primaryDark.withValues(alpha: 0.04)
        : Colors.transparent;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: Container(
          margin: const EdgeInsets.fromLTRB(12, 2, 12, 2),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              ReorderableDragStartListener(
                index: widget.index,
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  child: Icon(
                    Icons.drag_handle_rounded,
                    size: 16,
                    color: AppColors.textDisabled,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: widget.isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: widget.isSelected
                              ? AppColors.primaryDark
                              : AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        '${widget.fieldCount} fields',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textDisabled,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (widget.isSelected)
                const Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12,
                    color: AppColors.primaryDark,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesktopSectionPanel extends StatefulWidget {
  const _DesktopSectionPanel({
    super.key,
    required this.section,
    required this.sectionIndex,
    required this.onUpdate,
    required this.onDelete,
    required this.onEditInfo,
    this.availableSections = const [],
    this.onMoveFieldToSection,
  });

  final CmsFormSchema section;
  final int sectionIndex;
  final ValueChanged<CmsFormSchema> onUpdate;
  final VoidCallback onDelete;
  final void Function(int) onEditInfo;
  final List<CmsFormSchema> availableSections;
  final void Function(CmsFormField field, String targetSectionKey)? onMoveFieldToSection;

  @override
  State<_DesktopSectionPanel> createState() => _DesktopSectionPanelState();
}

class _DesktopSectionPanelState extends State<_DesktopSectionPanel> {
  void _addField() async {
    final newField = await FieldEditorDialog.show(
      context,
      siblingFields: widget.section.fields,
    );
    if (newField != null) {
      widget.onUpdate(
        widget.section.copyWith(
          fields: [...widget.section.fields, newField],
        ),
      );
    }
  }

  void _editField(int index, CmsFormField updated) {
    final f = List<CmsFormField>.from(widget.section.fields);
    f[index] = updated;
    widget.onUpdate(widget.section.copyWith(fields: f));
  }

  void _deleteField(int index) {
    final f = List<CmsFormField>.from(widget.section.fields);
    f.removeAt(index);
    widget.onUpdate(widget.section.copyWith(fields: f));
  }

  void _regroupSiblings(int boolFieldIndex, List<String> siblingKeys) {
    final fields = List<CmsFormField>.from(widget.section.fields);
    final boolField = fields[boolFieldIndex];
    final toAbsorb = fields.where((f) => siblingKeys.contains(f.key)).toList();
    final updatedBool = boolField.copyWith(
      subFields: [...boolField.subFields, ...toAbsorb],
    );
    fields.removeWhere((f) => siblingKeys.contains(f.key));
    final newIdx = fields.indexWhere((f) => f.key == boolField.key);
    if (newIdx >= 0) fields[newIdx] = updatedBool;
    widget.onUpdate(widget.section.copyWith(fields: fields));
  }

  void _reorderFields(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final f = List<CmsFormField>.from(widget.section.fields);
    f.insert(newIndex, f.removeAt(oldIndex));
    widget.onUpdate(widget.section.copyWith(fields: f));
  }

  void _duplicateField(int index) {
    final orig = widget.section.fields[index];
    final clone = orig.copyWith(key: '${orig.key}_copy');
    final f = List<CmsFormField>.from(widget.section.fields)
      ..insert(index + 1, clone);
    widget.onUpdate(widget.section.copyWith(fields: f));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Panel header
        Container(
          padding: const EdgeInsets.fromLTRB(28, 20, 16, 20),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(color: AppColors.surfaceVariant),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.section.moduleKey.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                        color: AppColors.textSecondary.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.section.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryDark,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.edit_outlined,
                  color: AppColors.primaryDark,
                ),
                tooltip: 'Edit section info',
                onPressed: () => widget.onEditInfo(widget.sectionIndex),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: AppColors.error),
                tooltip: 'Delete section',
                onPressed: widget.onDelete,
              ),
            ],
          ),
        ),
        // Field list
        Expanded(
          child: widget.section.fields.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.list_alt_outlined,
                        size: 48,
                        color: AppColors.textDisabled,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No fields in this section yet.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        icon: const Icon(Icons.add, size: 16),
                        label: const Text('Add First Field'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.accent,
                        ),
                        onPressed: _addField,
                      ),
                    ],
                  ),
                )
              : ReorderableListView.builder(
                  padding: const EdgeInsets.only(bottom: 80),
                  buildDefaultDragHandles: false,
                  onReorder: _reorderFields,
                  
                  itemCount: widget.section.fields.length,
                  itemBuilder: (context, i) {
                    return KeyedSubtree(
                      key: ValueKey(
                        widget.section.fields[i].key + i.toString(),
                      ),
                      child: _RecursiveFieldBuilder(
                        field: widget.section.fields[i],
                        depth: 0,
                        index: i,
                        onUpdate: (updated) => _editField(i, updated),
                        onDelete: () => _deleteField(i),
                        onDuplicate: () => _duplicateField(i),
                        siblingFields: widget.section.fields.where((s) => s.key != widget.section.fields[i].key).toList(),
                        onMoveHere: widget.section.fields[i].type == 'boolean'
                            ? (keys) => _regroupSiblings(i, keys)
                            : null,
                        availableSections: widget.availableSections,
                        onMoveToSection: widget.onMoveFieldToSection,
                      ),
                    );
                  },
                ),
        ),
        // Footer add button
        Container(
          padding: const EdgeInsets.fromLTRB(28, 12, 28, 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppColors.surfaceVariant)),
          ),
          child: Row(
            children: [
              OutlinedButton.icon(
                icon: const Icon(Icons.add, size: 16),
                label: const Text(
                  'Add Field',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.accent,
                  side: const BorderSide(color: AppColors.accent),
                ),
                onPressed: _addField,
              ),
              const Spacer(),
              Text(
                '${widget.section.fields.length} field${widget.section.fields.length == 1 ? '' : 's'}',
                style: const TextStyle(
                  color: AppColors.textDisabled,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionEditorCard extends StatefulWidget {
  const _SectionEditorCard({
    required this.section,
    required this.onUpdate,
    required this.onDelete,
  });

  final CmsFormSchema section;
  final ValueChanged<CmsFormSchema> onUpdate;
  final VoidCallback onDelete;

  @override
  State<_SectionEditorCard> createState() => _SectionEditorCardState();
}

class _SectionEditorCardState extends State<_SectionEditorCard> {
  bool _expanded = false;

  void _confirmDelete() async {
    final conf = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Section?'),
        content: Text(
          'Are you sure you want to delete ${widget.section.title}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    if (conf == true) {
      widget.onDelete();
    }
  }

  void _editSectionInfo() async {
    final titleController = TextEditingController(text: widget.section.title);
    final keyController = TextEditingController(text: widget.section.moduleKey);

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text(
          'Edit Section',
          style: TextStyle(color: AppColors.primaryDark),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: keyController,
              decoration: const InputDecoration(
                labelText: 'Module Key (e.g. youth_ministry)',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Module Title (e.g. Youth Ministry)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDark,
            ),
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (result == true) {
      widget.onUpdate(
        widget.section.copyWith(
          moduleKey: keyController.text.trim(),
          title: titleController.text.trim(),
        ),
      );
    }
  }

  void _addField() async {
    final newField = await FieldEditorDialog.show(
      context,
      siblingFields: widget.section.fields,
    );
    if (newField != null) {
      widget.onUpdate(
        widget.section.copyWith(
          fields: [...widget.section.fields, newField],
        ),
      );
    }
  }

  void _editField(int index, CmsFormField updatedField) {
    final newFields = List<CmsFormField>.from(widget.section.fields);
    newFields[index] = updatedField;
    widget.onUpdate(widget.section.copyWith(fields: newFields));
  }

  void _deleteField(int index) {
    final newFields = List<CmsFormField>.from(widget.section.fields);
    newFields.removeAt(index);
    widget.onUpdate(widget.section.copyWith(fields: newFields));
  }

  void _regroupSiblings(int boolFieldIndex, List<String> siblingKeys) {
    final fields = List<CmsFormField>.from(widget.section.fields);
    final boolField = fields[boolFieldIndex];
    final toAbsorb = fields.where((f) => siblingKeys.contains(f.key)).toList();
    final updatedBool = boolField.copyWith(
      subFields: [...boolField.subFields, ...toAbsorb],
    );
    fields.removeWhere((f) => siblingKeys.contains(f.key));
    final newIdx = fields.indexWhere((f) => f.key == boolField.key);
    if (newIdx >= 0) fields[newIdx] = updatedBool;
    widget.onUpdate(widget.section.copyWith(fields: fields));
  }

  void _reorderFields(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final f = List<CmsFormField>.from(widget.section.fields);
    final moved = f.removeAt(oldIndex);
    f.insert(newIndex, moved);
    widget.onUpdate(widget.section.copyWith(fields: f));
  }

  void _duplicateField(int index) {
    final original = widget.section.fields[index];
    final clone = original.copyWith(key: '${original.key}_copy');
    final f = List<CmsFormField>.from(widget.section.fields)
      ..insert(index + 1, clone);
    widget.onUpdate(widget.section.copyWith(fields: f));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.surfaceVariant, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.section.moduleKey.toUpperCase(),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2,
                            color: AppColors.textSecondary.withValues(
                              alpha: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.section.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.edit_outlined,
                      color: AppColors.primaryDark,
                    ),
                    onPressed: _editSectionInfo,
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      color: AppColors.error,
                    ),
                    onPressed: _confirmDelete,
                  ),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            Container(
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(22),
                ),
              ),
              child: Column(
                children: [
                  ReorderableListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    onReorder: _reorderFields,
                    buildDefaultDragHandles: false,
                    
                    itemCount: widget.section.fields.length,
                    itemBuilder: (context, i) {
                      return KeyedSubtree(
                        key: ValueKey(
                          widget.section.fields[i].key + i.toString(),
                        ),
                        child: _RecursiveFieldBuilder(
                          field: widget.section.fields[i],
                          depth: 0,
                          index: i,
                          onUpdate: (updated) => _editField(i, updated),
                          onDelete: () => _deleteField(i),
                          onDuplicate: () => _duplicateField(i),
                        ),
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextButton.icon(
                      onPressed: _addField,
                      icon: const Icon(Icons.add, color: AppColors.accent),
                      label: const Text(
                        'ADD ROOT FIELD',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _RecursiveFieldBuilder extends StatelessWidget {
  const _RecursiveFieldBuilder({
    required this.field,
    required this.depth,
    required this.index,
    required this.onUpdate,
    required this.onDelete,
    required this.onDuplicate,
    this.siblingFields = const [],
    this.onMoveHere,
    this.availableSections = const [],
    this.onMoveToSection,
  });

  final CmsFormField field;
  final int depth;
  final int index;
  final ValueChanged<CmsFormField> onUpdate;
  final VoidCallback onDelete;
  final VoidCallback onDuplicate;
  final List<CmsFormField> siblingFields;
  final void Function(List<String>)? onMoveHere;
  final List<CmsFormSchema> availableSections;
  final void Function(CmsFormField field, String targetSectionKey)? onMoveToSection;

  void _editSelf(BuildContext context) async {
    final updated = await FieldEditorDialog.show(
      context,
      initialField: field,
      siblingFields:
          const [], // sub-fields don't support cross-sibling conditions
    );
    if (updated != null) {
      onUpdate(updated);
    }
  }

  void _addSubField(BuildContext context) async {
    final newSubField = await FieldEditorDialog.show(context);
    if (newSubField != null) {
      onUpdate(
        field.copyWith(subFields: [...field.subFields, newSubField]),
      );
    }
  }

  void _updateSubField(int subIndex, CmsFormField updatedSub) {
    final s = List<CmsFormField>.from(field.subFields);
    s[subIndex] = updatedSub;
    onUpdate(field.copyWith(subFields: s));
  }

  void _deleteSubField(int subIndex) {
    final s = List<CmsFormField>.from(field.subFields);
    s.removeAt(subIndex);
    onUpdate(field.copyWith(subFields: s));
  }

  void _reorderSubFields(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final s = List<CmsFormField>.from(field.subFields);
    final moved = s.removeAt(oldIndex);
    s.insert(newIndex, moved);
    onUpdate(field.copyWith(subFields: s));
  }

  void _duplicateSub(int subIndex) {
    final original = field.subFields[subIndex];
    final clone = original.copyWith(key: '${original.key}_copy');
    final s = List<CmsFormField>.from(field.subFields)
      ..insert(subIndex + 1, clone);
    onUpdate(field.copyWith(subFields: s));
  }

  @override
  Widget build(BuildContext context) {
    final isGroup = field.type == 'group';

    return Container(
      margin: EdgeInsets.only(left: depth == 0 ? 0 : 24.0, top: 2, bottom: 2),
      padding: const EdgeInsets.only(left: 4, right: 8, top: 8, bottom: 8),
      decoration: BoxDecoration(
        color: depth == 0 ? Colors.white : Colors.white.withValues(alpha: 0.5),
        border: depth == 0
            ? const Border(bottom: BorderSide(color: AppColors.surfaceVariant))
            : const Border(
                left: BorderSide(color: AppColors.surfaceVariant, width: 2),
              ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ReorderableDragStartListener(
                index: index,
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Icon(
                    Icons.drag_handle_rounded,
                    color: AppColors.textDisabled,
                    size: 20,
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () => _editSelf(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              field.label,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryDark,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          if (field.isRequired && !isGroup)
                            const Padding(
                              padding: EdgeInsets.only(left: 4),
                              child: Text(
                                '*',
                                style: TextStyle(
                                  color: AppColors.error,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isGroup
                                  ? AppColors.accent.withValues(alpha: 0.1)
                                  : AppColors.surfaceVariant,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              field.type.toUpperCase(),
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: isGroup
                                    ? AppColors.accent
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              field.key,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textDisabled,
                                fontFamily: 'monospace',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (isGroup || (field.type == 'boolean' && depth == 0))
                IconButton(
                  icon: const Icon(
                    Icons.add_circle_outline,
                    color: AppColors.accent,
                    size: 20,
                  ),
                  tooltip: isGroup ? 'Add sub-field' : 'Add conditional field',
                  onPressed: () => _addSubField(context),
                ),
              if (field.type == 'boolean' && depth == 0 && siblingFields.isNotEmpty && onMoveHere != null)
                IconButton(
                  icon: const Icon(
                    Icons.call_merge_rounded,
                    color: AppColors.textSecondary,
                    size: 20,
                  ),
                  tooltip: 'Nest existing fields under this gate',
                  onPressed: () {
                    showDialog<List<String>>(
                      context: context,
                      builder: (_) => _RegroupPickerDialog(siblings: siblingFields),
                    ).then((keys) {
                      if (keys != null && keys.isNotEmpty && onMoveHere != null) onMoveHere!(keys);
                    });
                  },
                ),
              if (depth == 0 && availableSections.isNotEmpty && onMoveToSection != null)
                IconButton(
                  icon: const Icon(
                    Icons.drive_file_move_outlined,
                    color: AppColors.textSecondary,
                    size: 18,
                  ),
                  tooltip: 'Move to another section',
                  onPressed: () {
                    showDialog<String>(
                      context: context,
                      builder: (_) => _MoveSectionPickerDialog(fieldLabel: field.label, sections: availableSections),
                    ).then((k) {
                      if (k != null) onMoveToSection!(field, k);
                    });
                  },
                ),
              IconButton(
                icon: const Icon(
                  Icons.copy_outlined,
                  color: AppColors.textSecondary,
                  size: 18,
                ),
                tooltip: 'Duplicate',
                onPressed: onDuplicate,
              ),
              IconButton(
                icon: const Icon(
                  Icons.delete_outline,
                  color: AppColors.error,
                  size: 18,
                ),
                onPressed: onDelete,
              ),
            ],
          ),
          if ((isGroup || (field.type == 'boolean' && depth == 0)) && field.subFields.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4, left: 16),
              child: ReorderableListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                onReorder: _reorderSubFields,
                buildDefaultDragHandles: false,
                
                itemCount: field.subFields.length,
                itemBuilder: (context, i) {
                  return KeyedSubtree(
                    key: ValueKey(field.subFields[i].key + i.toString()),
                    child: _RecursiveFieldBuilder(
                      field: field.subFields[i],
                      depth: depth + 1,
                      index: i,
                      onUpdate: (u) => _updateSubField(i, u),
                      onDelete: () => _deleteSubField(i),
                      onDuplicate: () => _duplicateSub(i),
                    ),
                  );
                },
              ),
            )
          else if (isGroup || (field.type == 'boolean' && depth == 0))
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
              child: Text(
                'No sub-fields yet — tap + to add one',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textDisabled,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─── Regroup picker dialog ────────────────────────────────────────────────────

class _RegroupPickerDialog extends StatefulWidget {
  const _RegroupPickerDialog({required this.siblings});
  final List<CmsFormField> siblings;
  @override
  State<_RegroupPickerDialog> createState() => _RegroupPickerDialogState();
}
class _RegroupPickerDialogState extends State<_RegroupPickerDialog> {
  final Set<String> _selected = {};
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nest fields under this gate'),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: widget.siblings.map((f) => CheckboxListTile(
            value: _selected.contains(f.key),
            title: Text(f.label),
            onChanged: (v) => setState(() {
              if (v == true) _selected.add(f.key);
              else _selected.remove(f.key);
            })
          )).toList(),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(onPressed: () => Navigator.pop(context, _selected.toList()), child: const Text('Move')),
      ],
    );
  }
}

class _MoveSectionPickerDialog extends StatelessWidget {
  const _MoveSectionPickerDialog({required this.fieldLabel, required this.sections});
  final String fieldLabel;
  final List<CmsFormSchema> sections;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Move "$fieldLabel" To...'),
      content: SizedBox(
        width: 360,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: sections.length,
          itemBuilder: (_, i) => ListTile(
            title: Text(sections[i].title),
            subtitle: Text(sections[i].moduleKey),
            onTap: () => Navigator.pop(context, sections[i].moduleKey),
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      ],
    );
  }
}

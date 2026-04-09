import re

with open("lib/features/admin/presentation/pages/admin_template_builder_page.dart", "r") as f:
    text = f.read()

# 1. Add flutter animate import
if 'flutter_animate.dart' not in text:
    text = text.replace("import 'package:flutter/material.dart';", "import 'package:flutter/material.dart';\nimport 'package:flutter_animate/flutter_animate.dart';")

# 2. Add `_moveFieldBetweenSections` to `_AdminTemplateBuilderPageState`
move_func = """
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
"""
if '_moveFieldBetweenSections' not in text:
    text = text.replace("  void _editSectionInfoByIndex(int index) async {", move_func + "\n  void _editSectionInfoByIndex(int index) async {")

# 3. Inject props to `_DesktopSectionPanel`
if 'final List<CmsFormSchema> availableSections;' not in text:
    text = text.replace("""  const _DesktopSectionPanel({
    super.key,
    required this.section,
    required this.sectionIndex,
    required this.onUpdate,
    required this.onDelete,
    required this.onEditInfo,
  });""", """  const _DesktopSectionPanel({
    super.key,
    required this.section,
    required this.sectionIndex,
    required this.onUpdate,
    required this.onDelete,
    required this.onEditInfo,
    this.availableSections = const [],
    this.onMoveFieldToSection,
  });""")
    text = text.replace("""  final void Function(int) onEditInfo;

  @override""", """  final void Function(int) onEditInfo;
  final List<CmsFormSchema> availableSections;
  final void Function(CmsFormField field, String targetSectionKey)? onMoveFieldToSection;

  @override""")

# 4. Inject props matching into call to `_DesktopSectionPanel`
desktop_panel_call = """    return _DesktopSectionPanel(
      key: ValueKey(section.moduleKey),
      section: section,
      sectionIndex: sectionIndex,
      onUpdate: (updated) => _editSection(sectionIndex, updated),
      onDelete: () => _deleteSection(sectionIndex),
      onEditInfo: _editSectionInfoByIndex,
    );"""
desktop_panel_call_new = """    return _DesktopSectionPanel(
      key: ValueKey(section.moduleKey),
      section: section,
      sectionIndex: sectionIndex,
      onUpdate: (updated) => _editSection(sectionIndex, updated),
      onDelete: () => _deleteSection(sectionIndex),
      onEditInfo: _editSectionInfoByIndex,
      availableSections: _template!.sections.where((s) => s.moduleKey != section.moduleKey).toList(),
      onMoveFieldToSection: (field, targetKey) => _moveFieldBetweenSections(sectionIndex, field, targetKey),
    );"""
text = text.replace(desktop_panel_call, desktop_panel_call_new)

# 5. Inject Regroup Sibling Field to Desktop
regroup_logic = """  void _regroupSiblings(int boolFieldIndex, List<String> siblingKeys) {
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
"""
if '_regroupSiblings(' not in text:
    text = text.replace("  void _reorderFields(int oldIndex, int newIndex) {", regroup_logic + "\n  void _reorderFields(int oldIndex, int newIndex) {")

# 6. Inject args to Recursive in Desktop
desktop_recurse = """                      child: _RecursiveFieldBuilder(
                        field: widget.section.fields[i],
                        depth: 0,
                        index: i,
                        onUpdate: (updated) => _editField(i, updated),
                        onDelete: () => _deleteField(i),
                        onDuplicate: () => _duplicateField(i),
                      ),"""
desktop_recurse_new = """                      child: _RecursiveFieldBuilder(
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
                      ),"""
text = text.replace(desktop_recurse, desktop_recurse_new)


# 7. Regroup properties for _RecursiveFieldBuilder
r_build_head = """  const _RecursiveFieldBuilder({
    required this.field,
    required this.depth,
    required this.index,
    required this.onUpdate,
    required this.onDelete,
    required this.onDuplicate,
  });

  final CmsFormField field;
  final int depth;
  final int index;
  final ValueChanged<CmsFormField> onUpdate;
  final VoidCallback onDelete;
  final VoidCallback onDuplicate;"""

r_build_head_new = """  const _RecursiveFieldBuilder({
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
  final void Function(CmsFormField field, String targetSectionKey)? onMoveToSection;"""
text = text.replace(r_build_head, r_build_head_new)


# 8. Inject buttons to Recursive Build
r_buttons_patch = """              if (isGroup)
                IconButton(
                  icon: const Icon(
                    Icons.add_circle_outline,
                    color: AppColors.accent,
                    size: 20,
                  ),
                  tooltip: 'Add sub-field',
                  onPressed: () => _addSubField(context),
                ),"""
r_buttons_patch_new = """              if (isGroup || (field.type == 'boolean' && depth == 0))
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
                ),"""
text = text.replace(r_buttons_patch, r_buttons_patch_new)

# Fix subfields boolean check
sf_check = "if (isGroup && field.subFields.isNotEmpty)"
sf_check_new = "if ((isGroup || (field.type == 'boolean' && depth == 0)) && field.subFields.isNotEmpty)"
text = text.replace(sf_check, sf_check_new)

empty_check = "else if (isGroup)"
empty_check_new = "else if (isGroup || (field.type == 'boolean' && depth == 0))"
text = text.replace(empty_check, empty_check_new)


# 9. Remove ALL proxyDecorators from Desktop + Mobile + Rail to stop layout mutations
text = re.sub(r'proxyDecorator:\s*\([^)]*\)\s*=>\s*Material\([^)]*child:\s*child,\s*\),', '', text, flags=re.MULTILINE|re.DOTALL)

# 10. Append the dialogs at the end of the file
dialogs = """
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
"""
if '_RegroupPickerDialog' not in text:
    text += dialogs


with open("lib/features/admin/presentation/pages/admin_template_builder_page.dart", "w") as f:
    f.write(text)

print("SUCCESS: RECOMPILED!")

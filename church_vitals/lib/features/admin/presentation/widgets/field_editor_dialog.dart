import 'package:church_vitals/core/theme/app_colors.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_schema.dart';
import 'package:flutter/material.dart';

class FieldEditorDialog extends StatefulWidget {
  const FieldEditorDialog({
    super.key,
    this.initialField,
    this.siblingFields = const [],
  });

  final CmsFormField? initialField;

  /// Other fields in the same section — used to populate the
  /// "Show when YES" conditional chip selector for boolean fields.
  final List<CmsFormField> siblingFields;

  static Future<CmsFormField?> show(
    BuildContext context, {
    CmsFormField? initialField,
    List<CmsFormField> siblingFields = const [],
  }) {
    return showDialog<CmsFormField>(
      context: context,
      builder: (context) => FieldEditorDialog(
        initialField: initialField,
        siblingFields: siblingFields,
      ),
    );
  }

  @override
  State<FieldEditorDialog> createState() => _FieldEditorDialogState();
}

class _FieldEditorDialogState extends State<FieldEditorDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _keyController;
  late TextEditingController _labelController;
  late TextEditingController _optionsController;

  String _type = 'text';
  bool _isRequired = true;
  final Set<String> _showWhenTrue = {};

  @override
  void initState() {
    super.initState();
    _keyController = TextEditingController(text: widget.initialField?.key);
    _labelController = TextEditingController(text: widget.initialField?.label);
    _optionsController = TextEditingController(
      text: widget.initialField?.options?.join(', '),
    );
    if (widget.initialField != null) {
      _type = widget.initialField!.type;
      _isRequired = widget.initialField!.isRequired;
      _showWhenTrue.addAll(widget.initialField!.showWhenTrue);
    }
  }

  @override
  void dispose() {
    _keyController.dispose();
    _labelController.dispose();
    _optionsController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    List<String>? options;
    if (_type == 'dropdown') {
      options = _optionsController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
    }

    final newField = CmsFormField(
      key: _keyController.text.trim(),
      label: _labelController.text.trim(),
      type: _type,
      isRequired: _isRequired,
      options: options,
      subFields: widget.initialField?.subFields ?? [],
      showWhenTrue: _type == 'boolean' ? _showWhenTrue.toList() : [],
    );

    Navigator.of(context).pop(newField);
  }

  @override
  Widget build(BuildContext context) {
    // Siblings that can be tagged (exclude self by key if editing)
    final selectableSiblings = widget.siblingFields
        .where((f) => f.key != (widget.initialField?.key ?? ''))
        .toList();

    return AlertDialog(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      title: Text(
        widget.initialField == null ? 'Add Field' : 'Edit Field',
        style: const TextStyle(
          color: AppColors.primaryDark,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.5,
        ),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _keyController,
                decoration: const InputDecoration(
                  labelText: 'Field Key (e.g. total_members)',
                ),
                validator: (val) =>
                    val == null || val.trim().isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _labelController,
                decoration: const InputDecoration(
                  labelText: 'Label (e.g. Total Members)',
                ),
                validator: (val) =>
                    val == null || val.trim().isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Data Type'),
                items: ['text', 'number', 'boolean', 'dropdown', 'group']
                    .map(
                      (t) => DropdownMenuItem(
                        value: t,
                        child: Text(t.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _type = val);
                },
              ),
              if (_type == 'dropdown') ...[
                const SizedBox(height: 16),
                TextFormField(
                  controller: _optionsController,
                  decoration: const InputDecoration(
                    labelText: 'Dropdown Options (comma separated)',
                    hintText: 'yes, no, maybe',
                  ),
                ),
              ],

              // ── Conditional visibility (boolean only) ──────────────────────
              if (_type == 'boolean' && selectableSiblings.isNotEmpty) ...[
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Icon(
                      Icons.visibility_outlined,
                      size: 16,
                      color: AppColors.accent,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Show these fields only when YES',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'When this field is No, tagged fields are hidden and excluded from progress.',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: selectableSiblings.map((sibling) {
                    final isTagged = _showWhenTrue.contains(sibling.key);
                    return FilterChip(
                      label: Text(
                        sibling.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isTagged
                              ? FontWeight.w700
                              : FontWeight.w400,
                          color: isTagged
                              ? AppColors.accent
                              : AppColors.textSecondary,
                        ),
                      ),
                      selected: isTagged,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _showWhenTrue.add(sibling.key);
                          } else {
                            _showWhenTrue.remove(sibling.key);
                          }
                        });
                      },
                      selectedColor: AppColors.accent.withValues(alpha: 0.12),
                      checkmarkColor: AppColors.accent,
                      side: BorderSide(
                        color: isTagged
                            ? AppColors.accent
                            : AppColors.surfaceVariant,
                      ),
                      backgroundColor: Colors.white,
                      showCheckmark: true,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                    );
                  }).toList(),
                ),
              ],

              const SizedBox(height: 16),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Is Required?',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                value: _isRequired,
                onChanged: (val) => setState(() => _isRequired = val),
                activeThumbColor: AppColors.accent,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(
            'Cancel',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryDark,
            foregroundColor: Colors.white,
          ),
          child: const Text(
            'Save Field',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

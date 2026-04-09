with open("lib/features/admin/presentation/pages/admin_template_builder_page.dart", "a") as f:
    f.write("""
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
""")

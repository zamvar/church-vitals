import 'package:church_vitals/features/vitals/data/models/cms/cms_form_schema.dart';
import 'package:flutter/material.dart';

class DynamicFormWidget extends StatelessWidget {
  const DynamicFormWidget({
    super.key,
    required this.schema,
    required this.currentData,
    required this.onChanged,
  });

  final CmsFormSchema schema;
  final Map<String, dynamic> currentData;
  final void Function(String key, dynamic value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: schema.fields
          .map((f) => _buildField(context, f, currentData, onChanged))
          .toList(),
    );
  }

  Widget _buildField(
    BuildContext context,
    CmsFormField field,
    Map<String, dynamic> data,
    void Function(String key, dynamic value) onChange,
  ) {
    var value = data[field.key];
    if (field.type == 'boolean' && value == null) {
      value = false;
    }

    Widget fieldWidget;
    switch (field.type) {
      case 'number':
        fieldWidget = TextFormField(
          initialValue: value?.toString() ?? '',
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: field.label + (field.isRequired ? ' *' : ''),
            border: const OutlineInputBorder(),
          ),
          onChanged: (val) => onChange(field.key, int.tryParse(val) ?? 0),
        );
        break;
      case 'boolean':
        final isTrue = value == true;
        fieldWidget = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile(
              title: Text(field.label + (field.isRequired ? ' *' : '')),
              value: isTrue,
              onChanged: (val) => onChange(field.key, val),
              contentPadding: EdgeInsets.zero,
            ),
            if (isTrue && field.subFields.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 16.0, top: 4.0),
                child: Column(
                  children: field.subFields
                      .map((subField) => Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: _buildField(context, subField, data, onChange),
                          ))
                      .toList(),
                ),
              ),
          ],
        );
        break;
      case 'dropdown':
        fieldWidget = DropdownButtonFormField<String>(
          value: field.options?.contains(value?.toString()) == true ? value?.toString() : null,
          decoration: InputDecoration(
            labelText: field.label + (field.isRequired ? ' *' : ''),
            border: const OutlineInputBorder(),
          ),
          items: field.options
                  ?.map((o) => DropdownMenuItem(value: o, child: Text(o)))
                  .toList() ??
              [],
          onChanged: (val) => onChange(field.key, val),
        );
        break;
      case 'group':
        fieldWidget = Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  field.label + (field.isRequired ? ' *' : ''),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 16),
                ...field.subFields.map(
                  (subField) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: _buildField(context, subField, data, onChange),
                  ),
                ),
              ],
            ),
          ),
        );
        break;
      case 'text':
      default:
        fieldWidget = TextFormField(
          initialValue: value?.toString() ?? '',
          decoration: InputDecoration(
            labelText: field.label + (field.isRequired ? ' *' : ''),
            border: const OutlineInputBorder(),
          ),
          onChanged: (val) => onChange(field.key, val),
        );
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: fieldWidget,
    );
  }
}

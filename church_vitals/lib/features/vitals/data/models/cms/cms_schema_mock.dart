import 'package:church_vitals/features/vitals/data/models/cms/cms_form_schema.dart';

class CmsSchemaMock {
  static const secretariatSchema = CmsFormSchema(
    moduleKey: 'secretariat',
    title: 'Secretariat',
    version: 1,
    fields: [
      CmsFormField(
        key: 'openingMembership',
        label: 'Opening Membership',
        type: 'number',
      ),
      CmsFormField(
        key: 'additions',
        label: 'Additions',
        type: 'group',
        subFields: [
          CmsFormField(
            key: 'professionOfFaith',
            label: 'Profession of Faith',
            type: 'number',
          ),
          CmsFormField(key: 'rebaptism', label: 'Rebaptism', type: 'number'),
          CmsFormField(key: 'vow', label: 'Vow', type: 'number'),
          CmsFormField(key: 'transferIn', label: 'Transfer In', type: 'number'),
          CmsFormField(key: 'reclaimed', label: 'Reclaimed', type: 'number'),
        ],
      ),
      CmsFormField(
        key: 'losses',
        label: 'Losses',
        type: 'group',
        subFields: [
          CmsFormField(
            key: 'transferOut',
            label: 'Transfer Out',
            type: 'number',
          ),
          CmsFormField(key: 'dropped', label: 'Dropped', type: 'number'),
          CmsFormField(key: 'missing', label: 'Missing', type: 'number'),
          CmsFormField(key: 'deaths', label: 'Deaths', type: 'number'),
        ],
      ),
      CmsFormField(
        key: 'closingMembership',
        label: 'Closing Membership',
        type: 'number',
      ),
    ],
  );

  static const infrastructureSchema = CmsFormSchema(
    moduleKey: 'infrastructure',
    title: 'Infrastructure',
    version: 1,
    fields: [
      CmsFormField(
        key: 'ownershipStatus',
        label: 'Ownership Status',
        type: 'dropdown',
        options: ['owned', 'rented', 'donated'],
      ),
      CmsFormField(
        key: 'lotAreaSqm',
        label: 'Lot Area (SQM)',
        type: 'number',
      ),
      CmsFormField(
        key: 'hasParsonage',
        label: 'Has Parsonage',
        type: 'boolean',
      ),
      CmsFormField(
        key: 'remarks',
        label: 'Remarks',
        type: 'text',
        isRequired: false,
      ),
    ],
  );

  static CmsFormSchema? getSchema(String key) {
    switch (key) {
      case 'secretariat':
        return secretariatSchema;
      case 'infrastructure':
        return infrastructureSchema;
      default:
        return null;
    }
  }
}

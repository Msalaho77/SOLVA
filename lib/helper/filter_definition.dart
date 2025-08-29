class FilterDefinition {
  final String? fieldName;
  final String? fieldLable;
  final String? fieldType;
  final List<dynamic>? fieldOptions;

  FilterDefinition({
    required this.fieldName,
    this.fieldLable,
    required this.fieldType,
    this.fieldOptions,
  });

  String get displayLabel => fieldLable ?? fieldName ?? 'Unknown Field';

  String? get linkedDoctype {
    if (fieldType == 'Link' && fieldOptions?.isNotEmpty == true && fieldOptions![0] is String) {
      return fieldOptions![0] as String?;
    }
    return null;
  }
}

List<FilterDefinition> mapFiltersToDefinitions(List<dynamic>? specificFilters) {
  if (specificFilters == null) {
    return [];
  }
  return specificFilters.map((f) {
    return FilterDefinition(
      fieldName: f.fieldName,
      fieldLable: f.fieldLable,
      fieldType: f.fieldType,
      fieldOptions: f.fieldOptions,
    );
  }).toList();
}

class ReportFilterDefinition {
  final String? fieldName;
  final String? fieldLable;
  final String? fieldType;
  final List<dynamic>? fieldOptions;
  final dynamic defaultValue;
  final String? hintText;
  final bool? isMandatory;
  final Function(String value)? validator;
  final String? linkedDoctype;

  ReportFilterDefinition({
    required this.fieldName,
    this.fieldLable,
    required this.fieldType,
    this.fieldOptions,
    this.defaultValue,
    this.hintText,
    this.isMandatory,
    this.validator,
    this.linkedDoctype,
  });

  String get displayLabel => fieldLable ?? fieldName ?? 'Unknown Field';
}
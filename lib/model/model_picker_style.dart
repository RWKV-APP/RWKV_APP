import 'package:zone/gen/l10n.dart';

enum ModelPickerStyle {
  original,
  filters,
  grouped,
  search;

  static ModelPickerStyle fromId(Object? id) {
    return values.asNameMap()[id] ?? .original;
  }

  String displayName(S s) => switch (this) {
    .original => s.model_picker_style_original,
    .filters => s.model_picker_style_filters,
    .grouped => s.model_picker_style_grouped,
    .search => s.model_picker_style_search,
  };
}

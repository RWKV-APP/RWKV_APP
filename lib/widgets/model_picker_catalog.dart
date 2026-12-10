import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'package:zone/func/model_picker.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/file_info.dart';
import 'package:zone/model/model_picker_style.dart';
import 'package:zone/widgets/model_name.dart';

typedef ModelPickerEntry = ({FileInfo file, Widget row});

class ModelPickerCatalog extends StatefulWidget {
  final ModelPickerStyle style;
  final bool mobile;
  final List<ModelPickerEntry> entries;

  const ModelPickerCatalog({super.key, required this.style, required this.mobile, required this.entries});

  @override
  State<ModelPickerCatalog> createState() => _ModelPickerCatalogState();
}

class _ModelPickerCatalogState extends State<ModelPickerCatalog> {
  final _search = TextEditingController();
  String _backend = '';
  double _size = 0;
  String? _selectedModel;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final backends = widget.entries.map((entry) => modelPickerBackend(entry.file)).nonNulls.toSet().sorted();
    final sizes = widget.entries
        .map((entry) => entry.file.modelSize)
        .nonNulls
        .where((size) => size.isFinite && size > 0)
        .toSet()
        .sorted((a, b) => a.compareTo(b));
    final backend = backends.contains(_backend) ? _backend : '';
    final size = sizes.contains(_size) ? _size : 0.0;
    final query = _search.text.trim().toLowerCase();
    final entries = widget.entries.where((entry) {
      if (backend.isNotEmpty && modelPickerBackend(entry.file) != backend) return false;
      if (size > 0 && entry.file.modelSize != size) return false;
      return query.isEmpty || entry.file.name.toLowerCase().contains(query);
    }).toList();
    final groups = widget.style == .grouped ? groupBy(entries, (entry) => modelPickerGroupName(entry.file)) : null;

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = !widget.mobile && constraints.maxWidth >= 680;
        final inlineFilters = wide || (constraints.maxWidth >= 360 && MediaQuery.textScalerOf(context).scale(14) <= 18);
        final search = widget.style == .search
            ? TextField(
                key: const ValueKey('model-picker-name-search'),
                controller: _search,
                autofocus: wide,
                textInputAction: .search,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: s.chat_model_name,
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                ),
              )
            : null;
        final backendFilter = _PickerFilter<String>(
          label: s.model_picker_backend,
          value: backend,
          options: {'': s.all, for (final label in backends) label: label},
          onChanged: (value) => setState(() => _backend = value),
        );
        final sizeFilter = _PickerFilter<double>(
          label: s.model_picker_parameters,
          value: size,
          options: {0.0: s.all, for (final size in sizes) size: modelPickerParameterLabel(size)},
          onChanged: (value) => setState(() => _size = value),
        );

        return Column(
          crossAxisAlignment: .stretch,
          children: [
            if (search != null && !wide) ...[search, const SizedBox(height: 10)],
            if (inlineFilters)
              Row(
                crossAxisAlignment: .end,
                children: [
                  if (search != null && wide) ...[Expanded(flex: 2, child: search), const SizedBox(width: 12)],
                  Expanded(child: backendFilter),
                  const SizedBox(width: 8),
                  Expanded(child: sizeFilter),
                ],
              )
            else ...[
              backendFilter,
              const SizedBox(height: 10),
              sizeFilter,
            ],
            const SizedBox(height: 12),
            if (entries.isEmpty)
              Padding(
                padding: const .symmetric(vertical: 24),
                child: Text(s.model_picker_empty, textAlign: .center, style: theme.textTheme.bodyMedium),
              )
            else if (groups == null)
              for (final entry in entries) entry.row
            else if (wide)
              _DesktopModelGroups(
                groups: groups,
                selected: groups.containsKey(_selectedModel) ? _selectedModel! : groups.keys.first,
                onSelect: (name) => setState(() => _selectedModel = name),
              )
            else
              for (final MapEntry(:key, :value) in groups.entries)
                Card(
                  key: ValueKey(key),
                  margin: const .only(bottom: 8),
                  elevation: 0,
                  child: ExpansionTile(
                    title: ModelName(key),
                    subtitle: _hardwareSubtitle(value, s, theme.textTheme.bodySmall),
                    childrenPadding: const .fromLTRB(8, 0, 8, 8),
                    children: [for (final entry in value) entry.row],
                  ),
                ),
          ],
        );
      },
    );
  }
}

Text? _hardwareSubtitle(List<ModelPickerEntry> entries, S s, TextStyle? style) {
  final hardware = modelPickerHardware(entries.map((entry) => entry.file), s);
  if (hardware.isEmpty) return null;
  return Text('${s.model_picker_hardware} · ${hardware.join(' / ')}', style: style);
}

class _DesktopModelGroups extends StatelessWidget {
  final Map<String, List<ModelPickerEntry>> groups;
  final String selected;
  final ValueChanged<String> onSelect;

  const _DesktopModelGroups({required this.groups, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = S.of(context);
    return Row(
      crossAxisAlignment: .start,
      children: [
        SizedBox(
          width: 248,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 400),
            child: SingleChildScrollView(
              primary: false,
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  for (final MapEntry(:key, :value) in groups.entries)
                    Padding(
                      padding: const .only(bottom: 4),
                      child: Semantics(
                        selected: key == selected,
                        child: TextButton(
                          onPressed: () => onSelect(key),
                          style: TextButton.styleFrom(
                            alignment: .centerLeft,
                            padding: const .symmetric(horizontal: 12, vertical: 9),
                            foregroundColor: key == selected ? theme.colorScheme.onSecondaryContainer : theme.colorScheme.onSurface,
                            backgroundColor: key == selected ? theme.colorScheme.secondaryContainer : null,
                            shape: RoundedRectangleBorder(borderRadius: .circular(10)),
                          ),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              ModelName(key),
                              ?_hardwareSubtitle(value, s, theme.textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              ModelName(selected, style: theme.textTheme.titleMedium),
              for (final entry in groups[selected]!) entry.row,
            ],
          ),
        ),
      ],
    );
  }
}

class _PickerFilter<T> extends StatelessWidget {
  final String label;
  final T value;
  final Map<T, String> options;
  final ValueChanged<T> onChanged;

  const _PickerFilter({required this.label, required this.value, required this.options, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(label, style: theme.textTheme.labelMedium),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            border: .all(color: theme.colorScheme.outlineVariant),
            borderRadius: .circular(8),
          ),
          clipBehavior: .antiAlias,
          child: Semantics(
            label: label,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<T>(
                value: value,
                padding: const .symmetric(horizontal: 12),
                isExpanded: true,
                style: theme.textTheme.bodyMedium,
                onChanged: (choice) {
                  if (choice != null) onChanged(choice);
                },
                items: [
                  for (final MapEntry(:key, :value) in options.entries)
                    DropdownMenuItem<T>(
                      value: key,
                      child: Text(value, maxLines: 1, overflow: .ellipsis),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';

class NotesLibrarySearchField extends StatelessWidget {
  const new({required this.controller, required this.onChanged, super.key});

  final TextEditingController controller;
  final ValueChanged<TextEditingValue> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return FTextField(
      control: .managed(controller: controller, onChange: onChanged),
      textInputAction: .search,
      clearable: (value) => value.text.isNotEmpty,
      hint: context.translate(
        'notesLibrary.search.hint',
        fallback: 'Search notes & scripture',
      ),
      prefixBuilder: (context, style, variants) => FTextField.prefixIconBuilder(
        context,
        style,
        variants,
        Icon(
          FLucideIcons.search,
          color: variants.contains(FTextFieldVariant.focused)
              ? theme.colors.primary
              : theme.colors.mutedForeground,
        ),
      ),
    );
  }
}

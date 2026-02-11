import 'package:flutter/material.dart';

class LanguageTile extends StatelessWidget {
  const LanguageTile({
    super.key,
    required this.title,
    required this.groupValue,
    required this.value,
    required this.onSelected,
  });

  final String title;
  final String groupValue;
  final String value;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return RadioListTile<String>(
      title: Text(title),
      value: value,
      groupValue: groupValue,
      onChanged: (selected) {
        if (selected != null) {
          onSelected(selected);
        }
      },
    );
  }
}

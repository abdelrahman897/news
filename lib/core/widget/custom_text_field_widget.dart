import 'package:flutter/material.dart';


class CustomTextFieldWidget extends StatelessWidget {

  final String hintTitleSearch;
  final Widget? suffixIconWidget;
  final Widget prefixIconWidget;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  

  const CustomTextFieldWidget({
    super.key,
    required this.hintTitleSearch,
    required this.suffixIconWidget,
    required this.prefixIconWidget,
    this.onChanged, this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextField(
      controller: controller,
      onChanged: onChanged,
      cursorColor: theme.dividerColor,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.dividerColor,
      ),
      decoration: InputDecoration(
        hintText: hintTitleSearch,
        suffixIcon: suffixIconWidget,
        prefixIcon: prefixIconWidget,
      ),
    );
  }
}

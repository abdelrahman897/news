import 'package:flutter/material.dart';

class CustomDropDownButtonWidget extends StatelessWidget {
  final void Function(String?)? onChanged;
  final String? selectedItem;
  final List<DropdownMenuItem<String>> items;
  const CustomDropDownButtonWidget({
    super.key,
    this.onChanged,
    required this.items,
    this.selectedItem,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: theme.primaryColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor, width: 1),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          onChanged: onChanged,
          style: theme.textTheme.bodyMedium,
          isExpanded: true,
          elevation: 0,
          dropdownColor: theme.primaryColor,
          borderRadius: BorderRadius.circular(16),
          icon: Icon(Icons.arrow_drop_down_outlined, color:theme.iconTheme.color),
          padding: EdgeInsets.symmetric(horizontal: 16),
          value: selectedItem,
          items: items,
        ),
      ),
    );
  }
}

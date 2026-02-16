import 'package:flutter/material.dart';

class CustomElevatedButtonWidget extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  const CustomElevatedButtonWidget({
    super.key,
    this.onPressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: theme.textTheme.bodyMedium,
        textAlign: TextAlign.center,
      ),
    );
  }
}

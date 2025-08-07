// presentation/widgets/empty_or_error_widget.dart
import 'package:flutter/material.dart';

class EmptyOrErrorWidget extends StatelessWidget {
  final String message;

  const EmptyOrErrorWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}

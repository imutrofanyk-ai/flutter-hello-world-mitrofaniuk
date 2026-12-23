import 'package:flutter/widgets.dart';

/// Один контакт на візитівці: іконка, назва та значення.
class Contact {
  const Contact({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

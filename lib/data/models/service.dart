import 'package:flutter/widgets.dart';

/// A service offering, e.g. "Feature updates".
class Service {
  const Service({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}

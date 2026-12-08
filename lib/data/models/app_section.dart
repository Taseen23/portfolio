import 'package:flutter/material.dart';

/// Page sections, in scroll order. Drives the nav bar and drawer.
enum AppSection {
  home('Home', Icons.home_rounded),
  about('About', Icons.person_rounded),
  skills('Skills', Icons.handyman_rounded),
  projects('Projects', Icons.apps_rounded),
  support('Support', Icons.support_agent_rounded),
  contact('Contact', Icons.mail_rounded);

  const AppSection(this.label, this.icon);

  final String label;
  final IconData icon;
}

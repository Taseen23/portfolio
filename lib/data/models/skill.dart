class Skill {
  const Skill({
    required this.title,
    required this.icon,
    this.description = '',
  });

  final String title;
  final String icon;
  final String description;
}

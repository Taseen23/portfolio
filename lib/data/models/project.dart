class Project {
  const Project({
    required this.title,
    required this.description,
    required this.image,
    required this.category,
    this.tags = const [],
    this.isLogo = false,
    this.githubLink,
    this.androidLink,
    this.iosLink,
    this.webLink,
    this.productLink,
  });

  final String title;
  final String description;

  /// Asset path or network URL.
  final String image;
  final String category;
  final List<String> tags;

  /// True when [image] is an app icon: shown centered instead of full-bleed.
  final bool isLogo;

  final String? githubLink;
  final String? androidLink;
  final String? iosLink;
  final String? webLink;

  /// Marketplace / product page (e.g. CodeCanyon).
  final String? productLink;
}

class SocialLink {
  const SocialLink({
    required this.name,
    required this.url,
    required this.icon,
  });

  final String name;
  final String url;
  final String icon;

  bool get isAvailable => url.isNotEmpty;
}

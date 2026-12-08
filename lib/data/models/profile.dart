class Profile {
  const Profile({
    required this.name,
    required this.initials,
    required this.roles,
    required this.tagline,
    required this.about,
    required this.highlights,
    required this.email,
    required this.location,
    required this.availability,
    required this.avatar,
  });

  final String name;
  final String initials;
  final List<String> roles;
  final String tagline;
  final List<String> about;
  final List<String> highlights;
  final String email;
  final String location;
  final String availability;
  final String avatar;
}

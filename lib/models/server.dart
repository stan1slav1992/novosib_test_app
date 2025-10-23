class Server {
  final String name;
  final String countryCode;
  bool isFavorite;

  Server({
    required this.name,
    required this.countryCode,
    this.isFavorite = false,
  });
}

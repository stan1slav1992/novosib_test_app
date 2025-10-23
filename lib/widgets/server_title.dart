import 'package:flutter/material.dart';

import '../models/server.dart';

class ServerTile extends StatelessWidget {
  final Server server;
  final VoidCallback onFavoriteToggle;

  const ServerTile({
    super.key,
    required this.server,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: AssetImage('assets/flags/${server.countryCode}.png'),
      ),
      title: Text(server.name),
      trailing: IconButton(
        icon: Icon(
          server.isFavorite ? Icons.star : Icons.star_border,
          color: server.isFavorite ? Colors.amber : Colors.grey,
        ),
        onPressed: onFavoriteToggle,
      ),
    );
  }
}

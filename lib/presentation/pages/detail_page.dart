// presentation/pages/detail_page.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/repository_entity.dart';

class DetailPage extends StatelessWidget {
  final RepositoryEntity repository;

  const DetailPage({super.key, required this.repository});

  void _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(repository.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(repository.ownerAvatarUrl),
            ),
            const SizedBox(height: 10),
            Text(
              repository.fullName,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Text(repository.description),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.yellow[700]),
                Text(' ${repository.stargazersCount}'),
                const SizedBox(width: 16),
                const Icon(Icons.fork_right),
                Text(' ${repository.forksCount}'),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _launchURL(repository.htmlUrl),
              icon: const Icon(Icons.open_in_browser),
              label: const Text('Open on GitHub'),
            ),
          ],
        ),
      ),
    );
  }
}

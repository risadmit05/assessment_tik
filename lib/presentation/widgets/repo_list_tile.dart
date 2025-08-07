// presentation/widgets/repo_list_tile.dart
import 'package:flutter/material.dart';
import '../../domain/entities/repository_entity.dart';

class RepoListTile extends StatelessWidget {
  final RepositoryEntity repository;
  final VoidCallback onTap;

  const RepoListTile({
    super.key,
    required this.repository,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(repository.ownerAvatarUrl),
      ),
    tileColor: Colors.black12,
      title: Text(repository.name),
      subtitle: Text(repository.description),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, size: 16),
          const SizedBox(width: 4),
          Text('${repository.stargazersCount}'),
        ],
      ),
      onTap: onTap,
    );
  }
}

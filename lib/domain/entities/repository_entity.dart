// domain/entities/repository_entity.dart
class RepositoryEntity {
  final String name;
  final String fullName;
  final String description;
  final int stargazersCount;
  final int forksCount;
  final String htmlUrl;
  final String ownerName;
  final String ownerAvatarUrl;

  RepositoryEntity({
    required this.name,
    required this.fullName,
    required this.description,
    required this.stargazersCount,
    required this.forksCount,
    required this.htmlUrl,
    required this.ownerName,
    required this.ownerAvatarUrl,
  });
}

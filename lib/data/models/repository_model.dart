
import 'package:hive/hive.dart';
import '../../domain/entities/repository_entity.dart';

@HiveType(typeId: 0)
class RepositoryModel extends RepositoryEntity {
  @override
  @HiveField(0)
  final String name;

  @override
  @HiveField(1)
  final String fullName;

  @override
  @HiveField(2)
  final String description;

  @override
  @HiveField(3)
  final int stargazersCount;

  @override
  @HiveField(4)
  final int forksCount;

  @override
  @HiveField(5)
  final String htmlUrl;

  @override
  @HiveField(6)
  final String ownerName;

  @override
  @HiveField(7)
  final String ownerAvatarUrl;

  RepositoryModel({
    required this.name,
    required this.fullName,
    required this.description,
    required this.stargazersCount,
    required this.forksCount,
    required this.htmlUrl,
    required this.ownerName,
    required this.ownerAvatarUrl,
  }) : super(
         name: name,
         fullName: fullName,
         description: description,
         stargazersCount: stargazersCount,
         forksCount: forksCount,
         htmlUrl: htmlUrl,
         ownerName: ownerName,
         ownerAvatarUrl: ownerAvatarUrl,
       );

  factory RepositoryModel.fromJson(Map<String, dynamic> json) {
    return RepositoryModel(
      name: json['name'] ?? '',
      fullName: json['full_name'] ?? '',
      description: json['description'] ?? '',
      stargazersCount: json['stargazers_count'] ?? 0,
      forksCount: json['forks_count'] ?? 0,
      htmlUrl: json['html_url'] ?? '',
      ownerName: json['owner']['login'] ?? '',
      ownerAvatarUrl: json['owner']['avatar_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'full_name': fullName,
      'description': description,
      'stargazers_count': stargazersCount,
      'forks_count': forksCount,
      'html_url': htmlUrl,
      'owner': {'login': ownerName, 'avatar_url': ownerAvatarUrl},
    };
  }
}

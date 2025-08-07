// domain/usecases/fetch_repositories.dart
import '../entities/repository_entity.dart';
import '../repositories/repository_repository.dart';

class FetchRepositories {
  final RepositoryRepository repository;

  FetchRepositories(this.repository);

  Future<List<RepositoryEntity>> call(String query, int page) {
    return repository.fetchRepositories(query, page);
  }
}

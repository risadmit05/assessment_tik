
import 'package:tikweb_assessment/domain/entities/repository_entity.dart';
abstract class RepositoryRepository {
  Future<List<RepositoryEntity>> fetchRepositories(String query, int page);
}

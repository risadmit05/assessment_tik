// presentation/blocs/repo_bloc/repo_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tikweb_assessment/domain/entities/repository_entity.dart';
import '../../../domain/usecases/fetch_repositories.dart';
import 'repo_event.dart';
import 'repo_state.dart';

class RepoBloc extends Bloc<RepoEvent, RepoState> {
  final FetchRepositories fetchRepositories;

  int currentPage = 1;
  String currentQuery = 'flutter';
  List<RepositoryEntity> repositories = [];
  bool isFetching = false;

  RepoBloc({required this.fetchRepositories}) : super(RepoInitial()) {
    on<FetchRepositoriesEvent>(_onFetchRepositories);
    on<RefreshRepositoriesEvent>(_onRefreshRepositories);
  }

  Future<void> _onFetchRepositories(
    FetchRepositoriesEvent event,
    Emitter<RepoState> emit,
  ) async {
    if (isFetching) return;

    isFetching = true;
    emit(RepoLoading());

    try {
      currentQuery = event.query;
      currentPage = event.page;

      final newRepos = await fetchRepositories(event.query, event.page);
      if (event.page == 1) {
        repositories = newRepos;
      } else {
        repositories.addAll(newRepos);
      }

      emit(RepoLoaded(repositories));
    } catch (e) {
      emit(RepoError(e.toString()));
    } finally {
      isFetching = false;
    }
  }

  Future<void> _onRefreshRepositories(
    RefreshRepositoriesEvent event,
    Emitter<RepoState> emit,
  ) async {
    currentPage = 1;
    repositories.clear();
    add(FetchRepositoriesEvent(query: event.query, page: 1));
  }
}

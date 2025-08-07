// presentation/blocs/repo_bloc/repo_state.dart
import 'package:equatable/equatable.dart';
import '../../../domain/entities/repository_entity.dart';

abstract class RepoState extends Equatable {
  const RepoState();

  @override
  List<Object?> get props => [];
}

class RepoInitial extends RepoState {}

class RepoLoading extends RepoState {}

class RepoLoaded extends RepoState {
  final List<RepositoryEntity> repositories;
  final bool isCached;

  const RepoLoaded(this.repositories, {this.isCached = false});

  @override
  List<Object?> get props => [repositories, isCached];
}

class RepoError extends RepoState {
  final String message;

  const RepoError(this.message);

  @override
  List<Object?> get props => [message];
}

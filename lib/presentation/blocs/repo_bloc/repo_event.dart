
import 'package:equatable/equatable.dart';

abstract class RepoEvent extends Equatable {
  const RepoEvent();

  @override
  List<Object> get props => [];
}

class FetchRepositoriesEvent extends RepoEvent {
  final String query;
  final int page;

  const FetchRepositoriesEvent({this.query = 'flutter', this.page = 1});

  @override
  List<Object> get props => [query, page];
}

class RefreshRepositoriesEvent extends RepoEvent {
  final String query;

  const RefreshRepositoriesEvent(this.query);

  @override
  List<Object> get props => [query];
}

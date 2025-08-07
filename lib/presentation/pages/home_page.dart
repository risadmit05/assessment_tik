// presentation/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/debouncer.dart';
import '../blocs/repo_bloc/repo_bloc.dart';
import '../blocs/repo_bloc/repo_event.dart';
import '../blocs/repo_bloc/repo_state.dart';
import '../widgets/repo_list_tile.dart';
import '../widgets/shimmer_loader.dart';
import '../widgets/empty_or_error_widget.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer();
  String _query = 'flutter';
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final bloc = context.read<RepoBloc>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      if (!bloc.isFetching) {
        _currentPage++;
        bloc.add(FetchRepositoriesEvent(query: _query, page: _currentPage));
      }
    }
  }

  void _onSearchChanged(String value) {
    _debouncer(() {
      _query = value.isEmpty ? 'flutter' : value;
      _currentPage = 1;
      context.read<RepoBloc>().add(RefreshRepositoriesEvent(_query));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GitHub Repo Explorer')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: const InputDecoration(
                hintText: 'Search repositories...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<RepoBloc, RepoState>(
              builder: (context, state) {
                if (state is RepoLoading && _currentPage == 1) {
                  return const ShimmerLoader();
                } else if (state is RepoLoaded) {
                  if (state.repositories.isEmpty) {
                    return const EmptyOrErrorWidget(
                      message: 'No repositories found.',
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    itemCount: state.repositories.length + 1,
                    itemBuilder: (context, index) {
                      if (index < state.repositories.length) {
                        final repo = state.repositories[index];
                        return RepoListTile(
                          repository: repo,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(repository: repo),
                              ),
                            );
                          },
                        );
                      } else {
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                    },
                  );
                } else if (state is RepoError) {
                  return EmptyOrErrorWidget(message: state.message);
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tikweb_assessment/presentation/blocs/repo_bloc/repo_event.dart';
import 'core/theme/app_theme.dart';
import 'di/injector.dart';
import 'presentation/blocs/repo_bloc/repo_bloc.dart';
import 'presentation/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RepoBloc>()..add(const FetchRepositoriesEvent()),
      child: MaterialApp(
        title: 'GitHub Repo Explorer',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const HomePage(),
      ),
    );
  }
}

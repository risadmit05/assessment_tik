// data/datasources/remote_data_source.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tikweb_assessment/core/contstants/api_constants.dart';
import 'package:tikweb_assessment/core/errors/app_exceptions.dart';


import '../models/repository_model.dart';

abstract class RemoteDataSource {
  Future<List<RepositoryModel>> fetchRepositories(String query, int page);
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final http.Client client;

  RemoteDataSourceImpl(this.client);

  @override
  Future<List<RepositoryModel>> fetchRepositories(
    String query,
    int page,
  ) async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.searchRepos}?q=$query+in:name&sort=stars&order=desc&per_page=20&page=$page',
    );

    final response = await client.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List items = data['items'];
      return items.map((e) => RepositoryModel.fromJson(e)).toList();
    } else {
      throw ServerException('Failed to fetch data from GitHub API');
    }
  }
}

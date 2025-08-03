import 'package:graphql_flutter/graphql_flutter.dart' hide ServerException;
import '../../../../core/error/exceptions.dart';
import '../models/country_model.dart';

abstract class CountryRemoteDataSource {
  Future<List<CountryModel>> getCountries();
}

class CountryRemoteDataSourceImpl implements CountryRemoteDataSource {
  final GraphQLClient client;

  CountryRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CountryModel>> getCountries() async {
    const String query = '''
      query GetCountries {
        countries {
          code
          name
          emoji
          continent {
            name
          }
          capital
          languages {
            name
          }
        }
      }
    ''';

    try {
      final QueryOptions options = QueryOptions(
        document: gql(query),
        fetchPolicy: FetchPolicy.networkOnly,
      );

      final QueryResult result = await client.query(options);

      if (result.hasException) {
        throw ServerException(result.exception.toString());
      }

      final List<dynamic> countries = result.data?['countries'] ?? [];
      
      return countries.map((country) => CountryModel.fromJson({
        'code': country['code'],
        'name': country['name'],
        'emoji': country['emoji'],
        'continent': country['continent']?['name'],
        'capital': country['capital'],
        'languages': (country['languages'] as List?)?.map((lang) => lang['name'] as String).toList(),
      })).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
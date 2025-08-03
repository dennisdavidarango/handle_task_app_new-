import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/injection_container.dart';
import '../../domain/entities/country.dart';
import '../../domain/usecases/get_countries.dart';

final getCountriesUseCaseProvider = Provider((ref) => sl<GetCountries>());

final countriesProvider = StateNotifierProvider<CountriesNotifier, AsyncValue<List<Country>>>(
  (ref) => CountriesNotifier(ref.read(getCountriesUseCaseProvider)),
);

class CountriesNotifier extends StateNotifier<AsyncValue<List<Country>>> {
  final GetCountries _getCountries;

  CountriesNotifier(this._getCountries) : super(const AsyncValue.loading()) {
    loadCountries();
  }

  Future<void> loadCountries() async {
    state = const AsyncValue.loading();
    final result = await _getCountries();
    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (countries) => state = AsyncValue.data(countries),
    );
  }

  Future<void> refreshCountries() async {
    await loadCountries();
  }
}
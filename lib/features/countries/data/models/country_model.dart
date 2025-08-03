import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/country.dart';

part 'country_model.freezed.dart';
part 'country_model.g.dart';

@freezed
class CountryModel with _$CountryModel {
  const factory CountryModel({
    required String code,
    required String name,
    required String emoji,
    String? continent,
    String? capital,
    List<String>? languages,
  }) = _CountryModel;

  factory CountryModel.fromJson(Map<String, dynamic> json) => _$CountryModelFromJson(json);

  const CountryModel._();

  Country toEntity() => Country(
    code: code,
    name: name,
    emoji: emoji,
    continent: continent,
    capital: capital,
    languages: languages,
  );

  factory CountryModel.fromEntity(Country country) => CountryModel(
    code: country.code,
    name: country.name,
    emoji: country.emoji,
    continent: country.continent,
    capital: country.capital,
    languages: country.languages,
  );
}
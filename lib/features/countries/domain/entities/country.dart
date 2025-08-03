import 'package:freezed_annotation/freezed_annotation.dart';

part 'country.freezed.dart';

@freezed
class Country with _$Country {
  const factory Country({
    required String code,
    required String name,
    required String emoji,
    String? continent,
    String? capital,
    List<String>? languages,
  }) = _Country;
}
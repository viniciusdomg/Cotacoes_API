import 'package:cotacoes/model/results.dart';

class ApiCotacoes {
  final String? by;
  final bool? validKey;
  final Results results;

  ApiCotacoes({this.by, this.validKey, required this.results});

  factory ApiCotacoes.fromJson(Map<String, dynamic> json) {
    return ApiCotacoes(
      by: json['by'] as String?,
      validKey: json['valid_key'] as bool?,
      results: Results.fromJson(json['results'] as Map<String, dynamic>),
    );
  }
}
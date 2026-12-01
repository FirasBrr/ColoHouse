import 'package:dio/dio.dart';
import '../../../core/errors/api_error.dart';
import '../../../core/errors/auth_exception.dart';
import '../../housing/models/listing_filters.dart';

/// Filters understood from a search sentence. [byAi] is false when the backend used its simple fallback.
class AiSearchResult {
  final ListingFilters filters;
  final bool byAi;
  const AiSearchResult(this.filters, this.byAi);
}

class MatchExplanation {
  final String text;
  final bool byAi;
  const MatchExplanation(this.text, this.byAi);
}

class AiApi {
  final Dio dio;
  AiApi(this.dio);

  // Gemini can take a few seconds, more than the default 10 s timeout allows on a slow network
  static final _slow = Options(receiveTimeout: const Duration(seconds: 30));

  /// "private room in Sousse under 400" -> the filters of the search tab (Gemini on the backend).
  Future<AiSearchResult> search(String query) async {
    try {
      final res = await dio.post('/ai/search/', data: {'query': query}, options: _slow);
      final data = res.data as Map<String, dynamic>;
      final f = data['filters'] as Map<String, dynamic>;
      final filters = ListingFilters(
        query: f['q'] as String? ?? '',
        cityId: f['city'] as int?,
        roomType: f['room_type'] as String?,
        minRent: f['min_rent'] as int?,
        maxRent: f['max_rent'] as int?,
        availableBy: DateTime.tryParse(f['available_by'] as String? ?? ''),
        ordering: f['ordering'] as String? ?? 'newest',
      );
      return AiSearchResult(filters, data['source'] == 'ai');
    } on DioException catch (e) {
      throw AuthException(apiErrorMessage(e));
    }
  }

  /// Compatibility with one person in plain words, in the app language (the score never changes).
  Future<MatchExplanation> explainMatch(int userId) async {
    try {
      final res = await dio.get('/ai/matches/$userId/explain/', options: _slow);
      final data = res.data as Map<String, dynamic>;
      return MatchExplanation(data['explanation'] as String? ?? '', data['source'] == 'ai');
    } on DioException catch (e) {
      throw AuthException(apiErrorMessage(e));
    }
  }
}

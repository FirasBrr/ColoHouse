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

/// Snap & Post: a listing written by Gemini from its photos (nothing is saved on the server).
class ListingDraft {
  final bool isRoom;
  final String? roomType; // private | shared | studio
  final String title;
  final String description;
  final List<String> amenities;
  final int? suggestedRent; // median of similar listings, computed by Django (not the AI)
  final int similarListings;
  final bool byAi;

  const ListingDraft({
    required this.isRoom,
    required this.roomType,
    required this.title,
    required this.description,
    required this.amenities,
    required this.suggestedRent,
    required this.similarListings,
    required this.byAi,
  });

  factory ListingDraft.fromJson(Map<String, dynamic> json) => ListingDraft(
        isRoom: json['is_room'] as bool? ?? true,
        roomType: json['room_type'] as String?,
        title: json['title'] as String? ?? '',
        description: json['description'] as String? ?? '',
        amenities: [for (final item in json['amenities'] as List? ?? const []) item.toString()],
        suggestedRent: json['suggested_rent'] as int?,
        similarListings: json['similar_listings'] as int? ?? 0,
        byAi: json['source'] == 'ai',
      );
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
  /// Snap & Post: sends up to 4 photos, Gemini writes the listing (the host checks it before publishing).
  Future<ListingDraft> listingDraft(List<String> photoPaths, {int? cityId}) async {
    try {
      final form = FormData();
      for (final path in photoPaths.take(4)) {
        form.files.add(MapEntry('photos', await MultipartFile.fromFile(path, filename: path.split(RegExp(r'[\\/]')).last)));
      }
      if (cityId != null) form.fields.add(MapEntry('city', '$cityId'));
      // Looking at photos takes Gemini a few more seconds
      final res = await dio.post(
        '/ai/listing-draft/',
        data: form,
        options: Options(receiveTimeout: const Duration(seconds: 60), sendTimeout: const Duration(seconds: 60)),
      );
      return ListingDraft.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw AuthException(apiErrorMessage(e));
    }
  }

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

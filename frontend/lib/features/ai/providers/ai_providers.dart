import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/providers/auth_provider.dart';
import '../data/ai_api.dart';

final aiApiProvider = Provider<AiApi>((ref) {
  return AiApi(ref.read(dioClientProvider).dio);
});

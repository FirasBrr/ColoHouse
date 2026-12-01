import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'ad_ids.dart';

/// Full-screen test ad shown at natural breaks, never more than once every [_minGap].
class InterstitialService {
  static const _minGap = Duration(minutes: 2);
  static const _breaksPerAd = 3;

  InterstitialAd? _ad;
  bool _loading = false;
  int _breaks = 0;
  bool _due = false; // an ad is owed but wasn't loaded yet: shown at the next break
  DateTime? _lastShown;

  void preload() {
    if (_ad != null || _loading) return;
    _loading = true;
    InterstitialAd.load(
      adUnitId: AdIds.interstitial,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _loading = false;
          _ad = ad;
        },
        onAdFailedToLoad: (_) => _loading = false,
      ),
    );
  }

  /// Called at a natural break (e.g. opening a listing). Shows an ad every [_breaksPerAd] breaks.
  void onNaturalBreak() {
    _breaks++;
    if (_breaks % _breaksPerAd == 0) _due = true;
    if (_due) _show();
  }

  void _show() {
    final ad = _ad;
    final last = _lastShown;
    if (ad == null) {
      preload();
      return;
    }
    if (last != null && DateTime.now().difference(last) < _minGap) {
      _due = false;
      return;
    }

    _ad = null;
    _due = false;
    _lastShown = DateTime.now();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        preload();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        preload();
      },
    );
    ad.show();
  }

  void dispose() => _ad?.dispose();
}

final interstitialProvider = Provider<InterstitialService>((ref) {
  final service = InterstitialService()..preload();
  ref.onDispose(service.dispose);
  return service;
});

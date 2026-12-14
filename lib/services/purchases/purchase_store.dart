import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/words.dart';
import 'store_backend.dart';

enum PurchaseState { idle, buying, pending, restoring }

/// Whether the paid categories are unlocked, and the purchase in progress.
///
/// The unlock is remembered on the device; "Restore purchases" asks the
/// store again (after reinstalling, or on a new device).
class PurchaseStore extends ChangeNotifier {
  PurchaseStore(this._prefs, this._backend)
      : _unlocked = _prefs.getBool(_key) ?? false;

  static const _key = 'unlocked_all_categories';

  final SharedPreferences _prefs;
  final StoreBackend _backend;
  StreamSubscription<StoreEvent>? _sub;
  Timer? _restoreTimer;
  bool _unlocked;
  ProductInfo? _product;
  bool _loaded = false;
  PurchaseState _state = PurchaseState.idle;
  String? _message;

  bool get unlocked => _unlocked;
  bool get loaded => _loaded;

  /// Null once loaded means the store is unavailable or not set up yet.
  ProductInfo? get product => _product;
  PurchaseState get state => _state;

  /// The last error or notice to show, if any.
  String? get message => _message;

  bool isLocked(WordCategory c) => c.premium && !_unlocked;

  Future<void> init() async {
    _sub = _backend.events.listen(_onEvent);
    try {
      _product = await _backend.init();
    } catch (e) {
      debugPrint('PurchaseStore: store init failed: $e');
    }
    _loaded = true;
    notifyListeners();
    if (!_unlocked && _backend.restoresSilently) {
      unawaited(_backend.restore());
    }
  }

  void _onEvent(StoreEvent e) {
    switch (e.kind) {
      case StoreEventKind.unlocked:
        _restoreTimer?.cancel();
        _unlocked = true;
        _state = PurchaseState.idle;
        _message = null;
        _prefs.setBool(_key, true);
      case StoreEventKind.pending:
        _state = PurchaseState.pending;
        _message = null;
      case StoreEventKind.error:
        _state = PurchaseState.idle;
        _message = e.message ?? 'Something went wrong. Please try again.';
      case StoreEventKind.canceled:
        _state = PurchaseState.idle;
        _message = null;
    }
    notifyListeners();
  }

  Future<void> buy() async {
    if (_unlocked || _state == PurchaseState.buying) return;
    _state = PurchaseState.buying;
    _message = null;
    notifyListeners();
    try {
      await _backend.buy();
    } catch (e) {
      _onEvent(StoreEvent(StoreEventKind.error, '$e'));
    }
  }

  Future<void> restore() async {
    _state = PurchaseState.restoring;
    _message = null;
    notifyListeners();
    try {
      await _backend.restore();
    } catch (e) {
      _onEvent(StoreEvent(StoreEventKind.error, '$e'));
      return;
    }
    // Stores report restored purchases through events; if none arrive soon,
    // say so rather than spinning forever.
    if (_state != PurchaseState.restoring) return;
    _restoreTimer?.cancel();
    _restoreTimer = Timer(const Duration(seconds: 4), () {
      if (_state != PurchaseState.restoring) return;
      _state = PurchaseState.idle;
      _message =
          _unlocked ? null : 'No previous purchase was found for this account.';
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _restoreTimer?.cancel();
    _sub?.cancel();
    _backend.dispose();
    super.dispose();
  }
}

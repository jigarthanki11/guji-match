import 'dart:async';

import 'package:gujarati_match/services/purchases/store_backend.dart';

/// A scripted store for tests.
class FakeStoreBackend implements StoreBackend {
  FakeStoreBackend({this.available = true, this.ownsUnlock = false});

  bool available;

  /// Whether a restore finds a previous purchase.
  bool ownsUnlock;

  /// What buying does: unlock (default), cancel, error, or stay pending.
  StoreEventKind buyResult = StoreEventKind.unlocked;
  int buys = 0, restores = 0;
  final _events = StreamController<StoreEvent>.broadcast();

  @override
  Stream<StoreEvent> get events => _events.stream;

  @override
  bool get restoresSilently => false;

  @override
  Future<ProductInfo?> init() async =>
      available ? const ProductInfo(price: '£2.99') : null;

  @override
  Future<void> buy() async {
    buys++;
    _events.add(StoreEvent(buyResult,
        buyResult == StoreEventKind.error ? 'Payment declined' : null));
  }

  @override
  Future<void> restore() async {
    restores++;
    if (ownsUnlock) _events.add(const StoreEvent(StoreEventKind.unlocked));
  }

  @override
  void dispose() => _events.close();
}

import 'dart:async';

import 'store_backend.dart';

/// Stand-in store for the web preview and desktop builds, where Apple and
/// Google billing don't exist. "Buying" unlocks at once; no money moves.
class PreviewBackend implements StoreBackend {
  final _events = StreamController<StoreEvent>.broadcast();

  @override
  Stream<StoreEvent> get events => _events.stream;

  @override
  bool get restoresSilently => false;

  @override
  Future<ProductInfo?> init() async =>
      const ProductInfo(price: 'Preview', isPreview: true);

  @override
  Future<void> buy() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    _events.add(const StoreEvent(StoreEventKind.unlocked));
  }

  @override
  Future<void> restore() async {}

  @override
  void dispose() => _events.close();
}

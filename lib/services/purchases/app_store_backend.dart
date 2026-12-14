import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import 'store_backend.dart';

/// Apple App Store and Google Play billing, through the official
/// in_app_purchase plugin. No account of our own is needed: the purchase
/// belongs to the parent's Apple ID or Google account.
class AppStoreBackend implements StoreBackend {
  final InAppPurchase _iap = InAppPurchase.instance;
  final _events = StreamController<StoreEvent>.broadcast();
  StreamSubscription<List<PurchaseDetails>>? _sub;
  ProductDetails? _product;

  @override
  Stream<StoreEvent> get events => _events.stream;

  @override
  bool get restoresSilently => defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<ProductInfo?> init() async {
    // Listen first, so purchases completed while the app was closed arrive.
    _sub = _iap.purchaseStream.listen(
      _onPurchases,
      onError: (Object e) =>
          _events.add(StoreEvent(StoreEventKind.error, '$e')),
    );
    if (!await _iap.isAvailable()) return null;
    final response = await _iap.queryProductDetails({unlockAllProductId});
    if (response.error != null) {
      debugPrint('Store: ${response.error}');
    }
    _product =
        response.productDetails.isEmpty ? null : response.productDetails.first;
    return _product == null ? null : ProductInfo(price: _product!.price);
  }

  Future<void> _onPurchases(List<PurchaseDetails> purchases) async {
    for (final p in purchases) {
      if (p.productID != unlockAllProductId) continue;
      switch (p.status) {
        case PurchaseStatus.pending:
          _events.add(const StoreEvent(StoreEventKind.pending));
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          _events.add(const StoreEvent(StoreEventKind.unlocked));
        case PurchaseStatus.error:
          _events.add(StoreEvent(StoreEventKind.error, p.error?.message));
        case PurchaseStatus.canceled:
          _events.add(const StoreEvent(StoreEventKind.canceled));
      }
      if (p.pendingCompletePurchase) {
        await _iap.completePurchase(p);
      }
    }
  }

  @override
  Future<void> buy() async {
    final product = _product;
    if (product == null) {
      _events.add(const StoreEvent(
          StoreEventKind.error, 'The store is not available.'));
      return;
    }
    await _iap.buyNonConsumable(
        purchaseParam: PurchaseParam(productDetails: product));
  }

  @override
  Future<void> restore() => _iap.restorePurchases();

  @override
  void dispose() {
    _sub?.cancel();
    _events.close();
  }
}

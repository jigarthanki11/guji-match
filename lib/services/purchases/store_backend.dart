/// The product id of the one-time purchase that unlocks every paid category.
/// It must match the product created in App Store Connect and Google Play
/// Console (see docs/IN_APP_PURCHASES.md).
const unlockAllProductId = 'unlock_all_categories';

/// What the store says about the unlock product.
class ProductInfo {
  const ProductInfo({required this.price, this.isPreview = false});

  /// Localised price, e.g. "£2.99", formatted by the store.
  final String price;

  /// True for the web preview, where no real payment happens.
  final bool isPreview;
}

enum StoreEventKind { unlocked, pending, error, canceled }

class StoreEvent {
  const StoreEvent(this.kind, [this.message]);
  final StoreEventKind kind;
  final String? message;
}

/// A payment system: Apple's App Store, Google Play, or a stand-in.
abstract class StoreBackend {
  /// Starts listening for purchases and loads the product. Returns null if
  /// the store is unavailable or the product isn't set up.
  Future<ProductInfo?> init();

  /// Purchases and restores, as they happen.
  Stream<StoreEvent> get events;

  Future<void> buy();
  Future<void> restore();

  /// Whether [restore] should run silently at startup. Google Play restores
  /// without asking; the App Store may ask the parent to sign in.
  bool get restoresSilently;

  void dispose();
}

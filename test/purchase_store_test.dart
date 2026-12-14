import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';
import 'package:gujarati_match/services/purchases/purchase_store.dart';
import 'package:gujarati_match/services/purchases/store_backend.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_store.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('free categories are open; paid ones are locked until bought', () async {
    final prefs = await SharedPreferences.getInstance();
    final backend = FakeStoreBackend();
    final store = PurchaseStore(prefs, backend);
    await store.init();
    expect(store.product?.price, '£2.99');
    expect(store.isLocked(animals), isFalse);
    expect(store.isLocked(verbs), isTrue);

    await store.buy();
    await pumpEventQueue();
    expect(store.unlocked, isTrue);
    expect(store.isLocked(verbs), isFalse);
    expect(PurchaseStore(prefs, FakeStoreBackend()).unlocked, isTrue,
        reason: 'remembered');
  });

  test('a cancelled or failed purchase stays locked', () async {
    final backend = FakeStoreBackend()..buyResult = StoreEventKind.canceled;
    final store = PurchaseStore(await SharedPreferences.getInstance(), backend);
    await store.init();
    await store.buy();
    await pumpEventQueue();
    expect(store.unlocked, isFalse);
    expect(store.state, PurchaseState.idle);

    backend.buyResult = StoreEventKind.error;
    await store.buy();
    await pumpEventQueue();
    expect(store.unlocked, isFalse);
    expect(store.message, 'Payment declined');

    backend.buyResult = StoreEventKind.pending;
    await store.buy();
    await pumpEventQueue();
    expect(store.state, PurchaseState.pending);
  });

  test('restore unlocks a previous purchase', () async {
    final store = PurchaseStore(
      await SharedPreferences.getInstance(),
      FakeStoreBackend(ownsUnlock: true),
    );
    await store.init();
    await store.restore();
    expect(store.unlocked, isTrue);
  });

  test('restore says when nothing is found', () async {
    final store = PurchaseStore(
        await SharedPreferences.getInstance(), FakeStoreBackend());
    await store.init();
    fakeAsync((async) {
      store.restore();
      async.elapse(const Duration(seconds: 5));
    });
    expect(store.unlocked, isFalse);
    expect(store.message, contains('No previous purchase'));
  });

  test('an unavailable store leaves no product', () async {
    final store = PurchaseStore(
      await SharedPreferences.getInstance(),
      FakeStoreBackend(available: false),
    );
    await store.init();
    expect(store.loaded, isTrue);
    expect(store.product, isNull);
  });
}

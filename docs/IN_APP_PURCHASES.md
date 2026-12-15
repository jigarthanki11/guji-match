# In-app purchases: setup guide

The app sells **one non-consumable product** that unlocks every paid
category for good: the 13 categories other than Animals and Fruits, and any
paid category added later:

| | |
|---|---|
| Product id | `unlock_all_categories` (must be identical in both stores) |
| Type | Non-consumable (App Store) / one-time in-app product (Google Play) |
| Price | Your choice, set in each store. The app shows the store's local price. |

## How it works (and why not Stripe)

Apple and Google require digital content unlocked inside an app to be sold
through their own billing systems. An app that takes card payments itself,
through Stripe for example, for an in-app unlock is rejected at review. The app uses
Flutter's official [`in_app_purchase`](https://pub.dev/packages/in_app_purchase)
plugin. That plugin uses Apple's App Store payments on iPhone and iPad, and
Google Play Billing on Android.

- **No account needed.** The purchase belongs to the parent's Apple ID or
  Google account. **Restore purchases** in the parent area, and on the paywall,
  unlocks again on a new device or after reinstalling. Apple requires this
  button.
- **Grown-up check.** Every route to a purchase goes through the
  multiplication question. Apple's Kids Category and Google's Families policy
  require this.
- **Stored on the device.** The unlock is saved locally. On Android, past
  purchases are also restored silently at startup.
- **Store fees.** Apple and Google both keep 15% for developers in their
  small-business programmes (under US$1M a year), and 30% otherwise.

The web preview and desktop builds have no store, so they use a stand-in that
unlocks without payment and says so on the paywall.

## How you get paid

Apple and Google handle the whole payment: they charge the parent, deal with
refunds, and in the UK and EU they collect and pay the VAT on each sale. You
never see card details.

- **Payouts:** each store pays your bank account once a month, for sales made
  roughly 30 to 45 days earlier, after taking its fee (see above). Each store
  has a minimum amount it must owe you before it pays out.
- **Reports:** App Store Connect (*Payments and Financial Reports*) and Play
  Console (*Download reports > Financial*) show sales and payouts.
- **Small-business fee:** the 15% rate is not automatic. Apply for the *App
  Store Small Business Program* and enrol in Google Play's 15% service fee
  tier; otherwise the stores take 30%.
- **Your own tax:** the stores handle VAT and sales tax on the sale, but the
  money you receive is income you declare yourself.

## Before you start

1. **Change the app id** from the placeholder `com.example…` ids (`com.example.gujarati_match` on Android, `com.example.gujaratiMatch` on iOS) to
   your own, for example `com.yourname.gujaratimatch`. It cannot be changed
   after the first store upload.
   - Android: `applicationId` in `android/app/build.gradle.kts`
   - iOS: the Bundle Identifier in Xcode (Runner target, Signing & Capabilities)
2. **Join the developer programmes:** Apple Developer Program (US$99 a year)
   and Google Play Console (US$25 once).
3. **Agreements:** in App Store Connect, accept the *Paid Apps* agreement and
   add banking and tax details. In Play Console, set up a *payments profile*.
   Neither store shows products until this is done.

## Apple (App Store Connect)

1. In Xcode, open `ios/Runner.xcworkspace`, select the Runner target, then
   **Signing & Capabilities**. Add the **In-App Purchase** capability.
2. In App Store Connect, create the app record. Under *App Information*,
   choose the Kids category and age band if you want to be listed there.
3. Go to **Monetization**, then **In-App Purchases**, then **+**.
   - Type: **Non-Consumable**
   - Reference name: Unlock all categories
   - Product ID: `unlock_all_categories`
   - Price: your choice
   - Display name and description: e.g. "All categories", "Unlocks Actions,
     Buildings and Body: 45 new pictures."
   - Review screenshot: a screenshot of the paywall
4. Submit the in-app purchase **together with** the first app version that
   uses it.
5. **Testing:** create a Sandbox tester (*Users and Access*, then *Sandbox*). Run
   the app from Xcode or TestFlight on a real device and buy with the sandbox
   account. No money is charged.

## Google (Play Console)

1. Upload a build to a testing track first. Play only lets you create
   products once the app has a build containing the billing library, and
   this app's build does. Use:

   ```bash
   flutter build appbundle
   ```

2. Go to **Monetize**, then **Products**, then **In-app products**, then **Create product**.
   - Product ID: `unlock_all_categories`
   - Name and description as above, and the price
   - **Activate** it.
3. **Testing:** add your Google account under **Settings**, then **License
   testing**. Install from the internal testing track. Test purchases are free.
4. Fill in the **Families** and **Data safety** forms. The app collects no
   personal data, and the purchase is handled by Google.

## Changing the offer later

- **Price:** change it in the stores. No app update is needed.
- **Per-category pricing:** create one product per category, and look up
  ownership per category in `lib/services/purchases/`. The paywall and the
  locked cards already work per category through `PurchaseStore.isLocked`.
- **Server-side receipt checks:** the app trusts the store's answer on the
  device, which is normal for a small one-off unlock. If piracy ever becomes a
  concern, add receipt validation on a server.

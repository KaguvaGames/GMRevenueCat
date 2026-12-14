# Testing GMRevenueCat with real purchases

The autotest (`GMREVENUECAT_AUTOTEST=1`) checks every function without a store: argument checks, the answers before
`revenuecat_configure`, the desktop stubs, one callback per call. **Real purchases need a RevenueCat project, store
products and test accounts**, which only the game's owner has. Nothing here is done for you: you create the accounts
and type the keys yourself.

Purchases in this setup are **sandbox / test purchases: no money is charged.** Never test with a real card on a
production build.

## 1. RevenueCat project (both stores)

1. Create a project at [app.revenuecat.com](https://app.revenuecat.com).
2. Add an **App Store** app (bundle id `com.kaguva.gmrevenuecat`, or your game's) and/or a **Google Play** app
   (package `com.kaguva.gmrevenuecat`).
   - App Store: add the **In-App Purchase key** (App Store Connect > Users and Access > Integrations) so RevenueCat
     can validate purchases.
   - Google Play: add the **service account JSON** (Play Console > API access). New credentials can take up to 36
     hours to work.
3. **Entitlement**: create one, e.g. `premium`.
4. **Products**: import them from the stores (see 2 and 3), attach them to `premium`.
5. **Offering**: create one (e.g. `default`), mark it **current**, add packages (`$rc_monthly`, `$rc_annual`,
   `$rc_lifetime` or custom) with the products.
6. Copy each app's **public SDK key** (Project settings > API keys): `appl_...` for iOS, `goog_...` for Android.
   These keys are meant to ship inside apps; still, keep them out of public repositories.

Faster start: RevenueCat's **Test Store** (a `test_...` key) sells fake products with no store accounts at all.
`revenuecat_get_store()` then answers `RevenueCatStore.TestStore`. RevenueCat shows its own dialog with *Test valid
purchase*, *Test failed purchase* and *Cancel*. **Debug builds only:** in a release build RevenueCat's SDK refuses a
`test_...` key and closes the game, so never ship one.

## 2. Google Play

1. Play Console: create the app with the same package name and upload a first build (the demo APK or your game) to the
   **internal testing** track. Products can't be created until a build with the BILLING permission is uploaded (the
   extension adds it).
2. Monetize > Products: create in-app products and/or subscriptions (with a base plan, and offers if you want trials).
3. Setup > **License testing**: add the Google accounts of the testers. Their purchases are test purchases (renewals
   every few minutes).
4. Internal testing: add the same accounts as testers and open the opt-in link on the phone.
5. Install a build **signed with the same key** as the uploaded one (or installed from Play), signed in with a tester
   account.

## 3. App Store

1. App Store Connect: create the app with the bundle id, create the in-app purchases / subscriptions (subscriptions
   need a subscription group), fill in their metadata (status "Ready to Submit" is enough for sandbox).
2. Users and Access > **Sandbox testers**: create a tester (an email that is not an Apple ID yet).
3. On the iPhone: Settings > App Store > **Sandbox Account**: sign in with the tester. Development and TestFlight
   builds then use the sandbox (renewals every few minutes).
4. Build with GameMaker on a Mac **with CocoaPods** (`sudo gem install cocoapods` or Homebrew). GameMaker runs
   `pod install` for the extension's `pod 'RevenueCat', '5.107.0'`.
5. Optional: StoreKit testing in Xcode with a `.storekit` file (no App Store Connect needed) works too.

## 4. The demo

1. Open `source/RevenueCat_gml/RevenueCat.yyp`, double-click the **GMRevenueCat** extension, and put the keys in
   **AndroidApiKey** / **iOSApiKey**. Don't commit them.
2. Run on the phone. Menu > **Setup** > *Configure from options* (or *Run all*): mode becomes `live`.
3. **Offerings & purchase**: *Get offerings* lists the current offering's packages with prices; tap one to buy.
4. **Customer info**: *Set listener*, then buy: the listener and `revenuecat_has_entitlement` show `premium` active.
5. **Identity**: log in as `gmrc_demo_user` on two devices: purchases follow the user. Log out: a new anonymous id.
6. Restore on a second device (or after reinstalling): *Restore purchases*.
7. Run each page's **Run all**: in `live` mode the checks accept store failures (no products, no network) but still
   require one callback per call and complete result structs. Live mode never buys, logs in or opens store screens
   by itself: those are buttons only.

## 5. Checklist

| Check | iOS | Android |
|---|---|---|
| configure from options → `Ok`, mode `live` | ☐ | ☐ |
| offerings show the dashboard's packages and local prices | ☐ | ☐ |
| buy a subscription → `success`, entitlement active, listener fires | ☐ | ☐ |
| cancel the store sheet → `user_cancelled: true`, `error_code: PurchaseCancelled` | ☐ | ☐ |
| buy a consumable twice | ☐ | ☐ |
| buy while a purchase runs → `Busy` | ☐ | ☐ |
| restore on another device / after reinstall | ☐ | ☐ |
| log in / log out move purchases with the user | ☐ | ☐ |
| airplane mode: calls fail with `Network` / `OfflineConnection`, callback still once | ☐ | ☐ |
| subscription renews (sandbox: minutes) → listener fires | ☐ | ☐ |
| Android: upgrade with `old_product_id` + `replacement_mode` | — | ☐ |
| Android: buy a subscription option (offer with a free trial) | — | ☐ |
| iOS: trial eligibility, refund request sheet, offer code sheet | ☐ | — |
| attributes appear on the customer page in the dashboard | ☐ | ☐ |

## 6. Building

- Android: `powershell -ExecutionPolicy Bypass -File tools\android\build_android.ps1` makes a release APK signed with
  the debug key, from a copy of the project. For Play testing, sign with your upload key instead.
- iOS: build from the GameMaker IDE on the Mac (Xcode + CocoaPods + your team id in the iOS options).
- Desktop autotest: `tools/windows/rc_task.ps1` (Windows PC), `tools/mac/rc_test_mac.sh` (Mac).

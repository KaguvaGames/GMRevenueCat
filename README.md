# GMRevenueCat: RevenueCat in-app purchases and subscriptions for GameMaker

A GameMaker extension for [RevenueCat](https://www.revenuecat.com): in-app purchases, subscriptions and entitlements
on the App Store and Google Play. It calls RevenueCat's own native SDKs:

- **iOS**: purchases-ios **5.107.0** (from CocoaPods, added to the Xcode project by the extension)
- **Android**: purchases-android **11.7.0** (from Maven, added to Gradle by the extension; Google Play Billing 9)

What it covers:

- **Setup**: `revenuecat_configure` (or `revenuecat_configure_from_options`, which reads the keys from the extension
  options), log level, StoreKit version, "purchases completed by my app", entitlement verification, locale.
- **Identity**: anonymous ids, `revenuecat_log_in` / `revenuecat_log_out`, the store this build sells through.
- **Customer info and entitlements**: `revenuecat_get_customer_info` with every cache policy, a **listener** for
  changes (renewals, purchases on another device), restore and sync, `revenuecat_has_entitlement`.
- **Offerings and products**: offerings with their packages and prices, offerings by placement, products by id,
  Google Play subscription options and pricing phases.
- **Purchases**: buy a package, a product or (Google Play) a subscription option; upgrades and downgrades with a
  replacement mode; personalized prices; quantity (iOS).
- **Subscriber attributes**: custom attributes and every reserved one (email, display name, push token, ids for
  Adjust, AppsFlyer, Firebase, Mixpanel, OneSignal, ...).
- **Store features**: can make payments, trial / intro offer eligibility, virtual currencies, storefront country,
  manage subscriptions, store messages, refund requests and offer codes (iOS).
- **Errors**: every call returns a `RevenueCatStatus` at once; every async call calls its callback **exactly once**,
  also when it fails, with RevenueCat's error code (`RevenueCatErrorCode`, the same numbers on both stores).

Events reach GML only through callbacks (extgen), called on the game's thread on a later frame. There is nothing to
poll.

## When to use it

**A good choice for:**

- Subscriptions and purchases on both the App Store and Google Play, with one set of functions and no server of your own.
- Asking one simple question, such as "does this player have premium?", also after a purchase on another device.

**Better with something else:**

- A few simple purchases: YoYo's own extensions for Google's and Apple's stores work without a third company in between.
- Computer and web games: there is no store there, so every purchase call fails or does nothing.
- A release with no time for store tests: purchases ran with RevenueCat's test store, not yet with Google Play or the App Store.

## Platforms

| Platform | Binary | Status (2026-12-09) |
|---|---|---|
| iOS 15+ (device arm64, simulator arm64/x86_64) | `iOSSourceFromMac/GMRevenueCat.zip` (xcframework) | **Builds cleanly** (Xcode 27.2) against RevenueCat 5.107.0's headers. The game gets RevenueCat from CocoaPods. **Not run** on a device or simulator yet (the build Mac has no CocoaPods) |
| Android (API 23+) | Kotlin in `AndroidSource/Java` | **Builds**: the demo APK compiles with RevenueCat 11.7.0 (Igor + Gradle, AGP 8.8, target SDK 36; BILLING permission merged). Passes 224 of 224 checks on the Android 15 emulator with RevenueCat's test store. **Not run** on a real phone yet |
| Windows x64 | `GMRevenueCat.dll` | Stub (RevenueCat has no desktop SDK). **Autotested: 242/242 checks pass** |
| macOS (arm64 + x86_64) | `libGMRevenueCat.dylib` | Stub. **Autotested: 242/242 checks pass** |
| Linux x64 | `libGMRevenueCat.so` | Stub, not built yet (needs a Linux machine: `cmake --preset linux-clang-x64-release`) |
| HTML5 | — | Not supported yet: extgen has no HTML5 target. RevenueCat's Web Billing (purchases-js) could be added later as a JS extension file. Every call returns `undefined` |

On the desktop stubs every function answers `RevenueCatStatus.NotSupported` and still calls its callback once, so a
game runs the same code everywhere and simply sees "no store here".

## Quick start

1. In the RevenueCat dashboard, create a project with an App Store app and/or a Google Play app, entitlements
   (e.g. `premium`), products and an offering. Copy each app's **public SDK key** (`appl_...`, `goog_...`).
2. Import the extension (`extensions/GMRevenueCat`, `extensions/ExtensionCore`, and the scripts `GMRevenueCat_API`,
   `RevenueCat_Tools`, `ExtensionCore_api`, `ExtensionCore_exports`).
3. Put the keys in the extension options (**AndroidApiKey**, **iOSApiKey**).
4. In your first room:

```gml
// Once, at start: RevenueCat keeps customer info up to date from here on
var _s = revenuecat_configure_from_options();          // or revenuecat_configure(new RevenueCatConfiguration()...)
if (_s != RevenueCatStatus.Ok) show_debug_message("RevenueCat: " + revenuecat_get_last_error());

// Every change of what the player owns (also the first one, as soon as it is known)
revenuecat_set_customer_info_listener(function(_info)
{
    global.premium = revenuecat_has_entitlement(_info, "premium");
});
```

5. Show what to sell and buy it:

```gml
revenuecat_get_offerings(function(_r)
{
    if (!_r.success || !is_struct(_r.offerings.current)) exit;
    global.offering = _r.offerings.current;           // packages[i].product.price_string, .title, ...
});

// later, on a button:
var _pkg = global.offering.packages[0];
revenuecat_purchase_package(global.offering.identifier, _pkg.identifier, undefined, function(_r)
{
    if (_r.success) global.premium = revenuecat_has_entitlement(_r.customer_info, "premium");
    else if (_r.user_cancelled) { /* the player closed the store sheet */ }
    else show_debug_message("purchase failed: " + revenuecat_error_name(_r.error_code) + " " + _r.error_message);
});
```

6. Give players a **Restore purchases** button (`revenuecat_restore_purchases`): the App Store requires one.

The full list of functions and of every struct is in [docs/FUNCTIONS.md](docs/FUNCTIONS.md). How to test real
purchases (sandbox accounts, license testers, keys) is in [TESTING.md](TESTING.md).

## Results

Every function returns a `RevenueCatStatus` at once (`Ok` = started / done). Every async function then calls its
callback once with one struct:

| Field | Meaning |
|---|---|
| `success` | `true` when it worked |
| `status` | `RevenueCatStatus`: `Ok`, or why it failed (`NotConfigured`, `InvalidArgument`, `SdkError`, ...) |
| `error_code` | `RevenueCatErrorCode` when RevenueCat failed (`PurchaseCancelled`, `Network`, `ProductAlreadyPurchased`, ...), else `None` (-1) |
| `error_message`, `underlying_message` | What went wrong, in words (store / network details in `underlying_message`) |
| per-function fields | e.g. `customer_info`, `offerings`, `products`, `transaction`, `user_cancelled`. They are **always present**, set to `undefined` / empty when the call failed |

`revenuecat_get_last_error()` returns the text of the latest failure.

## What is verified

| What | How | Result |
|---|---|---|
| Windows DLL | VS 2022 build, then the demo's autotest with Igor + runtime 2024.14.4.268 on a Windows PC | 242/242 pass |
| macOS dylib (universal) | CMake build, then the autotest in the YoYo Runner | 242/242 pass |
| iOS xcframework | `ios-xcframework-release` preset (device + simulator) against RevenueCat.xcframework 5.107.0, strict warnings | Builds with no warnings; RevenueCat's binary exports every class the extension calls (`RCPurchases`, `RCConfigurationBuilder`, `RCPurchaseParamsBuilder`) |
| Android Kotlin | Igor `Android Package` + Gradle `assembleRelease` with RevenueCat 11.7.0 (`tools/android/build_android.ps1`) | Compiles; 19.9 MB release APK with `com.android.vending.BILLING`. D8 prints harmless "newer Kotlin metadata" warnings (Kotlin 2.2 with AGP 8.8) |
| Real servers, Android (2026-12-13) | Android 15 emulator with RevenueCat's Test Store (fake products, a `test_...` key): offerings, buying a subscription, a consumable twice, cancelled and failed purchases, `Busy`, entitlements, listener, attributes, restore, sync, log out and in again | 224/224 pass; the customer, its attribute and the sandbox purchases show in RevenueCat's dashboard |
| Google Play and App Store purchases | Needs the stores' products and tester accounts | **Not verified yet**: see [TESTING.md](TESTING.md) |

The autotest (`GMREVENUECAT_AUTOTEST=1`) plays every demo page and checks, for each function: the sync status for
the mode (desktop stub / phone without key / configured), that the callback runs exactly once, that the result has
every field, and the argument checks (empty ids, out-of-range enums, reserved `$` keys).

## Repository layout

```
source/RevenueCat_gml/                    demo project (open RevenueCat.yyp)
  extensions/GMRevenueCat/                the extension: GMRevenueCat.yy, binaries, AndroidSource, iOSSourceFromMac
    source/spec.gmidl                     the API (extgen input)
    source/src/ios/GMRevenueCat_ios.mm    iOS implementation (Objective-C++ over RevenueCat's Objective-C API)
    source/src/native/                    desktop stubs
    source/src/common/                    result helpers shared by iOS and desktop
    source/code_gen/, CMakeLists.txt, CMakePresets.json, cmake/   generated by extgen: don't edit
  extensions/GMRevenueCat/AndroidSource/Java/GMRevenueCatKotlin.kt   Android implementation (Kotlin)
  scripts/GMRevenueCat_API                generated GML wrappers (don't edit)
  scripts/RevenueCat_Tools                GML helpers (configure from options, entitlements, names)
  scripts/ExtensionCore_api, extensions/ExtensionCore   extgen's runtime (needed by every extgen extension)
  objects/obj_rc_demo_*, rooms/rm_rc_*    the demo: one page per feature, plus the autotest
docs/FUNCTIONS.md                         function and struct reference
TESTING.md                                testing real purchases
tools/mac/fetch_revenuecat_ios.sh         gets RevenueCat.xcframework (headers for the iOS build)
tools/mac/rc_test_mac.sh                  Mac build + autotest
tools/windows/                            Windows build + autotest scripts
tools/android/build_android.ps1           demo APK (from a copy of the project)
```

## Building the extension

The glue code is generated by [extgen](https://github.com/YoYoGames) from `source/spec.gmidl` (`extgen --config
config.json`). Only `spec.gmidl`, `src/`, the Kotlin file and the `.yy` options are hand-written.

- **Windows**: `cmake --preset win-x64-release` then `cmake --build --preset win-x64-release` (VS 2022).
- **macOS**: `cmake --preset macos-release` then `cmake --build --preset macos-release`.
- **iOS**: `bash tools/mac/fetch_revenuecat_ios.sh` (once), then `cmake --preset ios-xcframework-release` and
  `cmake --build --preset ios-xcframework-release --target package_ios_xcframework`. The output zip goes to
  `iOSSourceFromMac/`. Keep the fetched version and the CocoaPods version in the `.yy` (`pod 'RevenueCat', '5.107.0'`)
  the same.
- **Android**: nothing to prebuild; GameMaker compiles the Kotlin file. The extension adds the Kotlin Gradle plugin
  2.2.21, Java 17 and `com.revenuecat.purchases:purchases:11.7.0`.

## Platform notes

- **iOS** needs CocoaPods on the Mac that builds the game (GameMaker runs `pod install`). Minimum iOS 15.
- **iOS** offers `revenuecat_begin_refund_request`, `revenuecat_present_code_redemption_sheet`, trial eligibility and
  `quantity`. On Android these answer `NotSupported` (eligibility answers `Unknown`: read `product.intro_price`).
- **Android** offers subscription options (base plans and offers), `revenuecat_purchase_subscription_option`,
  replacement modes for upgrades and personalized prices. iOS answers `NotSupported` for subscription options.
- **Android** product ids of subscriptions are `productId:basePlanId`.
- Dates are numbers in **milliseconds** since 1970 (fields ending in `_ms`), `undefined` when there is none.
- RevenueCat can't be "un-configured": `revenuecat_shutdown` (called by GameMaker at exit) only drops the listener.

## Support

GMRevenueCat is free, also in games that you sell (see the licence). If it helps your game, you can support Kaguva Games
on Ko-fi: https://ko-fi.com/kaguva. Tips pay for new extensions and test devices. They are never required.

## Licenses

GMRevenueCat: free to use, also in games you sell. Your game's credits must say "Uses GMRevenueCat by Kaguva Games". See [LICENSE](LICENSE).
RevenueCat's SDKs (purchases-ios, purchases-android) are
MIT-licensed by RevenueCat, Inc. and are downloaded by CocoaPods / Gradle when the game is built; they are not
bundled here. RevenueCat is a trademark of RevenueCat, Inc.; this extension is not made by or affiliated with
RevenueCat.

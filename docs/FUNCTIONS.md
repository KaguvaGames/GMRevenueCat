# GMRevenueCat function reference

Every function returns a `RevenueCatStatus` at once unless another type is given. Every function with a `callback`
calls it **exactly once**, on a later frame, with a **result struct**:

```gml
{
    success: true / false,
    status: RevenueCatStatus,                // Ok, or why it failed
    error_code: RevenueCatErrorCode,         // RevenueCat's error, or None (-1)
    error_message: "...",                    // "" on success
    underlying_message: "...",               // store / network detail, often ""
    // + the function's own fields below: always present, undefined / empty when the call failed
}
```

When the sync status is not `Ok`, the callback still runs once with that same status. When it is `Ok`, the callback
says how the work ended (`Ok`, or `SdkError` with an `error_code`).

Platform marks: **(iOS)** = App Store only, **(Android)** = Google Play only; elsewhere the call answers `NotSupported`.
On Windows, macOS and Linux every call answers `NotSupported` (RevenueCat has no desktop SDK).

## Contents

- [Setup](#setup) · [Identity](#identity) · [Customer info](#customer-info) · [Offerings and products](#offerings-and-products)
  · [Purchases](#purchases) · [Attributes](#attributes) · [Store features](#store-features) · [Helpers](#helpers-revenuecat_tools)
- [Structs](#structs) · [Enums](#enums)

## Setup

| Function | Returns | Notes |
|---|---|---|
| `revenuecat_is_supported()` | Bool | `true` on Android and iOS |
| `revenuecat_get_version()` | String | Extension and RevenueCat SDK versions |
| `revenuecat_get_last_error()` | String | Text of the latest failure ("" after a success) |
| `revenuecat_set_log_level(level)` | Status | `RevenueCatLogLevel`. Works before configure |
| `revenuecat_configure(configuration)` | Status | Once per run. `AlreadyConfigured` the second time. Android: `NoActivity` if called before the game has an activity |
| `revenuecat_is_configured()` | Bool | |
| `revenuecat_shutdown()` | — | Called by GameMaker at exit. Drops the listener; RevenueCat stays configured |

`RevenueCatConfiguration` (constructor; only `api_key` is required):

| Field | Type | Notes |
|---|---|---|
| `api_key` | String | The app's public SDK key (`appl_...` / `goog_...`) |
| `app_user_id` | String | Your user id; leave undefined for an anonymous RevenueCat id |
| `purchases_are_completed_by` | `RevenueCatPurchasesAreCompletedBy` | `MyApp` if your own code finishes transactions (iOS then needs a `store_kit_version`) |
| `store_kit_version` | `RevenueCatStoreKitVersion` | (iOS) `Default`, `StoreKit1`, `StoreKit2` |
| `entitlement_verification_mode` | `RevenueCatEntitlementVerificationMode` | `Informational` adds `verification` to entitlements |
| `show_in_app_messages_automatically` | Bool | Store messages (billing issues, price consent) shown by themselves (default true) |
| `diagnostics_enabled` | Bool | RevenueCat diagnostics |
| `pending_transactions_for_prepaid_plans` | Bool | (Android) |
| `preferred_ui_locale` | String | e.g. `"es-MX"` |

## Identity

| Function | Returns | Callback fields |
|---|---|---|
| `revenuecat_get_app_user_id()` | String | "" until configured |
| `revenuecat_is_anonymous()` | Bool | |
| `revenuecat_get_store()` | `RevenueCatStore` | `AppStore` / `PlayStore`, `UnknownStore` until configured |
| `revenuecat_log_in(app_user_id, callback)` | Status | `customer_info`, `created` (Bool: a new RevenueCat customer) |
| `revenuecat_log_out(callback)` | Status | `customer_info` (of the new anonymous user). Fails with `LogOutAnonymousUser` when already anonymous |

## Customer info

| Function | Returns | Callback fields |
|---|---|---|
| `revenuecat_get_customer_info(fetch_policy, callback)` | Status | `customer_info` |
| `revenuecat_invalidate_customer_info_cache()` | Status | |
| `revenuecat_set_customer_info_listener(callback)` | Status | Called with a **customer info struct** (not a result) on every change. Info that arrived before the listener was set is sent at once |
| `revenuecat_remove_customer_info_listener()` | Status | |
| `revenuecat_restore_purchases(callback)` | Status | `customer_info`. `Busy` while a restore runs. May show the App Store sign-in |
| `revenuecat_sync_purchases(callback)` | Status | `customer_info`. For apps that finish purchases themselves; no UI on Android |

`fetch_policy` is a `RevenueCatCacheFetchPolicy`: `CachedOrFetched` (usual), `FetchCurrent`,
`NotStaleCachedOrFetched`, `CacheOnly`.

## Offerings and products

| Function | Returns | Callback fields |
|---|---|---|
| `revenuecat_get_offerings(callback)` | Status | `offerings` |
| `revenuecat_get_current_offering_for_placement(placement_id, callback)` | Status | `offering` (undefined when no offering is set for the placement) |
| `revenuecat_sync_attributes_and_offerings_if_needed(callback)` | Status | `offerings` (after sending attributes, for targeting) |
| `revenuecat_get_products(product_ids, callback)` | Status | `products` (array; ids the store doesn't know are left out) |

The extension remembers the latest offerings and every product it has seen: purchases name them by id.

## Purchases

| Function | Returns | Callback fields |
|---|---|---|
| `revenuecat_purchase_package(offering_id, package_id, options, callback)` | Status | `customer_info`, `transaction`, `user_cancelled` |
| `revenuecat_purchase_product(product_id, options, callback)` | Status | same |
| `revenuecat_purchase_subscription_option(product_id, option_id, options, callback)` | Status | same. **(Android)** |

- The package or product must come from an earlier `revenuecat_get_offerings` / `revenuecat_get_products`, else the
  call answers `UnknownPackage` / `UnknownProduct`.
- One purchase at a time: a second one answers `Busy`.
- A player closing the store sheet gives `success: false`, `user_cancelled: true`, `error_code: PurchaseCancelled`.
- `options`: `undefined` or a `RevenueCatPurchaseOptions`:

| Field | Type | Notes |
|---|---|---|
| `old_product_id` | String | **(Android)** the subscription being replaced (upgrade / downgrade) |
| `replacement_mode` | `RevenueCatReplacementMode` | **(Android)** how the change is charged |
| `is_personalized_price` | Bool | **(Android)** EU personalized price disclosure |
| `quantity` | Real | **(iOS)** consumables, 1-10 |

## Attributes

| Function | Returns | Notes |
|---|---|---|
| `revenuecat_set_attribute(key, value)` | Status | Custom attribute. `value` undefined or "" deletes it. Keys starting with `$` are refused |
| `revenuecat_set_reserved_attribute(attribute, value)` | Status | `RevenueCatAttribute` (Email, DisplayName, PhoneNumber, PushToken, AdjustId, AppsflyerId, ...). undefined clears it |
| `revenuecat_collect_device_identifiers()` | Status | IDFV / IP / Android ids, for attribution integrations |

Attributes are sent with the next request (or `revenuecat_sync_attributes_and_offerings_if_needed`).

## Store features

| Function | Returns | Callback fields |
|---|---|---|
| `revenuecat_can_make_payments(callback)` | Status | `can_make_payments` (Bool). Works before configure |
| `revenuecat_check_trial_or_intro_discount_eligibility(product_ids, callback)` | Status | `eligibility`: struct of id → `RevenueCatIntroEligibility`. Android answers `Unknown` for every id |
| `revenuecat_get_virtual_currencies(callback)` | Status | `virtual_currencies`: struct of code → [virtual currency](#virtual-currency) |
| `revenuecat_invalidate_virtual_currencies_cache()` | Status | |
| `revenuecat_get_storefront_country_code(callback)` | Status | `country_code` in the store's own format (the App Store gives 3 letters, e.g. `"USA"`) |
| `revenuecat_show_manage_subscriptions(callback)` | Status | — (the store's subscription page) |
| `revenuecat_show_in_app_messages()` | Status | Store messages now (iOS 16+) |
| `revenuecat_begin_refund_request(product_id, callback)` | Status | `refund_status` (`RevenueCatRefundRequestStatus`). **(iOS)** |
| `revenuecat_present_code_redemption_sheet()` | Status | Offer code sheet. **(iOS)** |

## Helpers (RevenueCat_Tools)

| Function | Returns | Notes |
|---|---|---|
| `revenuecat_configure_from_options([app_user_id], [extra])` | Status | Configures with the extension option `AndroidApiKey` / `iOSApiKey`. `extra`: more configuration fields |
| `revenuecat_has_entitlement(customer_info, entitlement_id)` | Bool | Active entitlement check |
| `revenuecat_set_attributes(struct)` | Status | Several custom attributes at once |
| `revenuecat_find_package(offering, package_id)` | Struct / undefined | |
| `revenuecat_status_name(status)` | String | `"NotConfigured"` |
| `revenuecat_error_name(error_code)` | String | `"PurchaseCancelled"` |

## Structs

Dates are numbers in milliseconds since 1970 (`_ms`), `undefined` when there is none. Struct keys that are store ids
(entitlements, products, offerings, currencies) are read with `struct[$ id]`.

### Customer info

| Field | Type |
|---|---|
| `original_app_user_id` | String |
| `first_seen_ms`, `request_date_ms`, `original_purchase_date_ms`, `latest_expiration_date_ms` | Real / undefined |
| `management_url` | String / undefined (where the player manages subscriptions) |
| `active_subscriptions`, `all_purchased_product_ids` | Array of String |
| `entitlements` | `{ all: {id: entitlement}, active: {id: entitlement}, verification: RevenueCatVerificationResult }` |
| `all_expiration_dates_ms`, `all_purchase_dates_ms` | Struct: product id → Real / undefined |
| `non_subscription_transactions` | Array of `{ transaction_identifier, store_transaction_identifier, product_identifier, purchase_date_ms, store, is_sandbox }` |
| `subscriptions` | Struct: product id → [subscription](#subscription) |

### Entitlement

`identifier`, `is_active`, `will_renew`, `period_type` (`RevenueCatPeriodType`), `latest_purchase_date_ms`,
`original_purchase_date_ms`, `expiration_date_ms` (undefined = lifetime), `store` (`RevenueCatStore`),
`product_identifier`, `product_plan_identifier` (Android base plan), `is_sandbox`, `unsubscribe_detected_at_ms`,
`billing_issue_detected_at_ms`, `ownership_type` (`RevenueCatOwnershipType`), `verification`.

### Subscription

`product_identifier`, `product_plan_identifier`, `purchase_date_ms`, `original_purchase_date_ms`, `expires_date_ms`,
`store`, `is_active`, `will_renew`, `is_sandbox`, `period_type`, `ownership_type`, `unsubscribe_detected_at_ms`,
`billing_issues_detected_at_ms`, `grace_period_expires_date_ms`, `refunded_at_ms`, `store_transaction_id`.

### Offerings, offering, package

- **offerings**: `{ current: offering / undefined, all: {id: offering} }`
- **offering**: `identifier`, `server_description`, `metadata` (the dashboard's JSON metadata as a struct),
  `packages` (array), `web_checkout_url`
- **package**: `identifier` (`$rc_monthly`, `$rc_annual`, ... or custom), `package_type` (`RevenueCatPackageType`),
  `offering_identifier`, `product`, `web_checkout_url`

### Product

| Field | Notes |
|---|---|
| `identifier` | Store product id (Android subscriptions: `productId:basePlanId`) |
| `title`, `description` | Localized by the store |
| `price` | Real, in `currency_code` |
| `price_string` | Formatted for the player ("$4.99") |
| `currency_code` | ISO 4217 |
| `price_amount_micros` | `price` × 1,000,000 |
| `category` | `RevenueCatProductCategory`: Subscription / NonSubscription |
| `product_type` | `RevenueCatProductType` (iOS: consumable, non-consumable, ...; Android: AutoRenewableSubscription or Unknown) |
| `subscription_period` | ISO 8601 (`"P1M"`, `"P1Y"`), "" for one-time products |
| `subscription_group_identifier` | (iOS) |
| `is_family_shareable` | (iOS) |
| `intro_price` | undefined or `{ identifier, price, price_string, payment_mode (RevenueCatPaymentMode), period, cycles }` (Android: the default option's free or intro phase) |
| `discounts` | (iOS) promotional offers, same shape as `intro_price` |
| `subscription_options` | (Android) array of [subscription options](#subscription-option); `[]` on iOS |
| `default_option_id` | (Android) the option RevenueCat buys by default |

### Subscription option

(Android) `id` (`basePlanId` or `basePlanId:offerId`), `tags`, `is_base_plan`, `is_prepaid`, `billing_period`,
`pricing_phases`: array of `{ price, price_string, price_amount_micros, currency_code, billing_period,
billing_cycle_count, recurrence_mode (RevenueCatRecurrenceMode), payment_mode }`.

### Transaction

`transaction_identifier` (Android: the order id, else the purchase token), `product_identifier`, `purchase_date_ms`,
`quantity`; Android adds `purchase_token`.

### Virtual currency

`code`, `name`, `balance`, `server_description`.

## Enums

| Enum | Members |
|---|---|
| `RevenueCatStatus` | Ok 0, NotConfigured -1, NotSupported -2, InvalidArgument -3, Busy -4, NoActivity -5, AlreadyConfigured -6, UnknownPackage -7, UnknownProduct -8, SdkError -100 |
| `RevenueCatErrorCode` | None -1, then RevenueCat's codes 0-42: Unknown, PurchaseCancelled, StoreProblem, PurchaseNotAllowed, PurchaseInvalid, ProductNotAvailableForPurchase, ProductAlreadyPurchased, ReceiptAlreadyInUse, InvalidReceipt, MissingReceiptFile, Network (10), InvalidCredentials, UnexpectedBackendResponse, ReceiptInUseByOtherSubscriber, InvalidAppUserId, OperationAlreadyInProgress, UnknownBackend, InvalidAppleSubscriptionKey, Ineligible, InsufficientPermissions, PaymentPending (20), InvalidSubscriberAttributes, LogOutAnonymousUser, Configuration, Unsupported, EmptySubscriberAttributes, ProductDiscountMissingIdentifier, ProductDiscountMissingSubscriptionGroupIdentifier (28), CustomerInfo, SystemInfo (30), BeginRefundRequest, ProductRequestTimedOut, ApiEndpointBlocked, InvalidPromotionalOffer, OfflineConnection, FeatureNotAvailableInCustomEntitlementsComputationMode, SignatureVerificationFailed, FeatureNotSupportedWithStoreKit1, InvalidWebPurchaseToken, PurchaseBelongsToOtherUser (40), ExpiredWebPurchaseToken, TestStoreSimulatedPurchase. Android's codes are mapped to these same numbers |
| `RevenueCatLogLevel` | Verbose, Debug, Info, Warn, Error |
| `RevenueCatCacheFetchPolicy` | CachedOrFetched, FetchCurrent, NotStaleCachedOrFetched, CacheOnly |
| `RevenueCatPurchasesAreCompletedBy` | RevenueCat, MyApp |
| `RevenueCatStoreKitVersion` | Default, StoreKit1, StoreKit2 |
| `RevenueCatEntitlementVerificationMode` | Disabled, Informational |
| `RevenueCatVerificationResult` | NotRequested, Verified, Failed, VerifiedOnDevice |
| `RevenueCatStore` | AppStore, MacAppStore, PlayStore, Stripe, Promotional, UnknownStore, Amazon, RcBilling, External, Paddle, TestStore, Galaxy, Roku, PayPal |
| `RevenueCatPeriodType` | Normal, Intro, Trial, Prepaid |
| `RevenueCatOwnershipType` | Purchased, FamilyShared, Unknown, Assigned |
| `RevenueCatPackageType` | Unknown -2, Custom -1, Lifetime, Annual, SixMonth, ThreeMonth, TwoMonth, Monthly, Weekly |
| `RevenueCatProductCategory` | Subscription, NonSubscription, Unknown |
| `RevenueCatProductType` | Unknown -1, Consumable, NonConsumable, NonRenewableSubscription, AutoRenewableSubscription |
| `RevenueCatPaymentMode` | None -1, PayAsYouGo, PayUpFront, FreeTrial |
| `RevenueCatRecurrenceMode` | Unknown, InfiniteRecurring, FiniteRecurring, NonRecurring |
| `RevenueCatIntroEligibility` | Unknown, Ineligible, Eligible, NoIntroOfferExists |
| `RevenueCatRefundRequestStatus` | UserCancelled, Success, Error |
| `RevenueCatReplacementMode` | Default, WithoutProration, WithTimeProration, ChargeFullPrice, ChargeProratedPrice, Deferred |
| `RevenueCatAttribute` | Email, DisplayName, PhoneNumber, PushToken, AdjustId, AppsflyerId, FbAnonymousId, MparticleId, OnesignalId, OnesignalUserId, AirshipChannelId, CleverTapId, MixpanelDistinctId, FirebaseAppInstanceId, KochavaDeviceId, TenjinAnalyticsInstallationId, PostHogUserId, AirbridgeDeviceId, SingularDeviceId, MediaSource, Campaign, AdGroup, Ad, Keyword, Creative |

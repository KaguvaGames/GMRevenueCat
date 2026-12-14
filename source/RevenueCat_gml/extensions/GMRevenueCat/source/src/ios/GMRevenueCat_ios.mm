// GMRevenueCat on iOS: the generated GMRevenueCatInterface implemented over RevenueCat's Objective-C API.
//
// Why Objective-C and not Swift: the game links RevenueCat from CocoaPods (built from source), while this static
// library is compiled against the release xcframework. Objective-C messages bind at run time by selector, so the two
// builds of the same version always match; a Swift caller would need the exact same Swift ABI build.
//
// Threads: GameMaker calls these methods on the main thread, and RevenueCat calls its completion blocks on the main
// thread. Shared state is still guarded by a lock. Callbacks (gm::wire::GMFunction) are queued by ExtensionCore and run
// on the game's thread on a later frame.

#import "GMRevenueCat_ios.h"

#import <UIKit/UIKit.h>
#import <StoreKit/StoreKit.h>
#import <RevenueCat/RevenueCat-Swift.h>

#include "common/GMRevenueCat_common.h"

#include <cmath>
#include <functional>
#include <mutex>
#include <optional>
#include <string>

using gm::wire::ArrayStream;
using gm::wire::GMFunction;
using gm::wire::StructStream;
using namespace gm_enums;
using namespace gm_structs;

// =====================================================================================================================
// Conversions: RevenueCat objects -> GML structs (gm::wire::StructStream)
// =====================================================================================================================

namespace
{
    std::string str(NSString* s) { return s ? std::string(s.UTF8String ? s.UTF8String : "") : std::string(); }

    NSString* ns(std::string_view s)
    {
        NSString* r = [[NSString alloc] initWithBytes:s.data() length:s.size() encoding:NSUTF8StringEncoding];
        return r ? r : @"";
    }

    std::optional<double> ms(NSDate* d)
    {
        if (!d) return std::nullopt;
        return std::floor(d.timeIntervalSince1970 * 1000.0);
    }

    void add_opt_str(StructStream& s, const char* key, NSString* v)
    {
        if (v) s.add(key, str(v));
        else s.addKeyValue(key, std::optional<double>());
    }

    void add_ms(StructStream& s, const char* key, NSDate* d) { s.addKeyValue(key, ms(d)); }

    void add_undefined(StructStream& s, const char* key) { s.addKeyValue(key, std::optional<double>()); }

    // JSON-like values (offering metadata): NSDictionary / NSArray / NSString / NSNumber / NSNull
    void put_json(ArrayStream& a, id v);

    void put_json_kv(StructStream& s, std::string_view key, id v)
    {
        if (!v || v == [NSNull null]) { s.addKeyValue(key, std::optional<double>()); return; }
        if ([v isKindOfClass:[NSString class]]) { s.addKeyValue(key, str(v)); return; }
        if ([v isKindOfClass:[NSNumber class]])
        {
            if (CFGetTypeID((__bridge CFTypeRef)v) == CFBooleanGetTypeID()) s.addKeyValue(key, (bool)[v boolValue]);
            else s.addKeyValue(key, [v doubleValue]);
            return;
        }
        if ([v isKindOfClass:[NSDictionary class]])
        {
            StructStream child;
            for (id k in (NSDictionary*)v)
                if ([k isKindOfClass:[NSString class]]) put_json_kv(child, str(k), ((NSDictionary*)v)[k]);
            s.addKeyValue(key, child);
            return;
        }
        if ([v isKindOfClass:[NSArray class]])
        {
            ArrayStream child;
            for (id e in (NSArray*)v) put_json(child, e);
            s.addKeyValue(key, child);
            return;
        }
        s.addKeyValue(key, str([v description]));
    }

    void put_json(ArrayStream& a, id v)
    {
        if (!v || v == [NSNull null]) { a << std::optional<double>(); return; }
        if ([v isKindOfClass:[NSString class]]) { a << str(v); return; }
        if ([v isKindOfClass:[NSNumber class]])
        {
            if (CFGetTypeID((__bridge CFTypeRef)v) == CFBooleanGetTypeID()) a << (bool)[v boolValue];
            else a << [v doubleValue];
            return;
        }
        if ([v isKindOfClass:[NSDictionary class]])
        {
            StructStream child;
            for (id k in (NSDictionary*)v)
                if ([k isKindOfClass:[NSString class]]) put_json_kv(child, str(k), ((NSDictionary*)v)[k]);
            a << child;
            return;
        }
        if ([v isKindOfClass:[NSArray class]])
        {
            ArrayStream child;
            for (id e in (NSArray*)v) put_json(child, e);
            a << child;
            return;
        }
        a << str([v description]);
    }

    ArrayStream string_array(id<NSFastEnumeration> items)
    {
        ArrayStream a;
        NSMutableArray<NSString*>* sorted = [NSMutableArray array];
        for (id s in items) if ([s isKindOfClass:[NSString class]]) [sorted addObject:s];
        [sorted sortUsingSelector:@selector(compare:)];
        for (NSString* s in sorted) a << str(s);
        return a;
    }

    std::int32_t store_value(RCStore s)
    {
        NSInteger v = (NSInteger)s;
        return (v >= 0 && v <= 13) ? (std::int32_t)v : (std::int32_t)RevenueCatStore::UnknownStore;
    }

    std::int32_t verification_value(RCVerificationResult v)
    {
        switch (v)
        {
            case RCVerificationResultVerified: return (std::int32_t)RevenueCatVerificationResult::Verified;
            case RCVerificationResultVerifiedOnDevice: return (std::int32_t)RevenueCatVerificationResult::VerifiedOnDevice;
            case RCVerificationResultNotRequested: return (std::int32_t)RevenueCatVerificationResult::NotRequested;
            default: return (std::int32_t)RevenueCatVerificationResult::Failed;
        }
    }

    std::string iso_period(RCSubscriptionPeriod* p)
    {
        if (!p) return std::string();
        const char* unit = "D";
        switch (p.unit)
        {
            case RCSubscriptionPeriodUnitDay: unit = "D"; break;
            case RCSubscriptionPeriodUnitWeek: unit = "W"; break;
            case RCSubscriptionPeriodUnitMonth: unit = "M"; break;
            case RCSubscriptionPeriodUnitYear: unit = "Y"; break;
        }
        return "P" + std::to_string((long)p.value) + unit;
    }

    StructStream entitlement_struct(RCEntitlementInfo* e)
    {
        StructStream s;
        s.add("identifier", str(e.identifier));
        s.add("is_active", (bool)e.isActive);
        s.add("will_renew", (bool)e.willRenew);
        s.add("period_type", (std::int32_t)e.periodType);
        add_ms(s, "latest_purchase_date_ms", e.latestPurchaseDate);
        add_ms(s, "original_purchase_date_ms", e.originalPurchaseDate);
        add_ms(s, "expiration_date_ms", e.expirationDate);
        s.add("store", store_value(e.store));
        s.add("product_identifier", str(e.productIdentifier));
        add_opt_str(s, "product_plan_identifier", e.productPlanIdentifier);
        s.add("is_sandbox", (bool)e.isSandbox);
        add_ms(s, "unsubscribe_detected_at_ms", e.unsubscribeDetectedAt);
        add_ms(s, "billing_issue_detected_at_ms", e.billingIssueDetectedAt);
        s.add("ownership_type", (std::int32_t)e.ownershipType);
        s.add("verification", verification_value(e.verification));
        return s;
    }

    StructStream entitlement_map(NSDictionary<NSString*, RCEntitlementInfo*>* d)
    {
        StructStream s;
        for (NSString* k in [d.allKeys sortedArrayUsingSelector:@selector(compare:)]) s.addKeyValue(str(k), entitlement_struct(d[k]));
        return s;
    }

    StructStream customer_info_struct(RCCustomerInfo* c)
    {
        StructStream s;
        s.add("original_app_user_id", str(c.originalAppUserId));
        add_ms(s, "first_seen_ms", c.firstSeen);
        add_ms(s, "request_date_ms", c.requestDate);
        add_ms(s, "original_purchase_date_ms", c.originalPurchaseDate);
        add_ms(s, "latest_expiration_date_ms", c.latestExpirationDate);
        add_opt_str(s, "management_url", c.managementURL.absoluteString);
        s.add("active_subscriptions", string_array(c.activeSubscriptions));
        s.add("all_purchased_product_ids", string_array(c.allPurchasedProductIdentifiers));

        StructStream ents;
        ents.add("all", entitlement_map(c.entitlements.all));
        ents.add("active", entitlement_map(c.entitlements.active));
        ents.add("verification", verification_value(c.entitlements.verification));
        s.add("entitlements", ents);

        StructStream exp, pur;
        NSArray<NSString*>* ids = [c.allPurchasedProductIdentifiers.allObjects sortedArrayUsingSelector:@selector(compare:)];
        for (NSString* pid in ids)
        {
            exp.addKeyValue(str(pid), ms([c expirationDateForProductIdentifier:pid]));
            pur.addKeyValue(str(pid), ms([c purchaseDateForProductIdentifier:pid]));
        }
        s.add("all_expiration_dates_ms", exp);
        s.add("all_purchase_dates_ms", pur);

        ArrayStream txs;
        for (RCNonSubscriptionTransaction* t in c.nonSubscriptions)
        {
            StructStream ts;
            ts.add("transaction_identifier", str(t.transactionIdentifier));
            ts.add("store_transaction_identifier", str(t.storeTransactionIdentifier));
            ts.add("product_identifier", str(t.productIdentifier));
            add_ms(ts, "purchase_date_ms", t.purchaseDate);
            ts.add("store", store_value(t.store));
            ts.add("is_sandbox", (bool)t.isSandbox);
            txs << ts;
        }
        s.add("non_subscription_transactions", txs);

        StructStream subs;
        for (NSString* pid in [c.subscriptionsByProductIdentifier.allKeys sortedArrayUsingSelector:@selector(compare:)])
        {
            RCSubscriptionInfo* i = c.subscriptionsByProductIdentifier[pid];
            StructStream ss;
            ss.add("product_identifier", str(i.productIdentifier));
            add_opt_str(ss, "product_plan_identifier", i.productPlanIdentifier);
            add_ms(ss, "purchase_date_ms", i.purchaseDate);
            add_ms(ss, "original_purchase_date_ms", i.originalPurchaseDate);
            add_ms(ss, "expires_date_ms", i.expiresDate);
            ss.add("store", store_value(i.store));
            ss.add("is_active", (bool)i.isActive);
            ss.add("will_renew", (bool)i.willRenew);
            ss.add("is_sandbox", (bool)i.isSandbox);
            ss.add("period_type", (std::int32_t)i.periodType);
            ss.add("ownership_type", (std::int32_t)i.ownershipType);
            add_ms(ss, "unsubscribe_detected_at_ms", i.unsubscribeDetectedAt);
            add_ms(ss, "billing_issues_detected_at_ms", i.billingIssuesDetectedAt);
            add_ms(ss, "grace_period_expires_date_ms", i.gracePeriodExpiresDate);
            add_ms(ss, "refunded_at_ms", i.refundedAt);
            add_opt_str(ss, "store_transaction_id", i.storeTransactionId);
            subs.addKeyValue(str(pid), ss);
        }
        s.add("subscriptions", subs);
        return s;
    }

    StructStream discount_struct(RCStoreProductDiscount* d)
    {
        StructStream s;
        add_opt_str(s, "identifier", d.offerIdentifier);
        s.add("price", d.price.doubleValue);
        s.add("price_string", str(d.localizedPriceString));
        s.add("payment_mode", (std::int32_t)d.paymentMode);
        s.add("period", iso_period(d.subscriptionPeriod));
        s.add("cycles", (std::int32_t)d.numberOfPeriods);
        return s;
    }

    std::int32_t product_type_value(RCStoreProduct* p)
    {
        NSInteger v = (NSInteger)p.productType;
        return (v >= 0 && v <= 3) ? (std::int32_t)v : (std::int32_t)RevenueCatProductType::Unknown;
    }

    StructStream product_struct(RCStoreProduct* p)
    {
        StructStream s;
        s.add("identifier", str(p.productIdentifier));
        s.add("title", str(p.localizedTitle));
        s.add("description", str(p.localizedDescription));
        s.add("price", p.price.doubleValue);
        s.add("price_string", str(p.localizedPriceString));
        s.add("currency_code", str(p.currencyCode));
        s.add("price_amount_micros", std::round(p.price.doubleValue * 1000000.0));
        s.add("category", p.productCategory == RCStoreProductCategorySubscription ? (std::int32_t)RevenueCatProductCategory::Subscription
                                                                                  : (std::int32_t)RevenueCatProductCategory::NonSubscription);
        s.add("product_type", product_type_value(p));
        s.add("subscription_period", iso_period(p.subscriptionPeriod));
        add_opt_str(s, "subscription_group_identifier", p.subscriptionGroupIdentifier);
        s.add("is_family_shareable", (bool)p.isFamilyShareable);
        if (p.introductoryDiscount) s.add("intro_price", discount_struct(p.introductoryDiscount));
        else add_undefined(s, "intro_price");
        ArrayStream ds;
        for (RCStoreProductDiscount* d in p.discounts) ds << discount_struct(d);
        s.add("discounts", ds);
        // Android-only fields, present so game code reads the same struct on both stores
        s.add("subscription_options", ArrayStream());
        add_undefined(s, "default_option_id");
        return s;
    }

    StructStream package_struct(RCPackage* p)
    {
        StructStream s;
        s.add("identifier", str(p.identifier));
        s.add("package_type", (std::int32_t)p.packageType);
        s.add("offering_identifier", str(p.presentedOfferingContext.offeringIdentifier));
        s.add("product", product_struct(p.storeProduct));
        add_opt_str(s, "web_checkout_url", p.webCheckoutUrl.absoluteString);
        return s;
    }

    StructStream offering_struct(RCOffering* o)
    {
        StructStream s;
        s.add("identifier", str(o.identifier));
        s.add("server_description", str(o.serverDescription));
        put_json_kv(s, "metadata", o.metadata ? o.metadata : @{});
        ArrayStream pk;
        for (RCPackage* p in o.availablePackages) pk << package_struct(p);
        s.add("packages", pk);
        add_opt_str(s, "web_checkout_url", o.webCheckoutUrl.absoluteString);
        return s;
    }

    StructStream offerings_struct(RCOfferings* o)
    {
        StructStream s;
        if (o.current) s.add("current", offering_struct(o.current));
        else add_undefined(s, "current");
        StructStream all;
        for (NSString* k in [o.all.allKeys sortedArrayUsingSelector:@selector(compare:)]) all.addKeyValue(str(k), offering_struct(o.all[k]));
        s.add("all", all);
        return s;
    }

    // NSError from RevenueCat -> a failed result (status SdkError, error_code = RevenueCat's code)
    StructStream error_result(NSError* error, const char* fn)
    {
        NSInteger code = error.code;
        if (code < 0 || code > 42) code = 0;
        NSError* under = error.userInfo[NSUnderlyingErrorKey];
        std::string msg = str(error.localizedDescription);
        gmrc::set_last_error(std::string(fn) + ": " + msg);
        return gmrc::make_result(gmrc::kSdkError, (std::int32_t)code, msg, under ? str(under.localizedDescription) : std::string());
    }

    using Extra = std::function<void(StructStream&)>;

    // The per-function fields a failed callback still carries (so GML can read r.customer_info etc. on every path)
    const Extra X_CI = [](StructStream& r) { add_undefined(r, "customer_info"); };
    const Extra X_LOGIN = [](StructStream& r) { add_undefined(r, "customer_info"); r.add("created", false); };
    const Extra X_OFFERINGS = [](StructStream& r) { add_undefined(r, "offerings"); };
    const Extra X_OFFERING = [](StructStream& r) { add_undefined(r, "offering"); };
    const Extra X_PRODUCTS = [](StructStream& r) { r.add("products", ArrayStream()); };
    const Extra X_ELIG = [](StructStream& r) { r.add("eligibility", StructStream()); };
    const Extra X_VC = [](StructStream& r) { add_undefined(r, "virtual_currencies"); };
    const Extra X_COUNTRY = [](StructStream& r) { r.add("country_code", std::string()); };

    RevenueCatStatus fail_now(const char* fn, std::int32_t status, const std::string& what, const GMFunction* callback = nullptr,
                              const Extra& extra = {})
    {
        std::string text = std::string(fn) + ": " + what;
        StructStream r = gmrc::fail_result(status, text);
        if (extra) extra(r);
        if (callback) callback->call(r);
        return (RevenueCatStatus)status;
    }
}

// =====================================================================================================================
// State
// =====================================================================================================================

@interface GMRevenueCatDelegate : NSObject <RCPurchasesDelegate>
@end

static std::mutex g_lock;
static bool g_configured = false;
static bool g_purchase_busy = false;
static bool g_restore_busy = false;
static GMFunction g_listener = nullptr;
static std::optional<StructStream> g_pending_info;   // customer info that arrived while no listener was set
static RCOfferings* g_offerings = nil;               // the last revenuecat_get_offerings result (for purchase_package)
static NSMutableDictionary<NSString*, RCStoreProduct*>* g_products = nil;  // every product seen, by id
static GMRevenueCatDelegate* g_delegate = nil;

static void remember_products(NSArray<RCStoreProduct*>* products)
{
    std::lock_guard<std::mutex> lock(g_lock);
    if (!g_products) g_products = [NSMutableDictionary dictionary];
    for (RCStoreProduct* p in products) g_products[p.productIdentifier] = p;
}

static void remember_offerings(RCOfferings* offerings)
{
    if (!offerings) return;
    NSMutableArray<RCStoreProduct*>* products = [NSMutableArray array];
    for (RCOffering* o in offerings.all.allValues)
        for (RCPackage* p in o.availablePackages) [products addObject:p.storeProduct];
    remember_products(products);
    std::lock_guard<std::mutex> lock(g_lock);
    g_offerings = offerings;
}

static void deliver_customer_info(RCCustomerInfo* info)
{
    if (!info) return;
    StructStream s = customer_info_struct(info);
    GMFunction listener = nullptr;
    {
        std::lock_guard<std::mutex> lock(g_lock);
        if (g_listener) listener = g_listener;
        else g_pending_info = s;
    }
    if (listener) listener.call(s);
}

@implementation GMRevenueCatDelegate
- (void)purchases:(RCPurchases*)purchases receivedUpdatedCustomerInfo:(RCCustomerInfo*)customerInfo
{
    deliver_customer_info(customerInfo);
}
@end

// Result + customer_info for the many calls that answer (RCCustomerInfo?, NSError?)
static void (^customer_info_block(GMFunction callback, const char* fn, void (^after)(void)))(RCCustomerInfo*, NSError*)
{
    return ^(RCCustomerInfo* info, NSError* error) {
        if (after) after();
        if (error || !info)
        {
            StructStream r = error ? error_result(error, fn) : gmrc::fail_result(gmrc::kSdkError, std::string(fn) + ": no customer info");
            add_undefined(r, "customer_info");
            callback.call(r);
            return;
        }
        gmrc::set_last_error("");
        StructStream r = gmrc::ok_result();
        r.add("customer_info", customer_info_struct(info));
        callback.call(r);
    };
}

#define RC_REQUIRE_CONFIGURED(cbptr, extra)                                                                                  \
    if (!g_configured || !RCPurchases.isConfigured)                                                                    \
        return fail_now(__func__, gmrc::kNotConfigured, "call revenuecat_configure first", cbptr, extra);

// =====================================================================================================================
// GMRevenueCatInterface
// =====================================================================================================================

@implementation GMRevenueCat

// ---------------------------------------------------------------- setup

- (bool)revenuecat_is_supported { return true; }

- (std::string)revenuecat_get_version
{
    return "GMRevenueCat " GMREVENUECAT_VERSION " (RevenueCat SDK " + str(RCPurchases.frameworkVersion) + ", iOS)";
}

- (std::string)revenuecat_get_last_error { return gmrc::last_error(); }

- (RevenueCatStatus)revenuecat_set_log_level:(RevenueCatLogLevel)level
{
    RCLogLevel l;
    switch (level)
    {
        case RevenueCatLogLevel::Verbose: l = RCLogLevelVerbose; break;
        case RevenueCatLogLevel::Debug: l = RCLogLevelDebug; break;
        case RevenueCatLogLevel::Info: l = RCLogLevelInfo; break;
        case RevenueCatLogLevel::Warn: l = RCLogLevelWarn; break;
        case RevenueCatLogLevel::Error: l = RCLogLevelError; break;
        default: return fail_now(__func__, gmrc::kInvalidArgument, "level must be a RevenueCatLogLevel");
    }
    RCPurchases.logLevel = l;
    gmrc::set_last_error("");
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_configure:(const RevenueCatConfiguration&)c
{
    if (c.api_key.empty()) return fail_now(__func__, gmrc::kInvalidArgument, "api_key is empty");
    if (g_configured || RCPurchases.isConfigured) return fail_now(__func__, gmrc::kAlreadyConfigured, "RevenueCat is already configured");

    RCConfigurationBuilder* b = [[RCConfigurationBuilder alloc] initWithAPIKey:ns(c.api_key)];
    if (c.app_user_id && !c.app_user_id->empty()) b = [b withAppUserID:ns(*c.app_user_id)];

    int skv = c.store_kit_version.value_or(0);
    if (skv < 0 || skv > 2) return fail_now(__func__, gmrc::kInvalidArgument, "store_kit_version must be a RevenueCatStoreKitVersion");
    int by = c.purchases_are_completed_by.value_or(0);
    if (by < 0 || by > 1) return fail_now(__func__, gmrc::kInvalidArgument, "purchases_are_completed_by must be a RevenueCatPurchasesAreCompletedBy");
    if (by == 1)
    {
        // Completing purchases yourself needs an explicit StoreKit version
        b = [b withPurchasesAreCompletedBy:RCPurchasesAreCompletedByMyApp storeKitVersion:(skv == 1 ? RCStoreKitVersion1 : RCStoreKitVersion2)];
    }
    else if (skv != 0)
    {
        b = [b withStoreKitVersion:(skv == 1 ? RCStoreKitVersion1 : RCStoreKitVersion2)];
    }
    if (c.entitlement_verification_mode)
    {
        int m = *c.entitlement_verification_mode;
        if (m < 0 || m > 1) return fail_now(__func__, gmrc::kInvalidArgument, "entitlement_verification_mode must be a RevenueCatEntitlementVerificationMode");
        b = [b withEntitlementVerificationMode:(m == 1 ? RCEntitlementVerificationModeInformational : RCEntitlementVerificationModeDisabled)];
    }
    if (c.show_in_app_messages_automatically) b = [b withShowStoreMessagesAutomatically:*c.show_in_app_messages_automatically];
    if (c.diagnostics_enabled) b = [b withDiagnosticsEnabled:*c.diagnostics_enabled];
    if (c.preferred_ui_locale && !c.preferred_ui_locale->empty()) b = [b withPreferredUILocaleOverride:ns(*c.preferred_ui_locale)];

    RCPurchases* p = [RCPurchases configureWithConfiguration:[b build]];
    g_delegate = [GMRevenueCatDelegate new];
    p.delegate = g_delegate;
    g_configured = true;
    gmrc::set_last_error("");
    return RevenueCatStatus::Ok;
}

- (bool)revenuecat_is_configured { return g_configured && RCPurchases.isConfigured; }

- (void)revenuecat_shutdown
{
    // RevenueCat can't be un-configured on iOS: only drop what calls back into GML
    std::lock_guard<std::mutex> lock(g_lock);
    g_listener = nullptr;
    g_pending_info.reset();
}

// ---------------------------------------------------------------- identity

- (std::string)revenuecat_get_app_user_id
{
    if (!g_configured || !RCPurchases.isConfigured) return std::string();
    return str(RCPurchases.sharedPurchases.appUserID);
}

- (bool)revenuecat_is_anonymous
{
    if (!g_configured || !RCPurchases.isConfigured) return false;
    return RCPurchases.sharedPurchases.isAnonymous;
}

- (RevenueCatStore)revenuecat_get_store
{
    if (!g_configured || !RCPurchases.isConfigured) return RevenueCatStore::UnknownStore;
    return RevenueCatStore::AppStore;
}

- (RevenueCatStatus)revenuecat_log_in:(std::string_view)app_user_id callback:(GMFunction)callback
{
    if (app_user_id.empty()) return fail_now(__func__, gmrc::kInvalidArgument, "app_user_id is empty", &callback, X_LOGIN);
    RC_REQUIRE_CONFIGURED(&callback, X_LOGIN);
    const char* fn = __func__;
    [RCPurchases.sharedPurchases logIn:ns(app_user_id) completion:^(RCCustomerInfo* info, BOOL created, NSError* error) {
        if (error || !info)
        {
            StructStream r = error ? error_result(error, fn) : gmrc::fail_result(gmrc::kSdkError, std::string(fn) + ": no customer info");
            add_undefined(r, "customer_info");
            r.add("created", false);
            callback.call(r);
            return;
        }
        gmrc::set_last_error("");
        StructStream r = gmrc::ok_result();
        r.add("customer_info", customer_info_struct(info));
        r.add("created", (bool)created);
        callback.call(r);
    }];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_log_out:(GMFunction)callback
{
    RC_REQUIRE_CONFIGURED(&callback, X_CI);
    [RCPurchases.sharedPurchases logOutWithCompletion:customer_info_block(callback, __func__, nil)];
    return RevenueCatStatus::Ok;
}

// ---------------------------------------------------------------- customer info

- (RevenueCatStatus)revenuecat_get_customer_info:(RevenueCatCacheFetchPolicy)fetch_policy callback:(GMFunction)callback
{
    RCCacheFetchPolicy policy;
    switch (fetch_policy)
    {
        case RevenueCatCacheFetchPolicy::CachedOrFetched: policy = RCCacheFetchPolicyCachedOrFetched; break;
        case RevenueCatCacheFetchPolicy::FetchCurrent: policy = RCCacheFetchPolicyFetchCurrent; break;
        case RevenueCatCacheFetchPolicy::NotStaleCachedOrFetched: policy = RCCacheFetchPolicyNotStaleCachedOrFetched; break;
        case RevenueCatCacheFetchPolicy::CacheOnly: policy = RCCacheFetchPolicyFromCacheOnly; break;
        default: return fail_now(__func__, gmrc::kInvalidArgument, "fetch_policy must be a RevenueCatCacheFetchPolicy", &callback, X_CI);
    }
    RC_REQUIRE_CONFIGURED(&callback, X_CI);
    [RCPurchases.sharedPurchases getCustomerInfoWithFetchPolicy:policy completion:customer_info_block(callback, __func__, nil)];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_invalidate_customer_info_cache
{
    RC_REQUIRE_CONFIGURED(nullptr, {});
    [RCPurchases.sharedPurchases invalidateCustomerInfoCache];
    gmrc::set_last_error("");
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_set_customer_info_listener:(GMFunction)callback
{
    std::optional<StructStream> pending;
    {
        std::lock_guard<std::mutex> lock(g_lock);
        g_listener = callback;
        pending.swap(g_pending_info);
    }
    if (pending) callback.call(*pending);
    gmrc::set_last_error("");
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_remove_customer_info_listener
{
    std::lock_guard<std::mutex> lock(g_lock);
    g_listener = nullptr;
    gmrc::set_last_error("");
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_restore_purchases:(GMFunction)callback
{
    RC_REQUIRE_CONFIGURED(&callback, X_CI);
    {
        std::lock_guard<std::mutex> lock(g_lock);
        if (g_restore_busy) return fail_now(__func__, gmrc::kBusy, "a restore is already running", &callback, X_CI);
        g_restore_busy = true;
    }
    [RCPurchases.sharedPurchases restorePurchasesWithCompletion:customer_info_block(callback, __func__, ^{
        std::lock_guard<std::mutex> lock(g_lock);
        g_restore_busy = false;
    })];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_sync_purchases:(GMFunction)callback
{
    RC_REQUIRE_CONFIGURED(&callback, X_CI);
    [RCPurchases.sharedPurchases syncPurchasesWithCompletion:customer_info_block(callback, __func__, nil)];
    return RevenueCatStatus::Ok;
}

// ---------------------------------------------------------------- offerings and products

static void (^offerings_block(GMFunction callback, const char* fn))(RCOfferings*, NSError*)
{
    return ^(RCOfferings* offerings, NSError* error) {
        if (error || !offerings)
        {
            StructStream r = error ? error_result(error, fn) : gmrc::fail_result(gmrc::kSdkError, std::string(fn) + ": no offerings");
            add_undefined(r, "offerings");
            callback.call(r);
            return;
        }
        remember_offerings(offerings);
        gmrc::set_last_error("");
        StructStream r = gmrc::ok_result();
        r.add("offerings", offerings_struct(offerings));
        callback.call(r);
    };
}

- (RevenueCatStatus)revenuecat_get_offerings:(GMFunction)callback
{
    RC_REQUIRE_CONFIGURED(&callback, X_OFFERINGS);
    [RCPurchases.sharedPurchases getOfferingsWithCompletion:offerings_block(callback, __func__)];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_get_current_offering_for_placement:(std::string_view)placement_id callback:(GMFunction)callback
{
    if (placement_id.empty()) return fail_now(__func__, gmrc::kInvalidArgument, "placement_id is empty", &callback, X_OFFERING);
    RC_REQUIRE_CONFIGURED(&callback, X_OFFERING);
    NSString* placement = ns(placement_id);
    const char* fn = __func__;
    [RCPurchases.sharedPurchases getOfferingsWithCompletion:^(RCOfferings* offerings, NSError* error) {
        if (error || !offerings)
        {
            StructStream r = error ? error_result(error, fn) : gmrc::fail_result(gmrc::kSdkError, std::string(fn) + ": no offerings");
            add_undefined(r, "offering");
            callback.call(r);
            return;
        }
        remember_offerings(offerings);
        gmrc::set_last_error("");
        StructStream r = gmrc::ok_result();
        RCOffering* o = [offerings currentOfferingForPlacement:placement];
        if (o) r.add("offering", offering_struct(o));
        else add_undefined(r, "offering");
        callback.call(r);
    }];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_sync_attributes_and_offerings_if_needed:(GMFunction)callback
{
    RC_REQUIRE_CONFIGURED(&callback, X_OFFERINGS);
    [RCPurchases.sharedPurchases syncAttributesAndOfferingsIfNeededWithCompletion:offerings_block(callback, __func__)];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_get_products:(const std::vector<std::string_view>&)product_ids callback:(GMFunction)callback
{
    if (product_ids.empty()) return fail_now(__func__, gmrc::kInvalidArgument, "product_ids is empty", &callback, X_PRODUCTS);
    NSMutableArray<NSString*>* ids = [NSMutableArray array];
    for (auto& id : product_ids)
    {
        if (id.empty()) return fail_now(__func__, gmrc::kInvalidArgument, "product_ids holds an empty id", &callback, X_PRODUCTS);
        [ids addObject:ns(id)];
    }
    RC_REQUIRE_CONFIGURED(&callback, X_PRODUCTS);
    [RCPurchases.sharedPurchases getProductsWithIdentifiers:ids completion:^(NSArray<RCStoreProduct*>* products) {
        remember_products(products);
        gmrc::set_last_error("");
        StructStream r = gmrc::ok_result();
        ArrayStream a;
        for (RCStoreProduct* p in products) a << product_struct(p);
        r.add("products", a);
        callback.call(r);
    }];
    return RevenueCatStatus::Ok;
}

// ---------------------------------------------------------------- purchases

static void add_purchase_fields(StructStream& r, RCStoreTransaction* tx, RCCustomerInfo* info, bool cancelled)
{
    if (info) r.add("customer_info", customer_info_struct(info));
    else add_undefined(r, "customer_info");
    if (tx)
    {
        StructStream t;
        t.add("transaction_identifier", str(tx.transactionIdentifier));
        t.add("product_identifier", str(tx.productIdentifier));
        add_ms(t, "purchase_date_ms", tx.purchaseDate);
        t.add("quantity", (std::int32_t)tx.quantity);
        r.add("transaction", t);
    }
    else add_undefined(r, "transaction");
    r.add("user_cancelled", cancelled);
}

// Starts one purchase (refused while another runs); the callback always fires once
static RevenueCatStatus start_purchase(RCPurchaseParams* params, GMFunction callback, const char* fn)
{
    {
        std::lock_guard<std::mutex> lock(g_lock);
        if (g_purchase_busy)
        {
            StructStream r = gmrc::fail_result(gmrc::kBusy, std::string(fn) + ": a purchase is already running");
            add_purchase_fields(r, nil, nil, false);
            callback.call(r);
            return RevenueCatStatus::Busy;
        }
        g_purchase_busy = true;
    }
    [RCPurchases.sharedPurchases purchaseWithParams:params completion:^(RCStoreTransaction* tx, RCCustomerInfo* info, NSError* error, BOOL cancelled) {
        {
            std::lock_guard<std::mutex> lock(g_lock);
            g_purchase_busy = false;
        }
        StructStream r = error ? error_result(error, fn) : gmrc::ok_result();
        if (!error) gmrc::set_last_error("");
        add_purchase_fields(r, tx, info, cancelled);
        callback.call(r);
    }];
    return RevenueCatStatus::Ok;
}

static RevenueCatStatus purchase_fail(const char* fn, std::int32_t status, const std::string& what, const GMFunction& callback)
{
    StructStream r = gmrc::fail_result(status, std::string(fn) + ": " + what);
    add_purchase_fields(r, nil, nil, false);
    callback.call(r);
    return (RevenueCatStatus)status;
}

// iOS reads quantity; the Android-only options are accepted and ignored
static RCPurchaseParamsBuilder* apply_options(RCPurchaseParamsBuilder* b, const std::optional<RevenueCatPurchaseOptions>& options)
{
    if (options && options->quantity && *options->quantity > 1) b = [b withQuantity:*options->quantity];
    return b;
}

- (RevenueCatStatus)revenuecat_purchase_package:(std::string_view)offering_id package_id:(std::string_view)package_id
                                        options:(std::optional<RevenueCatPurchaseOptions>)options callback:(GMFunction)callback
{
    if (offering_id.empty()) return purchase_fail(__func__, gmrc::kInvalidArgument, "offering_id is empty", callback);
    if (package_id.empty()) return purchase_fail(__func__, gmrc::kInvalidArgument, "package_id is empty", callback);
    if (!g_configured || !RCPurchases.isConfigured) return purchase_fail(__func__, gmrc::kNotConfigured, "call revenuecat_configure first", callback);
    RCPackage* package = nil;
    {
        std::lock_guard<std::mutex> lock(g_lock);
        RCOffering* o = g_offerings ? [g_offerings offeringWithIdentifier:ns(offering_id)] : nil;
        package = o ? [o packageWithIdentifier:ns(package_id)] : nil;
    }
    if (!package) return purchase_fail(__func__, gmrc::kUnknownPackage, "no package '" + std::string(package_id) + "' in offering '" + std::string(offering_id) + "' (call revenuecat_get_offerings first)", callback);
    RCPurchaseParamsBuilder* b = apply_options([[RCPurchaseParamsBuilder alloc] initWithPackage:package], options);
    return start_purchase([b build], callback, __func__);
}

- (RevenueCatStatus)revenuecat_purchase_product:(std::string_view)product_id options:(std::optional<RevenueCatPurchaseOptions>)options
                                       callback:(GMFunction)callback
{
    if (product_id.empty()) return purchase_fail(__func__, gmrc::kInvalidArgument, "product_id is empty", callback);
    if (!g_configured || !RCPurchases.isConfigured) return purchase_fail(__func__, gmrc::kNotConfigured, "call revenuecat_configure first", callback);
    RCStoreProduct* product = nil;
    {
        std::lock_guard<std::mutex> lock(g_lock);
        product = g_products[ns(product_id)];
    }
    if (!product) return purchase_fail(__func__, gmrc::kUnknownProduct, "product '" + std::string(product_id) + "' was not fetched (call revenuecat_get_products or revenuecat_get_offerings first)", callback);
    RCPurchaseParamsBuilder* b = apply_options([[RCPurchaseParamsBuilder alloc] initWithProduct:product], options);
    return start_purchase([b build], callback, __func__);
}

- (RevenueCatStatus)revenuecat_purchase_subscription_option:(std::string_view)product_id option_id:(std::string_view)option_id
                                                    options:(std::optional<RevenueCatPurchaseOptions>)options callback:(GMFunction)callback
{
    (void)options;
    if (product_id.empty()) return purchase_fail(__func__, gmrc::kInvalidArgument, "product_id is empty", callback);
    if (option_id.empty()) return purchase_fail(__func__, gmrc::kInvalidArgument, "option_id is empty", callback);
    return purchase_fail(__func__, gmrc::kNotSupported, "subscription options are a Google Play feature (use revenuecat_purchase_product on iOS)", callback);
}

// ---------------------------------------------------------------- attributes

- (RevenueCatStatus)revenuecat_set_attribute:(std::string_view)key value:(std::optional<std::string_view>)value
{
    if (key.empty()) return fail_now(__func__, gmrc::kInvalidArgument, "key is empty");
    if (key[0] == '$') return fail_now(__func__, gmrc::kInvalidArgument, "keys starting with $ are reserved: use revenuecat_set_reserved_attribute");
    RC_REQUIRE_CONFIGURED(nullptr, {});
    // An empty string deletes the attribute on RevenueCat's side
    NSString* v = value ? ns(*value) : @"";
    [RCPurchases.sharedPurchases.attribution setAttributes:@{ ns(key): v }];
    gmrc::set_last_error("");
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_set_reserved_attribute:(RevenueCatAttribute)attribute value:(std::optional<std::string_view>)value
{
    if ((int)attribute < 0 || (int)attribute > (int)RevenueCatAttribute::Creative) return fail_now(__func__, gmrc::kInvalidArgument, "attribute must be a RevenueCatAttribute");
    RC_REQUIRE_CONFIGURED(nullptr, {});
    NSString* v = (value && !value->empty()) ? ns(*value) : nil;
    RCAttribution* a = RCPurchases.sharedPurchases.attribution;
    switch (attribute)
    {
        case RevenueCatAttribute::Email: [a setEmail:v]; break;
        case RevenueCatAttribute::DisplayName: [a setDisplayName:v]; break;
        case RevenueCatAttribute::PhoneNumber: [a setPhoneNumber:v]; break;
        case RevenueCatAttribute::PushToken: [a setPushTokenString:v]; break;
        case RevenueCatAttribute::AdjustId: [a setAdjustID:v]; break;
        case RevenueCatAttribute::AppsflyerId: [a setAppsflyerID:v]; break;
        case RevenueCatAttribute::FbAnonymousId: [a setFBAnonymousID:v]; break;
        case RevenueCatAttribute::MparticleId: [a setMparticleID:v]; break;
        case RevenueCatAttribute::OnesignalId: [a setOnesignalID:v]; break;
        case RevenueCatAttribute::OnesignalUserId: [a setOnesignalUserID:v]; break;
        case RevenueCatAttribute::AirshipChannelId: [a setAirshipChannelID:v]; break;
        case RevenueCatAttribute::CleverTapId: [a setCleverTapID:v]; break;
        case RevenueCatAttribute::MixpanelDistinctId: [a setMixpanelDistinctID:v]; break;
        case RevenueCatAttribute::FirebaseAppInstanceId: [a setFirebaseAppInstanceID:v]; break;
        case RevenueCatAttribute::KochavaDeviceId: [a setKochavaDeviceID:v]; break;
        case RevenueCatAttribute::TenjinAnalyticsInstallationId: [a setTenjinAnalyticsInstallationID:v]; break;
        case RevenueCatAttribute::PostHogUserId: [a setPostHogUserID:v]; break;
        case RevenueCatAttribute::AirbridgeDeviceId: [a setAirbridgeDeviceID:v]; break;
        case RevenueCatAttribute::SingularDeviceId: [a setSingularDeviceID:v]; break;
        case RevenueCatAttribute::MediaSource: [a setMediaSource:v]; break;
        case RevenueCatAttribute::Campaign: [a setCampaign:v]; break;
        case RevenueCatAttribute::AdGroup: [a setAdGroup:v]; break;
        case RevenueCatAttribute::Ad: [a setAd:v]; break;
        case RevenueCatAttribute::Keyword: [a setKeyword:v]; break;
        case RevenueCatAttribute::Creative: [a setCreative:v]; break;
    }
    gmrc::set_last_error("");
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_collect_device_identifiers
{
    RC_REQUIRE_CONFIGURED(nullptr, {});
    [RCPurchases.sharedPurchases.attribution collectDeviceIdentifiers];
    gmrc::set_last_error("");
    return RevenueCatStatus::Ok;
}

// ---------------------------------------------------------------- store features

- (RevenueCatStatus)revenuecat_can_make_payments:(GMFunction)callback
{
    gmrc::set_last_error("");
    StructStream r = gmrc::ok_result();
    r.add("can_make_payments", (bool)RCPurchases.canMakePayments);
    callback.call(r);
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_check_trial_or_intro_discount_eligibility:(const std::vector<std::string_view>&)product_ids
                                                                callback:(GMFunction)callback
{
    if (product_ids.empty()) return fail_now(__func__, gmrc::kInvalidArgument, "product_ids is empty", &callback, X_ELIG);
    NSMutableArray<NSString*>* ids = [NSMutableArray array];
    for (auto& id : product_ids) [ids addObject:ns(id)];
    RC_REQUIRE_CONFIGURED(&callback, X_ELIG);
    [RCPurchases.sharedPurchases checkTrialOrIntroDiscountEligibility:ids completion:^(NSDictionary<NSString*, RCIntroEligibility*>* result) {
        gmrc::set_last_error("");
        StructStream r = gmrc::ok_result();
        StructStream e;
        for (NSString* k in [result.allKeys sortedArrayUsingSelector:@selector(compare:)])
            e.addKeyValue(str(k), (std::int32_t)result[k].status);
        r.add("eligibility", e);
        callback.call(r);
    }];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_get_virtual_currencies:(GMFunction)callback
{
    RC_REQUIRE_CONFIGURED(&callback, X_VC);
    const char* fn = __func__;
    [RCPurchases.sharedPurchases getVirtualCurrenciesWithCompletion:^(RCVirtualCurrencies* vcs, NSError* error) {
        if (error || !vcs)
        {
            StructStream r = error ? error_result(error, fn) : gmrc::fail_result(gmrc::kSdkError, std::string(fn) + ": no virtual currencies");
            add_undefined(r, "virtual_currencies");
            callback.call(r);
            return;
        }
        gmrc::set_last_error("");
        StructStream r = gmrc::ok_result();
        StructStream all;
        for (NSString* k in [vcs.all.allKeys sortedArrayUsingSelector:@selector(compare:)])
        {
            RCVirtualCurrency* v = vcs.all[k];
            StructStream s;
            s.add("code", str(v.code));
            s.add("name", str(v.name));
            s.add("balance", (double)v.balance);
            add_opt_str(s, "server_description", v.serverDescription);
            all.addKeyValue(str(k), s);
        }
        r.add("virtual_currencies", all);
        callback.call(r);
    }];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_invalidate_virtual_currencies_cache
{
    RC_REQUIRE_CONFIGURED(nullptr, {});
    [RCPurchases.sharedPurchases invalidateVirtualCurrenciesCache];
    gmrc::set_last_error("");
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_get_storefront_country_code:(GMFunction)callback
{
    RC_REQUIRE_CONFIGURED(&callback, X_COUNTRY);
    [RCPurchases.sharedPurchases getStorefrontWithCompletion:^(RCStorefront* storefront) {
        gmrc::set_last_error("");
        StructStream r = gmrc::ok_result();
        r.add("country_code", storefront ? str(storefront.countryCode) : std::string());
        callback.call(r);
    }];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_show_manage_subscriptions:(GMFunction)callback
{
    RC_REQUIRE_CONFIGURED(&callback, {});
    const char* fn = __func__;
    [RCPurchases.sharedPurchases showManageSubscriptionsWithCompletion:^(NSError* error) {
        if (error) { callback.call(error_result(error, fn)); return; }
        gmrc::set_last_error("");
        callback.call(gmrc::ok_result());
    }];
    return RevenueCatStatus::Ok;
}

- (RevenueCatStatus)revenuecat_show_in_app_messages
{
    RC_REQUIRE_CONFIGURED(nullptr, {});
    if (@available(iOS 16.0, *))
    {
        [RCPurchases.sharedPurchases showStoreMessagesWithCompletion:^{}];
        gmrc::set_last_error("");
        return RevenueCatStatus::Ok;
    }
    return fail_now(__func__, gmrc::kNotSupported, "store messages need iOS 16");
}

- (RevenueCatStatus)revenuecat_begin_refund_request:(std::string_view)product_id callback:(GMFunction)callback
{
    if (product_id.empty())
    {
        StructStream r = gmrc::fail_result(gmrc::kInvalidArgument, std::string(__func__) + ": product_id is empty");
        r.add("refund_status", (std::int32_t)RevenueCatRefundRequestStatus::Error);
        callback.call(r);
        return RevenueCatStatus::InvalidArgument;
    }
    if (!g_configured || !RCPurchases.isConfigured)
    {
        StructStream r = gmrc::fail_result(gmrc::kNotConfigured, std::string(__func__) + ": call revenuecat_configure first");
        r.add("refund_status", (std::int32_t)RevenueCatRefundRequestStatus::Error);
        callback.call(r);
        return RevenueCatStatus::NotConfigured;
    }
    if (@available(iOS 15.0, *))
    {
        const char* fn = __func__;
        [RCPurchases.sharedPurchases beginRefundRequestForProduct:ns(product_id) completion:^(RCRefundRequestStatus status, NSError* error) {
            StructStream r = error ? error_result(error, fn) : gmrc::ok_result();
            if (!error) gmrc::set_last_error("");
            r.add("refund_status", (std::int32_t)status);
            callback.call(r);
        }];
        return RevenueCatStatus::Ok;
    }
    StructStream r = gmrc::fail_result(gmrc::kNotSupported, std::string(__func__) + ": refund requests need iOS 15");
    r.add("refund_status", (std::int32_t)RevenueCatRefundRequestStatus::Error);
    callback.call(r);
    return RevenueCatStatus::NotSupported;
}

- (RevenueCatStatus)revenuecat_present_code_redemption_sheet
{
    RC_REQUIRE_CONFIGURED(nullptr, {});
    if (@available(iOS 14.0, *))
    {
        [RCPurchases.sharedPurchases presentCodeRedemptionSheet];
        gmrc::set_last_error("");
        return RevenueCatStatus::Ok;
    }
    return fail_now(__func__, gmrc::kNotSupported, "offer codes need iOS 14");
}

@end

// GMRevenueCat desktop build (Windows, macOS, Linux): RevenueCat has no desktop SDK, so every function is a safe stub.
// Each call returns RevenueCatStatus::NotSupported, and each callback is still called exactly once (on a later frame)
// with { success: false, status: NotSupported, ... } so game code can take the same paths it takes on a phone.
// Argument checks run first, so a bad call reads the same here as on a device.

#include "GMRevenueCat_native.h"
#include "common/GMRevenueCat_common.h"

#include <string>

using namespace gm::wire;
using namespace gm_structs;
using namespace gm_enums;

namespace
{
#if defined(_WIN32)
    constexpr const char* kPlatform = "Windows";
#elif defined(__APPLE__)
    constexpr const char* kPlatform = "macOS";
#else
    constexpr const char* kPlatform = "Linux";
#endif

    void add_undefined(StructStream& s, const char* key) { s.addKeyValue(key, std::optional<double>()); }

    // The per-function fields every callback carries, also when it fails
    void x_ci(StructStream& r) { add_undefined(r, "customer_info"); }
    void x_login(StructStream& r) { add_undefined(r, "customer_info"); r.add("created", false); }
    void x_offering(StructStream& r) { add_undefined(r, "offering"); }
    void x_products(StructStream& r) { r.add("products", ArrayStream()); }
    void x_elig(StructStream& r) { r.add("eligibility", StructStream()); }
    void x_refund(StructStream& r) { r.add("refund_status", (std::int32_t)RevenueCatRefundRequestStatus::Error); }
    void x_purchase(StructStream& r)
    {
        add_undefined(r, "customer_info");
        add_undefined(r, "transaction");
        r.add("user_cancelled", false);
    }

    std::string unsupported_text(const char* fn)
    {
        return std::string(fn) + ": RevenueCat is not available on " + kPlatform + " (Android and iOS only)";
    }

    RevenueCatStatus unsupported(const char* fn)
    {
        gmrc::set_last_error(unsupported_text(fn));
        return RevenueCatStatus::NotSupported;
    }

    // Calls the callback with a NotSupported result plus `extra` fields, and returns NotSupported
    template <typename Extra>
    RevenueCatStatus unsupported_cb(const char* fn, const GMFunction& callback, Extra&& extra)
    {
        StructStream r = gmrc::fail_result(gmrc::kNotSupported, unsupported_text(fn));
        extra(r);
        callback.call(r);
        return RevenueCatStatus::NotSupported;
    }

    RevenueCatStatus unsupported_cb(const char* fn, const GMFunction& callback)
    {
        return unsupported_cb(fn, callback, [](StructStream&) {});
    }

    // Calls the callback with an InvalidArgument result plus `extra` fields, and returns InvalidArgument
    template <typename Extra>
    RevenueCatStatus invalid_cb(const char* fn, const GMFunction& callback, const char* what, Extra&& extra)
    {
        StructStream r = gmrc::fail_result(gmrc::kInvalidArgument, std::string(fn) + ": " + what);
        extra(r);
        callback.call(r);
        return RevenueCatStatus::InvalidArgument;
    }

    RevenueCatStatus invalid(const char* fn, const char* what)
    {
        gmrc::set_last_error(std::string(fn) + ": " + what);
        return RevenueCatStatus::InvalidArgument;
    }

}

bool revenuecat_is_supported() { return false; }

std::string revenuecat_get_version() { return "GMRevenueCat " GMREVENUECAT_VERSION " (stub: no RevenueCat SDK on this platform)"; }

std::string revenuecat_get_last_error() { return gmrc::last_error(); }

RevenueCatStatus revenuecat_set_log_level(RevenueCatLogLevel level)
{
    if ((int)level < 0 || (int)level > 4) return invalid(__func__, "level must be a RevenueCatLogLevel");
    return unsupported(__func__);
}

RevenueCatStatus revenuecat_configure(const RevenueCatConfiguration& configuration)
{
    if (configuration.api_key.empty()) return invalid(__func__, "api_key is empty");
    if (configuration.purchases_are_completed_by && (*configuration.purchases_are_completed_by < 0 || *configuration.purchases_are_completed_by > 1))
        return invalid(__func__, "purchases_are_completed_by must be a RevenueCatPurchasesAreCompletedBy");
    if (configuration.store_kit_version && (*configuration.store_kit_version < 0 || *configuration.store_kit_version > 2))
        return invalid(__func__, "store_kit_version must be a RevenueCatStoreKitVersion");
    if (configuration.entitlement_verification_mode && (*configuration.entitlement_verification_mode < 0 || *configuration.entitlement_verification_mode > 1))
        return invalid(__func__, "entitlement_verification_mode must be a RevenueCatEntitlementVerificationMode");
    return unsupported(__func__);
}

bool revenuecat_is_configured() { return false; }

void revenuecat_shutdown() {}

std::string revenuecat_get_app_user_id() { return std::string(); }

bool revenuecat_is_anonymous() { return false; }

RevenueCatStore revenuecat_get_store() { return RevenueCatStore::UnknownStore; }

RevenueCatStatus revenuecat_log_in(std::string_view app_user_id, const GMFunction& callback)
{
    if (app_user_id.empty()) return invalid_cb(__func__, callback, "app_user_id is empty", x_login);
    return unsupported_cb(__func__, callback, [](StructStream& r) {
        add_undefined(r, "customer_info");
        r.add("created", false);
    });
}

RevenueCatStatus revenuecat_log_out(const GMFunction& callback)
{
    return unsupported_cb(__func__, callback, [](StructStream& r) { add_undefined(r, "customer_info"); });
}

RevenueCatStatus revenuecat_get_customer_info(RevenueCatCacheFetchPolicy fetch_policy, const GMFunction& callback)
{
    if ((int)fetch_policy < 0 || (int)fetch_policy > 3) return invalid_cb(__func__, callback, "fetch_policy must be a RevenueCatCacheFetchPolicy", x_ci);
    return unsupported_cb(__func__, callback, [](StructStream& r) { add_undefined(r, "customer_info"); });
}

RevenueCatStatus revenuecat_invalidate_customer_info_cache() { return unsupported(__func__); }

RevenueCatStatus revenuecat_set_customer_info_listener(const GMFunction&)
{
    // A listener only ever receives customer info: on desktop it is never called (nothing to report)
    return unsupported(__func__);
}

RevenueCatStatus revenuecat_remove_customer_info_listener() { return unsupported(__func__); }

RevenueCatStatus revenuecat_restore_purchases(const GMFunction& callback)
{
    return unsupported_cb(__func__, callback, [](StructStream& r) { add_undefined(r, "customer_info"); });
}

RevenueCatStatus revenuecat_sync_purchases(const GMFunction& callback)
{
    return unsupported_cb(__func__, callback, [](StructStream& r) { add_undefined(r, "customer_info"); });
}

RevenueCatStatus revenuecat_get_offerings(const GMFunction& callback)
{
    return unsupported_cb(__func__, callback, [](StructStream& r) { add_undefined(r, "offerings"); });
}

RevenueCatStatus revenuecat_get_current_offering_for_placement(std::string_view placement_id, const GMFunction& callback)
{
    if (placement_id.empty()) return invalid_cb(__func__, callback, "placement_id is empty", x_offering);
    return unsupported_cb(__func__, callback, [](StructStream& r) { add_undefined(r, "offering"); });
}

RevenueCatStatus revenuecat_sync_attributes_and_offerings_if_needed(const GMFunction& callback)
{
    return unsupported_cb(__func__, callback, [](StructStream& r) { add_undefined(r, "offerings"); });
}

RevenueCatStatus revenuecat_get_products(const std::vector<std::string_view>& product_ids, const GMFunction& callback)
{
    if (product_ids.empty()) return invalid_cb(__func__, callback, "product_ids is empty", x_products);
    for (auto& id : product_ids)
        if (id.empty()) return invalid_cb(__func__, callback, "product_ids holds an empty id", x_products);
    return unsupported_cb(__func__, callback, [](StructStream& r) { r.add("products", ArrayStream()); });
}

RevenueCatStatus revenuecat_purchase_package(std::string_view offering_id, std::string_view package_id,
                                             const std::optional<RevenueCatPurchaseOptions>&, const GMFunction& callback)
{
    if (offering_id.empty()) return invalid_cb(__func__, callback, "offering_id is empty", x_purchase);
    if (package_id.empty()) return invalid_cb(__func__, callback, "package_id is empty", x_purchase);
    return unsupported_cb(__func__, callback, x_purchase);
}

RevenueCatStatus revenuecat_purchase_product(std::string_view product_id, const std::optional<RevenueCatPurchaseOptions>&,
                                             const GMFunction& callback)
{
    if (product_id.empty()) return invalid_cb(__func__, callback, "product_id is empty", x_purchase);
    return unsupported_cb(__func__, callback, x_purchase);
}

RevenueCatStatus revenuecat_purchase_subscription_option(std::string_view product_id, std::string_view option_id,
                                                         const std::optional<RevenueCatPurchaseOptions>&,
                                                         const GMFunction& callback)
{
    if (product_id.empty()) return invalid_cb(__func__, callback, "product_id is empty", x_purchase);
    if (option_id.empty()) return invalid_cb(__func__, callback, "option_id is empty", x_purchase);
    return unsupported_cb(__func__, callback, x_purchase);
}

RevenueCatStatus revenuecat_set_attribute(std::string_view key, std::optional<std::string_view>)
{
    if (key.empty()) return invalid(__func__, "key is empty");
    if (key[0] == '$') return invalid(__func__, "keys starting with $ are reserved: use revenuecat_set_reserved_attribute");
    return unsupported(__func__);
}

RevenueCatStatus revenuecat_set_reserved_attribute(RevenueCatAttribute attribute, std::optional<std::string_view>)
{
    if ((int)attribute < 0 || (int)attribute > (int)RevenueCatAttribute::Creative) return invalid(__func__, "attribute must be a RevenueCatAttribute");
    return unsupported(__func__);
}

RevenueCatStatus revenuecat_collect_device_identifiers() { return unsupported(__func__); }

RevenueCatStatus revenuecat_can_make_payments(const GMFunction& callback)
{
    return unsupported_cb(__func__, callback, [](StructStream& r) { r.add("can_make_payments", false); });
}

RevenueCatStatus revenuecat_check_trial_or_intro_discount_eligibility(const std::vector<std::string_view>& product_ids,
                                                                      const GMFunction& callback)
{
    if (product_ids.empty()) return invalid_cb(__func__, callback, "product_ids is empty", x_elig);
    return unsupported_cb(__func__, callback, [](StructStream& r) { r.add("eligibility", StructStream()); });
}

RevenueCatStatus revenuecat_get_virtual_currencies(const GMFunction& callback)
{
    return unsupported_cb(__func__, callback, [](StructStream& r) { add_undefined(r, "virtual_currencies"); });
}

RevenueCatStatus revenuecat_invalidate_virtual_currencies_cache() { return unsupported(__func__); }

RevenueCatStatus revenuecat_get_storefront_country_code(const GMFunction& callback)
{
    return unsupported_cb(__func__, callback, [](StructStream& r) { r.add("country_code", std::string()); });
}

RevenueCatStatus revenuecat_show_manage_subscriptions(const GMFunction& callback) { return unsupported_cb(__func__, callback); }

RevenueCatStatus revenuecat_show_in_app_messages() { return unsupported(__func__); }

RevenueCatStatus revenuecat_begin_refund_request(std::string_view product_id, const GMFunction& callback)
{
    if (product_id.empty()) return invalid_cb(__func__, callback, "product_id is empty", x_refund);
    return unsupported_cb(__func__, callback, [](StructStream& r) { r.add("refund_status", (std::int32_t)RevenueCatRefundRequestStatus::Error); });
}

RevenueCatStatus revenuecat_present_code_redemption_sheet() { return unsupported(__func__); }

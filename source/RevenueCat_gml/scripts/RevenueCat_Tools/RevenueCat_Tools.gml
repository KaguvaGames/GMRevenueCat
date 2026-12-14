// GMRevenueCat helpers, written in GML on top of the generated API (GMRevenueCat_API).
// These ship with the extension: copy this script with it.

/// @func revenuecat_configure_from_options([app_user_id], [extra])
/// @desc Configures RevenueCat with this platform's public SDK key from the extension options
///       (AndroidApiKey on Android, iOSApiKey on iOS). Returns a RevenueCatStatus.
///       On Windows, macOS and Linux it returns RevenueCatStatus.NotSupported (RevenueCat has no desktop SDK).
/// @param {String} [app_user_id] Your own user id; leave it out for an anonymous RevenueCat id.
/// @param {Struct} [extra] More RevenueCatConfiguration fields, e.g. { entitlement_verification_mode: 1 }.
/// @returns {Real} RevenueCatStatus
function revenuecat_configure_from_options(_app_user_id = undefined, _extra = undefined)
{
    var _key = "";
    if (os_type == os_android) _key = extension_get_option_value("GMRevenueCat", "AndroidApiKey");
    else if (os_type == os_ios) _key = extension_get_option_value("GMRevenueCat", "iOSApiKey");
    else if (!revenuecat_is_supported()) _key = "desktop";   // reaches the desktop stub, which answers NotSupported
    if (!is_string(_key)) _key = "";

    var _c = new RevenueCatConfiguration();
    _c.api_key = string_trim(_key);
    if (is_string(_app_user_id) && _app_user_id != "") _c.app_user_id = _app_user_id;
    if (is_struct(_extra))
    {
        var _names = struct_get_names(_extra);
        for (var _i = 0; _i < array_length(_names); _i++) _c[$ _names[_i]] = _extra[$ _names[_i]];
    }
    return revenuecat_configure(_c);
}

/// @func revenuecat_has_entitlement(customer_info, entitlement_id)
/// @desc True when the customer info (from any callback or the listener) has the entitlement active.
/// @param {Struct} customer_info The customer_info struct of a result, or undefined.
/// @param {String} entitlement_id The entitlement's identifier in the RevenueCat dashboard (e.g. "premium").
/// @returns {Bool}
function revenuecat_has_entitlement(_customer_info, _entitlement_id)
{
    if (!is_struct(_customer_info)) return false;
    var _e = _customer_info[$ "entitlements"];
    if (!is_struct(_e)) return false;
    var _active = _e[$ "active"];
    return is_struct(_active) && is_struct(_active[$ _entitlement_id]);
}

/// @func revenuecat_set_attributes(attributes)
/// @desc Sets several custom attributes from a struct of strings ({ level: "12", team: "red" }).
///       undefined or "" deletes an attribute. Returns the first status that isn't Ok, else Ok.
/// @param {Struct} attributes
/// @returns {Real} RevenueCatStatus
function revenuecat_set_attributes(_attributes)
{
    if (!is_struct(_attributes)) return RevenueCatStatus.InvalidArgument;
    var _names = struct_get_names(_attributes);
    var _result = RevenueCatStatus.Ok;
    for (var _i = 0; _i < array_length(_names); _i++)
    {
        var _v = _attributes[$ _names[_i]];
        var _s = revenuecat_set_attribute(_names[_i], is_undefined(_v) ? undefined : string(_v));
        if (_s != RevenueCatStatus.Ok && _result == RevenueCatStatus.Ok) _result = _s;
    }
    return _result;
}

/// @func revenuecat_find_package(offering, package_id)
/// @desc The package struct with that identifier in an offering struct ("$rc_monthly", "$rc_annual", ...), or undefined.
/// @param {Struct} offering An offering struct (offerings.current or offerings.all[$ id]).
/// @param {String} package_id
/// @returns {Struct|Undefined}
function revenuecat_find_package(_offering, _package_id)
{
    if (!is_struct(_offering) || !is_array(_offering[$ "packages"])) return undefined;
    var _p = _offering.packages;
    for (var _i = 0; _i < array_length(_p); _i++) if (_p[_i].identifier == _package_id) return _p[_i];
    return undefined;
}

/// @func revenuecat_status_name(status)
/// @desc The RevenueCatStatus member name, e.g. "NotConfigured".
/// @param {Real} status
/// @returns {String}
function revenuecat_status_name(_status)
{
    switch (_status)
    {
        case RevenueCatStatus.Ok: return "Ok";
        case RevenueCatStatus.NotConfigured: return "NotConfigured";
        case RevenueCatStatus.NotSupported: return "NotSupported";
        case RevenueCatStatus.InvalidArgument: return "InvalidArgument";
        case RevenueCatStatus.Busy: return "Busy";
        case RevenueCatStatus.NoActivity: return "NoActivity";
        case RevenueCatStatus.AlreadyConfigured: return "AlreadyConfigured";
        case RevenueCatStatus.UnknownPackage: return "UnknownPackage";
        case RevenueCatStatus.UnknownProduct: return "UnknownProduct";
        case RevenueCatStatus.SdkError: return "SdkError";
    }
    return is_undefined(_status) ? "undefined" : "status " + string(_status);
}

/// @func revenuecat_error_name(error_code)
/// @desc The RevenueCatErrorCode member name of a result's error_code, e.g. "PurchaseCancelled".
/// @param {Real} error_code
/// @returns {String}
function revenuecat_error_name(_code)
{
    static _names = [
        "Unknown", "PurchaseCancelled", "StoreProblem", "PurchaseNotAllowed", "PurchaseInvalid",
        "ProductNotAvailableForPurchase", "ProductAlreadyPurchased", "ReceiptAlreadyInUse", "InvalidReceipt",
        "MissingReceiptFile", "Network", "InvalidCredentials", "UnexpectedBackendResponse",
        "ReceiptInUseByOtherSubscriber", "InvalidAppUserId", "OperationAlreadyInProgress", "UnknownBackend",
        "InvalidAppleSubscriptionKey", "Ineligible", "InsufficientPermissions", "PaymentPending",
        "InvalidSubscriberAttributes", "LogOutAnonymousUser", "Configuration", "Unsupported",
        "EmptySubscriberAttributes", "ProductDiscountMissingIdentifier", "",
        "ProductDiscountMissingSubscriptionGroupIdentifier", "CustomerInfo", "SystemInfo", "BeginRefundRequest",
        "ProductRequestTimedOut", "ApiEndpointBlocked", "InvalidPromotionalOffer", "OfflineConnection",
        "FeatureNotAvailableInCustomEntitlementsComputationMode", "SignatureVerificationFailed",
        "FeatureNotSupportedWithStoreKit1", "InvalidWebPurchaseToken", "PurchaseBelongsToOtherUser",
        "ExpiredWebPurchaseToken", "TestStoreSimulatedPurchase"
    ];
    if (_code == RevenueCatErrorCode.None) return "None";
    if (is_numeric(_code) && _code >= 0 && _code < array_length(_names) && _names[_code] != "") return _names[_code];
    return "error " + string(_code);
}

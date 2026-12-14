// ##### extgen :: Auto-generated file do not edit!! #####

// #####################################################################
// # Macros
// #####################################################################

// #####################################################################
// # Enums
// #####################################################################

enum RevenueCatStatus
{
    Ok = 0,
    NotConfigured = -1,
    NotSupported = -2,
    InvalidArgument = -3,
    Busy = -4,
    NoActivity = -5,
    AlreadyConfigured = -6,
    UnknownPackage = -7,
    UnknownProduct = -8,
    SdkError = -100
}

enum RevenueCatErrorCode
{
    None = -1,
    Unknown = 0,
    PurchaseCancelled = 1,
    StoreProblem = 2,
    PurchaseNotAllowed = 3,
    PurchaseInvalid = 4,
    ProductNotAvailableForPurchase = 5,
    ProductAlreadyPurchased = 6,
    ReceiptAlreadyInUse = 7,
    InvalidReceipt = 8,
    MissingReceiptFile = 9,
    Network = 10,
    InvalidCredentials = 11,
    UnexpectedBackendResponse = 12,
    ReceiptInUseByOtherSubscriber = 13,
    InvalidAppUserId = 14,
    OperationAlreadyInProgress = 15,
    UnknownBackend = 16,
    InvalidAppleSubscriptionKey = 17,
    Ineligible = 18,
    InsufficientPermissions = 19,
    PaymentPending = 20,
    InvalidSubscriberAttributes = 21,
    LogOutAnonymousUser = 22,
    Configuration = 23,
    Unsupported = 24,
    EmptySubscriberAttributes = 25,
    ProductDiscountMissingIdentifier = 26,
    ProductDiscountMissingSubscriptionGroupIdentifier = 28,
    CustomerInfo = 29,
    SystemInfo = 30,
    BeginRefundRequest = 31,
    ProductRequestTimedOut = 32,
    ApiEndpointBlocked = 33,
    InvalidPromotionalOffer = 34,
    OfflineConnection = 35,
    FeatureNotAvailableInCustomEntitlementsComputationMode = 36,
    SignatureVerificationFailed = 37,
    FeatureNotSupportedWithStoreKit1 = 38,
    InvalidWebPurchaseToken = 39,
    PurchaseBelongsToOtherUser = 40,
    ExpiredWebPurchaseToken = 41,
    TestStoreSimulatedPurchase = 42
}

enum RevenueCatLogLevel
{
    Verbose = 0,
    Debug = 1,
    Info = 2,
    Warn = 3,
    Error = 4
}

enum RevenueCatCacheFetchPolicy
{
    CachedOrFetched = 0,
    FetchCurrent = 1,
    NotStaleCachedOrFetched = 2,
    CacheOnly = 3
}

enum RevenueCatPurchasesAreCompletedBy
{
    RevenueCat = 0,
    MyApp = 1
}

enum RevenueCatStoreKitVersion
{
    Default = 0,
    StoreKit1 = 1,
    StoreKit2 = 2
}

enum RevenueCatEntitlementVerificationMode
{
    Disabled = 0,
    Informational = 1
}

enum RevenueCatVerificationResult
{
    NotRequested = 0,
    Verified = 1,
    Failed = 2,
    VerifiedOnDevice = 3
}

enum RevenueCatStore
{
    AppStore = 0,
    MacAppStore = 1,
    PlayStore = 2,
    Stripe = 3,
    Promotional = 4,
    UnknownStore = 5,
    Amazon = 6,
    RcBilling = 7,
    External = 8,
    Paddle = 9,
    TestStore = 10,
    Galaxy = 11,
    Roku = 12,
    PayPal = 13
}

enum RevenueCatPeriodType
{
    Normal = 0,
    Intro = 1,
    Trial = 2,
    Prepaid = 3
}

enum RevenueCatOwnershipType
{
    Purchased = 0,
    FamilyShared = 1,
    Unknown = 2,
    Assigned = 3
}

enum RevenueCatPackageType
{
    Unknown = -2,
    Custom = -1,
    Lifetime = 0,
    Annual = 1,
    SixMonth = 2,
    ThreeMonth = 3,
    TwoMonth = 4,
    Monthly = 5,
    Weekly = 6
}

enum RevenueCatProductCategory
{
    Subscription = 0,
    NonSubscription = 1,
    Unknown = 2
}

enum RevenueCatProductType
{
    Unknown = -1,
    Consumable = 0,
    NonConsumable = 1,
    NonRenewableSubscription = 2,
    AutoRenewableSubscription = 3
}

enum RevenueCatPaymentMode
{
    None = -1,
    PayAsYouGo = 0,
    PayUpFront = 1,
    FreeTrial = 2
}

enum RevenueCatRecurrenceMode
{
    Unknown = 0,
    InfiniteRecurring = 1,
    FiniteRecurring = 2,
    NonRecurring = 3
}

enum RevenueCatIntroEligibility
{
    Unknown = 0,
    Ineligible = 1,
    Eligible = 2,
    NoIntroOfferExists = 3
}

enum RevenueCatRefundRequestStatus
{
    UserCancelled = 0,
    Success = 1,
    Error = 2
}

enum RevenueCatReplacementMode
{
    Default = 0,
    WithoutProration = 1,
    WithTimeProration = 2,
    ChargeFullPrice = 3,
    ChargeProratedPrice = 4,
    Deferred = 5
}

enum RevenueCatAttribute
{
    Email = 0,
    DisplayName = 1,
    PhoneNumber = 2,
    PushToken = 3,
    AdjustId = 4,
    AppsflyerId = 5,
    FbAnonymousId = 6,
    MparticleId = 7,
    OnesignalId = 8,
    OnesignalUserId = 9,
    AirshipChannelId = 10,
    CleverTapId = 11,
    MixpanelDistinctId = 12,
    FirebaseAppInstanceId = 13,
    KochavaDeviceId = 14,
    TenjinAnalyticsInstallationId = 15,
    PostHogUserId = 16,
    AirbridgeDeviceId = 17,
    SingularDeviceId = 18,
    MediaSource = 19,
    Campaign = 20,
    AdGroup = 21,
    Ad = 22,
    Keyword = 23,
    Creative = 24
}

// #####################################################################
// # Constructors
// #####################################################################

/**
 * @returns {Struct.RevenueCatConfiguration}
 */
function RevenueCatConfiguration() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3497686513;

    self.api_key = undefined;
    self.app_user_id = undefined;
    self.purchases_are_completed_by = undefined;
    self.store_kit_version = undefined;
    self.entitlement_verification_mode = undefined;
    self.show_in_app_messages_automatically = undefined;
    self.diagnostics_enabled = undefined;
    self.pending_transactions_for_prepaid_plans = undefined;
    self.preferred_ui_locale = undefined;

}

/**
 * @returns {Struct.RevenueCatPurchaseOptions}
 */
function RevenueCatPurchaseOptions() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 601425012;

    self.old_product_id = undefined;
    self.replacement_mode = undefined;
    self.is_personalized_price = undefined;
    self.quantity = undefined;

}

// #####################################################################
// # Codecs
// #####################################################################

/**
 * @func __RevenueCatConfiguration_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.RevenueCatConfiguration} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __RevenueCatConfiguration_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: api_key, type: String
        if (!is_string(self.api_key)) show_error($"{_where} :: self.api_key expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.api_key));
        buffer_write(_buffer, buffer_string, self.api_key);

        // field: app_user_id, type: optional<String>
        if (is_undefined(self.app_user_id))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_string(self.app_user_id)) show_error($"{_where} :: self.app_user_id expected string", true);
            buffer_write(_buffer, buffer_u32, string_byte_length(self.app_user_id));
            buffer_write(_buffer, buffer_string, self.app_user_id);
        }

        // field: purchases_are_completed_by, type: optional<Int32>
        if (is_undefined(self.purchases_are_completed_by))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.purchases_are_completed_by)) show_error($"{_where} :: self.purchases_are_completed_by expected number", true);
            buffer_write(_buffer, buffer_s32, self.purchases_are_completed_by);
        }

        // field: store_kit_version, type: optional<Int32>
        if (is_undefined(self.store_kit_version))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.store_kit_version)) show_error($"{_where} :: self.store_kit_version expected number", true);
            buffer_write(_buffer, buffer_s32, self.store_kit_version);
        }

        // field: entitlement_verification_mode, type: optional<Int32>
        if (is_undefined(self.entitlement_verification_mode))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.entitlement_verification_mode)) show_error($"{_where} :: self.entitlement_verification_mode expected number", true);
            buffer_write(_buffer, buffer_s32, self.entitlement_verification_mode);
        }

        // field: show_in_app_messages_automatically, type: optional<Bool>
        if (is_undefined(self.show_in_app_messages_automatically))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.show_in_app_messages_automatically)) show_error($"{_where} :: self.show_in_app_messages_automatically expected bool", true);
            buffer_write(_buffer, buffer_bool, self.show_in_app_messages_automatically);
        }

        // field: diagnostics_enabled, type: optional<Bool>
        if (is_undefined(self.diagnostics_enabled))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.diagnostics_enabled)) show_error($"{_where} :: self.diagnostics_enabled expected bool", true);
            buffer_write(_buffer, buffer_bool, self.diagnostics_enabled);
        }

        // field: pending_transactions_for_prepaid_plans, type: optional<Bool>
        if (is_undefined(self.pending_transactions_for_prepaid_plans))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.pending_transactions_for_prepaid_plans)) show_error($"{_where} :: self.pending_transactions_for_prepaid_plans expected bool", true);
            buffer_write(_buffer, buffer_bool, self.pending_transactions_for_prepaid_plans);
        }

        // field: preferred_ui_locale, type: optional<String>
        if (is_undefined(self.preferred_ui_locale))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_string(self.preferred_ui_locale)) show_error($"{_where} :: self.preferred_ui_locale expected string", true);
            buffer_write(_buffer, buffer_u32, string_byte_length(self.preferred_ui_locale));
            buffer_write(_buffer, buffer_string, self.preferred_ui_locale);
        }

    }
}

/**
 * @func __RevenueCatConfiguration_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.RevenueCatConfiguration}
 * @ignore
 */
function __RevenueCatConfiguration_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new RevenueCatConfiguration();
    with (_inst)
    {
        // field: api_key, type: String
        buffer_read(_buffer, buffer_u32);
        self.api_key = buffer_read(_buffer, buffer_string);

        // field: app_user_id, type: optional<String>
        if (buffer_read(_buffer, buffer_bool))
        {
            buffer_read(_buffer, buffer_u32);
            self.app_user_id = buffer_read(_buffer, buffer_string);
        }
        else
        {
            self.app_user_id = undefined;
        }

        // field: purchases_are_completed_by, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.purchases_are_completed_by = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.purchases_are_completed_by = undefined;
        }

        // field: store_kit_version, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.store_kit_version = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.store_kit_version = undefined;
        }

        // field: entitlement_verification_mode, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.entitlement_verification_mode = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.entitlement_verification_mode = undefined;
        }

        // field: show_in_app_messages_automatically, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.show_in_app_messages_automatically = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.show_in_app_messages_automatically = undefined;
        }

        // field: diagnostics_enabled, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.diagnostics_enabled = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.diagnostics_enabled = undefined;
        }

        // field: pending_transactions_for_prepaid_plans, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.pending_transactions_for_prepaid_plans = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.pending_transactions_for_prepaid_plans = undefined;
        }

        // field: preferred_ui_locale, type: optional<String>
        if (buffer_read(_buffer, buffer_bool))
        {
            buffer_read(_buffer, buffer_u32);
            self.preferred_ui_locale = buffer_read(_buffer, buffer_string);
        }
        else
        {
            self.preferred_ui_locale = undefined;
        }

    }

    return _inst;
}

/**
 * @func __RevenueCatPurchaseOptions_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.RevenueCatPurchaseOptions} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __RevenueCatPurchaseOptions_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: old_product_id, type: optional<String>
        if (is_undefined(self.old_product_id))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_string(self.old_product_id)) show_error($"{_where} :: self.old_product_id expected string", true);
            buffer_write(_buffer, buffer_u32, string_byte_length(self.old_product_id));
            buffer_write(_buffer, buffer_string, self.old_product_id);
        }

        // field: replacement_mode, type: optional<Int32>
        if (is_undefined(self.replacement_mode))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.replacement_mode)) show_error($"{_where} :: self.replacement_mode expected number", true);
            buffer_write(_buffer, buffer_s32, self.replacement_mode);
        }

        // field: is_personalized_price, type: optional<Bool>
        if (is_undefined(self.is_personalized_price))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.is_personalized_price)) show_error($"{_where} :: self.is_personalized_price expected bool", true);
            buffer_write(_buffer, buffer_bool, self.is_personalized_price);
        }

        // field: quantity, type: optional<Int32>
        if (is_undefined(self.quantity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.quantity)) show_error($"{_where} :: self.quantity expected number", true);
            buffer_write(_buffer, buffer_s32, self.quantity);
        }

    }
}

/**
 * @func __RevenueCatPurchaseOptions_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.RevenueCatPurchaseOptions}
 * @ignore
 */
function __RevenueCatPurchaseOptions_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new RevenueCatPurchaseOptions();
    with (_inst)
    {
        // field: old_product_id, type: optional<String>
        if (buffer_read(_buffer, buffer_bool))
        {
            buffer_read(_buffer, buffer_u32);
            self.old_product_id = buffer_read(_buffer, buffer_string);
        }
        else
        {
            self.old_product_id = undefined;
        }

        // field: replacement_mode, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.replacement_mode = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.replacement_mode = undefined;
        }

        // field: is_personalized_price, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.is_personalized_price = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.is_personalized_price = undefined;
        }

        // field: quantity, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.quantity = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.quantity = undefined;
        }

    }

    return _inst;
}

// #####################################################################
// # Functions
// #####################################################################

// Skipping function revenuecat_is_supported (no wrapper is required)


// Skipping function revenuecat_get_version (no wrapper is required)


// Skipping function revenuecat_get_last_error (no wrapper is required)


/**
 * @param {Enum.RevenueCatLogLevel} _level
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_set_log_level(_level)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _level, type: enum RevenueCatLogLevel

    if (!is_numeric(_level)) show_error($"{_GMFUNCTION_} :: _level expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _level);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_set_log_level(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Struct.RevenueCatConfiguration} _configuration
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_configure(_configuration)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _configuration, type: struct RevenueCatConfiguration
    if (_configuration.__uid != 3497686513) show_error($"{_GMFUNCTION_} :: _configuration expected RevenueCatConfiguration", true);
    __RevenueCatConfiguration_encode(_configuration, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_configure(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

// Skipping function revenuecat_is_configured (no wrapper is required)


// Skipping function revenuecat_shutdown (no wrapper is required)


// Skipping function revenuecat_get_app_user_id (no wrapper is required)


// Skipping function revenuecat_is_anonymous (no wrapper is required)


/**
 * @returns {Enum.RevenueCatStore}
 */
function revenuecat_get_store()
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_get_store(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {String} _app_user_id
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_log_in(_app_user_id, _callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _app_user_id, type: String
    if (!is_string(_app_user_id)) show_error($"{_GMFUNCTION_} :: _app_user_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_app_user_id));
    buffer_write(__args_buffer__, buffer_string, _app_user_id);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_log_in(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_log_out(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_log_out(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Enum.RevenueCatCacheFetchPolicy} _fetch_policy
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_get_customer_info(_fetch_policy, _callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _fetch_policy, type: enum RevenueCatCacheFetchPolicy

    if (!is_numeric(_fetch_policy)) show_error($"{_GMFUNCTION_} :: _fetch_policy expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _fetch_policy);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_get_customer_info(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_invalidate_customer_info_cache()
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_invalidate_customer_info_cache(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_set_customer_info_listener(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_set_customer_info_listener(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_remove_customer_info_listener()
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_remove_customer_info_listener(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_restore_purchases(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_restore_purchases(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_sync_purchases(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_sync_purchases(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_get_offerings(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_get_offerings(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {String} _placement_id
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_get_current_offering_for_placement(_placement_id, _callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _placement_id, type: String
    if (!is_string(_placement_id)) show_error($"{_GMFUNCTION_} :: _placement_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_placement_id));
    buffer_write(__args_buffer__, buffer_string, _placement_id);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_get_current_offering_for_placement(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_sync_attributes_and_offerings_if_needed(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_sync_attributes_and_offerings_if_needed(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Array[String]} _product_ids
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_get_products(_product_ids, _callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _product_ids, type: String[]
    if (!is_array(_product_ids)) show_error($"{_GMFUNCTION_} :: _product_ids expected array", true);
    var __length__ = array_length(_product_ids);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_string(_product_ids[_i])) show_error($"{_GMFUNCTION_} :: _product_ids[_i] expected string", true);
        buffer_write(__args_buffer__, buffer_u32, string_byte_length(_product_ids[_i]));
        buffer_write(__args_buffer__, buffer_string, _product_ids[_i]);
    }

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_get_products(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {String} _offering_id
 * @param {String} _package_id
 * @param {Struct.RevenueCatPurchaseOptions} _options
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_purchase_package(_offering_id, _package_id, _options, _callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _offering_id, type: String
    if (!is_string(_offering_id)) show_error($"{_GMFUNCTION_} :: _offering_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_offering_id));
    buffer_write(__args_buffer__, buffer_string, _offering_id);

    // param: _package_id, type: String
    if (!is_string(_package_id)) show_error($"{_GMFUNCTION_} :: _package_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_package_id));
    buffer_write(__args_buffer__, buffer_string, _package_id);

    // param: _options, type: optional<struct RevenueCatPurchaseOptions>
    if (is_undefined(_options))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_options.__uid != 601425012) show_error($"{_GMFUNCTION_} :: _options expected RevenueCatPurchaseOptions", true);
        __RevenueCatPurchaseOptions_encode(_options, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_purchase_package(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {String} _product_id
 * @param {Struct.RevenueCatPurchaseOptions} _options
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_purchase_product(_product_id, _options, _callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _product_id, type: String
    if (!is_string(_product_id)) show_error($"{_GMFUNCTION_} :: _product_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_product_id));
    buffer_write(__args_buffer__, buffer_string, _product_id);

    // param: _options, type: optional<struct RevenueCatPurchaseOptions>
    if (is_undefined(_options))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_options.__uid != 601425012) show_error($"{_GMFUNCTION_} :: _options expected RevenueCatPurchaseOptions", true);
        __RevenueCatPurchaseOptions_encode(_options, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_purchase_product(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {String} _product_id
 * @param {String} _option_id
 * @param {Struct.RevenueCatPurchaseOptions} _options
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_purchase_subscription_option(_product_id, _option_id, _options, _callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _product_id, type: String
    if (!is_string(_product_id)) show_error($"{_GMFUNCTION_} :: _product_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_product_id));
    buffer_write(__args_buffer__, buffer_string, _product_id);

    // param: _option_id, type: String
    if (!is_string(_option_id)) show_error($"{_GMFUNCTION_} :: _option_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_option_id));
    buffer_write(__args_buffer__, buffer_string, _option_id);

    // param: _options, type: optional<struct RevenueCatPurchaseOptions>
    if (is_undefined(_options))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_options.__uid != 601425012) show_error($"{_GMFUNCTION_} :: _options expected RevenueCatPurchaseOptions", true);
        __RevenueCatPurchaseOptions_encode(_options, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_purchase_subscription_option(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {String} _key
 * @param {String} _value
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_set_attribute(_key, _value)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _key, type: String
    if (!is_string(_key)) show_error($"{_GMFUNCTION_} :: _key expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_key));
    buffer_write(__args_buffer__, buffer_string, _key);

    // param: _value, type: optional<String>
    if (is_undefined(_value))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (!is_string(_value)) show_error($"{_GMFUNCTION_} :: _value expected string", true);
        buffer_write(__args_buffer__, buffer_u32, string_byte_length(_value));
        buffer_write(__args_buffer__, buffer_string, _value);
    }

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_set_attribute(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Enum.RevenueCatAttribute} _attribute
 * @param {String} _value
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_set_reserved_attribute(_attribute, _value)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _attribute, type: enum RevenueCatAttribute

    if (!is_numeric(_attribute)) show_error($"{_GMFUNCTION_} :: _attribute expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _attribute);

    // param: _value, type: optional<String>
    if (is_undefined(_value))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (!is_string(_value)) show_error($"{_GMFUNCTION_} :: _value expected string", true);
        buffer_write(__args_buffer__, buffer_u32, string_byte_length(_value));
        buffer_write(__args_buffer__, buffer_string, _value);
    }

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_set_reserved_attribute(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_collect_device_identifiers()
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_collect_device_identifiers(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_can_make_payments(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_can_make_payments(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Array[String]} _product_ids
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_check_trial_or_intro_discount_eligibility(_product_ids, _callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _product_ids, type: String[]
    if (!is_array(_product_ids)) show_error($"{_GMFUNCTION_} :: _product_ids expected array", true);
    var __length__ = array_length(_product_ids);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_string(_product_ids[_i])) show_error($"{_GMFUNCTION_} :: _product_ids[_i] expected string", true);
        buffer_write(__args_buffer__, buffer_u32, string_byte_length(_product_ids[_i]));
        buffer_write(__args_buffer__, buffer_string, _product_ids[_i]);
    }

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_check_trial_or_intro_discount_eligibility(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_get_virtual_currencies(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_get_virtual_currencies(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_invalidate_virtual_currencies_cache()
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_invalidate_virtual_currencies_cache(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_get_storefront_country_code(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_get_storefront_country_code(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_show_manage_subscriptions(_callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_show_manage_subscriptions(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_show_in_app_messages()
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_show_in_app_messages(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @param {String} _product_id
 * @param {Function} _callback
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_begin_refund_request(_product_id, _callback)
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMRevenueCat_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _product_id, type: String
    if (!is_string(_product_id)) show_error($"{_GMFUNCTION_} :: _product_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_product_id));
    buffer_write(__args_buffer__, buffer_string, _product_id);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_begin_refund_request(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/**
 * @returns {Enum.RevenueCatStatus}
 */
function revenuecat_present_code_redemption_sheet()
{
    var __available__ = __GMRevenueCat_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __revenuecat_present_code_redemption_sheet(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = buffer_read(__ret_buffer__, buffer_s32);
    return __result__;
}

/// @ignore
function __GMRevenueCat_get_decoders()
{
    static __decoders__ = [
        __RevenueCatConfiguration_decode,
        __RevenueCatPurchaseOptions_decode
    ];
    return __decoders__;
}
/// @ignore
function __GMRevenueCat_get_dispatcher()
{
    static __dispatcher__ = new __GMNativeFunctionDispatcher(__GMRevenueCat_invocation_handler, __GMRevenueCat_get_decoders());
    return __dispatcher__;
}
/// @ignore
function __GMRevenueCat_is_available()
{
    static __available__ = extension_exists("GMRevenueCat");
    return __available__;
}
// #####################################################################
// # Exports
// #####################################################################

#export RevenueCatStatus, RevenueCatErrorCode, RevenueCatLogLevel, RevenueCatCacheFetchPolicy, RevenueCatPurchasesAreCompletedBy, RevenueCatStoreKitVersion, RevenueCatEntitlementVerificationMode, RevenueCatVerificationResult, RevenueCatStore, RevenueCatPeriodType, RevenueCatOwnershipType, RevenueCatPackageType, RevenueCatProductCategory, RevenueCatProductType, RevenueCatPaymentMode, RevenueCatRecurrenceMode, RevenueCatIntroEligibility, RevenueCatRefundRequestStatus, RevenueCatReplacementMode, RevenueCatAttribute, RevenueCatConfiguration, RevenueCatPurchaseOptions, revenuecat_set_log_level, revenuecat_configure, revenuecat_get_store, revenuecat_log_in, revenuecat_log_out, revenuecat_get_customer_info, revenuecat_invalidate_customer_info_cache, revenuecat_set_customer_info_listener, revenuecat_remove_customer_info_listener, revenuecat_restore_purchases, revenuecat_sync_purchases, revenuecat_get_offerings, revenuecat_get_current_offering_for_placement, revenuecat_sync_attributes_and_offerings_if_needed, revenuecat_get_products, revenuecat_purchase_package, revenuecat_purchase_product, revenuecat_purchase_subscription_option, revenuecat_set_attribute, revenuecat_set_reserved_attribute, revenuecat_collect_device_identifiers, revenuecat_can_make_payments, revenuecat_check_trial_or_intro_discount_eligibility, revenuecat_get_virtual_currencies, revenuecat_invalidate_virtual_currencies_cache, revenuecat_get_storefront_country_code, revenuecat_show_manage_subscriptions, revenuecat_show_in_app_messages, revenuecat_begin_refund_request, revenuecat_present_code_redemption_sheet

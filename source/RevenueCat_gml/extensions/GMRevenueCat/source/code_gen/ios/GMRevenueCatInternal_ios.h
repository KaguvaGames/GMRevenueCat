// ##### extgen :: Auto-generated file do not edit!! #####

#pragma once
#import <Foundation/Foundation.h>

#include <cstdint>
#include <string_view>
#include <vector>
#include <array>
#include <optional>
#include "core/GMExtWire.h"

namespace gm_consts
{
}


namespace gm_enums
{
    enum class RevenueCatStatus : std::int32_t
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
    };

    enum class RevenueCatErrorCode : std::int32_t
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
    };

    enum class RevenueCatLogLevel : std::int32_t
    {
        Verbose = 0,
        Debug = 1,
        Info = 2,
        Warn = 3,
        Error = 4
    };

    enum class RevenueCatCacheFetchPolicy : std::int32_t
    {
        CachedOrFetched = 0,
        FetchCurrent = 1,
        NotStaleCachedOrFetched = 2,
        CacheOnly = 3
    };

    enum class RevenueCatPurchasesAreCompletedBy : std::int32_t
    {
        RevenueCat = 0,
        MyApp = 1
    };

    enum class RevenueCatStoreKitVersion : std::int32_t
    {
        Default = 0,
        StoreKit1 = 1,
        StoreKit2 = 2
    };

    enum class RevenueCatEntitlementVerificationMode : std::int32_t
    {
        Disabled = 0,
        Informational = 1
    };

    enum class RevenueCatVerificationResult : std::int32_t
    {
        NotRequested = 0,
        Verified = 1,
        Failed = 2,
        VerifiedOnDevice = 3
    };

    enum class RevenueCatStore : std::int32_t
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
    };

    enum class RevenueCatPeriodType : std::int32_t
    {
        Normal = 0,
        Intro = 1,
        Trial = 2,
        Prepaid = 3
    };

    enum class RevenueCatOwnershipType : std::int32_t
    {
        Purchased = 0,
        FamilyShared = 1,
        Unknown = 2,
        Assigned = 3
    };

    enum class RevenueCatPackageType : std::int32_t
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
    };

    enum class RevenueCatProductCategory : std::int32_t
    {
        Subscription = 0,
        NonSubscription = 1,
        Unknown = 2
    };

    enum class RevenueCatProductType : std::int32_t
    {
        Unknown = -1,
        Consumable = 0,
        NonConsumable = 1,
        NonRenewableSubscription = 2,
        AutoRenewableSubscription = 3
    };

    enum class RevenueCatPaymentMode : std::int32_t
    {
        None = -1,
        PayAsYouGo = 0,
        PayUpFront = 1,
        FreeTrial = 2
    };

    enum class RevenueCatRecurrenceMode : std::int32_t
    {
        Unknown = 0,
        InfiniteRecurring = 1,
        FiniteRecurring = 2,
        NonRecurring = 3
    };

    enum class RevenueCatIntroEligibility : std::int32_t
    {
        Unknown = 0,
        Ineligible = 1,
        Eligible = 2,
        NoIntroOfferExists = 3
    };

    enum class RevenueCatRefundRequestStatus : std::int32_t
    {
        UserCancelled = 0,
        Success = 1,
        Error = 2
    };

    enum class RevenueCatReplacementMode : std::int32_t
    {
        Default = 0,
        WithoutProration = 1,
        WithTimeProration = 2,
        ChargeFullPrice = 3,
        ChargeProratedPrice = 4,
        Deferred = 5
    };

    enum class RevenueCatAttribute : std::int32_t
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
    };

}


namespace gm_structs
{
    struct RevenueCatConfiguration;
    struct RevenueCatPurchaseOptions;

    struct RevenueCatConfiguration
    {
        std::string api_key;
        std::optional<std::string> app_user_id;
        std::optional<std::int32_t> purchases_are_completed_by;
        std::optional<std::int32_t> store_kit_version;
        std::optional<std::int32_t> entitlement_verification_mode;
        std::optional<bool> show_in_app_messages_automatically;
        std::optional<bool> diagnostics_enabled;
        std::optional<bool> pending_transactions_for_prepaid_plans;
        std::optional<std::string> preferred_ui_locale;
    };

    struct RevenueCatPurchaseOptions
    {
        std::optional<std::string> old_product_id;
        std::optional<std::int32_t> replacement_mode;
        std::optional<bool> is_personalized_price;
        std::optional<std::int32_t> quantity;
    };

}

namespace gm::wire::codec
{
    template<>
    inline void writeValue<gm_structs::RevenueCatConfiguration>(gm::byteio::IByteWriter& _buf, const gm_structs::RevenueCatConfiguration& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.api_key);
        gm::wire::codec::writeValue(_buf, obj.app_user_id);
        gm::wire::codec::writeValue(_buf, obj.purchases_are_completed_by);
        gm::wire::codec::writeValue(_buf, obj.store_kit_version);
        gm::wire::codec::writeValue(_buf, obj.entitlement_verification_mode);
        gm::wire::codec::writeValue(_buf, obj.show_in_app_messages_automatically);
        gm::wire::codec::writeValue(_buf, obj.diagnostics_enabled);
        gm::wire::codec::writeValue(_buf, obj.pending_transactions_for_prepaid_plans);
        gm::wire::codec::writeValue(_buf, obj.preferred_ui_locale);
    }

    template<>
    inline gm_structs::RevenueCatConfiguration readValue<gm_structs::RevenueCatConfiguration>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::RevenueCatConfiguration obj;
        obj.api_key = gm::wire::codec::readValue<std::string>(_buf);
        obj.app_user_id = gm::wire::codec::readOptional<std::string>(_buf);
        obj.purchases_are_completed_by = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.store_kit_version = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.entitlement_verification_mode = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.show_in_app_messages_automatically = gm::wire::codec::readOptional<bool>(_buf);
        obj.diagnostics_enabled = gm::wire::codec::readOptional<bool>(_buf);
        obj.pending_transactions_for_prepaid_plans = gm::wire::codec::readOptional<bool>(_buf);
        obj.preferred_ui_locale = gm::wire::codec::readOptional<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::RevenueCatPurchaseOptions>(gm::byteio::IByteWriter& _buf, const gm_structs::RevenueCatPurchaseOptions& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.old_product_id);
        gm::wire::codec::writeValue(_buf, obj.replacement_mode);
        gm::wire::codec::writeValue(_buf, obj.is_personalized_price);
        gm::wire::codec::writeValue(_buf, obj.quantity);
    }

    template<>
    inline gm_structs::RevenueCatPurchaseOptions readValue<gm_structs::RevenueCatPurchaseOptions>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::RevenueCatPurchaseOptions obj;
        obj.old_product_id = gm::wire::codec::readOptional<std::string>(_buf);
        obj.replacement_mode = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.is_personalized_price = gm::wire::codec::readOptional<bool>(_buf);
        obj.quantity = gm::wire::codec::readOptional<std::int32_t>(_buf);
        return obj;
    }

}

namespace gm::wire::details
{
    template<>
    struct gm_struct_traits<gm_structs::RevenueCatConfiguration>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 0;
    };

    template<>
    struct gm_struct_traits<gm_structs::RevenueCatPurchaseOptions>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 1;
    };

}

@protocol GMRevenueCatInterface <NSObject>
- (bool)revenuecat_is_supported;
- (std::string)revenuecat_get_version;
- (std::string)revenuecat_get_last_error;
- (gm_enums::RevenueCatStatus)revenuecat_set_log_level:(gm_enums::RevenueCatLogLevel)level;
- (gm_enums::RevenueCatStatus)revenuecat_configure:(const gm_structs::RevenueCatConfiguration&)configuration;
- (bool)revenuecat_is_configured;
- (void)revenuecat_shutdown;
- (std::string)revenuecat_get_app_user_id;
- (bool)revenuecat_is_anonymous;
- (gm_enums::RevenueCatStore)revenuecat_get_store;
- (gm_enums::RevenueCatStatus)revenuecat_log_in:(std::string_view)app_user_id callback:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_log_out:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_get_customer_info:(gm_enums::RevenueCatCacheFetchPolicy)fetch_policy callback:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_invalidate_customer_info_cache;
- (gm_enums::RevenueCatStatus)revenuecat_set_customer_info_listener:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_remove_customer_info_listener;
- (gm_enums::RevenueCatStatus)revenuecat_restore_purchases:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_sync_purchases:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_get_offerings:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_get_current_offering_for_placement:(std::string_view)placement_id callback:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_sync_attributes_and_offerings_if_needed:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_get_products:(const std::vector<std::string_view>&)product_ids callback:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_purchase_package:(std::string_view)offering_id package_id:(std::string_view)package_id options:(std::optional<gm_structs::RevenueCatPurchaseOptions>)options callback:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_purchase_product:(std::string_view)product_id options:(std::optional<gm_structs::RevenueCatPurchaseOptions>)options callback:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_purchase_subscription_option:(std::string_view)product_id option_id:(std::string_view)option_id options:(std::optional<gm_structs::RevenueCatPurchaseOptions>)options callback:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_set_attribute:(std::string_view)key value:(std::optional<std::string_view>)value;
- (gm_enums::RevenueCatStatus)revenuecat_set_reserved_attribute:(gm_enums::RevenueCatAttribute)attribute value:(std::optional<std::string_view>)value;
- (gm_enums::RevenueCatStatus)revenuecat_collect_device_identifiers;
- (gm_enums::RevenueCatStatus)revenuecat_can_make_payments:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_check_trial_or_intro_discount_eligibility:(const std::vector<std::string_view>&)product_ids callback:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_get_virtual_currencies:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_invalidate_virtual_currencies_cache;
- (gm_enums::RevenueCatStatus)revenuecat_get_storefront_country_code:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_show_manage_subscriptions:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_show_in_app_messages;
- (gm_enums::RevenueCatStatus)revenuecat_begin_refund_request:(std::string_view)product_id callback:(gm::wire::GMFunction)callback;
- (gm_enums::RevenueCatStatus)revenuecat_present_code_redemption_sheet;
@end


@interface GMRevenueCatInternal : NSObject
- (double)__EXT_NATIVE__revenuecat_is_supported;
- (char*)__EXT_NATIVE__revenuecat_get_version;
- (char*)__EXT_NATIVE__revenuecat_get_last_error;
- (double)__EXT_NATIVE__revenuecat_set_log_level:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_configure:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_is_configured;
- (double)__EXT_NATIVE__revenuecat_shutdown;
- (char*)__EXT_NATIVE__revenuecat_get_app_user_id;
- (double)__EXT_NATIVE__revenuecat_is_anonymous;
- (double)__EXT_NATIVE__revenuecat_get_store:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_log_in:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_log_out:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_get_customer_info:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_invalidate_customer_info_cache:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_set_customer_info_listener:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_remove_customer_info_listener:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_restore_purchases:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_sync_purchases:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_get_offerings:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_get_current_offering_for_placement:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_sync_attributes_and_offerings_if_needed:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_get_products:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_purchase_package:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_purchase_product:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_purchase_subscription_option:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_set_attribute:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_set_reserved_attribute:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_collect_device_identifiers:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_can_make_payments:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_check_trial_or_intro_discount_eligibility:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_get_virtual_currencies:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_invalidate_virtual_currencies_cache:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_get_storefront_country_code:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_show_manage_subscriptions:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_show_in_app_messages:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_begin_refund_request:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__revenuecat_present_code_redemption_sheet:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__GMRevenueCat_invocation_handler:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
@end



/**
 * @function_partial revenuecat_is_supported
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial revenuecat_get_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial revenuecat_get_last_error
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial revenuecat_set_log_level
 * @param {Enum.RevenueCatLogLevel} level
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_configure
 * @param {Struct.RevenueCatConfiguration} configuration
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_is_configured
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial revenuecat_shutdown
 * @function_end
 */

/**
 * @function_partial revenuecat_get_app_user_id
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial revenuecat_is_anonymous
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial revenuecat_get_store
 * @returns {Enum.RevenueCatStore}
 * @function_end
 */

/**
 * @function_partial revenuecat_log_in
 * @param {String} app_user_id
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_log_out
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_get_customer_info
 * @param {Enum.RevenueCatCacheFetchPolicy} fetch_policy
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_invalidate_customer_info_cache
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_set_customer_info_listener
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_remove_customer_info_listener
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_restore_purchases
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_sync_purchases
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_get_offerings
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_get_current_offering_for_placement
 * @param {String} placement_id
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_sync_attributes_and_offerings_if_needed
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_get_products
 * @param {Array[String]} product_ids
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_purchase_package
 * @param {String} offering_id
 * @param {String} package_id
 * @param {Struct.RevenueCatPurchaseOptions} [options]
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_purchase_product
 * @param {String} product_id
 * @param {Struct.RevenueCatPurchaseOptions} [options]
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_purchase_subscription_option
 * @param {String} product_id
 * @param {String} option_id
 * @param {Struct.RevenueCatPurchaseOptions} [options]
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_set_attribute
 * @param {String} key
 * @param {String} [value]
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_set_reserved_attribute
 * @param {Enum.RevenueCatAttribute} attribute
 * @param {String} [value]
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_collect_device_identifiers
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_can_make_payments
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_check_trial_or_intro_discount_eligibility
 * @param {Array[String]} product_ids
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_get_virtual_currencies
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_invalidate_virtual_currencies_cache
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_get_storefront_country_code
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_show_manage_subscriptions
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_show_in_app_messages
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_begin_refund_request
 * @param {String} product_id
 * @param {Function} callback
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @function_partial revenuecat_present_code_redemption_sheet
 * @returns {Enum.RevenueCatStatus}
 * @function_end
 */

/**
 * @struct_partial RevenueCatConfiguration
 * @member {String} api_key
 * @member {String} [app_user_id]
 * @member {Real} [purchases_are_completed_by]
 * @member {Real} [store_kit_version]
 * @member {Real} [entitlement_verification_mode]
 * @member {Bool} [show_in_app_messages_automatically]
 * @member {Bool} [diagnostics_enabled]
 * @member {Bool} [pending_transactions_for_prepaid_plans]
 * @member {String} [preferred_ui_locale]
 * @struct_end
 */

/**
 * @struct_partial RevenueCatPurchaseOptions
 * @member {String} [old_product_id]
 * @member {Real} [replacement_mode]
 * @member {Bool} [is_personalized_price]
 * @member {Real} [quantity]
 * @struct_end
 */

/**
 * @enum_partial RevenueCatStatus
 * @member Ok
 * @member NotConfigured
 * @member NotSupported
 * @member InvalidArgument
 * @member Busy
 * @member NoActivity
 * @member AlreadyConfigured
 * @member UnknownPackage
 * @member UnknownProduct
 * @member SdkError
 * @enum_end
 */

/**
 * @enum_partial RevenueCatErrorCode
 * @member None
 * @member Unknown
 * @member PurchaseCancelled
 * @member StoreProblem
 * @member PurchaseNotAllowed
 * @member PurchaseInvalid
 * @member ProductNotAvailableForPurchase
 * @member ProductAlreadyPurchased
 * @member ReceiptAlreadyInUse
 * @member InvalidReceipt
 * @member MissingReceiptFile
 * @member Network
 * @member InvalidCredentials
 * @member UnexpectedBackendResponse
 * @member ReceiptInUseByOtherSubscriber
 * @member InvalidAppUserId
 * @member OperationAlreadyInProgress
 * @member UnknownBackend
 * @member InvalidAppleSubscriptionKey
 * @member Ineligible
 * @member InsufficientPermissions
 * @member PaymentPending
 * @member InvalidSubscriberAttributes
 * @member LogOutAnonymousUser
 * @member Configuration
 * @member Unsupported
 * @member EmptySubscriberAttributes
 * @member ProductDiscountMissingIdentifier
 * @member ProductDiscountMissingSubscriptionGroupIdentifier
 * @member CustomerInfo
 * @member SystemInfo
 * @member BeginRefundRequest
 * @member ProductRequestTimedOut
 * @member ApiEndpointBlocked
 * @member InvalidPromotionalOffer
 * @member OfflineConnection
 * @member FeatureNotAvailableInCustomEntitlementsComputationMode
 * @member SignatureVerificationFailed
 * @member FeatureNotSupportedWithStoreKit1
 * @member InvalidWebPurchaseToken
 * @member PurchaseBelongsToOtherUser
 * @member ExpiredWebPurchaseToken
 * @member TestStoreSimulatedPurchase
 * @enum_end
 */

/**
 * @enum_partial RevenueCatLogLevel
 * @member Verbose
 * @member Debug
 * @member Info
 * @member Warn
 * @member Error
 * @enum_end
 */

/**
 * @enum_partial RevenueCatCacheFetchPolicy
 * @member CachedOrFetched
 * @member FetchCurrent
 * @member NotStaleCachedOrFetched
 * @member CacheOnly
 * @enum_end
 */

/**
 * @enum_partial RevenueCatPurchasesAreCompletedBy
 * @member RevenueCat
 * @member MyApp
 * @enum_end
 */

/**
 * @enum_partial RevenueCatStoreKitVersion
 * @member Default
 * @member StoreKit1
 * @member StoreKit2
 * @enum_end
 */

/**
 * @enum_partial RevenueCatEntitlementVerificationMode
 * @member Disabled
 * @member Informational
 * @enum_end
 */

/**
 * @enum_partial RevenueCatVerificationResult
 * @member NotRequested
 * @member Verified
 * @member Failed
 * @member VerifiedOnDevice
 * @enum_end
 */

/**
 * @enum_partial RevenueCatStore
 * @member AppStore
 * @member MacAppStore
 * @member PlayStore
 * @member Stripe
 * @member Promotional
 * @member UnknownStore
 * @member Amazon
 * @member RcBilling
 * @member External
 * @member Paddle
 * @member TestStore
 * @member Galaxy
 * @member Roku
 * @member PayPal
 * @enum_end
 */

/**
 * @enum_partial RevenueCatPeriodType
 * @member Normal
 * @member Intro
 * @member Trial
 * @member Prepaid
 * @enum_end
 */

/**
 * @enum_partial RevenueCatOwnershipType
 * @member Purchased
 * @member FamilyShared
 * @member Unknown
 * @member Assigned
 * @enum_end
 */

/**
 * @enum_partial RevenueCatPackageType
 * @member Unknown
 * @member Custom
 * @member Lifetime
 * @member Annual
 * @member SixMonth
 * @member ThreeMonth
 * @member TwoMonth
 * @member Monthly
 * @member Weekly
 * @enum_end
 */

/**
 * @enum_partial RevenueCatProductCategory
 * @member Subscription
 * @member NonSubscription
 * @member Unknown
 * @enum_end
 */

/**
 * @enum_partial RevenueCatProductType
 * @member Unknown
 * @member Consumable
 * @member NonConsumable
 * @member NonRenewableSubscription
 * @member AutoRenewableSubscription
 * @enum_end
 */

/**
 * @enum_partial RevenueCatPaymentMode
 * @member None
 * @member PayAsYouGo
 * @member PayUpFront
 * @member FreeTrial
 * @enum_end
 */

/**
 * @enum_partial RevenueCatRecurrenceMode
 * @member Unknown
 * @member InfiniteRecurring
 * @member FiniteRecurring
 * @member NonRecurring
 * @enum_end
 */

/**
 * @enum_partial RevenueCatIntroEligibility
 * @member Unknown
 * @member Ineligible
 * @member Eligible
 * @member NoIntroOfferExists
 * @enum_end
 */

/**
 * @enum_partial RevenueCatRefundRequestStatus
 * @member UserCancelled
 * @member Success
 * @member Error
 * @enum_end
 */

/**
 * @enum_partial RevenueCatReplacementMode
 * @member Default
 * @member WithoutProration
 * @member WithTimeProration
 * @member ChargeFullPrice
 * @member ChargeProratedPrice
 * @member Deferred
 * @enum_end
 */

/**
 * @enum_partial RevenueCatAttribute
 * @member Email
 * @member DisplayName
 * @member PhoneNumber
 * @member PushToken
 * @member AdjustId
 * @member AppsflyerId
 * @member FbAnonymousId
 * @member MparticleId
 * @member OnesignalId
 * @member OnesignalUserId
 * @member AirshipChannelId
 * @member CleverTapId
 * @member MixpanelDistinctId
 * @member FirebaseAppInstanceId
 * @member KochavaDeviceId
 * @member TenjinAnalyticsInstallationId
 * @member PostHogUserId
 * @member AirbridgeDeviceId
 * @member SingularDeviceId
 * @member MediaSource
 * @member Campaign
 * @member AdGroup
 * @member Ad
 * @member Keyword
 * @member Creative
 * @enum_end
 */


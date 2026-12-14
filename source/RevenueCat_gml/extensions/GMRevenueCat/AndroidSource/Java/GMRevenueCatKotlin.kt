package ${YYAndroidPackageName}

// GMRevenueCat on Android: the generated GMRevenueCatInterface implemented over RevenueCat's purchases-android SDK.
//
// Threads: GameMaker calls these methods on its game thread. RevenueCat wants the main thread (configure registers a
// ProcessLifecycleOwner observer; purchase opens Play Billing UI), so every SDK call is posted to the main looper in
// call order. configure waits (up to 5 s) for its main-thread part so its status is real. RevenueCat answers on the
// main thread; each answer goes back to GML through its GMFunction, which ExtensionCore queues for the game thread.
// Every async function calls its callback exactly once, also when it fails before reaching RevenueCat.

import ${YYAndroidPackageName}.GMExtWire.ArrayStream
import ${YYAndroidPackageName}.GMExtWire.GMFunction
import ${YYAndroidPackageName}.GMExtWire.StructStream
import ${YYAndroidPackageName}.enums.*
import ${YYAndroidPackageName}.records.*

import android.app.Activity
import android.os.Handler
import android.os.Looper
import com.revenuecat.purchases.CacheFetchPolicy
import com.revenuecat.purchases.CustomerInfo
import com.revenuecat.purchases.EntitlementInfo
import com.revenuecat.purchases.EntitlementVerificationMode
import com.revenuecat.purchases.LogLevel
import com.revenuecat.purchases.Offering
import com.revenuecat.purchases.Offerings
import com.revenuecat.purchases.OwnershipType
import com.revenuecat.purchases.Package
import com.revenuecat.purchases.PackageType
import com.revenuecat.purchases.PeriodType
import com.revenuecat.purchases.ProductType
import com.revenuecat.purchases.PurchaseParams
import com.revenuecat.purchases.Purchases
import com.revenuecat.purchases.PurchasesAreCompletedBy
import com.revenuecat.purchases.PurchasesConfiguration
import com.revenuecat.purchases.PurchasesError
import com.revenuecat.purchases.PurchasesErrorCode
import com.revenuecat.purchases.Store
import com.revenuecat.purchases.VerificationResult
import com.revenuecat.purchases.interfaces.Callback
import com.revenuecat.purchases.interfaces.GetStoreProductsCallback
import com.revenuecat.purchases.interfaces.GetStorefrontCallback
import com.revenuecat.purchases.interfaces.GetVirtualCurrenciesCallback
import com.revenuecat.purchases.interfaces.LogInCallback
import com.revenuecat.purchases.interfaces.ManageSubscriptionsCallback
import com.revenuecat.purchases.interfaces.PurchaseCallback
import com.revenuecat.purchases.interfaces.ReceiveCustomerInfoCallback
import com.revenuecat.purchases.interfaces.ReceiveOfferingsCallback
import com.revenuecat.purchases.interfaces.SyncAttributesAndOfferingsCallback
import com.revenuecat.purchases.interfaces.SyncPurchasesCallback
import com.revenuecat.purchases.interfaces.UpdatedCustomerInfoListener
import com.revenuecat.purchases.models.OfferPaymentMode
import com.revenuecat.purchases.models.Period
import com.revenuecat.purchases.models.PricingPhase
import com.revenuecat.purchases.models.RecurrenceMode
import com.revenuecat.purchases.models.StoreProduct
import com.revenuecat.purchases.models.StoreReplacementMode
import com.revenuecat.purchases.models.StoreTransaction
import com.revenuecat.purchases.models.SubscriptionOption
import com.revenuecat.purchases.virtualcurrencies.VirtualCurrencies
import org.json.JSONArray
import org.json.JSONObject
import java.util.Date
import java.util.Optional
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean

private const val VERSION = "1.0.0"

// ---------------------------------------------------------------------------------------------------------------------
// Results
// ---------------------------------------------------------------------------------------------------------------------

private object LastError {
    @Volatile private var text: String = ""
    fun set(s: String) { text = s }
    fun get(): String = text
}

private val UNDEFINED: Optional<Double> = Optional.empty()

private fun result(status: RevenueCatStatus, errorCode: Int, message: String, underlying: String): StructStream =
    StructStream()
        .kv("success", status == RevenueCatStatus.Ok)
        .kv("status", status.value())
        .kv("error_code", errorCode)
        .kv("error_message", message)
        .kv("underlying_message", underlying)

private fun okResult(): StructStream {
    LastError.set("")
    return result(RevenueCatStatus.Ok, RevenueCatErrorCode.None.value(), "", "")
}

private fun failResult(status: RevenueCatStatus, message: String): StructStream {
    LastError.set(message)
    return result(status, RevenueCatErrorCode.None.value(), message, "")
}

// RevenueCat's Android codes match iOS's except two, which GML sees with the iOS numbers
private fun errorCodeOf(code: PurchasesErrorCode): Int = when (code) {
    PurchasesErrorCode.CustomerInfoError -> 29
    PurchasesErrorCode.SignatureVerificationError -> 37
    else -> if (code.code in 0..42) code.code else 0
}

private fun errorResult(error: PurchasesError, fn: String): StructStream {
    LastError.set("$fn: ${error.message}")
    return result(RevenueCatStatus.SdkError, errorCodeOf(error.code), error.message, error.underlyingErrorMessage ?: "")
}

// ---------------------------------------------------------------------------------------------------------------------
// Conversions: RevenueCat objects -> GML structs
// ---------------------------------------------------------------------------------------------------------------------

private fun ms(d: Date?): Any = if (d == null) UNDEFINED else d.time.toDouble()
private fun optStr(s: String?): Any = if (s == null) Optional.empty<String>() else s

private fun storeValue(s: Store?): Int = when (s) {
    Store.APP_STORE -> RevenueCatStore.AppStore
    Store.MAC_APP_STORE -> RevenueCatStore.MacAppStore
    Store.PLAY_STORE -> RevenueCatStore.PlayStore
    Store.STRIPE -> RevenueCatStore.Stripe
    Store.PROMOTIONAL -> RevenueCatStore.Promotional
    Store.AMAZON -> RevenueCatStore.Amazon
    Store.RC_BILLING -> RevenueCatStore.RcBilling
    Store.EXTERNAL -> RevenueCatStore.External
    Store.PADDLE -> RevenueCatStore.Paddle
    Store.TEST_STORE -> RevenueCatStore.TestStore
    Store.GALAXY -> RevenueCatStore.Galaxy
    Store.ROKU -> RevenueCatStore.Roku
    Store.PAYPAL -> RevenueCatStore.PayPal
    else -> RevenueCatStore.UnknownStore
}.value()

private fun periodTypeValue(p: PeriodType?): Int = when (p) {
    PeriodType.INTRO -> RevenueCatPeriodType.Intro
    PeriodType.TRIAL -> RevenueCatPeriodType.Trial
    PeriodType.PREPAID -> RevenueCatPeriodType.Prepaid
    else -> RevenueCatPeriodType.Normal
}.value()

private fun ownershipValue(o: OwnershipType?): Int = when (o) {
    OwnershipType.PURCHASED -> RevenueCatOwnershipType.Purchased
    OwnershipType.FAMILY_SHARED -> RevenueCatOwnershipType.FamilyShared
    OwnershipType.ASSIGNED -> RevenueCatOwnershipType.Assigned
    else -> RevenueCatOwnershipType.Unknown
}.value()

private fun verificationValue(v: VerificationResult?): Int = when (v) {
    VerificationResult.VERIFIED -> RevenueCatVerificationResult.Verified
    VerificationResult.VERIFIED_ON_DEVICE -> RevenueCatVerificationResult.VerifiedOnDevice
    VerificationResult.FAILED -> RevenueCatVerificationResult.Failed
    else -> RevenueCatVerificationResult.NotRequested
}.value()

private fun packageTypeValue(t: PackageType?): Int = when (t) {
    PackageType.CUSTOM -> RevenueCatPackageType.Custom
    PackageType.LIFETIME -> RevenueCatPackageType.Lifetime
    PackageType.ANNUAL -> RevenueCatPackageType.Annual
    PackageType.SIX_MONTH -> RevenueCatPackageType.SixMonth
    PackageType.THREE_MONTH -> RevenueCatPackageType.ThreeMonth
    PackageType.TWO_MONTH -> RevenueCatPackageType.TwoMonth
    PackageType.MONTHLY -> RevenueCatPackageType.Monthly
    PackageType.WEEKLY -> RevenueCatPackageType.Weekly
    else -> RevenueCatPackageType.Unknown
}.value()

private fun paymentModeValue(m: OfferPaymentMode?): Int = when (m) {
    OfferPaymentMode.DISCOUNTED_RECURRING_PAYMENT -> RevenueCatPaymentMode.PayAsYouGo
    OfferPaymentMode.SINGLE_PAYMENT -> RevenueCatPaymentMode.PayUpFront
    OfferPaymentMode.FREE_TRIAL -> RevenueCatPaymentMode.FreeTrial
    else -> RevenueCatPaymentMode.None
}.value()

private fun recurrenceValue(r: RecurrenceMode?): Int = when (r) {
    RecurrenceMode.INFINITE_RECURRING -> RevenueCatRecurrenceMode.InfiniteRecurring
    RecurrenceMode.FINITE_RECURRING -> RevenueCatRecurrenceMode.FiniteRecurring
    RecurrenceMode.NON_RECURRING -> RevenueCatRecurrenceMode.NonRecurring
    else -> RevenueCatRecurrenceMode.Unknown
}.value()

private fun iso(p: Period?): String = p?.iso8601 ?: ""

private fun stringArray(items: Collection<String>): ArrayStream {
    val a = ArrayStream()
    for (s in items.sorted()) a.add(s)
    return a
}

// JSON-like values (offering metadata): Map / List / JSONObject / JSONArray / String / Number / Boolean / null
private fun jsonValue(v: Any?): Any = when (v) {
    null, JSONObject.NULL -> UNDEFINED
    is String -> v
    is Boolean -> v
    is Number -> v.toDouble()
    is Map<*, *> -> StructStream().also { s -> for ((k, e) in v) if (k is String) s.kv(k, jsonValue(e)) }
    is JSONObject -> StructStream().also { s -> for (k in v.keys()) s.kv(k, jsonValue(v.opt(k))) }
    is List<*> -> ArrayStream().also { a -> for (e in v) a.add(jsonValue(e)) }
    is JSONArray -> ArrayStream().also { a -> for (i in 0 until v.length()) a.add(jsonValue(v.opt(i))) }
    else -> v.toString()
}

private fun entitlementStruct(e: EntitlementInfo): StructStream = StructStream()
    .kv("identifier", e.identifier)
    .kv("is_active", e.isActive)
    .kv("will_renew", e.willRenew)
    .kv("period_type", periodTypeValue(e.periodType))
    .kv("latest_purchase_date_ms", ms(e.latestPurchaseDate))
    .kv("original_purchase_date_ms", ms(e.originalPurchaseDate))
    .kv("expiration_date_ms", ms(e.expirationDate))
    .kv("store", storeValue(e.store))
    .kv("product_identifier", e.productIdentifier)
    .kv("product_plan_identifier", optStr(e.productPlanIdentifier))
    .kv("is_sandbox", e.isSandbox)
    .kv("unsubscribe_detected_at_ms", ms(e.unsubscribeDetectedAt))
    .kv("billing_issue_detected_at_ms", ms(e.billingIssueDetectedAt))
    .kv("ownership_type", ownershipValue(e.ownershipType))
    .kv("verification", verificationValue(e.verification))

private fun entitlementMap(m: Map<String, EntitlementInfo>): StructStream {
    val s = StructStream()
    for (k in m.keys.sorted()) s.kv(k, entitlementStruct(m.getValue(k)))
    return s
}

private fun customerInfoStruct(c: CustomerInfo): StructStream {
    val s = StructStream()
        .kv("original_app_user_id", c.originalAppUserId)
        .kv("first_seen_ms", ms(c.firstSeen))
        .kv("request_date_ms", ms(c.requestDate))
        .kv("original_purchase_date_ms", ms(c.originalPurchaseDate))
        .kv("latest_expiration_date_ms", ms(c.latestExpirationDate))
        .kv("management_url", optStr(c.managementURL?.toString()))
        .kv("active_subscriptions", stringArray(c.activeSubscriptions))
        .kv("all_purchased_product_ids", stringArray(c.allPurchasedProductIds))

    s.kv("entitlements", StructStream()
        .kv("all", entitlementMap(c.entitlements.all))
        .kv("active", entitlementMap(c.entitlements.active))
        .kv("verification", verificationValue(c.entitlements.verification)))

    val exp = StructStream()
    for (k in c.allExpirationDatesByProduct.keys.sorted()) exp.kv(k, ms(c.allExpirationDatesByProduct[k]))
    s.kv("all_expiration_dates_ms", exp)
    val pur = StructStream()
    for (k in c.allPurchaseDatesByProduct.keys.sorted()) pur.kv(k, ms(c.allPurchaseDatesByProduct[k]))
    s.kv("all_purchase_dates_ms", pur)

    val txs = ArrayStream()
    for (t in c.nonSubscriptionTransactions) {
        txs.add(StructStream()
            .kv("transaction_identifier", t.transactionIdentifier)
            .kv("store_transaction_identifier", t.storeTransactionId ?: "")
            .kv("product_identifier", t.productIdentifier)
            .kv("purchase_date_ms", ms(t.purchaseDate))
            .kv("store", storeValue(t.store))
            .kv("is_sandbox", t.isSandbox))
    }
    s.kv("non_subscription_transactions", txs)

    val subs = StructStream()
    val byId = c.subscriptionsByProductIdentifier
    for (k in byId.keys.sorted()) {
        val i = byId.getValue(k)
        subs.kv(k, StructStream()
            .kv("product_identifier", i.productIdentifier)
            .kv("product_plan_identifier", optStr(i.productPlanIdentifier))
            .kv("purchase_date_ms", ms(i.purchaseDate))
            .kv("original_purchase_date_ms", ms(i.originalPurchaseDate))
            .kv("expires_date_ms", ms(i.expiresDate))
            .kv("store", storeValue(i.store))
            .kv("is_active", i.isActive)
            .kv("will_renew", i.willRenew)
            .kv("is_sandbox", i.isSandbox)
            .kv("period_type", periodTypeValue(i.periodType))
            .kv("ownership_type", ownershipValue(i.ownershipType))
            .kv("unsubscribe_detected_at_ms", ms(i.unsubscribeDetectedAt))
            .kv("billing_issues_detected_at_ms", ms(i.billingIssuesDetectedAt))
            .kv("grace_period_expires_date_ms", ms(i.gracePeriodExpiresDate))
            .kv("refunded_at_ms", ms(i.refundedAt))
            .kv("store_transaction_id", optStr(i.storeTransactionId)))
    }
    s.kv("subscriptions", subs)
    return s
}

private fun pricingPhaseStruct(p: PricingPhase): StructStream = StructStream()
    .kv("price", p.price.amountMicros / 1_000_000.0)
    .kv("price_string", p.price.formatted)
    .kv("price_amount_micros", p.price.amountMicros.toDouble())
    .kv("currency_code", p.price.currencyCode)
    .kv("billing_period", iso(p.billingPeriod))
    .kv("billing_cycle_count", p.billingCycleCount ?: 0)
    .kv("recurrence_mode", recurrenceValue(p.recurrenceMode))
    .kv("payment_mode", paymentModeValue(p.offerPaymentMode))

private fun subscriptionOptionStruct(o: SubscriptionOption): StructStream {
    val phases = ArrayStream()
    for (p in o.pricingPhases) phases.add(pricingPhaseStruct(p))
    val tags = ArrayStream()
    for (t in o.tags) tags.add(t)
    return StructStream()
        .kv("id", o.id)
        .kv("tags", tags)
        .kv("is_base_plan", o.isBasePlan)
        .kv("is_prepaid", o.isPrepaid)
        .kv("billing_period", iso(o.billingPeriod))
        .kv("pricing_phases", phases)
}

// Google's intro offer of the default option, in the shape iOS uses for introductoryDiscount
private fun introStruct(o: SubscriptionOption?): Any {
    if (o == null) return UNDEFINED
    val phase = o.freePhase ?: o.introPhase ?: return UNDEFINED
    return StructStream()
        .kv("identifier", o.id)
        .kv("price", phase.price.amountMicros / 1_000_000.0)
        .kv("price_string", phase.price.formatted)
        .kv("payment_mode", paymentModeValue(phase.offerPaymentMode))
        .kv("period", iso(phase.billingPeriod))
        .kv("cycles", phase.billingCycleCount ?: 1)
}

private fun productStruct(p: StoreProduct): StructStream {
    val options = ArrayStream()
    p.subscriptionOptions?.forEach { options.add(subscriptionOptionStruct(it)) }
    return StructStream()
        .kv("identifier", p.id)
        .kv("title", p.title)
        .kv("description", p.description)
        .kv("price", p.price.amountMicros / 1_000_000.0)
        .kv("price_string", p.price.formatted)
        .kv("currency_code", p.price.currencyCode)
        .kv("price_amount_micros", p.price.amountMicros.toDouble())
        .kv("category", when (p.type) {
            ProductType.SUBS -> RevenueCatProductCategory.Subscription
            ProductType.INAPP -> RevenueCatProductCategory.NonSubscription
            else -> RevenueCatProductCategory.Unknown
        }.value())
        // Play doesn't tell consumable from non-consumable: that's the game's own setting
        .kv("product_type", (if (p.type == ProductType.SUBS) RevenueCatProductType.AutoRenewableSubscription else RevenueCatProductType.Unknown).value())
        .kv("subscription_period", iso(p.period))
        .kv("subscription_group_identifier", Optional.empty<String>())
        .kv("is_family_shareable", false)
        .kv("intro_price", introStruct(p.defaultOption))
        .kv("discounts", ArrayStream())
        .kv("subscription_options", options)
        .kv("default_option_id", optStr(p.defaultOption?.id))
}

private fun packageStruct(p: Package): StructStream = StructStream()
    .kv("identifier", p.identifier)
    .kv("package_type", packageTypeValue(p.packageType))
    .kv("offering_identifier", p.presentedOfferingContext.offeringIdentifier)
    .kv("product", productStruct(p.product))
    .kv("web_checkout_url", optStr(p.webCheckoutURL?.toString()))

private fun offeringStruct(o: Offering): StructStream {
    val pk = ArrayStream()
    for (p in o.availablePackages) pk.add(packageStruct(p))
    return StructStream()
        .kv("identifier", o.identifier)
        .kv("server_description", o.serverDescription)
        .kv("metadata", jsonValue(o.metadata))
        .kv("packages", pk)
        .kv("web_checkout_url", optStr(o.webCheckoutURL?.toString()))
}

private fun offeringsStruct(o: Offerings): StructStream {
    val all = StructStream()
    for (k in o.all.keys.sorted()) all.kv(k, offeringStruct(o.all.getValue(k)))
    val current: Any = o.current?.let { offeringStruct(it) } ?: UNDEFINED
    return StructStream()
        .kv("current", current)
        .kv("all", all)
}

private fun transactionStruct(t: StoreTransaction): StructStream = StructStream()
    .kv("transaction_identifier", t.orderId ?: t.purchaseToken)
    .kv("product_identifier", t.productIds.firstOrNull() ?: "")
    .kv("purchase_date_ms", t.purchaseTime.toDouble())
    .kv("quantity", 1)
    .kv("purchase_token", t.purchaseToken)

// ---------------------------------------------------------------------------------------------------------------------
// GMRevenueCatInterface
// ---------------------------------------------------------------------------------------------------------------------

class GMRevenueCatKotlin : GMRevenueCatInterface {

    private val main = Handler(Looper.getMainLooper())
    private val lock = Any()

    @Volatile private var configured = false
    private val purchaseBusy = AtomicBoolean(false)
    private val restoreBusy = AtomicBoolean(false)

    // guarded by lock
    private var listener: GMFunction? = null
    private var pendingInfo: StructStream? = null
    private var offerings: Offerings? = null
    private val products = HashMap<String, StoreProduct>()

    private fun onMain(block: () -> Unit) {
        main.post {
            try {
                block()
            } catch (t: Throwable) {
                LastError.set("GMRevenueCat: ${t.javaClass.simpleName}: ${t.message}")
                android.util.Log.e("yoyo", "GMRevenueCat: exception on the main thread", t)
            }
        }
    }

    private fun activity(): Activity? = RunnerActivity.CurrentActivity

    private fun isReady(): Boolean = configured && Purchases.isConfigured

    private fun fail(fn: String, status: RevenueCatStatus, what: String, cb: GMFunction? = null,
                     extra: (StructStream) -> Unit = {}): RevenueCatStatus {
        val r = failResult(status, "$fn: $what")
        extra(r)
        cb?.call(r)
        return status
    }

    private fun notConfigured(fn: String, cb: GMFunction? = null, extra: (StructStream) -> Unit = {}): RevenueCatStatus =
        fail(fn, RevenueCatStatus.NotConfigured, "call revenuecat_configure first", cb, extra)

    private fun rememberProducts(list: Collection<StoreProduct>) {
        synchronized(lock) { for (p in list) products[p.id] = p }
    }

    private fun rememberOfferings(o: Offerings) {
        val list = ArrayList<StoreProduct>()
        for (off in o.all.values) for (p in off.availablePackages) list.add(p.product)
        rememberProducts(list)
        synchronized(lock) { offerings = o }
    }

    private fun deliverCustomerInfo(info: CustomerInfo) {
        val s = customerInfoStruct(info)
        val l = synchronized(lock) {
            if (listener == null) pendingInfo = s
            listener
        }
        l?.call(s)
    }

    private fun customerInfoCallback(fn: String, cb: GMFunction, after: () -> Unit = {}) = object : ReceiveCustomerInfoCallback {
        override fun onReceived(customerInfo: CustomerInfo) {
            after()
            cb.call(okResult().kv("customer_info", customerInfoStruct(customerInfo)))
        }

        override fun onError(error: PurchasesError) {
            after()
            cb.call(errorResult(error, fn).kv("customer_info", UNDEFINED))
        }
    }

    private fun offeringsAnswer(fn: String, cb: GMFunction, o: Offerings?, error: PurchasesError?) {
        if (error != null || o == null) {
            val r = if (error != null) errorResult(error, fn) else failResult(RevenueCatStatus.SdkError, "$fn: no offerings")
            cb.call(r.kv("offerings", UNDEFINED))
            return
        }
        rememberOfferings(o)
        cb.call(okResult().kv("offerings", offeringsStruct(o)))
    }

    // ------------------------------------------------------------------------------------------------ setup

    override fun revenuecat_is_supported(): Boolean = true

    override fun revenuecat_get_version(): String =
        "GMRevenueCat $VERSION (RevenueCat SDK ${Purchases.frameworkVersion}, Android)"

    override fun revenuecat_get_last_error(): String = LastError.get()

    override fun revenuecat_set_log_level(level: RevenueCatLogLevel?): RevenueCatStatus {
        Purchases.logLevel = when (level) {
            RevenueCatLogLevel.Verbose -> LogLevel.VERBOSE
            RevenueCatLogLevel.Debug -> LogLevel.DEBUG
            RevenueCatLogLevel.Info -> LogLevel.INFO
            RevenueCatLogLevel.Warn -> LogLevel.WARN
            RevenueCatLogLevel.Error -> LogLevel.ERROR
            null -> return fail("revenuecat_set_log_level", RevenueCatStatus.InvalidArgument, "level must be a RevenueCatLogLevel")
        }
        LastError.set("")
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_configure(configuration: RevenueCatConfiguration): RevenueCatStatus {
        val fn = "revenuecat_configure"
        val c = configuration
        if (c.api_key().isEmpty()) return fail(fn, RevenueCatStatus.InvalidArgument, "api_key is empty")
        if (configured || Purchases.isConfigured) return fail(fn, RevenueCatStatus.AlreadyConfigured, "RevenueCat is already configured")
        val by = c.purchases_are_completed_by().orElse(0)
        if (by !in 0..1) return fail(fn, RevenueCatStatus.InvalidArgument, "purchases_are_completed_by must be a RevenueCatPurchasesAreCompletedBy")
        val skv = c.store_kit_version().orElse(0)
        if (skv !in 0..2) return fail(fn, RevenueCatStatus.InvalidArgument, "store_kit_version must be a RevenueCatStoreKitVersion")
        val evm = c.entitlement_verification_mode().orElse(0)
        if (evm !in 0..1) return fail(fn, RevenueCatStatus.InvalidArgument, "entitlement_verification_mode must be a RevenueCatEntitlementVerificationMode")
        val act = activity() ?: return fail(fn, RevenueCatStatus.NoActivity, "no Android activity yet")

        val builder = PurchasesConfiguration.Builder(act.applicationContext, c.api_key())
        c.app_user_id().filter { it.isNotEmpty() }.ifPresent { builder.appUserID(it) }
        if (by == 1) builder.purchasesAreCompletedBy(PurchasesAreCompletedBy.MY_APP)
        if (evm == 1) builder.entitlementVerificationMode(EntitlementVerificationMode.INFORMATIONAL)
        c.show_in_app_messages_automatically().ifPresent { builder.showInAppMessagesAutomatically(it) }
        c.diagnostics_enabled().ifPresent { builder.diagnosticsEnabled(it) }
        c.pending_transactions_for_prepaid_plans().ifPresent { builder.pendingTransactionsForPrepaidPlansEnabled(it) }
        c.preferred_ui_locale().filter { it.isNotEmpty() }.ifPresent { builder.preferredUILocaleOverride(it) }

        // Purchases.configure must run on the main thread; wait for it so the status is real
        var status = RevenueCatStatus.SdkError
        var message = "$fn: timed out waiting for the main thread"
        val done = CountDownLatch(1)
        val work = Runnable {
            try {
                val p = Purchases.configure(builder.build())
                p.updatedCustomerInfoListener = object : UpdatedCustomerInfoListener {
                    override fun onReceived(customerInfo: CustomerInfo) = deliverCustomerInfo(customerInfo)
                }
                configured = true
                status = RevenueCatStatus.Ok
                message = ""
            } catch (t: Throwable) {
                message = "$fn: ${t.javaClass.simpleName}: ${t.message}"
            } finally {
                done.countDown()
            }
        }
        if (Looper.myLooper() == Looper.getMainLooper()) work.run() else main.post(work)
        done.await(5, TimeUnit.SECONDS)
        LastError.set(message)
        return status
    }

    override fun revenuecat_is_configured(): Boolean = isReady()

    override fun revenuecat_shutdown() {
        // Purchases stays configured (as on iOS): only drop what calls back into GML
        synchronized(lock) {
            listener = null
            pendingInfo = null
        }
    }

    // ------------------------------------------------------------------------------------------------ identity

    override fun revenuecat_get_app_user_id(): String = if (isReady()) Purchases.sharedInstance.appUserID else ""

    override fun revenuecat_is_anonymous(): Boolean = isReady() && Purchases.sharedInstance.isAnonymous

    override fun revenuecat_get_store(): RevenueCatStore {
        if (!isReady()) return RevenueCatStore.UnknownStore
        return RevenueCatStore.from(storeValue(Purchases.sharedInstance.store)) ?: RevenueCatStore.UnknownStore
    }

    override fun revenuecat_log_in(app_user_id: String, callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_log_in"
        val extra: (StructStream) -> Unit = { it.kv("customer_info", UNDEFINED).kv("created", false) }
        if (app_user_id.isEmpty()) return fail(fn, RevenueCatStatus.InvalidArgument, "app_user_id is empty", callback, extra)
        if (!isReady()) return notConfigured(fn, callback, extra)
        onMain {
            Purchases.sharedInstance.logIn(app_user_id, object : LogInCallback {
                override fun onReceived(customerInfo: CustomerInfo, created: Boolean) {
                    callback.call(okResult().kv("customer_info", customerInfoStruct(customerInfo)).kv("created", created))
                }

                override fun onError(error: PurchasesError) {
                    callback.call(errorResult(error, fn).kv("customer_info", UNDEFINED).kv("created", false))
                }
            })
        }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_log_out(callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_log_out"
        if (!isReady()) return notConfigured(fn, callback) { it.kv("customer_info", UNDEFINED) }
        onMain { Purchases.sharedInstance.logOut(customerInfoCallback(fn, callback)) }
        return RevenueCatStatus.Ok
    }

    // ------------------------------------------------------------------------------------------------ customer info

    override fun revenuecat_get_customer_info(fetch_policy: RevenueCatCacheFetchPolicy?, callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_get_customer_info"
        val extra: (StructStream) -> Unit = { it.kv("customer_info", UNDEFINED) }
        val policy = when (fetch_policy) {
            RevenueCatCacheFetchPolicy.CachedOrFetched -> CacheFetchPolicy.CACHED_OR_FETCHED
            RevenueCatCacheFetchPolicy.FetchCurrent -> CacheFetchPolicy.FETCH_CURRENT
            RevenueCatCacheFetchPolicy.NotStaleCachedOrFetched -> CacheFetchPolicy.NOT_STALE_CACHED_OR_CURRENT
            RevenueCatCacheFetchPolicy.CacheOnly -> CacheFetchPolicy.CACHE_ONLY
            null -> return fail(fn, RevenueCatStatus.InvalidArgument, "fetch_policy must be a RevenueCatCacheFetchPolicy", callback, extra)
        }
        if (!isReady()) return notConfigured(fn, callback, extra)
        onMain { Purchases.sharedInstance.getCustomerInfo(policy, customerInfoCallback(fn, callback)) }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_invalidate_customer_info_cache(): RevenueCatStatus {
        if (!isReady()) return notConfigured("revenuecat_invalidate_customer_info_cache")
        onMain { Purchases.sharedInstance.invalidateCustomerInfoCache() }
        LastError.set("")
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_set_customer_info_listener(callback: GMFunction): RevenueCatStatus {
        val pending = synchronized(lock) {
            listener = callback
            val p = pendingInfo
            pendingInfo = null
            p
        }
        if (pending != null) callback.call(pending)
        LastError.set("")
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_remove_customer_info_listener(): RevenueCatStatus {
        synchronized(lock) { listener = null }
        LastError.set("")
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_restore_purchases(callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_restore_purchases"
        val extra: (StructStream) -> Unit = { it.kv("customer_info", UNDEFINED) }
        if (!isReady()) return notConfigured(fn, callback, extra)
        if (!restoreBusy.compareAndSet(false, true)) return fail(fn, RevenueCatStatus.Busy, "a restore is already running", callback, extra)
        onMain {
            try {
                Purchases.sharedInstance.restorePurchases(customerInfoCallback(fn, callback) { restoreBusy.set(false) })
            } catch (t: Throwable) {
                restoreBusy.set(false)
                callback.call(failResult(RevenueCatStatus.SdkError, "$fn: ${t.message}").kv("customer_info", UNDEFINED))
            }
        }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_sync_purchases(callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_sync_purchases"
        if (!isReady()) return notConfigured(fn, callback) { it.kv("customer_info", UNDEFINED) }
        onMain {
            Purchases.sharedInstance.syncPurchases(object : SyncPurchasesCallback {
                override fun onSuccess(customerInfo: CustomerInfo) {
                    callback.call(okResult().kv("customer_info", customerInfoStruct(customerInfo)))
                }

                override fun onError(error: PurchasesError) {
                    callback.call(errorResult(error, fn).kv("customer_info", UNDEFINED))
                }
            })
        }
        return RevenueCatStatus.Ok
    }

    // ------------------------------------------------------------------------------------------------ offerings and products

    override fun revenuecat_get_offerings(callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_get_offerings"
        if (!isReady()) return notConfigured(fn, callback) { it.kv("offerings", UNDEFINED) }
        onMain {
            Purchases.sharedInstance.getOfferings(object : ReceiveOfferingsCallback {
                override fun onReceived(offerings: Offerings) = offeringsAnswer(fn, callback, offerings, null)
                override fun onError(error: PurchasesError) = offeringsAnswer(fn, callback, null, error)
            })
        }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_get_current_offering_for_placement(placement_id: String, callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_get_current_offering_for_placement"
        val extra: (StructStream) -> Unit = { it.kv("offering", UNDEFINED) }
        if (placement_id.isEmpty()) return fail(fn, RevenueCatStatus.InvalidArgument, "placement_id is empty", callback, extra)
        if (!isReady()) return notConfigured(fn, callback, extra)
        onMain {
            Purchases.sharedInstance.getOfferings(object : ReceiveOfferingsCallback {
                override fun onReceived(offerings: Offerings) {
                    rememberOfferings(offerings)
                    val o = offerings.getCurrentOfferingForPlacement(placement_id)
                    val v: Any = o?.let { offeringStruct(it) } ?: UNDEFINED
                    callback.call(okResult().kv("offering", v))
                }

                override fun onError(error: PurchasesError) {
                    callback.call(errorResult(error, fn).kv("offering", UNDEFINED))
                }
            })
        }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_sync_attributes_and_offerings_if_needed(callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_sync_attributes_and_offerings_if_needed"
        if (!isReady()) return notConfigured(fn, callback) { it.kv("offerings", UNDEFINED) }
        onMain {
            Purchases.sharedInstance.syncAttributesAndOfferingsIfNeeded(object : SyncAttributesAndOfferingsCallback {
                override fun onSuccess(offerings: Offerings) = offeringsAnswer(fn, callback, offerings, null)
                override fun onError(error: PurchasesError) = offeringsAnswer(fn, callback, null, error)
            })
        }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_get_products(product_ids: List<String>, callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_get_products"
        val extra: (StructStream) -> Unit = { it.kv("products", ArrayStream()) }
        if (product_ids.isEmpty()) return fail(fn, RevenueCatStatus.InvalidArgument, "product_ids is empty", callback, extra)
        if (product_ids.any { it.isEmpty() }) return fail(fn, RevenueCatStatus.InvalidArgument, "product_ids holds an empty id", callback, extra)
        if (!isReady()) return notConfigured(fn, callback, extra)
        val ids = ArrayList(product_ids)
        onMain {
            Purchases.sharedInstance.getProducts(ids, object : GetStoreProductsCallback {
                override fun onReceived(storeProducts: List<StoreProduct>) {
                    rememberProducts(storeProducts)
                    val a = ArrayStream()
                    for (p in storeProducts) a.add(productStruct(p))
                    callback.call(okResult().kv("products", a))
                }

                override fun onError(error: PurchasesError) {
                    callback.call(errorResult(error, fn).kv("products", ArrayStream()))
                }
            })
        }
        return RevenueCatStatus.Ok
    }

    // ------------------------------------------------------------------------------------------------ purchases

    private fun purchaseExtra(r: StructStream, tx: StoreTransaction?, info: CustomerInfo?, cancelled: Boolean): StructStream {
        val i: Any = info?.let { customerInfoStruct(it) } ?: UNDEFINED
        val t: Any = tx?.let { transactionStruct(it) } ?: UNDEFINED
        return r.kv("customer_info", i).kv("transaction", t).kv("user_cancelled", cancelled)
    }

    private fun purchaseFail(fn: String, status: RevenueCatStatus, what: String, cb: GMFunction): RevenueCatStatus =
        fail(fn, status, what, cb) { purchaseExtra(it, null, null, false) }

    // Applies the Android purchase options; returns an error text when one is invalid (quantity is iOS-only)
    private fun applyOptions(b: PurchaseParams.Builder, options: Optional<RevenueCatPurchaseOptions>?): String? {
        val o = options?.orElse(null) ?: return null
        o.old_product_id().filter { it.isNotEmpty() }.ifPresent { b.oldProductId(it) }
        when (o.replacement_mode().orElse(0)) {
            0 -> {}
            1 -> b.replacementMode(StoreReplacementMode.WITHOUT_PRORATION)
            2 -> b.replacementMode(StoreReplacementMode.WITH_TIME_PRORATION)
            3 -> b.replacementMode(StoreReplacementMode.CHARGE_FULL_PRICE)
            4 -> b.replacementMode(StoreReplacementMode.CHARGE_PRORATED_PRICE)
            5 -> b.replacementMode(StoreReplacementMode.DEFERRED)
            else -> return "replacement_mode must be a RevenueCatReplacementMode"
        }
        o.is_personalized_price().ifPresent { b.isPersonalizedPrice(it) }
        return null
    }

    // Starts one purchase (refused while another runs); the callback always fires once
    private fun startPurchase(fn: String, cb: GMFunction, makeBuilder: (Activity) -> PurchaseParams.Builder,
                              options: Optional<RevenueCatPurchaseOptions>?): RevenueCatStatus {
        val act = activity() ?: return purchaseFail(fn, RevenueCatStatus.NoActivity, "no Android activity", cb)
        val b = makeBuilder(act)
        val bad = applyOptions(b, options)
        if (bad != null) return purchaseFail(fn, RevenueCatStatus.InvalidArgument, bad, cb)
        if (!purchaseBusy.compareAndSet(false, true)) return purchaseFail(fn, RevenueCatStatus.Busy, "a purchase is already running", cb)
        onMain {
            try {
                Purchases.sharedInstance.purchase(b.build(), object : PurchaseCallback {
                    override fun onCompleted(storeTransaction: StoreTransaction, customerInfo: CustomerInfo) {
                        purchaseBusy.set(false)
                        cb.call(purchaseExtra(okResult(), storeTransaction, customerInfo, false))
                    }

                    override fun onError(error: PurchasesError, userCancelled: Boolean) {
                        purchaseBusy.set(false)
                        cb.call(purchaseExtra(errorResult(error, fn), null, null, userCancelled))
                    }
                })
            } catch (t: Throwable) {
                purchaseBusy.set(false)
                cb.call(purchaseExtra(failResult(RevenueCatStatus.SdkError, "$fn: ${t.message}"), null, null, false))
            }
        }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_purchase_package(offering_id: String, package_id: String, options: Optional<RevenueCatPurchaseOptions>?,
                                             callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_purchase_package"
        if (offering_id.isEmpty()) return purchaseFail(fn, RevenueCatStatus.InvalidArgument, "offering_id is empty", callback)
        if (package_id.isEmpty()) return purchaseFail(fn, RevenueCatStatus.InvalidArgument, "package_id is empty", callback)
        if (!isReady()) return purchaseFail(fn, RevenueCatStatus.NotConfigured, "call revenuecat_configure first", callback)
        val pkg = synchronized(lock) { offerings?.getOffering(offering_id)?.availablePackages?.firstOrNull { it.identifier == package_id } }
            ?: return purchaseFail(fn, RevenueCatStatus.UnknownPackage,
                "no package '$package_id' in offering '$offering_id' (call revenuecat_get_offerings first)", callback)
        return startPurchase(fn, callback, { PurchaseParams.Builder(it, pkg) }, options)
    }

    override fun revenuecat_purchase_product(product_id: String, options: Optional<RevenueCatPurchaseOptions>?,
                                             callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_purchase_product"
        if (product_id.isEmpty()) return purchaseFail(fn, RevenueCatStatus.InvalidArgument, "product_id is empty", callback)
        if (!isReady()) return purchaseFail(fn, RevenueCatStatus.NotConfigured, "call revenuecat_configure first", callback)
        val product = synchronized(lock) { products[product_id] }
            ?: return purchaseFail(fn, RevenueCatStatus.UnknownProduct,
                "product '$product_id' was not fetched (call revenuecat_get_products or revenuecat_get_offerings first)", callback)
        return startPurchase(fn, callback, { PurchaseParams.Builder(it, product) }, options)
    }

    override fun revenuecat_purchase_subscription_option(product_id: String, option_id: String, options: Optional<RevenueCatPurchaseOptions>?,
                                                         callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_purchase_subscription_option"
        if (product_id.isEmpty()) return purchaseFail(fn, RevenueCatStatus.InvalidArgument, "product_id is empty", callback)
        if (option_id.isEmpty()) return purchaseFail(fn, RevenueCatStatus.InvalidArgument, "option_id is empty", callback)
        if (!isReady()) return purchaseFail(fn, RevenueCatStatus.NotConfigured, "call revenuecat_configure first", callback)
        val product = synchronized(lock) { products[product_id] }
            ?: return purchaseFail(fn, RevenueCatStatus.UnknownProduct,
                "product '$product_id' was not fetched (call revenuecat_get_products or revenuecat_get_offerings first)", callback)
        val option = product.subscriptionOptions?.firstOrNull { it.id == option_id }
            ?: return purchaseFail(fn, RevenueCatStatus.UnknownProduct, "product '$product_id' has no subscription option '$option_id'", callback)
        return startPurchase(fn, callback, { PurchaseParams.Builder(it, option) }, options)
    }

    // ------------------------------------------------------------------------------------------------ attributes

    override fun revenuecat_set_attribute(key: String, value: Optional<String>?): RevenueCatStatus {
        val fn = "revenuecat_set_attribute"
        if (key.isEmpty()) return fail(fn, RevenueCatStatus.InvalidArgument, "key is empty")
        if (key.startsWith("$")) return fail(fn, RevenueCatStatus.InvalidArgument, "keys starting with \$ are reserved: use revenuecat_set_reserved_attribute")
        if (!isReady()) return notConfigured(fn)
        // undefined or "" deletes the attribute on RevenueCat's side
        val v: String? = value?.orElse(null)?.takeIf { it.isNotEmpty() }
        onMain { Purchases.sharedInstance.setAttributes(mapOf(key to v)) }
        LastError.set("")
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_set_reserved_attribute(attribute: RevenueCatAttribute?, value: Optional<String>?): RevenueCatStatus {
        val fn = "revenuecat_set_reserved_attribute"
        if (attribute == null) return fail(fn, RevenueCatStatus.InvalidArgument, "attribute must be a RevenueCatAttribute")
        if (!isReady()) return notConfigured(fn)
        val v: String? = value?.orElse(null)?.takeIf { it.isNotEmpty() }
        onMain {
            val p = Purchases.sharedInstance
            when (attribute) {
                RevenueCatAttribute.Email -> p.setEmail(v)
                RevenueCatAttribute.DisplayName -> p.setDisplayName(v)
                RevenueCatAttribute.PhoneNumber -> p.setPhoneNumber(v)
                RevenueCatAttribute.PushToken -> p.setPushToken(v)
                RevenueCatAttribute.AdjustId -> p.setAdjustID(v)
                RevenueCatAttribute.AppsflyerId -> p.setAppsflyerID(v)
                RevenueCatAttribute.FbAnonymousId -> p.setFBAnonymousID(v)
                RevenueCatAttribute.MparticleId -> p.setMparticleID(v)
                RevenueCatAttribute.OnesignalId -> p.setOnesignalID(v)
                RevenueCatAttribute.OnesignalUserId -> p.setOnesignalUserID(v)
                RevenueCatAttribute.AirshipChannelId -> p.setAirshipChannelID(v)
                RevenueCatAttribute.CleverTapId -> p.setCleverTapID(v)
                RevenueCatAttribute.MixpanelDistinctId -> p.setMixpanelDistinctID(v)
                RevenueCatAttribute.FirebaseAppInstanceId -> p.setFirebaseAppInstanceID(v)
                RevenueCatAttribute.KochavaDeviceId -> p.setKochavaDeviceID(v)
                RevenueCatAttribute.TenjinAnalyticsInstallationId -> p.setTenjinAnalyticsInstallationID(v)
                RevenueCatAttribute.PostHogUserId -> p.setPostHogUserId(v)
                RevenueCatAttribute.AirbridgeDeviceId -> p.setAirbridgeDeviceID(v)
                RevenueCatAttribute.SingularDeviceId -> p.setSingularDeviceID(v)
                RevenueCatAttribute.MediaSource -> p.setMediaSource(v)
                RevenueCatAttribute.Campaign -> p.setCampaign(v)
                RevenueCatAttribute.AdGroup -> p.setAdGroup(v)
                RevenueCatAttribute.Ad -> p.setAd(v)
                RevenueCatAttribute.Keyword -> p.setKeyword(v)
                RevenueCatAttribute.Creative -> p.setCreative(v)
            }
        }
        LastError.set("")
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_collect_device_identifiers(): RevenueCatStatus {
        if (!isReady()) return notConfigured("revenuecat_collect_device_identifiers")
        onMain { Purchases.sharedInstance.collectDeviceIdentifiers() }
        LastError.set("")
        return RevenueCatStatus.Ok
    }

    // ------------------------------------------------------------------------------------------------ store features

    override fun revenuecat_can_make_payments(callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_can_make_payments"
        val act = activity()
            ?: return fail(fn, RevenueCatStatus.NoActivity, "no Android activity", callback) { it.kv("can_make_payments", false) }
        val ctx = act.applicationContext
        onMain {
            Purchases.canMakePayments(ctx, emptyList(), object : Callback<Boolean> {
                override fun onReceived(result: Boolean) {
                    callback.call(okResult().kv("can_make_payments", result))
                }
            })
        }
        return RevenueCatStatus.Ok
    }

    // Google Play has no eligibility check: every id answers Unknown (read the product's intro_price instead)
    override fun revenuecat_check_trial_or_intro_discount_eligibility(product_ids: List<String>, callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_check_trial_or_intro_discount_eligibility"
        val extra: (StructStream) -> Unit = { it.kv("eligibility", StructStream()) }
        if (product_ids.isEmpty()) return fail(fn, RevenueCatStatus.InvalidArgument, "product_ids is empty", callback, extra)
        if (!isReady()) return notConfigured(fn, callback, extra)
        val e = StructStream()
        for (id in product_ids.distinct().sorted()) e.kv(id, RevenueCatIntroEligibility.Unknown.value())
        callback.call(okResult().kv("eligibility", e))
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_get_virtual_currencies(callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_get_virtual_currencies"
        if (!isReady()) return notConfigured(fn, callback) { it.kv("virtual_currencies", UNDEFINED) }
        onMain {
            Purchases.sharedInstance.getVirtualCurrencies(object : GetVirtualCurrenciesCallback {
                override fun onReceived(virtualCurrencies: VirtualCurrencies) {
                    val all = StructStream()
                    for (k in virtualCurrencies.all.keys.sorted()) {
                        val v = virtualCurrencies.all.getValue(k)
                        all.kv(k, StructStream()
                            .kv("code", v.code)
                            .kv("name", v.name)
                            .kv("balance", v.balance.toDouble())
                            .kv("server_description", optStr(v.serverDescription)))
                    }
                    callback.call(okResult().kv("virtual_currencies", all))
                }

                override fun onError(error: PurchasesError) {
                    callback.call(errorResult(error, fn).kv("virtual_currencies", UNDEFINED))
                }
            })
        }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_invalidate_virtual_currencies_cache(): RevenueCatStatus {
        if (!isReady()) return notConfigured("revenuecat_invalidate_virtual_currencies_cache")
        onMain { Purchases.sharedInstance.invalidateVirtualCurrenciesCache() }
        LastError.set("")
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_get_storefront_country_code(callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_get_storefront_country_code"
        if (!isReady()) return notConfigured(fn, callback) { it.kv("country_code", "") }
        onMain {
            Purchases.sharedInstance.getStorefrontCountryCode(object : GetStorefrontCallback {
                override fun onReceived(storefrontCountryCode: String) {
                    callback.call(okResult().kv("country_code", storefrontCountryCode))
                }

                override fun onError(error: PurchasesError) {
                    callback.call(errorResult(error, fn).kv("country_code", ""))
                }
            })
        }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_show_manage_subscriptions(callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_show_manage_subscriptions"
        if (!isReady()) return notConfigured(fn, callback)
        val act = activity() ?: return fail(fn, RevenueCatStatus.NoActivity, "no Android activity", callback)
        onMain {
            Purchases.sharedInstance.showManageSubscriptions(act, object : ManageSubscriptionsCallback {
                override fun onSuccess() {
                    callback.call(okResult())
                }

                override fun onError(error: PurchasesError) {
                    callback.call(errorResult(error, fn))
                }
            })
        }
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_show_in_app_messages(): RevenueCatStatus {
        val fn = "revenuecat_show_in_app_messages"
        if (!isReady()) return notConfigured(fn)
        val act = activity() ?: return fail(fn, RevenueCatStatus.NoActivity, "no Android activity")
        onMain { Purchases.sharedInstance.showInAppMessagesIfNeeded(act) }
        LastError.set("")
        return RevenueCatStatus.Ok
    }

    override fun revenuecat_begin_refund_request(product_id: String, callback: GMFunction): RevenueCatStatus {
        val fn = "revenuecat_begin_refund_request"
        val extra: (StructStream) -> Unit = { it.kv("refund_status", RevenueCatRefundRequestStatus.Error.value()) }
        if (product_id.isEmpty()) return fail(fn, RevenueCatStatus.InvalidArgument, "product_id is empty", callback, extra)
        return fail(fn, RevenueCatStatus.NotSupported, "refund requests are an App Store feature", callback, extra)
    }

    override fun revenuecat_present_code_redemption_sheet(): RevenueCatStatus =
        fail("revenuecat_present_code_redemption_sheet", RevenueCatStatus.NotSupported, "offer code redemption is an App Store feature")
}

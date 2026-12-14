/// Store features: what the store offers around purchases.
rc_page_init("Store features", "Payments allowed, intro offers, virtual currencies, storefront, subscription management, refunds.",
[
    ["Can make payments?", function() { rc_call("can_pay", function(_cb) { return revenuecat_can_make_payments(_cb); }); }],
    ["Trial eligibility", function() { rc_call("eligibility", function(_cb) { return revenuecat_check_trial_or_intro_discount_eligibility(["gmrc_demo_product"], _cb); }); }],
    ["Virtual currencies", function() { rc_call("currencies", function(_cb) { return revenuecat_get_virtual_currencies(_cb); }); }],
    ["Storefront country", function() { rc_call("storefront", function(_cb) { return revenuecat_get_storefront_country_code(_cb); }); }],
    ["Manage subscriptions", function() { rc_call("manage", function(_cb) { return revenuecat_show_manage_subscriptions(_cb); }); }],
    ["Show in-app messages", function() { rc_log("show_in_app_messages: " + revenuecat_status_name(revenuecat_show_in_app_messages())); }],
    ["Refund request (iOS)", function() { rc_call("refund", function(_cb) { return revenuecat_begin_refund_request("gmrc_demo_product", _cb); }); }],
    ["Redeem an offer code (iOS)", function() { rc_log("present_code_redemption_sheet: " + revenuecat_status_name(revenuecat_present_code_redemption_sheet())); }],
],
[
    function()
    {
        rc_call("can_pay", function(_cb) { return revenuecat_can_make_payments(_cb); });
        rc_call("eligibility", function(_cb) { return revenuecat_check_trial_or_intro_discount_eligibility(["gmrc_demo_product"], _cb); });
        rc_call("currencies", function(_cb) { return revenuecat_get_virtual_currencies(_cb); });
        rc_call("storefront", function(_cb) { return revenuecat_get_storefront_country_code(_cb); });
        rc_check_sync("invalidate_virtual_currencies_cache", revenuecat_invalidate_virtual_currencies_cache());
        if (rc_mode() == "live")
        {
            rc_log("live: store screens (manage, messages, refund, offer codes) are buttons only", RC_COL_DIM);
            return;
        }
        rc_call("manage", function(_cb) { return revenuecat_show_manage_subscriptions(_cb); });
        rc_call("refund", function(_cb) { return revenuecat_begin_refund_request("gmrc_demo_product", _cb); });
        rc_check_sync("show_in_app_messages", revenuecat_show_in_app_messages());
        rc_check_sync("present_code_redemption_sheet", revenuecat_present_code_redemption_sheet(), ios_only_status());
    },
    rc_wait(["can_pay", "eligibility", "currencies", "storefront"]),
    function(_f) { return rc_mode() == "live" || (rc_call_done("manage") && rc_call_done("refund")) || _f > 60 * 30; },
    function()
    {
        var _stub = rc_mode() == "stub";
        rc_check_call("can_pay", ["can_make_payments"], _stub ? RevenueCatStatus.NotSupported : RevenueCatStatus.Ok);
        rc_check_call("eligibility", ["eligibility"]);
        rc_check_call("currencies", ["virtual_currencies"]);
        rc_check_call("storefront", ["country_code"]);
        if (rc_mode() != "live")
        {
            rc_check_call("manage", []);
            rc_check_call("refund", ["refund_status"], ios_only_status());
        }
        var _r = rc_call_result("eligibility");
        if (is_struct(_r) && _r.success) rc_check("eligibility has the asked id", !is_undefined(_r.eligibility[$ "gmrc_demo_product"]));
    },
]);

/// App Store-only features answer NotSupported on Android and desktop
ios_only_status = function() { return (os_type == os_ios) ? rc_expected() : RevenueCatStatus.NotSupported; };

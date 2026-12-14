/// Errors: bad arguments, calls before configure, unsupported platforms. Every async call must still answer once.
purchase_fields = ["customer_info", "transaction", "user_cancelled"];
rc_page_init("Errors", "Bad arguments answer InvalidArgument (callback included); other calls answer for this mode.",
[
    ["Log in with an empty id", function() { rc_call("log_in_empty", function(_cb) { return revenuecat_log_in("", _cb); }); }],
    ["Buy an unknown package", function() { rc_call("buy_unknown", function(_cb) { return revenuecat_purchase_package("gmrc_none", "gmrc_none", undefined, _cb); }); }],
    ["Show the last error", function() { rc_log("last error: " + revenuecat_get_last_error()); }],
],
[
    function()
    {
        var _live = rc_mode() == "live";
        rc_check("version is a string", is_string(revenuecat_get_version()) && revenuecat_get_version() != "", revenuecat_get_version());
        rc_check("is_configured matches the mode", revenuecat_is_configured() == _live);
        rc_check_sync("set_log_level(99)", revenuecat_set_log_level(99), RevenueCatStatus.InvalidArgument);
        rc_check("last error names the function", string_pos("revenuecat_set_log_level", revenuecat_get_last_error()) > 0, revenuecat_get_last_error());
        rc_check_sync("set_log_level(Debug)", revenuecat_set_log_level(RevenueCatLogLevel.Debug), rc_mode() == "stub" ? RevenueCatStatus.NotSupported : RevenueCatStatus.Ok);

        var _c = new RevenueCatConfiguration();
        _c.api_key = "";
        rc_check_sync("configure with no key", revenuecat_configure(_c), RevenueCatStatus.InvalidArgument);
        _c.api_key = "gmrc_not_a_key";
        _c.store_kit_version = 9;
        rc_check_sync("configure with a bad store_kit_version", revenuecat_configure(_c), _live ? RevenueCatStatus.AlreadyConfigured : RevenueCatStatus.InvalidArgument);
        rc_check("still not configured by a refused configure", revenuecat_is_configured() == _live);

        rc_check_sync("set_attribute with an empty key", revenuecat_set_attribute("", "x"), RevenueCatStatus.InvalidArgument);
        rc_check_sync("set_attribute with a reserved $key", revenuecat_set_attribute("$email", "x"), RevenueCatStatus.InvalidArgument);
        rc_check_sync("set_reserved_attribute(99)", revenuecat_set_reserved_attribute(99, "x"), RevenueCatStatus.InvalidArgument);
    },
    function()
    {
        rc_call("log_in_empty", function(_cb) { return revenuecat_log_in("", _cb); });
        rc_call("customer_info_bad_policy", function(_cb) { return revenuecat_get_customer_info(99, _cb); });
        rc_call("placement_empty", function(_cb) { return revenuecat_get_current_offering_for_placement("", _cb); });
        rc_call("products_none", function(_cb) { return revenuecat_get_products([], _cb); });
        rc_call("products_empty_id", function(_cb) { return revenuecat_get_products(["gmrc_demo_product", ""], _cb); });
        rc_call("buy_package_empty", function(_cb) { return revenuecat_purchase_package("", "gmrc_none", undefined, _cb); });
        rc_call("buy_product_empty", function(_cb) { return revenuecat_purchase_product("", undefined, _cb); });
        rc_call("buy_option_empty", function(_cb) { return revenuecat_purchase_subscription_option("gmrc_none", "", undefined, _cb); });
        rc_call("eligibility_none", function(_cb) { return revenuecat_check_trial_or_intro_discount_eligibility([], _cb); });
        rc_call("refund_empty", function(_cb) { return revenuecat_begin_refund_request("", _cb); });
    },
    rc_wait(["log_in_empty", "customer_info_bad_policy", "placement_empty", "products_none", "products_empty_id", "buy_package_empty",
             "buy_product_empty", "buy_option_empty", "eligibility_none", "refund_empty"]),
    function()
    {
        var _bad = RevenueCatStatus.InvalidArgument;
        rc_check_call("log_in_empty", ["customer_info", "created"], _bad);
        rc_check_call("customer_info_bad_policy", ["customer_info"], _bad);
        rc_check_call("placement_empty", ["offering"], _bad);
        rc_check_call("products_none", ["products"], _bad);
        rc_check_call("products_empty_id", ["products"], _bad);
        rc_check_call("buy_package_empty", purchase_fields, _bad);
        rc_check_call("buy_product_empty", purchase_fields, _bad);
        rc_check_call("buy_option_empty", purchase_fields, _bad);
        rc_check_call("eligibility_none", ["eligibility"], _bad);
        rc_check_call("refund_empty", ["refund_status"], _bad);
    },
    function()
    {
        rc_call("buy_unknown_package", function(_cb) { return revenuecat_purchase_package("gmrc_none", "gmrc_none", undefined, _cb); });
        rc_call("buy_unknown_product", function(_cb) { return revenuecat_purchase_product("gmrc_none_product", undefined, _cb); });
    },
    rc_wait(["buy_unknown_package", "buy_unknown_product"]),
    function()
    {
        var _m = rc_mode();
        rc_check_call("buy_unknown_package", purchase_fields, _m == "live" ? RevenueCatStatus.UnknownPackage : rc_expected());
        rc_check_call("buy_unknown_product", purchase_fields, _m == "live" ? RevenueCatStatus.UnknownProduct : rc_expected());
        var _r = rc_call_result("buy_unknown_package");
        if (is_struct(_r)) rc_check("a refused purchase is not a cancel", _r.user_cancelled == false);
    },
]);

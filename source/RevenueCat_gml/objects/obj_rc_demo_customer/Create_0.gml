/// Customer info: what the player owns. Entitlements are the thing to check ("premium" is active or not).
listener = function(_info)
{
    global.rc_listener_count++;
    global.rc_customer_info = _info;
    rc_log($"listener: customer info #{global.rc_listener_count}, active entitlements {rc_show(struct_get_names(_info.entitlements.active))}", RC_COL_OK);
};
rc_page_init("Customer info", "Read entitlements from customer info; the listener sends every change (renewals, purchases elsewhere).",
[
    ["Get customer info", function() { rc_call("customer_info", function(_cb) { return revenuecat_get_customer_info(RevenueCatCacheFetchPolicy.CachedOrFetched, _cb); }); }],
    ["Fetch current (no cache)", function() { rc_call("customer_info_current", function(_cb) { return revenuecat_get_customer_info(RevenueCatCacheFetchPolicy.FetchCurrent, _cb); }); }],
    ["Set listener", function() { rc_log("set_customer_info_listener: " + revenuecat_status_name(revenuecat_set_customer_info_listener(listener))); }],
    ["Remove listener", function() { rc_log("remove_customer_info_listener: " + revenuecat_status_name(revenuecat_remove_customer_info_listener())); }],
    ["Invalidate cache", function() { rc_log("invalidate_customer_info_cache: " + revenuecat_status_name(revenuecat_invalidate_customer_info_cache())); }],
    ["Restore purchases", function() { rc_call("restore", function(_cb) { return revenuecat_restore_purchases(_cb); }); }],
    ["Sync purchases", function() { rc_call("sync", function(_cb) { return revenuecat_sync_purchases(_cb); }); }],
],
[
    function()
    {
        var _stub = rc_mode() == "stub";
        rc_check_sync("set_customer_info_listener", revenuecat_set_customer_info_listener(listener), _stub ? RevenueCatStatus.NotSupported : RevenueCatStatus.Ok);
        rc_call("ci_cached_or_fetched", function(_cb) { return revenuecat_get_customer_info(RevenueCatCacheFetchPolicy.CachedOrFetched, _cb); });
        rc_call("ci_fetch_current", function(_cb) { return revenuecat_get_customer_info(RevenueCatCacheFetchPolicy.FetchCurrent, _cb); });
        rc_call("ci_not_stale", function(_cb) { return revenuecat_get_customer_info(RevenueCatCacheFetchPolicy.NotStaleCachedOrFetched, _cb); });
        rc_call("ci_cache_only", function(_cb) { return revenuecat_get_customer_info(RevenueCatCacheFetchPolicy.CacheOnly, _cb); });
        rc_check_sync("invalidate_customer_info_cache", revenuecat_invalidate_customer_info_cache());
        if (rc_mode() == "live")
        {
            rc_log("live: restore / sync are buttons only (the App Store may ask to sign in)", RC_COL_DIM);
            return;
        }
        rc_call("restore", function(_cb) { return revenuecat_restore_purchases(_cb); });
        rc_call("sync", function(_cb) { return revenuecat_sync_purchases(_cb); });
    },
    rc_wait(["ci_cached_or_fetched", "ci_fetch_current", "ci_not_stale", "ci_cache_only"]),
    function(_f) { return rc_mode() == "live" || (rc_call_done("restore") && rc_call_done("sync")) || _f > 60 * 30; },
    function()
    {
        var _keys = ["ci_cached_or_fetched", "ci_fetch_current", "ci_not_stale", "ci_cache_only"];
        for (var _i = 0; _i < array_length(_keys); _i++) rc_check_call(_keys[_i], ["customer_info"]);
        if (rc_mode() != "live")
        {
            rc_check_call("restore", ["customer_info"]);
            rc_check_call("sync", ["customer_info"]);
        }
        var _r = rc_call_result("ci_fetch_current");
        if (is_struct(_r) && _r.success)
        {
            var _ci = _r.customer_info;
            rc_check("customer info has entitlements.active", is_struct(_ci.entitlements) && is_struct(_ci.entitlements.active));
            rc_check("customer info has an original_app_user_id", is_string(_ci.original_app_user_id));
            rc_check("first_seen_ms is a date in ms", is_numeric(_ci.first_seen_ms) && _ci.first_seen_ms > 1500000000000);
            rc_check("revenuecat_has_entitlement('gmrc_none') is false", !revenuecat_has_entitlement(_ci, "gmrc_none"));
        }
        if (rc_mode() == "live") rc_log($"listener calls so far: {global.rc_listener_count}");
        rc_check_sync("remove_customer_info_listener", revenuecat_remove_customer_info_listener(), rc_mode() == "stub" ? RevenueCatStatus.NotSupported : RevenueCatStatus.Ok);
    },
]);

draw_extra = function(_x, _y)
{
    var _ci = global.rc_customer_info;
    if (!is_struct(_ci)) { rc_ui_text(_x, _y, "No customer info yet.", RC_COL_DIM); return; }
    rc_ui_text(_x, _y, "user: " + string_copy(_ci.original_app_user_id, 1, 34), RC_COL_DIM);
    var _active = struct_get_names(_ci.entitlements.active);
    rc_ui_text(_x, _y + 22, "active entitlements: " + (array_length(_active) ? string_join_ext(", ", _active) : "none"), array_length(_active) ? RC_COL_OK : RC_COL_DIM);
    rc_ui_text(_x, _y + 44, "subscriptions: " + rc_show(_ci.active_subscriptions, 34), RC_COL_DIM);
};

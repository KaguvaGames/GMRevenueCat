/// Identity: anonymous ids, logging in with your own user id, logging out.
rc_page_init("Identity", "Log in with your own user id to share purchases across devices; log out for a new anonymous id.",
[
    ["Show user", function() { rc_log($"app_user_id='{revenuecat_get_app_user_id()}' anonymous={revenuecat_is_anonymous()} store={revenuecat_get_store()}"); }],
    ["Log in as 'gmrc_demo_user'", function() { rc_call("log_in", function(_cb) { return revenuecat_log_in("gmrc_demo_user", _cb); }); }],
    ["Log out", function() { rc_call("log_out", function(_cb) { return revenuecat_log_out(_cb); }); }],
],
[
    function()
    {
        var _m = rc_mode();
        var _id = revenuecat_get_app_user_id();
        rc_check("app_user_id is a string", is_string(_id), _id);
        rc_check("app_user_id is empty until configured", _m == "live" || _id == "");
        rc_check("is_anonymous is a bool", is_bool(revenuecat_is_anonymous()) || is_numeric(revenuecat_is_anonymous()));
        var _store = revenuecat_get_store();
        var _want = RevenueCatStore.UnknownStore;
        if (_m == "live") _want = (os_type == os_ios) ? RevenueCatStore.AppStore : RevenueCatStore.PlayStore;
        // (a test_... key always answers TestStore)
        rc_check("get_store", _store == _want || (_m == "live" && _store == RevenueCatStore.TestStore), string(_store));
        if (_m == "live")
        {
            rc_log("live: log in / log out are buttons only (they would change this device's RevenueCat user)", RC_COL_DIM);
            return;
        }
        rc_call("log_in", function(_cb) { return revenuecat_log_in("gmrc_demo_user", _cb); });
        rc_call("log_out", function(_cb) { return revenuecat_log_out(_cb); });
    },
    function(_f) { return rc_mode() == "live" || (rc_call_done("log_in") && rc_call_done("log_out")) || _f > 60 * 30; },
    function(_f) { return _f >= 10; },
    function()
    {
        if (rc_mode() == "live") return;
        rc_check_call("log_in", ["customer_info", "created"]);
        rc_check_call("log_out", ["customer_info"]);
    },
]);

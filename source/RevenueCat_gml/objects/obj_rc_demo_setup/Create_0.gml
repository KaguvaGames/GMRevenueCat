/// Setup: configure RevenueCat once, as early as possible (a game does this in its first room).
rc_page_init("Setup", "Configure once with the key for this platform; RevenueCat then keeps itself up to date.",
[
    ["Configure from options", function()
    {
        var _s = revenuecat_configure_from_options();
        rc_log("configure: " + revenuecat_status_name(_s) + (_s == RevenueCatStatus.Ok ? "" : "  " + revenuecat_get_last_error()));
    }],
    ["Configure as user 'gmrc_demo_user'", function()
    {
        var _s = revenuecat_configure_from_options("gmrc_demo_user");
        rc_log("configure: " + revenuecat_status_name(_s) + (_s == RevenueCatStatus.Ok ? "" : "  " + revenuecat_get_last_error()));
    }],
    ["Log level: Debug", function() { rc_log("set_log_level: " + revenuecat_status_name(revenuecat_set_log_level(RevenueCatLogLevel.Debug))); }],
    ["Log level: Verbose", function() { rc_log("set_log_level: " + revenuecat_status_name(revenuecat_set_log_level(RevenueCatLogLevel.Verbose))); }],
    ["Show version", function() { rc_log(revenuecat_get_version()); }],
],
[
    function()
    {
        rc_log("version: " + revenuecat_get_version());
        rc_log("supported here: " + string(revenuecat_is_supported()));
        var _was = revenuecat_is_configured();
        var _key = (os_type == os_android) ? extension_get_option_value("GMRevenueCat", "AndroidApiKey")
                 : ((os_type == os_ios) ? extension_get_option_value("GMRevenueCat", "iOSApiKey") : "");
        var _has_key = is_string(_key) && string_trim(_key) != "";
        var _s = revenuecat_configure_from_options();
        rc_log("configure_from_options: " + revenuecat_status_name(_s) + "  " + revenuecat_get_last_error());
        var _want = RevenueCatStatus.Ok;
        if (!revenuecat_is_supported()) _want = RevenueCatStatus.NotSupported;
        else if (_was) _want = RevenueCatStatus.AlreadyConfigured;
        else if (!_has_key) _want = RevenueCatStatus.InvalidArgument;
        rc_check_sync("configure_from_options", _s, _want);
        rc_check("is_configured after configure", revenuecat_is_configured() == (revenuecat_is_supported() && (_was || _has_key)));
        if (!_has_key && revenuecat_is_supported()) rc_log("No key in the extension options: the next pages check the NotConfigured answers.", RC_COL_DIM);
        if (rc_mode() == "live") rc_check_sync("set_log_level(Info)", revenuecat_set_log_level(RevenueCatLogLevel.Info), RevenueCatStatus.Ok);
    },
]);

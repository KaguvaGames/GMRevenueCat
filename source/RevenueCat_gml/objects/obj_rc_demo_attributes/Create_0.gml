/// Attributes: data about the player for the RevenueCat dashboard, webhooks and integrations.
rc_page_init("Attributes", "Custom attributes (any key not starting with $) and the reserved ones (email, ids of other services).",
[
    ["Set custom 'gmrc_demo_level' = 12", function() { rc_log("set_attribute: " + revenuecat_status_name(revenuecat_set_attribute("gmrc_demo_level", "12"))); }],
    ["Delete 'gmrc_demo_level'", function() { rc_log("set_attribute: " + revenuecat_status_name(revenuecat_set_attribute("gmrc_demo_level", undefined))); }],
    ["Set display name", function() { rc_log("set_reserved_attribute: " + revenuecat_status_name(revenuecat_set_reserved_attribute(RevenueCatAttribute.DisplayName, "GMRevenueCat demo"))); }],
    ["Set several (struct)", function() { rc_log("set_attributes: " + revenuecat_status_name(revenuecat_set_attributes({ gmrc_demo_team: "red", gmrc_demo_mode: "demo" }))); }],
    ["Collect device identifiers", function() { rc_log("collect_device_identifiers: " + revenuecat_status_name(revenuecat_collect_device_identifiers())); }],
],
[
    function()
    {
        rc_check_sync("set_attribute", revenuecat_set_attribute("gmrc_demo_level", "12"));
        rc_check_sync("set_attribute(undefined) deletes", revenuecat_set_attribute("gmrc_demo_level", undefined));
        rc_check_sync("set_reserved_attribute(DisplayName)", revenuecat_set_reserved_attribute(RevenueCatAttribute.DisplayName, "GMRevenueCat demo"));
        rc_check_sync("set_reserved_attribute(MediaSource, undefined)", revenuecat_set_reserved_attribute(RevenueCatAttribute.MediaSource, undefined));
        rc_check_sync("set_attributes(struct)", revenuecat_set_attributes({ gmrc_demo_team: "red", gmrc_demo_mode: undefined }));
        rc_check_sync("set_attributes(not a struct)", revenuecat_set_attributes(12), RevenueCatStatus.InvalidArgument);
        rc_check_sync("collect_device_identifiers", revenuecat_collect_device_identifiers());
        if (rc_mode() == "live") return;   // would clear the live customer's reserved attributes
        for (var _a = RevenueCatAttribute.Email; _a <= RevenueCatAttribute.Creative; _a++)
        {
            // Every reserved attribute is accepted (setting undefined clears it, so nothing is sent for real)
            if (revenuecat_set_reserved_attribute(_a, undefined) != rc_expected()) { rc_check($"set_reserved_attribute({_a})", false); break; }
        }
        rc_check("every reserved attribute answers for this mode", true);
    },
]);

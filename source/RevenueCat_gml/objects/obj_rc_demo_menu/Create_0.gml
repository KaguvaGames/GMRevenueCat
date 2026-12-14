window_set_caption("GMRevenueCat extension demo");
global.rc_page_log = [];
pages = [
    ["Setup",                rm_rc_setup,      "revenuecat_configure_from_options (keys in the extension options), log level, version."],
    ["Identity",             rm_rc_identity,   "App user id, anonymous ids, log in and log out, which store this build sells through."],
    ["Customer info",        rm_rc_customer,   "Customer info and entitlements, the update listener, cache policies, restore and sync."],
    ["Offerings & purchase", rm_rc_offerings,  "Offerings, packages and prices from the dashboard; buy a package; products by id; placements."],
    ["Attributes",           rm_rc_attributes, "Custom and reserved subscriber attributes (email, display name, attribution ids)."],
    ["Store features",       rm_rc_store,      "Can make payments, trial eligibility, virtual currencies, storefront, manage subscriptions, refunds."],
    ["Errors",               rm_rc_errors,     "What every call answers for bad arguments, before configure and on a platform without RevenueCat."],
];

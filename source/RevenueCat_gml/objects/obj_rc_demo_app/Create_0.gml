/// RevenueCat demo app: footer, autotest driver. Persistent: lives across every demo room.
global.rc_page_log = [];
global.rc_pass = 0;
global.rc_fail = 0;
global.rc_page_done = false;
global.rc_calls = {};
global.rc_customer_info = undefined;
global.rc_listener_count = 0;
global.rc_offerings = undefined;

// Unattended run (test machines): GMREVENUECAT_AUTOTEST=1 plays every page's scenario, logs PASS/FAIL lines to
// <save folder>/gmrevenuecat_autotest_log.txt, saves a screenshot of each page and quits.
global.rc_autotest = environment_get_variable("GMREVENUECAT_AUTOTEST") != "";
autotest_rooms = [rm_rc_errors, rm_rc_setup, rm_rc_identity, rm_rc_customer, rm_rc_offerings, rm_rc_attributes, rm_rc_store];
autotest_index = -1;
autotest_timer = 30;
autotest_page_frames = 0;
if (global.rc_autotest && file_exists(game_save_id + RC_LOG_FILE)) file_delete(game_save_id + RC_LOG_FILE);

version = revenuecat_get_version();
if (!is_string(version)) version = "GMRevenueCat is not available on this platform";

if (global.rc_autotest) rc_log($"autotest start: {version}, mode={rc_mode()}, os={os_type}");

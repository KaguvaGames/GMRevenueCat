// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName};
import ${YYAndroidPackageName}.GMExtWire.GMFunction;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.enums.*;
import ${YYAndroidPackageName}.records.*;

import java.util.Optional;
import java.util.List;

public interface GMRevenueCatInterface {
    public boolean revenuecat_is_supported();
    public String revenuecat_get_version();
    public String revenuecat_get_last_error();
    public RevenueCatStatus revenuecat_set_log_level(RevenueCatLogLevel level);
    public RevenueCatStatus revenuecat_configure(RevenueCatConfiguration configuration);
    public boolean revenuecat_is_configured();
    public void revenuecat_shutdown();
    public String revenuecat_get_app_user_id();
    public boolean revenuecat_is_anonymous();
    public RevenueCatStore revenuecat_get_store();
    public RevenueCatStatus revenuecat_log_in(String app_user_id, GMFunction callback);
    public RevenueCatStatus revenuecat_log_out(GMFunction callback);
    public RevenueCatStatus revenuecat_get_customer_info(RevenueCatCacheFetchPolicy fetch_policy, GMFunction callback);
    public RevenueCatStatus revenuecat_invalidate_customer_info_cache();
    public RevenueCatStatus revenuecat_set_customer_info_listener(GMFunction callback);
    public RevenueCatStatus revenuecat_remove_customer_info_listener();
    public RevenueCatStatus revenuecat_restore_purchases(GMFunction callback);
    public RevenueCatStatus revenuecat_sync_purchases(GMFunction callback);
    public RevenueCatStatus revenuecat_get_offerings(GMFunction callback);
    public RevenueCatStatus revenuecat_get_current_offering_for_placement(String placement_id, GMFunction callback);
    public RevenueCatStatus revenuecat_sync_attributes_and_offerings_if_needed(GMFunction callback);
    public RevenueCatStatus revenuecat_get_products(java.util.List<String> product_ids, GMFunction callback);
    public RevenueCatStatus revenuecat_purchase_package(String offering_id, String package_id, java.util.Optional<RevenueCatPurchaseOptions> options, GMFunction callback);
    public RevenueCatStatus revenuecat_purchase_product(String product_id, java.util.Optional<RevenueCatPurchaseOptions> options, GMFunction callback);
    public RevenueCatStatus revenuecat_purchase_subscription_option(String product_id, String option_id, java.util.Optional<RevenueCatPurchaseOptions> options, GMFunction callback);
    public RevenueCatStatus revenuecat_set_attribute(String key, java.util.Optional<String> value);
    public RevenueCatStatus revenuecat_set_reserved_attribute(RevenueCatAttribute attribute, java.util.Optional<String> value);
    public RevenueCatStatus revenuecat_collect_device_identifiers();
    public RevenueCatStatus revenuecat_can_make_payments(GMFunction callback);
    public RevenueCatStatus revenuecat_check_trial_or_intro_discount_eligibility(java.util.List<String> product_ids, GMFunction callback);
    public RevenueCatStatus revenuecat_get_virtual_currencies(GMFunction callback);
    public RevenueCatStatus revenuecat_invalidate_virtual_currencies_cache();
    public RevenueCatStatus revenuecat_get_storefront_country_code(GMFunction callback);
    public RevenueCatStatus revenuecat_show_manage_subscriptions(GMFunction callback);
    public RevenueCatStatus revenuecat_show_in_app_messages();
    public RevenueCatStatus revenuecat_begin_refund_request(String product_id, GMFunction callback);
    public RevenueCatStatus revenuecat_present_code_redemption_sheet();
}
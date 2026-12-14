// ##### extgen :: Auto-generated file do not edit!! #####

#pragma once
#include "core/GMExtUtils.h"

// Internal function used for fetching dispatched function calls to GML
GMEXPORT double __EXT_NATIVE__GMRevenueCat_invocation_handler(char* __ret_buffer, double __ret_buffer_length);

GMEXPORT double __EXT_NATIVE__revenuecat_is_supported();
GMEXPORT char* __EXT_NATIVE__revenuecat_get_version();
GMEXPORT char* __EXT_NATIVE__revenuecat_get_last_error();
GMEXPORT double __EXT_NATIVE__revenuecat_set_log_level(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_configure(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_is_configured();
GMEXPORT double __EXT_NATIVE__revenuecat_shutdown();
GMEXPORT char* __EXT_NATIVE__revenuecat_get_app_user_id();
GMEXPORT double __EXT_NATIVE__revenuecat_is_anonymous();
GMEXPORT double __EXT_NATIVE__revenuecat_get_store(char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_log_in(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_log_out(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_get_customer_info(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_invalidate_customer_info_cache(char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_set_customer_info_listener(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_remove_customer_info_listener(char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_restore_purchases(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_sync_purchases(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_get_offerings(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_get_current_offering_for_placement(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_sync_attributes_and_offerings_if_needed(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_get_products(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_purchase_package(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_purchase_product(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_purchase_subscription_option(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_set_attribute(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_set_reserved_attribute(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_collect_device_identifiers(char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_can_make_payments(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_check_trial_or_intro_discount_eligibility(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_get_virtual_currencies(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_invalidate_virtual_currencies_cache(char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_get_storefront_country_code(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_show_manage_subscriptions(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_show_in_app_messages(char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_begin_refund_request(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__revenuecat_present_code_redemption_sheet(char* __ret_buffer, double __ret_buffer_length);


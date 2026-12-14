// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName};

import java.nio.ByteBuffer;
import java.util.*;
import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMFunction;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.records.*;
import ${YYAndroidPackageName}.codecs.*;
import ${YYAndroidPackageName}.enums.*;

public abstract class GMRevenueCatInternal extends RunnerSocial {

    private final GMRevenueCatKotlin __kotlin_instance = new GMRevenueCatKotlin();

    private final GMExtWire.DispatchQueue __dispatch_queue = new GMExtWire.DispatchQueue();
    public double __EXT_NATIVE__GMRevenueCat_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __dispatch_queue.fetch(__ret_buffer);
    }

    public double __EXT_NATIVE__revenuecat_is_supported()
    {
        boolean __result = __kotlin_instance.revenuecat_is_supported();
        return __result ? 1.0 : 0.0;
    }

    public String __EXT_NATIVE__revenuecat_get_version()
    {
        String __result = __kotlin_instance.revenuecat_get_version();
        return __result;
    }

    public String __EXT_NATIVE__revenuecat_get_last_error()
    {
        String __result = __kotlin_instance.revenuecat_get_last_error();
        return __result;
    }

    public double __EXT_NATIVE__revenuecat_set_log_level(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: level, type: enum RevenueCatLogLevel
        RevenueCatLogLevel level = RevenueCatLogLevel.from(GMExtWire.readI32(__arg_buffer));

        RevenueCatStatus __result = __kotlin_instance.revenuecat_set_log_level(level);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_configure(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: configuration, type: struct RevenueCatConfiguration
        RevenueCatConfiguration configuration = RevenueCatConfigurationCodec.read(__arg_buffer);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_configure(configuration);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_is_configured()
    {
        boolean __result = __kotlin_instance.revenuecat_is_configured();
        return __result ? 1.0 : 0.0;
    }

    public double __EXT_NATIVE__revenuecat_shutdown()
    {
        __kotlin_instance.revenuecat_shutdown();
        return 0;
    }

    public String __EXT_NATIVE__revenuecat_get_app_user_id()
    {
        String __result = __kotlin_instance.revenuecat_get_app_user_id();
        return __result;
    }

    public double __EXT_NATIVE__revenuecat_is_anonymous()
    {
        boolean __result = __kotlin_instance.revenuecat_is_anonymous();
        return __result ? 1.0 : 0.0;
    }

    public double __EXT_NATIVE__revenuecat_get_store(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        RevenueCatStore __result = __kotlin_instance.revenuecat_get_store();

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStore
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_log_in(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: app_user_id, type: String
        String app_user_id = GMExtWire.readString(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_log_in(app_user_id, callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_log_out(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_log_out(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_get_customer_info(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: fetch_policy, type: enum RevenueCatCacheFetchPolicy
        RevenueCatCacheFetchPolicy fetch_policy = RevenueCatCacheFetchPolicy.from(GMExtWire.readI32(__arg_buffer));

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_get_customer_info(fetch_policy, callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_invalidate_customer_info_cache(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        RevenueCatStatus __result = __kotlin_instance.revenuecat_invalidate_customer_info_cache();

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_set_customer_info_listener(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_set_customer_info_listener(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_remove_customer_info_listener(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        RevenueCatStatus __result = __kotlin_instance.revenuecat_remove_customer_info_listener();

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_restore_purchases(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_restore_purchases(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_sync_purchases(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_sync_purchases(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_get_offerings(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_get_offerings(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_get_current_offering_for_placement(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: placement_id, type: String
        String placement_id = GMExtWire.readString(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_get_current_offering_for_placement(placement_id, callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_sync_attributes_and_offerings_if_needed(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_sync_attributes_and_offerings_if_needed(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_get_products(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: product_ids, type: String[]
        java.util.List<String> product_ids = GMExtWire.readList(__arg_buffer, bb -> GMExtWire.readString(bb));

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_get_products(product_ids, callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_purchase_package(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: offering_id, type: String
        String offering_id = GMExtWire.readString(__arg_buffer);

        // field: package_id, type: String
        String package_id = GMExtWire.readString(__arg_buffer);

        // field: options, type: optional<struct RevenueCatPurchaseOptions>
        java.util.Optional<RevenueCatPurchaseOptions> options = java.util.Optional.empty();
        if (GMExtWire.readBool(__arg_buffer))
        {
            RevenueCatPurchaseOptions __opt_options = RevenueCatPurchaseOptionsCodec.read(__arg_buffer);
            options = java.util.Optional.of(__opt_options);
        }

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_purchase_package(offering_id, package_id, options, callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_purchase_product(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: product_id, type: String
        String product_id = GMExtWire.readString(__arg_buffer);

        // field: options, type: optional<struct RevenueCatPurchaseOptions>
        java.util.Optional<RevenueCatPurchaseOptions> options = java.util.Optional.empty();
        if (GMExtWire.readBool(__arg_buffer))
        {
            RevenueCatPurchaseOptions __opt_options = RevenueCatPurchaseOptionsCodec.read(__arg_buffer);
            options = java.util.Optional.of(__opt_options);
        }

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_purchase_product(product_id, options, callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_purchase_subscription_option(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: product_id, type: String
        String product_id = GMExtWire.readString(__arg_buffer);

        // field: option_id, type: String
        String option_id = GMExtWire.readString(__arg_buffer);

        // field: options, type: optional<struct RevenueCatPurchaseOptions>
        java.util.Optional<RevenueCatPurchaseOptions> options = java.util.Optional.empty();
        if (GMExtWire.readBool(__arg_buffer))
        {
            RevenueCatPurchaseOptions __opt_options = RevenueCatPurchaseOptionsCodec.read(__arg_buffer);
            options = java.util.Optional.of(__opt_options);
        }

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_purchase_subscription_option(product_id, option_id, options, callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_set_attribute(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: key, type: String
        String key = GMExtWire.readString(__arg_buffer);

        // field: value, type: optional<String>
        java.util.Optional<String> value = java.util.Optional.empty();
        if (GMExtWire.readBool(__arg_buffer))
        {
            String __opt_value = GMExtWire.readString(__arg_buffer);
            value = java.util.Optional.of(__opt_value);
        }

        RevenueCatStatus __result = __kotlin_instance.revenuecat_set_attribute(key, value);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_set_reserved_attribute(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: attribute, type: enum RevenueCatAttribute
        RevenueCatAttribute attribute = RevenueCatAttribute.from(GMExtWire.readI32(__arg_buffer));

        // field: value, type: optional<String>
        java.util.Optional<String> value = java.util.Optional.empty();
        if (GMExtWire.readBool(__arg_buffer))
        {
            String __opt_value = GMExtWire.readString(__arg_buffer);
            value = java.util.Optional.of(__opt_value);
        }

        RevenueCatStatus __result = __kotlin_instance.revenuecat_set_reserved_attribute(attribute, value);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_collect_device_identifiers(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        RevenueCatStatus __result = __kotlin_instance.revenuecat_collect_device_identifiers();

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_can_make_payments(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_can_make_payments(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_check_trial_or_intro_discount_eligibility(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: product_ids, type: String[]
        java.util.List<String> product_ids = GMExtWire.readList(__arg_buffer, bb -> GMExtWire.readString(bb));

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_check_trial_or_intro_discount_eligibility(product_ids, callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_get_virtual_currencies(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_get_virtual_currencies(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_invalidate_virtual_currencies_cache(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        RevenueCatStatus __result = __kotlin_instance.revenuecat_invalidate_virtual_currencies_cache();

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_get_storefront_country_code(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_get_storefront_country_code(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_show_manage_subscriptions(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_show_manage_subscriptions(callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_show_in_app_messages(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        RevenueCatStatus __result = __kotlin_instance.revenuecat_show_in_app_messages();

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_begin_refund_request(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: product_id, type: String
        String product_id = GMExtWire.readString(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        RevenueCatStatus __result = __kotlin_instance.revenuecat_begin_refund_request(product_id, callback);

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

    public double __EXT_NATIVE__revenuecat_present_code_redemption_sheet(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        RevenueCatStatus __result = __kotlin_instance.revenuecat_present_code_redemption_sheet();

        GMExtWire.order(__ret_buffer);
        GMExtWire.IByteWriter __ret_buffer_writer = new GMExtWire.GMBufferWriter(__ret_buffer);
        // return: __result, type: enum RevenueCatStatus
        GMExtWire.writeI32(__ret_buffer_writer, __result.value());

        return 0;
    }

}
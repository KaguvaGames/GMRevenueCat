// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import java.util.Optional;
import ${YYAndroidPackageName}.records.*;

public final class RevenueCatConfigurationCodec {
    private RevenueCatConfigurationCodec()
    {
    }
    public static RevenueCatConfiguration read(ByteBuffer b)
    {
        String api_key = GMExtWire.readString(b);

        java.util.Optional<String> app_user_id = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            String __opt_app_user_id = GMExtWire.readString(b);
            app_user_id = java.util.Optional.of(__opt_app_user_id);
        }

        java.util.Optional<Integer> purchases_are_completed_by = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            int __opt_purchases_are_completed_by = GMExtWire.readI32(b);
            purchases_are_completed_by = java.util.Optional.of(__opt_purchases_are_completed_by);
        }

        java.util.Optional<Integer> store_kit_version = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            int __opt_store_kit_version = GMExtWire.readI32(b);
            store_kit_version = java.util.Optional.of(__opt_store_kit_version);
        }

        java.util.Optional<Integer> entitlement_verification_mode = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            int __opt_entitlement_verification_mode = GMExtWire.readI32(b);
            entitlement_verification_mode = java.util.Optional.of(__opt_entitlement_verification_mode);
        }

        java.util.Optional<Boolean> show_in_app_messages_automatically = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            boolean __opt_show_in_app_messages_automatically = GMExtWire.readBool(b);
            show_in_app_messages_automatically = java.util.Optional.of(__opt_show_in_app_messages_automatically);
        }

        java.util.Optional<Boolean> diagnostics_enabled = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            boolean __opt_diagnostics_enabled = GMExtWire.readBool(b);
            diagnostics_enabled = java.util.Optional.of(__opt_diagnostics_enabled);
        }

        java.util.Optional<Boolean> pending_transactions_for_prepaid_plans = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            boolean __opt_pending_transactions_for_prepaid_plans = GMExtWire.readBool(b);
            pending_transactions_for_prepaid_plans = java.util.Optional.of(__opt_pending_transactions_for_prepaid_plans);
        }

        java.util.Optional<String> preferred_ui_locale = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            String __opt_preferred_ui_locale = GMExtWire.readString(b);
            preferred_ui_locale = java.util.Optional.of(__opt_preferred_ui_locale);
        }

        return new RevenueCatConfiguration(api_key, app_user_id, purchases_are_completed_by, store_kit_version, entitlement_verification_mode, show_in_app_messages_automatically, diagnostics_enabled, pending_transactions_for_prepaid_plans, preferred_ui_locale);
    }

    public static void write(GMExtWire.IByteWriter b, RevenueCatConfiguration obj)
    {
        GMExtWire.writeString(b, obj.api_key());

        GMExtWire.writeBool(b, obj.app_user_id() != null && obj.app_user_id().isPresent());
        if (obj.app_user_id() != null && obj.app_user_id().isPresent())
        {
            GMExtWire.writeString(b, obj.app_user_id().get());
        }

        GMExtWire.writeBool(b, obj.purchases_are_completed_by() != null && obj.purchases_are_completed_by().isPresent());
        if (obj.purchases_are_completed_by() != null && obj.purchases_are_completed_by().isPresent())
        {
            GMExtWire.writeI32(b, obj.purchases_are_completed_by().get());
        }

        GMExtWire.writeBool(b, obj.store_kit_version() != null && obj.store_kit_version().isPresent());
        if (obj.store_kit_version() != null && obj.store_kit_version().isPresent())
        {
            GMExtWire.writeI32(b, obj.store_kit_version().get());
        }

        GMExtWire.writeBool(b, obj.entitlement_verification_mode() != null && obj.entitlement_verification_mode().isPresent());
        if (obj.entitlement_verification_mode() != null && obj.entitlement_verification_mode().isPresent())
        {
            GMExtWire.writeI32(b, obj.entitlement_verification_mode().get());
        }

        GMExtWire.writeBool(b, obj.show_in_app_messages_automatically() != null && obj.show_in_app_messages_automatically().isPresent());
        if (obj.show_in_app_messages_automatically() != null && obj.show_in_app_messages_automatically().isPresent())
        {
            GMExtWire.writeBool(b, obj.show_in_app_messages_automatically().get());
        }

        GMExtWire.writeBool(b, obj.diagnostics_enabled() != null && obj.diagnostics_enabled().isPresent());
        if (obj.diagnostics_enabled() != null && obj.diagnostics_enabled().isPresent())
        {
            GMExtWire.writeBool(b, obj.diagnostics_enabled().get());
        }

        GMExtWire.writeBool(b, obj.pending_transactions_for_prepaid_plans() != null && obj.pending_transactions_for_prepaid_plans().isPresent());
        if (obj.pending_transactions_for_prepaid_plans() != null && obj.pending_transactions_for_prepaid_plans().isPresent())
        {
            GMExtWire.writeBool(b, obj.pending_transactions_for_prepaid_plans().get());
        }

        GMExtWire.writeBool(b, obj.preferred_ui_locale() != null && obj.preferred_ui_locale().isPresent());
        if (obj.preferred_ui_locale() != null && obj.preferred_ui_locale().isPresent())
        {
            GMExtWire.writeString(b, obj.preferred_ui_locale().get());
        }

    }
}
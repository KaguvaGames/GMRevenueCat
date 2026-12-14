// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.records;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.codecs.*;

import java.nio.ByteBuffer;
import java.util.Optional;

public record RevenueCatConfiguration(String api_key, java.util.Optional<String> app_user_id, java.util.Optional<Integer> purchases_are_completed_by, java.util.Optional<Integer> store_kit_version, java.util.Optional<Integer> entitlement_verification_mode, java.util.Optional<Boolean> show_in_app_messages_automatically, java.util.Optional<Boolean> diagnostics_enabled, java.util.Optional<Boolean> pending_transactions_for_prepaid_plans, java.util.Optional<String> preferred_ui_locale) implements GMExtWire.ITypedStruct
{
    public static final int CODEC_ID = 0;
    @Override
    public void encode(GMExtWire.IByteWriter b)
    {
        RevenueCatConfigurationCodec.write(b, this);
    }
}

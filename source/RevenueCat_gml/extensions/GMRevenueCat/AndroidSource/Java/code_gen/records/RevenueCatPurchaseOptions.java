// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.records;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.codecs.*;

import java.nio.ByteBuffer;
import java.util.Optional;

public record RevenueCatPurchaseOptions(java.util.Optional<String> old_product_id, java.util.Optional<Integer> replacement_mode, java.util.Optional<Boolean> is_personalized_price, java.util.Optional<Integer> quantity) implements GMExtWire.ITypedStruct
{
    public static final int CODEC_ID = 1;
    @Override
    public void encode(GMExtWire.IByteWriter b)
    {
        RevenueCatPurchaseOptionsCodec.write(b, this);
    }
}

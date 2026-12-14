// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import java.util.Optional;
import ${YYAndroidPackageName}.records.*;

public final class RevenueCatPurchaseOptionsCodec {
    private RevenueCatPurchaseOptionsCodec()
    {
    }
    public static RevenueCatPurchaseOptions read(ByteBuffer b)
    {
        java.util.Optional<String> old_product_id = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            String __opt_old_product_id = GMExtWire.readString(b);
            old_product_id = java.util.Optional.of(__opt_old_product_id);
        }

        java.util.Optional<Integer> replacement_mode = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            int __opt_replacement_mode = GMExtWire.readI32(b);
            replacement_mode = java.util.Optional.of(__opt_replacement_mode);
        }

        java.util.Optional<Boolean> is_personalized_price = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            boolean __opt_is_personalized_price = GMExtWire.readBool(b);
            is_personalized_price = java.util.Optional.of(__opt_is_personalized_price);
        }

        java.util.Optional<Integer> quantity = java.util.Optional.empty();
        if (GMExtWire.readBool(b))
        {
            int __opt_quantity = GMExtWire.readI32(b);
            quantity = java.util.Optional.of(__opt_quantity);
        }

        return new RevenueCatPurchaseOptions(old_product_id, replacement_mode, is_personalized_price, quantity);
    }

    public static void write(GMExtWire.IByteWriter b, RevenueCatPurchaseOptions obj)
    {
        GMExtWire.writeBool(b, obj.old_product_id() != null && obj.old_product_id().isPresent());
        if (obj.old_product_id() != null && obj.old_product_id().isPresent())
        {
            GMExtWire.writeString(b, obj.old_product_id().get());
        }

        GMExtWire.writeBool(b, obj.replacement_mode() != null && obj.replacement_mode().isPresent());
        if (obj.replacement_mode() != null && obj.replacement_mode().isPresent())
        {
            GMExtWire.writeI32(b, obj.replacement_mode().get());
        }

        GMExtWire.writeBool(b, obj.is_personalized_price() != null && obj.is_personalized_price().isPresent());
        if (obj.is_personalized_price() != null && obj.is_personalized_price().isPresent())
        {
            GMExtWire.writeBool(b, obj.is_personalized_price().get());
        }

        GMExtWire.writeBool(b, obj.quantity() != null && obj.quantity().isPresent());
        if (obj.quantity() != null && obj.quantity().isPresent())
        {
            GMExtWire.writeI32(b, obj.quantity().get());
        }

    }
}
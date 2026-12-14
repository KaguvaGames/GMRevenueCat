// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatProductType
{
    Unknown((int)-1),
    Consumable((int)0),
    NonConsumable((int)1),
    NonRenewableSubscription((int)2),
    AutoRenewableSubscription((int)3);

    private final int value;
    private RevenueCatProductType(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatProductType from(int v)
    {
        switch (v)
        {
            case -1:
                return RevenueCatProductType.Unknown;
            case 0:
                return RevenueCatProductType.Consumable;
            case 1:
                return RevenueCatProductType.NonConsumable;
            case 2:
                return RevenueCatProductType.NonRenewableSubscription;
            case 3:
                return RevenueCatProductType.AutoRenewableSubscription;
            default:
                return null;
        }
    }
}
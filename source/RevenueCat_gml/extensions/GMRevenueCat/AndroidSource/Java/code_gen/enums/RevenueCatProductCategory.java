// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatProductCategory
{
    Subscription((int)0),
    NonSubscription((int)1),
    Unknown((int)2);

    private final int value;
    private RevenueCatProductCategory(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatProductCategory from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatProductCategory.Subscription;
            case 1:
                return RevenueCatProductCategory.NonSubscription;
            case 2:
                return RevenueCatProductCategory.Unknown;
            default:
                return null;
        }
    }
}
// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatStoreKitVersion
{
    Default((int)0),
    StoreKit1((int)1),
    StoreKit2((int)2);

    private final int value;
    private RevenueCatStoreKitVersion(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatStoreKitVersion from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatStoreKitVersion.Default;
            case 1:
                return RevenueCatStoreKitVersion.StoreKit1;
            case 2:
                return RevenueCatStoreKitVersion.StoreKit2;
            default:
                return null;
        }
    }
}
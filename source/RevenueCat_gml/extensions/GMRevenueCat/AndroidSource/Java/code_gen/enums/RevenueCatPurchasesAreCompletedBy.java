// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatPurchasesAreCompletedBy
{
    RevenueCat((int)0),
    MyApp((int)1);

    private final int value;
    private RevenueCatPurchasesAreCompletedBy(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatPurchasesAreCompletedBy from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatPurchasesAreCompletedBy.RevenueCat;
            case 1:
                return RevenueCatPurchasesAreCompletedBy.MyApp;
            default:
                return null;
        }
    }
}
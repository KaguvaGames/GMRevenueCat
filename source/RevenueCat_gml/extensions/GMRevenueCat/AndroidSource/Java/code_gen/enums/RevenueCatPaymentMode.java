// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatPaymentMode
{
    None((int)-1),
    PayAsYouGo((int)0),
    PayUpFront((int)1),
    FreeTrial((int)2);

    private final int value;
    private RevenueCatPaymentMode(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatPaymentMode from(int v)
    {
        switch (v)
        {
            case -1:
                return RevenueCatPaymentMode.None;
            case 0:
                return RevenueCatPaymentMode.PayAsYouGo;
            case 1:
                return RevenueCatPaymentMode.PayUpFront;
            case 2:
                return RevenueCatPaymentMode.FreeTrial;
            default:
                return null;
        }
    }
}
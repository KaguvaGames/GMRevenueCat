// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatReplacementMode
{
    Default((int)0),
    WithoutProration((int)1),
    WithTimeProration((int)2),
    ChargeFullPrice((int)3),
    ChargeProratedPrice((int)4),
    Deferred((int)5);

    private final int value;
    private RevenueCatReplacementMode(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatReplacementMode from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatReplacementMode.Default;
            case 1:
                return RevenueCatReplacementMode.WithoutProration;
            case 2:
                return RevenueCatReplacementMode.WithTimeProration;
            case 3:
                return RevenueCatReplacementMode.ChargeFullPrice;
            case 4:
                return RevenueCatReplacementMode.ChargeProratedPrice;
            case 5:
                return RevenueCatReplacementMode.Deferred;
            default:
                return null;
        }
    }
}
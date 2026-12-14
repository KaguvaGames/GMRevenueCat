// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatPeriodType
{
    Normal((int)0),
    Intro((int)1),
    Trial((int)2),
    Prepaid((int)3);

    private final int value;
    private RevenueCatPeriodType(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatPeriodType from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatPeriodType.Normal;
            case 1:
                return RevenueCatPeriodType.Intro;
            case 2:
                return RevenueCatPeriodType.Trial;
            case 3:
                return RevenueCatPeriodType.Prepaid;
            default:
                return null;
        }
    }
}
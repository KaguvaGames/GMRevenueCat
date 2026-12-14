// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatLogLevel
{
    Verbose((int)0),
    Debug((int)1),
    Info((int)2),
    Warn((int)3),
    Error((int)4);

    private final int value;
    private RevenueCatLogLevel(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatLogLevel from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatLogLevel.Verbose;
            case 1:
                return RevenueCatLogLevel.Debug;
            case 2:
                return RevenueCatLogLevel.Info;
            case 3:
                return RevenueCatLogLevel.Warn;
            case 4:
                return RevenueCatLogLevel.Error;
            default:
                return null;
        }
    }
}
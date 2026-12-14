// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatStatus
{
    Ok((int)0),
    NotConfigured((int)-1),
    NotSupported((int)-2),
    InvalidArgument((int)-3),
    Busy((int)-4),
    NoActivity((int)-5),
    AlreadyConfigured((int)-6),
    UnknownPackage((int)-7),
    UnknownProduct((int)-8),
    SdkError((int)-100);

    private final int value;
    private RevenueCatStatus(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatStatus from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatStatus.Ok;
            case -1:
                return RevenueCatStatus.NotConfigured;
            case -2:
                return RevenueCatStatus.NotSupported;
            case -3:
                return RevenueCatStatus.InvalidArgument;
            case -4:
                return RevenueCatStatus.Busy;
            case -5:
                return RevenueCatStatus.NoActivity;
            case -6:
                return RevenueCatStatus.AlreadyConfigured;
            case -7:
                return RevenueCatStatus.UnknownPackage;
            case -8:
                return RevenueCatStatus.UnknownProduct;
            case -100:
                return RevenueCatStatus.SdkError;
            default:
                return null;
        }
    }
}
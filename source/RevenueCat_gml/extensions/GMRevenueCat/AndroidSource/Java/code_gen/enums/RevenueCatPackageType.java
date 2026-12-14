// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatPackageType
{
    Unknown((int)-2),
    Custom((int)-1),
    Lifetime((int)0),
    Annual((int)1),
    SixMonth((int)2),
    ThreeMonth((int)3),
    TwoMonth((int)4),
    Monthly((int)5),
    Weekly((int)6);

    private final int value;
    private RevenueCatPackageType(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatPackageType from(int v)
    {
        switch (v)
        {
            case -2:
                return RevenueCatPackageType.Unknown;
            case -1:
                return RevenueCatPackageType.Custom;
            case 0:
                return RevenueCatPackageType.Lifetime;
            case 1:
                return RevenueCatPackageType.Annual;
            case 2:
                return RevenueCatPackageType.SixMonth;
            case 3:
                return RevenueCatPackageType.ThreeMonth;
            case 4:
                return RevenueCatPackageType.TwoMonth;
            case 5:
                return RevenueCatPackageType.Monthly;
            case 6:
                return RevenueCatPackageType.Weekly;
            default:
                return null;
        }
    }
}
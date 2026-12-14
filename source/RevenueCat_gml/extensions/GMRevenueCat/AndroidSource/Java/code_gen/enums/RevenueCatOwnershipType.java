// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatOwnershipType
{
    Purchased((int)0),
    FamilyShared((int)1),
    Unknown((int)2),
    Assigned((int)3);

    private final int value;
    private RevenueCatOwnershipType(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatOwnershipType from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatOwnershipType.Purchased;
            case 1:
                return RevenueCatOwnershipType.FamilyShared;
            case 2:
                return RevenueCatOwnershipType.Unknown;
            case 3:
                return RevenueCatOwnershipType.Assigned;
            default:
                return null;
        }
    }
}
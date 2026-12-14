// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatEntitlementVerificationMode
{
    Disabled((int)0),
    Informational((int)1);

    private final int value;
    private RevenueCatEntitlementVerificationMode(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatEntitlementVerificationMode from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatEntitlementVerificationMode.Disabled;
            case 1:
                return RevenueCatEntitlementVerificationMode.Informational;
            default:
                return null;
        }
    }
}
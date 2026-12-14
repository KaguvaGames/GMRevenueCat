// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatIntroEligibility
{
    Unknown((int)0),
    Ineligible((int)1),
    Eligible((int)2),
    NoIntroOfferExists((int)3);

    private final int value;
    private RevenueCatIntroEligibility(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatIntroEligibility from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatIntroEligibility.Unknown;
            case 1:
                return RevenueCatIntroEligibility.Ineligible;
            case 2:
                return RevenueCatIntroEligibility.Eligible;
            case 3:
                return RevenueCatIntroEligibility.NoIntroOfferExists;
            default:
                return null;
        }
    }
}
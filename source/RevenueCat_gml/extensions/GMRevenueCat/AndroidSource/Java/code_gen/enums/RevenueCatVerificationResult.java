// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatVerificationResult
{
    NotRequested((int)0),
    Verified((int)1),
    Failed((int)2),
    VerifiedOnDevice((int)3);

    private final int value;
    private RevenueCatVerificationResult(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatVerificationResult from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatVerificationResult.NotRequested;
            case 1:
                return RevenueCatVerificationResult.Verified;
            case 2:
                return RevenueCatVerificationResult.Failed;
            case 3:
                return RevenueCatVerificationResult.VerifiedOnDevice;
            default:
                return null;
        }
    }
}
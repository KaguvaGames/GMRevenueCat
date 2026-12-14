// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatRefundRequestStatus
{
    UserCancelled((int)0),
    Success((int)1),
    Error((int)2);

    private final int value;
    private RevenueCatRefundRequestStatus(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatRefundRequestStatus from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatRefundRequestStatus.UserCancelled;
            case 1:
                return RevenueCatRefundRequestStatus.Success;
            case 2:
                return RevenueCatRefundRequestStatus.Error;
            default:
                return null;
        }
    }
}
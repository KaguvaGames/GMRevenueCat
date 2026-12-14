// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatStore
{
    AppStore((int)0),
    MacAppStore((int)1),
    PlayStore((int)2),
    Stripe((int)3),
    Promotional((int)4),
    UnknownStore((int)5),
    Amazon((int)6),
    RcBilling((int)7),
    External((int)8),
    Paddle((int)9),
    TestStore((int)10),
    Galaxy((int)11),
    Roku((int)12),
    PayPal((int)13);

    private final int value;
    private RevenueCatStore(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatStore from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatStore.AppStore;
            case 1:
                return RevenueCatStore.MacAppStore;
            case 2:
                return RevenueCatStore.PlayStore;
            case 3:
                return RevenueCatStore.Stripe;
            case 4:
                return RevenueCatStore.Promotional;
            case 5:
                return RevenueCatStore.UnknownStore;
            case 6:
                return RevenueCatStore.Amazon;
            case 7:
                return RevenueCatStore.RcBilling;
            case 8:
                return RevenueCatStore.External;
            case 9:
                return RevenueCatStore.Paddle;
            case 10:
                return RevenueCatStore.TestStore;
            case 11:
                return RevenueCatStore.Galaxy;
            case 12:
                return RevenueCatStore.Roku;
            case 13:
                return RevenueCatStore.PayPal;
            default:
                return null;
        }
    }
}
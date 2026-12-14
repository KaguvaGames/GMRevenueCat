// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatAttribute
{
    Email((int)0),
    DisplayName((int)1),
    PhoneNumber((int)2),
    PushToken((int)3),
    AdjustId((int)4),
    AppsflyerId((int)5),
    FbAnonymousId((int)6),
    MparticleId((int)7),
    OnesignalId((int)8),
    OnesignalUserId((int)9),
    AirshipChannelId((int)10),
    CleverTapId((int)11),
    MixpanelDistinctId((int)12),
    FirebaseAppInstanceId((int)13),
    KochavaDeviceId((int)14),
    TenjinAnalyticsInstallationId((int)15),
    PostHogUserId((int)16),
    AirbridgeDeviceId((int)17),
    SingularDeviceId((int)18),
    MediaSource((int)19),
    Campaign((int)20),
    AdGroup((int)21),
    Ad((int)22),
    Keyword((int)23),
    Creative((int)24);

    private final int value;
    private RevenueCatAttribute(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatAttribute from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatAttribute.Email;
            case 1:
                return RevenueCatAttribute.DisplayName;
            case 2:
                return RevenueCatAttribute.PhoneNumber;
            case 3:
                return RevenueCatAttribute.PushToken;
            case 4:
                return RevenueCatAttribute.AdjustId;
            case 5:
                return RevenueCatAttribute.AppsflyerId;
            case 6:
                return RevenueCatAttribute.FbAnonymousId;
            case 7:
                return RevenueCatAttribute.MparticleId;
            case 8:
                return RevenueCatAttribute.OnesignalId;
            case 9:
                return RevenueCatAttribute.OnesignalUserId;
            case 10:
                return RevenueCatAttribute.AirshipChannelId;
            case 11:
                return RevenueCatAttribute.CleverTapId;
            case 12:
                return RevenueCatAttribute.MixpanelDistinctId;
            case 13:
                return RevenueCatAttribute.FirebaseAppInstanceId;
            case 14:
                return RevenueCatAttribute.KochavaDeviceId;
            case 15:
                return RevenueCatAttribute.TenjinAnalyticsInstallationId;
            case 16:
                return RevenueCatAttribute.PostHogUserId;
            case 17:
                return RevenueCatAttribute.AirbridgeDeviceId;
            case 18:
                return RevenueCatAttribute.SingularDeviceId;
            case 19:
                return RevenueCatAttribute.MediaSource;
            case 20:
                return RevenueCatAttribute.Campaign;
            case 21:
                return RevenueCatAttribute.AdGroup;
            case 22:
                return RevenueCatAttribute.Ad;
            case 23:
                return RevenueCatAttribute.Keyword;
            case 24:
                return RevenueCatAttribute.Creative;
            default:
                return null;
        }
    }
}
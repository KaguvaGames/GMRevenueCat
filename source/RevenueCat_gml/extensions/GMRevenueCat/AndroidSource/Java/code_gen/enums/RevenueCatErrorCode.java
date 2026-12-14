// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatErrorCode
{
    None((int)-1),
    Unknown((int)0),
    PurchaseCancelled((int)1),
    StoreProblem((int)2),
    PurchaseNotAllowed((int)3),
    PurchaseInvalid((int)4),
    ProductNotAvailableForPurchase((int)5),
    ProductAlreadyPurchased((int)6),
    ReceiptAlreadyInUse((int)7),
    InvalidReceipt((int)8),
    MissingReceiptFile((int)9),
    Network((int)10),
    InvalidCredentials((int)11),
    UnexpectedBackendResponse((int)12),
    ReceiptInUseByOtherSubscriber((int)13),
    InvalidAppUserId((int)14),
    OperationAlreadyInProgress((int)15),
    UnknownBackend((int)16),
    InvalidAppleSubscriptionKey((int)17),
    Ineligible((int)18),
    InsufficientPermissions((int)19),
    PaymentPending((int)20),
    InvalidSubscriberAttributes((int)21),
    LogOutAnonymousUser((int)22),
    Configuration((int)23),
    Unsupported((int)24),
    EmptySubscriberAttributes((int)25),
    ProductDiscountMissingIdentifier((int)26),
    ProductDiscountMissingSubscriptionGroupIdentifier((int)28),
    CustomerInfo((int)29),
    SystemInfo((int)30),
    BeginRefundRequest((int)31),
    ProductRequestTimedOut((int)32),
    ApiEndpointBlocked((int)33),
    InvalidPromotionalOffer((int)34),
    OfflineConnection((int)35),
    FeatureNotAvailableInCustomEntitlementsComputationMode((int)36),
    SignatureVerificationFailed((int)37),
    FeatureNotSupportedWithStoreKit1((int)38),
    InvalidWebPurchaseToken((int)39),
    PurchaseBelongsToOtherUser((int)40),
    ExpiredWebPurchaseToken((int)41),
    TestStoreSimulatedPurchase((int)42);

    private final int value;
    private RevenueCatErrorCode(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatErrorCode from(int v)
    {
        switch (v)
        {
            case -1:
                return RevenueCatErrorCode.None;
            case 0:
                return RevenueCatErrorCode.Unknown;
            case 1:
                return RevenueCatErrorCode.PurchaseCancelled;
            case 2:
                return RevenueCatErrorCode.StoreProblem;
            case 3:
                return RevenueCatErrorCode.PurchaseNotAllowed;
            case 4:
                return RevenueCatErrorCode.PurchaseInvalid;
            case 5:
                return RevenueCatErrorCode.ProductNotAvailableForPurchase;
            case 6:
                return RevenueCatErrorCode.ProductAlreadyPurchased;
            case 7:
                return RevenueCatErrorCode.ReceiptAlreadyInUse;
            case 8:
                return RevenueCatErrorCode.InvalidReceipt;
            case 9:
                return RevenueCatErrorCode.MissingReceiptFile;
            case 10:
                return RevenueCatErrorCode.Network;
            case 11:
                return RevenueCatErrorCode.InvalidCredentials;
            case 12:
                return RevenueCatErrorCode.UnexpectedBackendResponse;
            case 13:
                return RevenueCatErrorCode.ReceiptInUseByOtherSubscriber;
            case 14:
                return RevenueCatErrorCode.InvalidAppUserId;
            case 15:
                return RevenueCatErrorCode.OperationAlreadyInProgress;
            case 16:
                return RevenueCatErrorCode.UnknownBackend;
            case 17:
                return RevenueCatErrorCode.InvalidAppleSubscriptionKey;
            case 18:
                return RevenueCatErrorCode.Ineligible;
            case 19:
                return RevenueCatErrorCode.InsufficientPermissions;
            case 20:
                return RevenueCatErrorCode.PaymentPending;
            case 21:
                return RevenueCatErrorCode.InvalidSubscriberAttributes;
            case 22:
                return RevenueCatErrorCode.LogOutAnonymousUser;
            case 23:
                return RevenueCatErrorCode.Configuration;
            case 24:
                return RevenueCatErrorCode.Unsupported;
            case 25:
                return RevenueCatErrorCode.EmptySubscriberAttributes;
            case 26:
                return RevenueCatErrorCode.ProductDiscountMissingIdentifier;
            case 28:
                return RevenueCatErrorCode.ProductDiscountMissingSubscriptionGroupIdentifier;
            case 29:
                return RevenueCatErrorCode.CustomerInfo;
            case 30:
                return RevenueCatErrorCode.SystemInfo;
            case 31:
                return RevenueCatErrorCode.BeginRefundRequest;
            case 32:
                return RevenueCatErrorCode.ProductRequestTimedOut;
            case 33:
                return RevenueCatErrorCode.ApiEndpointBlocked;
            case 34:
                return RevenueCatErrorCode.InvalidPromotionalOffer;
            case 35:
                return RevenueCatErrorCode.OfflineConnection;
            case 36:
                return RevenueCatErrorCode.FeatureNotAvailableInCustomEntitlementsComputationMode;
            case 37:
                return RevenueCatErrorCode.SignatureVerificationFailed;
            case 38:
                return RevenueCatErrorCode.FeatureNotSupportedWithStoreKit1;
            case 39:
                return RevenueCatErrorCode.InvalidWebPurchaseToken;
            case 40:
                return RevenueCatErrorCode.PurchaseBelongsToOtherUser;
            case 41:
                return RevenueCatErrorCode.ExpiredWebPurchaseToken;
            case 42:
                return RevenueCatErrorCode.TestStoreSimulatedPurchase;
            default:
                return null;
        }
    }
}
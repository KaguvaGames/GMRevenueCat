// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatCacheFetchPolicy
{
    CachedOrFetched((int)0),
    FetchCurrent((int)1),
    NotStaleCachedOrFetched((int)2),
    CacheOnly((int)3);

    private final int value;
    private RevenueCatCacheFetchPolicy(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatCacheFetchPolicy from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatCacheFetchPolicy.CachedOrFetched;
            case 1:
                return RevenueCatCacheFetchPolicy.FetchCurrent;
            case 2:
                return RevenueCatCacheFetchPolicy.NotStaleCachedOrFetched;
            case 3:
                return RevenueCatCacheFetchPolicy.CacheOnly;
            default:
                return null;
        }
    }
}
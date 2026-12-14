// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum RevenueCatRecurrenceMode
{
    Unknown((int)0),
    InfiniteRecurring((int)1),
    FiniteRecurring((int)2),
    NonRecurring((int)3);

    private final int value;
    private RevenueCatRecurrenceMode(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static RevenueCatRecurrenceMode from(int v)
    {
        switch (v)
        {
            case 0:
                return RevenueCatRecurrenceMode.Unknown;
            case 1:
                return RevenueCatRecurrenceMode.InfiniteRecurring;
            case 2:
                return RevenueCatRecurrenceMode.FiniteRecurring;
            case 3:
                return RevenueCatRecurrenceMode.NonRecurring;
            default:
                return null;
        }
    }
}
import java.util.HashMap;
import java.util.Map;

/**
 * Financial forecasting tool.
 *
 * Model: future value grows from a present value by a fixed growth rate each
 * period:
 *     FV(0) = presentValue
 *     FV(n) = FV(n-1) * (1 + growthRate)
 *
 * This naturally expresses as recursion: the value in year n depends on the
 * value in year n-1.
 */
public class Forecaster {

    private final double presentValue;
    private final double growthRate; // e.g. 0.08 for 8% per period

    public Forecaster(double presentValue, double growthRate) {
        this.presentValue = presentValue;
        this.growthRate = growthRate;
    }

    /**
     * Naive recursion: each call recomputes from scratch.
     * For this single-branch recurrence it is O(n) calls.
     */
    public double futureValueRecursive(int years) {
        if (years < 0) throw new IllegalArgumentException("years cannot be negative");
        if (years == 0) {
            return presentValue;               // base case
        }
        return futureValueRecursive(years - 1) * (1 + growthRate); // recursive case
    }

    /**
     * Memoized recursion: cache each year's result so it is computed only once.
     * Useful when the same sub-results are requested repeatedly.
     */
    public double futureValueMemoized(int years) {
        if (years < 0) throw new IllegalArgumentException("years cannot be negative");
        return memo(years, new HashMap<>());
    }

    private double memo(int years, Map<Integer, Double> cache) {
        if (years == 0) return presentValue;
        if (cache.containsKey(years)) return cache.get(years);
        double value = memo(years - 1, cache) * (1 + growthRate);
        cache.put(years, value);
        return value;
    }

    /**
     * Iterative version: the same recurrence as a simple loop.
     * O(n) time, O(1) space, no call-stack risk for large n.
     */
    public double futureValueIterative(int years) {
        if (years < 0) throw new IllegalArgumentException("years cannot be negative");
        double value = presentValue;
        for (int i = 0; i < years; i++) {
            value *= (1 + growthRate);
        }
        return value;
    }
}

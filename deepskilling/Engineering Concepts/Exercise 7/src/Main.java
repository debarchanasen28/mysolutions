/**
 * Demo driver for the recursive financial forecasting tool.
 */
public class Main {
    public static void main(String[] args) {
        double presentValue = 10000.0; // starting amount
        double growthRate   = 0.08;    // 8% per year
        Forecaster f = new Forecaster(presentValue, growthRate);

        System.out.printf("Present value: %.2f, growth rate: %.0f%%%n",
                presentValue, growthRate * 100);
        System.out.println("\nYear |   Recursive |    Memoized |   Iterative");
        System.out.println("-----+-------------+-------------+------------");
        for (int year = 0; year <= 10; year++) {
            System.out.printf("%4d | %11.2f | %11.2f | %11.2f%n",
                    year,
                    f.futureValueRecursive(year),
                    f.futureValueMemoized(year),
                    f.futureValueIterative(year));
        }

        // Average growth rate from a series of past values (helper use-case)
        double[] pastValues = {8500, 9000, 9700, 10000};
        double avgRate = averageGrowthRate(pastValues);
        System.out.printf("%nEstimated average growth rate from past data: %.4f (%.2f%%)%n",
                avgRate, avgRate * 100);
    }

    /** Average period-over-period growth rate from a past series. */
    private static double averageGrowthRate(double[] values) {
        double sum = 0;
        for (int i = 1; i < values.length; i++) {
            sum += (values[i] - values[i - 1]) / values[i - 1];
        }
        return sum / (values.length - 1);
    }
}

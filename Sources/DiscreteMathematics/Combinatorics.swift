public enum Combinatorics {
    public static func factorial(_ n: Int) -> UInt64? {
        permutations(n, taking: n)
    }

    /// Returns the number of ordered selections without replacement.
    public static func permutations(_ n: Int, taking k: Int) -> UInt64? {
        guard n >= 0, k >= 0, k <= n else { return nil }
        var value: UInt64 = 1
        for offset in 0..<k {
            let (product, overflow) = value.multipliedReportingOverflow(by: UInt64(n - offset))
            guard !overflow else { return nil }
            value = product
        }
        return value
    }

    /// Returns the binomial coefficient, reducing factors before multiplication.
    public static func combinations(_ n: Int, taking k: Int) -> UInt64? {
        guard n >= 0, k >= 0, k <= n else { return nil }
        let terms = min(k, n - k)
        guard terms > 0 else { return 1 }
        var value: UInt64 = 1

        for step in 1...terms {
            let numerator = UInt64(n - terms + step)
            let denominator = UInt64(step)
            let common = greatestCommonDivisor(numerator, denominator)
            let (product, overflow) = (value / (denominator / common))
                .multipliedReportingOverflow(by: numerator / common)
            guard !overflow else { return nil }
            value = product
        }
        return value
    }

    private static func greatestCommonDivisor(_ a: UInt64, _ b: UInt64) -> UInt64 {
        var (left, right) = (a, b)
        while right != 0 {
            (left, right) = (right, left % right)
        }
        return left
    }
}

public enum DynamicProgramming {
    /// Returns F(n), or nil for a negative index or an unrepresentable result.
    public static func fibonacci(_ n: Int) -> UInt64? {
        guard n >= 0 else { return nil }
        guard n > 1 else { return UInt64(n) }
        var previous: UInt64 = 0
        var current: UInt64 = 1
        for _ in 1..<n {
            let (next, overflow) = previous.addingReportingOverflow(current)
            guard !overflow else { return nil }
            (previous, current) = (current, next)
        }
        return current
    }

    /// Returns the LCS length using one row of storage.
    public static func longestCommonSubsequence<T: Equatable>(_ first: [T], _ second: [T]) -> Int {
        let (rows, columns) = first.count >= second.count ? (first, second) : (second, first)
        guard !columns.isEmpty else { return 0 }
        var counts = [Int](repeating: 0, count: columns.count + 1)
        for element in rows {
            var diagonal = 0
            for (index, other) in columns.enumerated() {
                let above = counts[index + 1]
                counts[index + 1] = element == other ? diagonal + 1 : max(above, counts[index])
                diagonal = above
            }
        }
        return counts.last ?? 0
    }

    /// Finds the minimum number of coins with unlimited supply, or nil if impossible.
    /// The amount must be nonnegative and denominations must be positive.
    public static func minimumCoins(for amount: Int, using denominations: [Int]) -> Int? {
        guard amount >= 0, amount < Int.max, denominations.allSatisfy({ $0 > 0 }) else { return nil }
        if amount == 0 { return 0 }
        let coins = Set(denominations.filter { $0 <= amount })
        guard !coins.isEmpty else { return nil }
        var count = [Int?](repeating: nil, count: amount + 1)
        count[0] = 0
        for subtotal in 1...amount {
            for coin in coins where coin <= subtotal {
                guard let previous = count[subtotal - coin] else { continue }
                let candidate = previous + 1
                count[subtotal] = min(count[subtotal] ?? candidate, candidate)
            }
        }
        return count[amount]
    }
}

public enum Searching {
    /// Returns the first matching index.
    public static func linear<T: Equatable>(_ target: T, in values: [T]) -> Int? {
        values.firstIndex(of: target)
    }

    /// Returns the first matching index in an ascending sorted array.
    public static func binary<T: Comparable>(_ target: T, in values: [T]) -> Int? {
        var lower = 0
        var upper = values.count
        while lower < upper {
            let middle = lower + (upper - lower) / 2
            if values[middle] < target {
                lower = middle + 1
            } else {
                upper = middle
            }
        }
        return lower < values.count && values[lower] == target ? lower : nil
    }
}

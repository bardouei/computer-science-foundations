import DataStructures

public enum Sorting {
    /// Stable insertion sort, useful for small or nearly sorted inputs.
    public static func insertion<T: Comparable>(_ values: [T]) -> [T] {
        var result = values
        for index in result.indices.dropFirst() {
            let value = result[index]
            var position = index
            while position > 0 && value < result[position - 1] {
                result[position] = result[position - 1]
                position -= 1
            }
            result[position] = value
        }
        return result
    }

    /// Stable merge sort. The ordering closure must define a strict ordering.
    public static func merge<T>(_ values: [T], by precedes: (T, T) -> Bool) -> [T] {
        var result = values
        var buffer = values
        mergeSort(&result, buffer: &buffer, lower: 0, upper: result.count, by: precedes)
        return result
    }

    public static func merge<T: Comparable>(_ values: [T]) -> [T] {
        merge(values, by: <)
    }

    /// Sorts by inserting each value into a min-heap, then removing the minimum repeatedly.
    public static func heap<T: Comparable>(_ values: [T]) -> [T] {
        var heap = BinaryHeap<T>(orderedBy: <)
        for value in values {
            heap.insert(value)
        }
        var result: [T] = []
        result.reserveCapacity(values.count)
        while let value = heap.removeFirst() {
            result.append(value)
        }
        return result
    }

    private static func mergeSort<T>(
        _ values: inout [T],
        buffer: inout [T],
        lower: Int,
        upper: Int,
        by precedes: (T, T) -> Bool
    ) {
        guard upper - lower > 1 else { return }
        let middle = lower + (upper - lower) / 2
        mergeSort(&values, buffer: &buffer, lower: lower, upper: middle, by: precedes)
        mergeSort(&values, buffer: &buffer, lower: middle, upper: upper, by: precedes)

        var left = lower
        var right = middle
        for destination in lower..<upper {
            if left < middle && (right == upper || !precedes(values[right], values[left])) {
                buffer[destination] = values[left]
                left += 1
            } else {
                buffer[destination] = values[right]
                right += 1
            }
        }
        for index in lower..<upper {
            values[index] = buffer[index]
        }
    }
}

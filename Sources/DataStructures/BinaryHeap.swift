/// A priority queue. The ordering closure defines which element takes priority.
public struct BinaryHeap<Element> {
    private var elements: [Element] = []
    private let precedes: (Element, Element) -> Bool

    public init(orderedBy precedes: @escaping (Element, Element) -> Bool) {
        self.precedes = precedes
    }

    public var count: Int { elements.count }
    public var isEmpty: Bool { elements.isEmpty }
    public var peek: Element? { elements.first }

    public mutating func insert(_ element: Element) {
        elements.append(element)
        var child = elements.count - 1
        while child > 0 {
            let parent = (child - 1) / 2
            guard precedes(elements[child], elements[parent]) else { break }
            elements.swapAt(child, parent)
            child = parent
        }
    }

    @discardableResult
    public mutating func removeFirst() -> Element? {
        guard !elements.isEmpty else { return nil }
        elements.swapAt(0, elements.count - 1)
        let first = elements.removeLast()
        var parent = 0
        while parent < elements.count / 2 {
            let left = 2 * parent + 1
            let right = left + 1
            let child = right < elements.count && precedes(elements[right], elements[left]) ? right : left
            guard precedes(elements[child], elements[parent]) else { break }
            elements.swapAt(parent, child)
            parent = child
        }
        return first
    }
}

/// A first-in, first-out collection with amortized constant-time enqueue and dequeue.
public struct Queue<Element> {
    private var slots: [Element?] = []
    private var head = 0

    public init() {}

    public var count: Int { slots.count - head }
    public var isEmpty: Bool { count == 0 }
    public var front: Element? { isEmpty ? nil : slots[head] }

    public mutating func enqueue(_ element: Element) {
        slots.append(.some(element))
    }

    @discardableResult
    public mutating func dequeue() -> Element? {
        guard !isEmpty else { return nil }
        let element = slots[head]
        slots[head] = nil
        head += 1
        if count == 0 {
            slots.removeAll(keepingCapacity: true)
            head = 0
        } else if head >= count {
            slots.removeFirst(head)
            head = 0
        }
        return element
    }
}

/// An unbalanced, reference-semantics search tree that stores unique values.
public final class BinarySearchTree<Element: Comparable> {
    private final class Node {
        var value: Element
        var left: Node?
        var right: Node?

        init(_ value: Element) {
            self.value = value
        }
    }

    private var root: Node?
    public private(set) var count = 0

    public init() {}

    public func contains(_ value: Element) -> Bool {
        locate(value).node != nil
    }

    @discardableResult
    public func insert(_ value: Element) -> Bool {
        let (node, parent) = locate(value)
        guard node == nil else { return false }
        let newNode = Node(value)
        if let parent {
            if value < parent.value {
                parent.left = newNode
            } else {
                parent.right = newNode
            }
        } else {
            root = newNode
        }
        count += 1
        return true
    }

    @discardableResult
    public func remove(_ value: Element) -> Bool {
        let (found, parent) = locate(value)
        guard let node = found else { return false }

        if node.left != nil, let right = node.right {
            var successor = right
            var successorParent = node
            while let next = successor.left {
                successorParent = successor
                successor = next
            }
            node.value = successor.value
            replace(successor, under: successorParent, with: successor.right)
        } else {
            replace(node, under: parent, with: node.left ?? node.right)
        }
        count -= 1
        return true
    }

    public func inOrder() -> [Element] {
        var result: [Element] = []
        result.reserveCapacity(count)
        var stack = Stack<Node>()
        var current = root
        while current != nil || !stack.isEmpty {
            while let node = current {
                stack.push(node)
                current = node.left
            }
            guard let node = stack.pop() else { break }
            result.append(node.value)
            current = node.right
        }
        return result
    }

    private func locate(_ value: Element) -> (node: Node?, parent: Node?) {
        var current = root
        var parent: Node?
        while let node = current {
            if node.value == value { return (node, parent) }
            parent = node
            current = value < node.value ? node.left : node.right
        }
        return (nil, parent)
    }

    private func replace(_ node: Node, under parent: Node?, with replacement: Node?) {
        if let parent {
            if parent.left === node {
                parent.left = replacement
            } else {
                parent.right = replacement
            }
        } else {
            root = replacement
        }
    }
}

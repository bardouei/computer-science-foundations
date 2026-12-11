# Data Structures

Import `DataStructures` for stacks, queues, heaps, binary search trees and adjacency-list graphs. See the [source](../Sources/DataStructures) and [tests](../Tests/DataStructuresTests).

## Linear collections and priority

```swift
import DataStructures

var stack = Stack<Int>()
stack.push(10)
stack.push(20)
stack.pop()                               // Optional(20)

var queue = Queue<String>()
queue.enqueue("first")
queue.enqueue("second")
queue.dequeue()                           // Optional("first")

var minHeap = BinaryHeap<Int>(orderedBy: <)
minHeap.insert(8)
minHeap.insert(2)
minHeap.removeFirst()                     // Optional(2)
```

The stack and queue are value types. The queue advances a head index, releases consumed entries and periodically compacts the array. Empty lookup or removal returns `nil`. A heap uses a strict ordering closure. Use `<` for minimum-first or `>` for maximum-first.

## Binary search tree

```swift
let tree = BinarySearchTree<Int>()
for number in [5, 3, 8, 7, 9] {
    tree.insert(number)
}
tree.remove(5)
tree.inOrder()                            // [3, 7, 8, 9]
```

The tree stores unique elements and has reference semantics. Insert and remove report whether the collection changed. Removing a node with two children replaces its value with its in-order successor. Sorted insertions can make the tree linear in height.

## Graphs

```swift
var graph = Graph<String>()                // undirected
graph.addEdge(from: "A", to: "B")
graph.addEdge(from: "B", to: "C")
graph.addVertex("D")
graph.breadthFirst(from: "A")              // ["A", "B", "C"]
graph.depthFirst(from: "A")                // ["A", "B", "C"]
graph.shortestPath(from: "A", to: "C")     // Optional(["A", "B", "C"])
graph.shortestPath(from: "A", to: "D")     // nil
```

Use `Graph<String>(.directed)` for one-way edges. Insertion creates missing endpoints and ignores duplicate edges. Each traversal follows neighbor insertion order. BFS finds distances and shortest paths by edge count. DFS explores one branch before its siblings. Unknown start vertices produce an empty traversal, and unreachable vertices have no distance.

## Complexity

| Operation | Time | Extra space |
|---|---:|---:|
| Stack push or pop, queue enqueue or dequeue | O(1) amortized | O(n) stored elements and capacity |
| Heap insertion or removal | O(log n) | O(n) total storage |
| Heap peek, queue front, stack top | O(1) | O(1) per lookup |
| Tree search, insert or remove | O(h), where h is tree height | O(1) per operation |
| Tree in-order traversal | O(n) | O(h) traversal stack and O(n) result |
| Graph BFS, distances or shortest path | O(V + E) | O(V) auxiliary storage |
| Graph DFS | O(V + E) | O(V + E) worst-case auxiliary storage |

The graph stores O(V + E) adjacency entries. An edge insertion checks duplicates in the corresponding neighbor list and takes time proportional to the degree of the affected vertices.

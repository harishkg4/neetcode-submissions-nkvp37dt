class LRUCache {

    private class Node {
        var key: Int
        var val: Int
        var prev: Node?
        var next: Node?

        init(_ key: Int, _ val: Int) {
            self.key = key
            self.val = val
        }

    }

    private var capacity: Int
    private var map: [Int: Node] = [:]
    private var head: Node = Node(0, 0)
    private var tail: Node = Node(0, 0)

    init(_ capacity: Int) {
        self.capacity = capacity
        map.reserveCapacity(capacity)
        head.next = tail
        tail.prev = head
    }

    func get(_ key: Int) -> Int {
        guard let  node = map[key] else {
            return -1
        }

        moveToFront(node)
        return node.val
    }

    func put(_ key: Int, _ value: Int) {

        if let node = map[key] {
            node.val = value
            moveToFront(node)
            return
        }

        if map.count >= capacity, let lruNode = tail.prev, lruNode !== head {
            removeNode(lruNode)
            map.removeValue(forKey: lruNode.key)
        }

        let node = Node(key, value)
        map[key] = node
        AddToFront(node)
    }

    private func moveToFront(_ node: Node) {
         removeNode(node)
         AddToFront(node)
    }

    private func AddToFront(_ node: Node) {
        let currentHead = head.next
        head.next = node
        node.prev = head
        node.next = currentHead
        currentHead?.prev = node
    }

    private func removeNode(_ node: Node) {
        node.prev?.next = node.next
        node.next?.prev = node.prev
        node.prev = nil
        node.next = nil
        
    }
}

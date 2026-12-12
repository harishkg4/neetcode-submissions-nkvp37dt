/*
// Definition for a Node.
class Node {
    var val: Int
    var next: Node?
    var random: Node?
    init(_ val: Int) {
        self.val = val
        self.next = nil
        self.random = nil
    }
}
*/

class Solution {
    func copyRandomList(_ head: Node?) -> Node? {
        guard let head = head else { return nil }
        var copies: [ObjectIdentifier: Node] = [:]
        var nHead: Node? = head

        while let node = nHead {
            copies[ObjectIdentifier(node)] = Node(node.val)
            nHead = nHead?.next
        }

        nHead = head

        while let node = nHead {
            let copy = copies[ObjectIdentifier(node)]
            copy?.next = node.next.flatMap {copies[ObjectIdentifier($0)]}
            copy?.random = node.random.flatMap {copies[ObjectIdentifier($0)]}
            nHead = nHead?.next
        }

        return copies[ObjectIdentifier(head)]
    }
}

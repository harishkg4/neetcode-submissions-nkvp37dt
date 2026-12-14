/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func reverseKGroup(_ head: ListNode?, _ k: Int) -> ListNode? {

        guard k > 1, let head = head else { return head }

        let dummy = ListNode(0)
        dummy.next = head
        var groupPrev = dummy

        var current: ListNode? = head

        while let groupStart = current {
            var kth: ListNode? = groupStart

            var count = 1
            while count < k, kth != nil {
                kth = kth?.next
                count += 1
            }

            guard let groupEnd = kth else{
                break
            }

            var nextKStart = groupEnd.next

            var prev: ListNode? = nextKStart
            
            var curr: ListNode? = groupStart

            while let node = curr, node !== nextKStart {
                let nextNode = node.next
                node.next = prev
                prev = node
                curr = nextNode
            }

            groupPrev.next = groupEnd
            groupPrev = groupStart
            current = nextKStart
            
        }


    return dummy.next

    }
}

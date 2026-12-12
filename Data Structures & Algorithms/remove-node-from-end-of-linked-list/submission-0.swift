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
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        var dummyNode: ListNode? = ListNode(0)
        dummyNode?.next = head
        var left = dummyNode
        var right = dummyNode

        for _ in 0..<n{
            right = right?.next
        }

        while let fn = right, let fastNext = fn.next {
            left = left?.next
            right = right?.next
        }

        left?.next = left?.next?.next

        return dummyNode?.next
    }
}

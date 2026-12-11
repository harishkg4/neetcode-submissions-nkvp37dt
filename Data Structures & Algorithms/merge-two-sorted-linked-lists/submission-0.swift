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
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        var dummyNode = ListNode(0)
        var tail = dummyNode
        var left = list1
        var right = list2

        while let n1 = left, let n2 = right {
            if n1.val < n2.val {
                tail.next = n1
                left = n1.next
            } else {
                tail.next = n2
                right = n2.next
            }
            tail = tail.next!
        }

        let reminder = left ?? right
        tail.next = reminder

        return dummyNode.next
    }
}

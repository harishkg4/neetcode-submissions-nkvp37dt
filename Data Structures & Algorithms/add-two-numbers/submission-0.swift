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
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {

        var l1 = l1
        var l2 = l2
        // guard var l1 = l1 else {
        //     return l2
        // }

        // guard var l2 = l2 else {
        //     return l1
        // }

        var carry = 0
        let resultNode: ListNode = ListNode(0)
        var result = resultNode

        while l1 != nil || l2 != nil {
            
            let sum = (l1?.val ?? 0) + (l2?.val ?? 0) + carry

            let division = sum / 10
            let reminder = sum % 10
            carry = division > 0 ? 1 : 0

            result.next = ListNode(reminder)
            result = result.next!
            l1 = l1?.next
            l2 = l2?.next
        }

        if carry == 1 {
            result.next = ListNode(1)
            result = result.next!
        }

        result.next = nil


    return resultNode.next

    }
}

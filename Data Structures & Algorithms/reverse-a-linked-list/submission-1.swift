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
    func reverseList(_ head: ListNode?) -> ListNode? {
        // First is recurrssion. 
        // second approach is iterative method

        var prev: ListNode? = nil
        var curr = head

        while let current = curr {
            let next = current.next
            curr?.next = prev
            prev = curr
            curr = next
        }

        return prev
    }
}

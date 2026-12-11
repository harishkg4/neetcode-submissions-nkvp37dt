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
    func hasCycle(_ head: ListNode?) -> Bool {
        var slow = head
        var fast = head

        while let fn = fast, let nextFast = fn.next {
            slow = slow?.next
            fast = nextFast.next 

            if slow === fast {
                return true
            }
        }
        
        return false
    }
}

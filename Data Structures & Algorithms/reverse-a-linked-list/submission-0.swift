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
        guard let head = head, head.next != nil else {
            return head
        }

        return recurrsion(head)
    }



    func recurrsion(_ head: ListNode?) -> ListNode? {
        guard let head = head, let nextNode = head.next else {
            return head
        }

        let reverseHead = recurrsion(head.next) 
        nextNode.next = head
        head.next = nil

        return reverseHead
    }
}

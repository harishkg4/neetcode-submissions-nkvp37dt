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
    func reorderList(_ head: ListNode?) {
        var l1 = head
        var l2 = head

        while let fn = l2, let nextFn = fn.next, let nextFast = nextFn.next {
            l1 = l1?.next 
            l2 = nextFast
        }

        let secondHalfHead = l1?.next
        l1?.next = nil
        

        // now head is pointing first half of the loop
        // secondHalfHead is point at secon half the loop
        // now reverse the second of the linke list 

        var prev: ListNode? = nil
        var curr = secondHalfHead

        while let current = curr {
            let next = current.next
            current.next = prev
            prev = current
            curr = next
        }

        var dummyNode = ListNode(0)
        var newHead = dummyNode
        var first = head
        var second = prev

        var isLeft = true
        while let left = first, let right = second {
            if isLeft {
                newHead.next = left
                first = first?.next 
            } else {
                newHead.next = right
                second = second?.next
            }
            newHead = newHead.next!
            isLeft = !isLeft
        }

        let reminder = first ?? second
        newHead.next = reminder
        dummyNode = dummyNode.next!
    }
}

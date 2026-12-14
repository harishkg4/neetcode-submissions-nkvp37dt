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
    func mergeKLists(_ lists: [ListNode?]) -> ListNode? {
        
        guard  !lists.isEmpty else {
            return nil
        }

        var lists = lists

        var step = 1

        while step < lists.count {

            var index = 0
            while (index + step) < lists.count {
                lists[index] = mergeTwoLists(lists[index], lists[index+step])
                index += step * 2
            }

            step *= 2

        }

        return lists[0]

    }

    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        var dummyNode = ListNode(0)
        var result = dummyNode

        var l1 = list1
        var l2 = list2

        while let left = l1, let right = l2 {
            if left.val < right .val {
                result.next = ListNode(left.val)
                l1 = l1?.next
            } else {
                result.next = ListNode(right.val)
                l2 = l2?.next
            }

            result = result.next!
        }

        let reminder = l1 ?? l2
        result.next = reminder

        return dummyNode.next

    }
}

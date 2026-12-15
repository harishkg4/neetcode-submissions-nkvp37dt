/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Solution {
    func invertTree(_ root: TreeNode?) -> TreeNode? {
        // Apple Bradth First or Level Order search technique

        guard let root = root else { return nil }

        var queue: [TreeNode] = [root]
        var headCount = 0

        while headCount < queue.count {
            let node = queue[headCount]
            headCount += 1

            let temp = node.left
            node.left = node.right
            node.right = temp

            if let left = node.left  {
                queue.append(left)
            }

            if let right = node.right {
                queue.append(right)
            }

        }

        return root
    }
}

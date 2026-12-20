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
    func goodNodes(_ root: TreeNode?) -> Int {
        guard let root else {return 0}
        var count = 0
        
        func preOrder(_ node: TreeNode?, _ maxSoFar: Int) {
            guard let node else {return}
            var maxSoFar = maxSoFar

            var currentNodeValue = node.val
            if node.val >= maxSoFar {
                count += 1
                maxSoFar = max(maxSoFar, node.val)
            }

            if let left = node.left { preOrder(left, maxSoFar) }
            if let right = node.right { preOrder(right, maxSoFar) }

        }
        
        preOrder(root, root.val)
        return count

    }
}

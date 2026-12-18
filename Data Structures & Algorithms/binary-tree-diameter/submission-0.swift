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

    func diameterOfBinaryTree(_ root: TreeNode?) -> Int {
        guard let root else {return 0}
        var maxDepth = 0

        @discardableResult
        func depth(of node: TreeNode?) -> Int { 
            guard let node else {return 0}

            let leftDepth = depth(of: node.left)
            let rightDepth = depth(of: node.right)

            maxDepth = max(maxDepth, leftDepth + rightDepth)
            return  1 + max(leftDepth, rightDepth)
        }

        depth(of: root)
        return maxDepth
    }


}

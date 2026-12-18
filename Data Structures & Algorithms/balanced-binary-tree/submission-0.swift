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
    func isBalanced(_ root: TreeNode?) -> Bool {
        return checkHeight(root) == -1 ? false: true
    }

    func checkHeight(_ node: TreeNode?) -> Int {
        guard let node else {return 0}

        let leftHeight = checkHeight(node.left)
        guard leftHeight != -1 else {return -1}

        let rightHeight = checkHeight(node.right)
        guard rightHeight != -1 else {return -1}

        if abs(leftHeight - rightHeight) > 1 {
            return -1
        }

        return 1 + max(leftHeight, rightHeight)

    }

}

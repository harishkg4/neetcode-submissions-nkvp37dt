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
    func isSubtree(_ root: TreeNode?, _ subRoot: TreeNode?) -> Bool {
        guard let subRoot else { return true }
        guard let root else { return false}

            if isSameTree(root, subRoot) {
                return true
            }

            return isSubtree(root.left, subRoot) ||  isSubtree(root.right, subRoot)
    }
    
    func isSameTree(_ p: TreeNode?, _ q: TreeNode?) -> Bool {
        switch (p, q) {
            case (nil, nil):
                return true
            case let(node1?, node2?):
                guard node1.val == node2.val else { return false}

                return isSameTree(node1.left, node2.left) && isSameTree(node1.right, node2.right)
            default: 
                return false
        }
    }
}


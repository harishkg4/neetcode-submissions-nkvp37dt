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
    func kthSmallest(_ root: TreeNode?, _ k: Int) -> Int {
        var remaining = k
        var answer = 0

        // InOrder travere 
        func inOrder(_ node: TreeNode?) {
            guard let node, remaining > 0 else  { return }

            inOrder(node.left)
            guard remaining > 0 else { return }

            remaining -= 1

            if remaining == 0 {
                answer = node.val
                return
            }

            inOrder(node.right)   
        }

        inOrder(root)

        return answer
    }
}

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
    func maxPathSum(_ root: TreeNode?) -> Int {
        // This is trap to use preOrder here. For max path always we need to use postOrder remember

        var maxGain = Int.min

        @discardableResult   
        func gain(_ node: TreeNode?) -> Int {
            guard let node else {return 0}

            let leftGain = max(0, gain(node.left))
            let rightGain = max(0, gain(node.right))

            let parthThroughNode = leftGain + node.val + rightGain 
            maxGain = max(maxGain, parthThroughNode)

            //Mental Model:
            // maxSum update = "Best complete path that turns at this node." (Both sides allowed.)
            //return value = "Best single tail I can hand up to my parent." (Pick the better one side, or 0 if both are negative.)

            return node.val + max(leftGain, rightGain)
        }

        gain(root)
        return maxGain

    }
}

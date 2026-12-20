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
    func isValidBST(_ root: TreeNode?) -> Bool {
    
        func validate(node: TreeNode?, minBound: Int?, maxBound: Int?) -> Bool {
            guard let node else {return true}    

            if let minBound, node.val <= minBound {return false}
            if let maxBound, node.val >= maxBound {return false}

            return validate(node: node.left, minBound: minBound, maxBound: node.val) &&
                   validate(node: node.right, minBound: node.val, maxBound: maxBound)
        }

        return validate(node: root, minBound: nil, maxBound: nil)

    }
}

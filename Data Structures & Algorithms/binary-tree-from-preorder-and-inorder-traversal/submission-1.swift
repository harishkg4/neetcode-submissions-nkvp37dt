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
    func buildTree(_ preorder: [Int], _ inorder: [Int]) -> TreeNode? {

        var dict: [Int: Int] = [:]

        for (index, value) in inorder.enumerated() {
            dict[value] = index
        }

        var preIndex: Int = 0

        func build(_ inStart: Int, _ end: Int) -> TreeNode? {
            guard inStart <= end else { return nil}
            
            let midValue = preorder[preIndex]
            preIndex += 1

           guard let midIndex = dict[midValue] else {return nil}
            
            let node = TreeNode(inorder[midIndex])
            node.left = build(inStart, midIndex - 1)
            node.right = build(midIndex + 1, end)

            return node
        }
        return build(0, preorder.count-1)
    }
}

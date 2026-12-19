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
    func levelOrder(_ root: TreeNode?) -> [[Int]] {
        guard let root else {return []}
        var result: [[Int]] = []
        var queue: [TreeNode] = [root]
        var headCount = 0

        while headCount < queue.count {
            var levelSize = queue.count - headCount
            var currentLevel: [Int] = []
            currentLevel.reserveCapacity(levelSize)

            for _ in 0..<levelSize {
                let node = queue[headCount]
                headCount += 1

                currentLevel.append(node.val)

                if let left = node.left {queue.append(left)}
                if let right = node.right {queue.append(right)}
            }
            result.append(currentLevel)
        }
        return result
    }
}

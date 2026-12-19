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
    func rightSideView(_ root: TreeNode?) -> [Int] {
        guard let root else {return []}

        var result: [[Int]] = []    
        var queue: [TreeNode] = [root]
        var headCount = 0

        while headCount < queue.count {
            let levelSize = queue.count - headCount
            
            var currentList: [Int] = []
            currentList.reserveCapacity(levelSize)
            
            for _ in 0..<levelSize {
                let node = queue[headCount]
                currentList.append(node.val)
                
                if let lNode = node.left { queue.append(lNode) }
                if let rNode = node.right { queue.append(rNode) }

                headCount += 1
            }

            result.append(currentList)
        }

        var rightMostItems: [Int] = []
        rightMostItems.reserveCapacity(result.count)

        for item in result {
            if let last = item.last {
               rightMostItems.append(last) 
            }
        }
        return rightMostItems
    }
}

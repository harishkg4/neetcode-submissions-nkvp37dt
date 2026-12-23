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

class Codec {
    private let separator = ","
    private let nilToken = "#"
    // Encodes a tree to a single string.
    func serialize(_ root: TreeNode?) -> String {
        // apply prenode here and for left and right empty add a delimeter

        var tokens: [String] = []

        func dfs(_ node: TreeNode?) {
            guard let node else { 
                tokens.append(nilToken)
                return 
            }

            tokens.append(String(node.val))
            dfs(node.left)
            dfs(node.right)
        }
    
        dfs(root)
        return tokens.joined(separator: separator)
    }

    // Decodes your encoded data to tree.
    func deserialize(_ data: String) -> TreeNode? {
        let tokens = data.split(separator: Character(separator), omittingEmptySubsequences: false)
        var index = 0


        func dfs() -> TreeNode? {
            guard index < tokens.count else {return nil}

            let value = tokens[index]
            index += 1

            if value == nilToken {
                return nil
            }

            guard let token = Int(value) else {return nil}
            let node = TreeNode(token)
            node.left = dfs()
            node.right = dfs()

            return node
        }

        return dfs()
    }
}

class WordDictionary {

     private final class TrieNode {
        var children: [Character: TrieNode] = [:]
        var isWordEnding = false
     }

     private let root = TrieNode()   

    func addWord(_ word: String) {
        var current = root

        for char in word {
            if let next = current.children[char] {
                current = next
            } else {
                let nextNode = TrieNode()
                current.children[char] = nextNode
                current = nextNode
            }
        }
        current.isWordEnding = true
    }

    func search(_ word: String) -> Bool {
        let count = word.count 
        let chars = Array(word)
               

        // using preorder dfs 
        func dfs(_ node: TrieNode, _ index: Int) -> Bool {
            if index == count { 
                return node.isWordEnding
            }
            
            let currentCharacter = chars[index]

            if currentCharacter == "." {
                let childrens = node.children.values

                for node in childrens {
                    if dfs(node, index + 1) {
                        return true
                    }
                }

                return false

            }
            
            guard let next = node.children[currentCharacter] else {
                return false
            }   

            return dfs(next, index + 1)         
        }

        return dfs(root, 0)
    }
}

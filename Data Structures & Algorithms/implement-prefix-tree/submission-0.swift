
class PrefixTree {
    
    final  class TrieNode {
        var children: [Character: TrieNode] = [:]
        var isEndOfWord = false
    }
    private let root = TrieNode()
    init() {}

    func insert(_ word: String) {
        
        var current = root
        for char in word {
            if let next = current.children[char] {
                current = next
            } else {
                let newNode = TrieNode()
                current.children[char] = newNode
                current = newNode
            }
        }
        current.isEndOfWord = true
    }

    func walk(_ word: String) -> TrieNode? {
        var current = root

        for char in word {
            guard let next = current.children[char] else {return nil}
            current = next
        }

        return current
    }

    func search(_ word: String) -> Bool {
        guard let node = walk(word) else { return false}
        return node.isEndOfWord
    }

    func startsWith(_ prefix: String) -> Bool {
        return walk(prefix) != nil
    }
}

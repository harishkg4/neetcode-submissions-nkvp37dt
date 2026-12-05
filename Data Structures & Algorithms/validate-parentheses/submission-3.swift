class Solution {
    func isValid(_ s: String) -> Bool {
        guard !s.isEmpty, s.count > 1 else {
            return false
        }
        
        var chars = Array(s)
        
        var stack = Stack<Character>()
        
        for index in 0..<s.count {
            let currentItem = chars[index]
            switch currentItem {
            case "{", "[", "(":
                stack.push(currentItem)
            case "}":
                if stack.peek() == "{" {
                    _ = stack.pop()
                } else {
                    return false
                }
            case "]":
                if stack.peek() == "[" {
                    _ = stack.pop()
                } else {
                    return false
                }
            case ")":
                if stack.peek() == "(" {
                    _ = stack.pop()
                } else {
                    return false
                }
            default:
                break
            }
            
        }
        
        if stack.isEmpty() {
            return true
        } else {
            return false
        }

        }

        struct Stack<T> {
        private var items:[T] = []
        
        mutating func push(_ item: T) {
            items.append(item)
        }
        
        mutating func pop() -> T? {
            items.popLast()
        }
        
        func isEmpty() -> Bool {
            items.isEmpty
        }
        
        func peek() -> T? {
            items.last
        }

    }
}

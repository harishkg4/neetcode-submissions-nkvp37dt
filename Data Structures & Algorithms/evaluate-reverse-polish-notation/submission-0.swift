class Solution {
    func evalRPN(_ tokens: [String]) -> Int {
        var stack  = Stack<Int>()

        for token in tokens {
            switch token {
                case "+", "-", "*", "/":
                    guard let top = stack.pop(), let bottom = stack.pop() else {
                        return 0
                    }
                    switch token {
                        case "+": stack.push(bottom + top)
                        case "-": stack.push(bottom - top)
                        case "*": stack.push(bottom * top)
                        default: stack.push(bottom / top)
                    }
                default: 
                    if let number = Int(token){
                        stack.push(number)
                    }
                    break
            }
        }

        if let result = stack.peek() {
            return result
        } else {
            return 0
        }
    }

    struct Stack<T> {
        private var items: [T] = []

        mutating func push(_ item: T) {
            items.append(item)
        } 

        mutating func pop() -> T? {
            items.popLast()
        }

        func peek() -> T? {
            items.last
        }

        func isEmpty()  -> Bool {
            items.isEmpty
        }
    }
}

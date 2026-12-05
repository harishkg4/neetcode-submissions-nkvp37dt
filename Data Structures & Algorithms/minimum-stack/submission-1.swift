class MinStack {
    private var stack:[Int] 
    private var minStack: [Int]

    init() {
        stack = []
        minStack = []

    }

    func push(_ val: Int) {
        stack.append(val)
        let min = min(minStack.last ?? val, val)
        minStack.append(min)
    }

    func pop() {
        _ = stack.popLast()
        _ = minStack.popLast()

    }

    func top() -> Int {
        return stack.last!
    }

    func getMin() -> Int {
        minStack.last!
    }
}

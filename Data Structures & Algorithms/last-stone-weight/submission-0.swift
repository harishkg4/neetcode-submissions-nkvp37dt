struct Heap<Element> {
    var elements: [Element] = []
    var areAscendingOrder: (Element, Element) -> Bool
    
    init(elements: [Element], sort: @escaping (Element, Element) -> Bool) {
        self.elements = elements
        self.areAscendingOrder = sort
        heapify()
    }
    
    init(sort: @escaping (Element, Element) -> Bool) {
        self.areAscendingOrder = sort
    }
    
    var peek:  Element? {
        self.elements.first
    }
    
    var isEmpty: Bool {
        self.elements.isEmpty
    }
    
    var count: Int {
        self.elements.count
    }
    
    mutating func insert(_ item: Element) {
        self.elements.append(item)
        siftUp(from: elements.count - 1)
    }
    
    mutating func heapify() {
        guard elements.count > 1 else {return}
        
        for index in stride(from: elements.count/2 - 1, through: 0, by: -1) {
            siftDown(from: index)
        }
    }
    
    private mutating func siftUp(from index: Int) {
        var childIndex = index
        let childValue = elements[childIndex]
        
        while childIndex > 0 {
            let parentIndex = (childIndex - 1) / 2
            let parentValue = elements[parentIndex]
            
            if areAscendingOrder(childValue, parentValue) {
                elements[childIndex] = parentValue
                childIndex = parentIndex
            } else {
                break
            }
        }
        
        elements[childIndex] = childValue
    }
    
    mutating func pop() -> Element? {
        guard !elements.isEmpty else {return nil}

        if elements.count == 1 {return elements.removeLast()}
        
        let top = elements.first
        elements[0] = elements.removeLast()
        siftDown(from: 0)
        return top
    }
    
    private mutating func siftDown(from index: Int) {
        guard elements.count > 0, index < elements.count else {return}
        var parentIndex = index
        let parentValue = elements[parentIndex]
        
        while parentIndex < elements.count {
            let leftChildIndex = (2 * parentIndex + 1)
            let rightChildIndex = (2 * parentIndex + 2)
            
            guard leftChildIndex < elements.count else {break}
            
            let leftChildValue = elements[leftChildIndex]
            var compareWithIndex = leftChildIndex
            
            if rightChildIndex < elements.count && areAscendingOrder(elements[rightChildIndex], leftChildValue) {
                compareWithIndex = rightChildIndex
            }
            
            if areAscendingOrder(elements[compareWithIndex], parentValue) {
                elements[parentIndex] = elements[compareWithIndex]
                parentIndex = compareWithIndex
            } else {
                break
            }
        }
        
        elements[parentIndex] = parentValue
    }
}

struct PriorityQueue<Element> {
    private var heap: Heap<Element>
    
    init(sort: @escaping (Element, Element) -> Bool) {
        heap = Heap(sort: sort)
    }
    
    mutating func enqueue(_ element: Element) {
        heap.insert(element)
    }
    
    mutating func dequeue() -> Element? {
        heap.pop()
    }
    
    var peek: Element? {
        heap.peek
    }
    
    var isEmpty: Bool {
        heap.isEmpty
    }

    var count: Int {
        heap.count
    }
    
    var elements: [Element] {
        heap.elements
    }
    
}

class Solution {
    func lastStoneWeight(_ stones: [Int]) -> Int {
        guard !stones.isEmpty else {return 0}
        
        var maxQueue = PriorityQueue<Int>(sort: >)
        for stone in stones {
            maxQueue.enqueue(stone)
        }

        while maxQueue.count > 1 {
           guard let first = maxQueue.dequeue() else {break}
           guard let second = maxQueue.dequeue() else {break}

           if first - second > 0 {
                maxQueue.enqueue(first-second)
           } 
        }

        return maxQueue.peek ?? 0
    }
}

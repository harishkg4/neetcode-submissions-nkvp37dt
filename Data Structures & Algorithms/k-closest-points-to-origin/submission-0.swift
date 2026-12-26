class Solution {

    struct Point {
        var x: Int
        var y: Int
        var distance: Int

        init(x: Int, y: Int, distance: Int) {
            self.x = x
            self.y = y
            self.distance = distance
        }
    }

    struct MinHeap {
        var elements: [Point] = [Point]()
        //var areInAscendingOrder: (Element, Element) -> Bool
        var k: Int

        var count: Int {
            self.elements.count
        }

        var isEmpty: Bool {
            self.elements.isEmpty
        }

        var peek: Point? {
            self.elements.first
        }

        init(_ points: [[Int]], _ k: Int) {
            self.k = k
            for point in points {
                let p = Point(x: point[0], y: point[1], distance: (point[0] * point[0] + point[1] * point[1]))
                insert(p)
            }
        }

        mutating func insert(_ point: Point) {
            if elements.isEmpty {
                elements.append(point) 
                return
            }
            
            elements.append(point) 
            siftUp(from: self.elements.count - 1)
        }

        mutating func siftUp(from index: Int) {
            var childIndex = index
            let childValue = self.elements[index]

            while childIndex > 0 {
                let parentIndex = (childIndex - 1) / 2
                let parentValue = elements[parentIndex]

                if parentValue.distance > childValue.distance {
                       elements[childIndex] = parentValue
                       childIndex = parentIndex 
                } else {
                    break
                }
            }

            elements[childIndex] = childValue
        }

        mutating func pop() -> Point? {
            guard !elements.isEmpty else {return nil}
             if elements.count == 1  {return elements.removeLast()}

            let top = self.elements.first!
            elements[0] = elements.removeLast()
            siftDown(from: 0)
            return top
        }

        mutating func siftDown(from index: Int) {
            var parentIndex = index
            let parentValue = self.elements[index]

            while parentIndex <= elements.count - 1 {
                let leftChildIndex = (2 * parentIndex + 1)
                let rightChildIndex = (2 * parentIndex + 2)

                guard leftChildIndex <= elements.count - 1 else {break}
                let  leftChildValue = elements[leftChildIndex]
                
                var compareWithChildValue = leftChildValue

                if rightChildIndex <= elements.count - 1 {
                    if elements[rightChildIndex].distance <  leftChildValue.distance {
                        compareWithChildValue = elements[rightChildIndex]
                    } 
                }
                
                if  compareWithChildValue.distance  < parentValue.distance {
                    elements[parentIndex] = compareWithChildValue
                    if compareWithChildValue.distance == leftChildValue.distance {
                        parentIndex = leftChildIndex
                    } else {
                        parentIndex = rightChildIndex
                    }
                } else {
                    break
                }
            }

            elements[parentIndex] = parentValue
        }
    }


    func kClosest(_ points: [[Int]], _ k: Int) -> [[Int]] {
        var minHeap = MinHeap(points, k)

        var result: [[Int]] = []
        result.reserveCapacity(k)
        for _ in 0..<k {
            let top = minHeap.pop()
            guard let top else {break}
            result.append([top.x, top.y])
        }

        return result
    }
}

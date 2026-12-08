class Solution {
    func largestRectangleArea(_ heights: [Int]) -> Int {
        var stack : [(start: Int, height: Int)] = []
        var maxArea = -1

        for (index, height) in heights.enumerated() {
            var start = index

            while let top = stack.last,  top.height > height {
                let popItem = stack.removeLast()
                maxArea = max(maxArea, popItem.height * (index - popItem.start))
                start = popItem.start
            }
        
            stack.append((start: start, height: height))
        }

        let totalNumOfHeights = heights.count
        for item in stack {
            maxArea = max(maxArea, item.height * (totalNumOfHeights - item.start))
        }

    return maxArea

    }
}

class Solution {
    func carFleet(_ target: Int, _ position: [Int], _ speed: [Int]) -> Int {
        
        //sort first based on the position
        var sortedIndices = zip(position, speed).sorted{$0.0 > $1.0}

        var sortedPosition = sortedIndices.map {$0.0}
        var sortedSpeed = sortedIndices.map {$0.1}

        var stack: [Double] = []

        for (currentIndex, currentPosition) in sortedPosition.enumerated() {

            let time = Double(target - currentPosition)/Double(sortedSpeed[currentIndex]) 

            if stack.isEmpty || time > stack.last! {
                stack.append(time)
            }
        }

        return stack.count
    }
}

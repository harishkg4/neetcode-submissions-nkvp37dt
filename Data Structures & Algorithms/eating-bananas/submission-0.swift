class Solution {
    func minEatingSpeed(_ piles: [Int], _ h: Int) -> Int {
        guard var right = piles.max() else {return -1}
        var left = 1   
        var answer = right     

        while left <= right {
            var mid = left + (right - left)/2
            var totalHours = 0
            for index in 0..<piles.count {
                totalHours += piles[index]/mid
                if piles[index]%mid != 0 {
                    totalHours += 1
                }
            }

            if totalHours <= h {
                answer = mid
                right = mid - 1
            } else {
                left = mid + 1
            }
        }

        return answer
    }
}

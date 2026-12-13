class Solution {
    func findDuplicate(_ nums: [Int]) -> Int {
        var seen: Set<Int> = []
        seen.reserveCapacity(nums.count)

        for num in nums {
            if !seen.insert(num).inserted {
                return num
            }
        }

        return -1
    }
}

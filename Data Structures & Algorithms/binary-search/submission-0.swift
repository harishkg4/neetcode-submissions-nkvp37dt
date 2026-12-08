class Solution {
    func search(_ nums: [Int], _ target: Int) -> Int {
        guard !nums.isEmpty else {
            return -1
        }

        var left = 0
        var right = nums.count - 1
        var mid = nums.count / 2

        while left <= right {
            if target == nums[mid] {
                return mid
            } else if target > nums[mid] {
                left = mid + 1
            } else {
                right = mid - 1
            }
            mid = left + (right - left)/2

        }

        return -1
    }
}

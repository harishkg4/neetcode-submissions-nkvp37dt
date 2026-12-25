class KthLargest {
    private var k: Int
    private var nums: [Int]

    init(_ k: Int, _ nums: [Int]) {
        self.k = k
        self.nums = nums
    }

    func add(_ val: Int) -> Int {
        nums.append(val)
        nums.sort(by: >)
        return nums[min(k - 1, nums.count - 1)]

    }
}

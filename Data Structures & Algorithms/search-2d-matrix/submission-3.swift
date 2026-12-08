class Solution {
    func searchMatrix(_ matrix: [[Int]], _ target: Int) -> Bool {
        guard let firstRow = matrix.first, !firstRow.isEmpty else{
            return false
        }

        let columns = firstRow.count
        let rows = matrix.count
        
        var left = 0
        var right = (rows * columns) - 1


        while left <= right {

            let mid = left + (right - left) / 2
            let value = matrix[mid / columns][mid % columns]

            if target == value {
                return true
            } else if target > value {
                left = mid + 1 
            } else {
                right = mid - 1
            }
        }
        return false

    }
}

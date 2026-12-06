class Solution {
    func dailyTemperatures(_ temperatures: [Int]) -> [Int] {
         var result = Array(repeating: 0, count:temperatures.count)
         var stack: [Int] = []

         for (currentDayIndex, currentDayTemp) in temperatures.enumerated() {
            while let prevDay = stack.last, currentDayTemp > temperatures[prevDay] {
              result[prevDay] = currentDayIndex - prevDay
              stack.removeLast()
            }

            stack.append(currentDayIndex)
         }

        return result
    }
}

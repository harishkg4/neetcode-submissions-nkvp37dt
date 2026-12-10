class TimeMap {
    //try to solve the leetcode: 981 problem where its more complicated. instead fo string, its Int
    private struct Entry {
        var time: Int
        var value: String
    }

    private var store: [String: [Entry]] = [:]
    
    init() {
    }

    func set(_ key: String, _ value: String, _ timestamp: Int) {
        let entry = Entry(time: timestamp, value: value)
        store[key, default: []].append(entry)

    }

    func get(_ key: String, _ timestamp: Int) -> String {

        guard let entries = store[key], !entries.isEmpty else {
            return ""
        }

        

        var left = 0 
        var right = entries.count - 1

        var result = ""

        while left <= right {
            var mid = left + (right - left)/2
            
            if entries[mid].time <= timestamp {
                result = entries[mid].value
                left = mid + 1
            } else {
                right = mid - 1 
            }
        }

        return result
    }
}

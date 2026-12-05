class Solution {
    func isValid(_ s: String) -> Bool {
        guard !s.isEmpty, s.count.isMultiple(of: 2) else {
            return false
        }

        let pairedParnthesis:[Character: Character] = [
            ")": "(",
            "]": "[",
            "}": "{"    
        ]

        let charArray = Array(s)
        var stackArray = Array<Character>()

        for (_, char) in charArray.enumerated() {
            switch char {
                case "(", "{", "[":
                    stackArray.append(char)
                case ")", "]", "}" :
                    if stackArray.popLast() !=  pairedParnthesis[char] {
                        return false
                    }
                default:
                break
            }

        }

        return stackArray.isEmpty
    }
}

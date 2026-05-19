class Solution {
    func partition(_ s: String) -> [[String]] {
        var res = [[String]]()
        var part = [String]()
        
        let chars = Array(s) 
        
        func backtrack(_ start: Int, _ end: Int) {
            // if start is at the end of the string, add part to res
            if start >= chars.count {
                // no need copy() in swift, since arrays are value types and will be copied when modified
                res.append(part) 
                return
            }
            
            // if end is at the end of the string, return
            if end >= chars.count {
                return
            }
            
            // check if word is palindrome, if it is, add to part and backtrack with start and end at the next character
            let wordSlice = chars[start...end]
            if wordSlice.elementsEqual(wordSlice.reversed()) {
                part.append(String(wordSlice))
                backtrack(end + 1, end + 1)
                part.removeLast()
            }
            
            // if word is not palindrome, backtrack with end at the next character
            backtrack(start, end + 1)
        }
        
        backtrack(0, 0)
        return res
    }
}
    
    
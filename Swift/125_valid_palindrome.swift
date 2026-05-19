// Use filter to clean the string (keeping only alphanumeric characters) and check if it's a palindrome
class Solution1 {
    func isPalindrome(_ s: String) -> Bool {
        let sCleaned = s.filter { $0.isLetter || $0.isNumber }.lowercased()
        return sCleaned == String(sCleaned.reversed())
    }
}

// Alternatively, we can use CharacterSet to remove non-alphanumeric characters and check for palindrome
class Solution2 {
    func isPalindrome(_ s: String) -> Bool {
        let sCleaned = s.components(separatedBy: CharacterSet.alphanumerics.inverted).joined().lowercased()
        return sCleaned == String(sCleaned.reversed())
    }
}
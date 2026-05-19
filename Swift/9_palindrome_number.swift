// Use string conversion to check if the number is a palindrome
class Solution1 {
    func isPalindrome(_ x: Int) -> Bool {
        let xStr = String(x)
        return xStr == String(xStr.reversed())
    }
}

// Without string conversion, we can reverse the number and compare it with the original number
class Solution2 {
    func isPalindrome(_ x: Int) -> Bool {
        if x < 0 {
            return false
        }
        
        var currentX = x
        let original = x
        var reversedNum = 0
        
        while currentX > 0 {
            let digit = currentX % 10
            reversedNum = (reversedNum * 10) + digit
            currentX /= 10
        }
        
        return original == reversedNum
    }
}
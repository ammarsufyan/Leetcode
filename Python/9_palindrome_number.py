# Use string conversion to check if the number is a palindrome
class Solution1:
    def isPalindrome(self, x: int) -> bool:
        x_str = str(x)
        if x_str == x_str[::-1]:
            return True
        else:
            return False
        
# Without string conversion, we can reverse the number and compare it with the original number
class Solution2:
    def isPalindrome(self, x: int) -> bool:
        if x < 0:
            return False
        
        original = x
        reversed_num = 0
        
        while x > 0:
            digit = x % 10
            reversed_num = reversed_num * 10 + digit
            x //= 10
            
        return original == reversed_num
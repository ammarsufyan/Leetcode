# Use regular expressions to clean the string and check if it's a palindrome
class Solution1:
    def isPalindrome(self, s: str) -> bool:
        s_cleaned = re.sub(r"[^a-zA-Z0-9]", "", s).lower()
        return s_cleaned == s_cleaned[::-1]

# Alternatively, we can use translation to remove non-alphanumeric characters and check for palindrome
class Solution2:
    def isPalindrome(self, s: str) -> bool:
        s_cleaned = s.translate(str.maketrans("", "", string.punctuation)).replace(" ", "").lower()
        return s_cleaned == s_cleaned[::-1]
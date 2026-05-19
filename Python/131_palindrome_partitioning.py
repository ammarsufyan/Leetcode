class Solution:
    def partition(self, s: str) -> List[List[str]]:
        res = []
        part = []

        def backtrack(start, end):
            # if start is at the end of the string, add part to res
            if start >= len(s):
                res.append(part.copy())
                return 
            
            # if end is at the end of the string, return
            if end >= len(s):
                return 
            
            # check if word is palindrome, if it is, add to part and backtrack with start and end at the next character
            word = s[start:end+1]
            if word == word[::-1]:
                part.append(word)
                backtrack(end+1, end+1)
                part.pop()

            # if word is not palindrome, backtrack with end at the next character
            backtrack(start, end+1)

        backtrack(0,0)
        return res
    
    
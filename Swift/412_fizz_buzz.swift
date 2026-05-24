class Solution {
    func fizzBuzz(_ n: Int) -> [String] {
        var answers = [String]()
        
        for i in 1...n {
            if i % 3 == 0 && i % 5 == 0 {
                answers.append("FizzBuzz")
            } else if i % 3 == 0 {
                answers.append("Fizz")
            } else if i % 5 == 0 {
                answers.append("Buzz")
            } else {
                answers.append(String(i))
            }
        }
        
        return answers
    }
}

class Solution {
    func calPoints(_ operations: [String]) -> Int {
        var record: [Int] = []
        
        for op in operations {
            switch op {
            case "+":
                let n = record.count
                record.append(record[n - 1] + record[n - 2])
            case "C":
                record.removeLast()
            case "D":
                record.append(2 * record.last!)
            default:
                record.append(Int(op)!)
            }
        }
        
        return record.reduce(0, +)
    }
}

class Solution {
    func findWinners(_ matches: [[Int]]) -> [[Int]] {
        var lossesCount = [Int: Int]()
        
        for match in matches {
            let winner = match[0]
            let loser = match[1]
            
            // If the winner is not in the dictionary, initialize with 0 losses
            if lossesCount[winner] == nil {
                lossesCount[winner] = 0
            }

            // Increment the loss count for the loser
            lossesCount[loser, default: 0] += 1
        }
        
        // Arrays to store players with 0 losses and exactly 1 loss
        var noLosses = [Int]()
        var oneLoss = [Int]()
        
        // Check the loss count for each player
        for (player, count) in lossesCount {
            if count == 0 {
                noLosses.append(player)
            } else if count == 1 {
                oneLoss.append(player)
            }
        }
        
        // Return the results sorted in increasing order
        return [noLosses.sorted(), oneLoss.sorted()]
    }
}

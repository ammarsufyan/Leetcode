class Solution:
    def findWinners(self, matches: List[List[int]]) -> List[List[int]]:
        losses_count = {}
        
        for winner, loser in matches:
            # If the winner is not in the dictionary, initialize with 0 losses
            if winner not in losses_count:
                losses_count[winner] = 0

            # Increment the loss count for the loser
            losses_count[loser] = losses_count.get(loser, 0) + 1

        # Arrays to store players with 0 losses and exactly 1 loss
        no_losses = []
        one_loss = []
        
        # Check the loss count for each player
        for player, count in losses_count.items():
            if count == 0:
                no_losses.append(player)
            elif count == 1:
                one_loss.append(player)
        
        # Return the results sorted in increasing order
        return [sorted(no_losses), sorted(one_loss)]
# In this file, you have two classes, Card and Deck.

# Both have been set up with some basic methods (constructors, and a couple of dunder methods)

# Deck has two methods which need completing - shuffle and deal.

# With these methods, you should be able to create almost any card game which you can think of!

# We recommend having a go at implementing one of:
# - snap (easiest)
# - blackjack (easy scoring)
# - baccarat (slightly harder scoring)
# - poker (more difficult)

# If you have another card game you want to implement - go for it!

# You can edit/add to/change these classes as you need to.


import random


class Card:
    """
    Class to represent a single playing card.
    """

    def __init__(self, rank, suit):
        """
        Creates a playing card with the given rank & suit.
        """
        self.rank = rank
        self.suit = suit

    def __str__(self):
        return f"{self.rank} of {self.suit}"


class Deck:
    """
    Class to represent a deck of playing cards.
    """

    SUITS = ["Clubs", "Diamonds", "Hearts", "Spades"]

    RANKS = ["Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Jack", "Queen", "King", "Ace"]

    def __init__(self):
        """
        Creates a full deck of cards.
        """
        self.deck = []
        for suit in self.SUITS:
            for rank in self.RANKS:
                self.deck.append(Card(rank, suit))

    def shuffle(self):
        """Shuffles this deck randomly."""
        # NEEDS COMPLETING
        random.shuffle(self.deck)

    def deal(self):
        """Removes top card from this deck and returns it."""
        # NEEDS COMPLETING
        return self.deck.pop()

    def __len__(self):
        return len(self.deck)

    def __str__(self):
        return "\n".join(str(c) for c in self.deck)


# Implement a card game!

if __name__ == "__main__":
    deck = Deck()
    deck.shuffle()
    previous = None
    score = 0
    while deck:
        card = deck.deal()
        print(card)
        answer = input("Snap if the rank matches the last card, Enter to pass, Q to quit: ").strip().lower()
        if answer == "q":
            break
        match = previous is not None and card.rank == previous.rank
        if answer == "snap" and match:
            score += 1
            print("Snap!")
        elif answer == "snap" or match:
            score -= 1
            print("Incorrect or missed snap.")
        previous = card
    print("Final score:", score)

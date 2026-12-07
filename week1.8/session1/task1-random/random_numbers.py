import random

# Get user to input how many random numbers they want
while True:
    count = input("How many random numbers? ").strip()
    if count.isdecimal():
        count = int(count)
        break
    print("Enter a non-negative whole number.")

# Generate this many random numbers
numbers = [random.randint(1, 100) for _ in range(count)]

# Write the random numbers to a file named random.txt, one number per line
with open("random.txt", "w", encoding="utf-8") as outfile:
    for number in numbers:
        print(number, file=outfile)

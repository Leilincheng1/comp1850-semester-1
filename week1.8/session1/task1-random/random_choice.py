import random
from pathlib import Path

# Read names from a file

with open(Path(globals().get("__file__", "random_choice.py")).with_name("names.txt"), encoding="utf-8") as infile:
    names = [ line.strip() for line in infile ]

# Ask user to enter a number, then randomly choose that many names
# from the list, avoiding any duplicate choices
names = list(dict.fromkeys(name for name in names if name))
while True:
    count = input(f"How many names (0 to {len(names)})? ").strip()
    if count.isdecimal() and int(count) <= len(names):
        chosen = random.sample(names, int(count))
        break
    print("Enter a whole number within the available range.")

# Display the chosen names, one per line
for name in chosen:
    print(name)

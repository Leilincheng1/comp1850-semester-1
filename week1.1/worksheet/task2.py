# ============================================================================
# Original worksheet content (preserved)
# ============================================================================
# """
# Portfolio Task - Week 1
# By submitting this code you are declaring that all work in this file, other than any provided template code, was written and developed by you independently.
# Name: 
# """
#
# name = input("What is your name? ")
# print(f"Welcome to LeedsBank's savings calculator {name}!")
#
# Ask the user to input an amount they want to save every month - this should be an integer.
# Validate that they have entered an integer.
#
#
# Calculate the total amount of money they will have saved by the end of the year (amount per month multiplied by 12).
# print this out for the user with a suitable message.
#
#
# Calculate the total amount of money including interest (0.8% of the final annual amount) they will have saved in a year.
# print this out in the format £X.XX (to two decimal places).
#
# ============================================================================
# Completed solution
# ============================================================================
"""
Portfolio Task - Week 1
By submitting this code you are declaring that all work in this file, other than any provided template code, was written and developed by you independently.
Name: Lei LinCheng
"""

name = input("What is your name? ")
print(f"Welcome to LeedsBank's savings calculator {name}!")

user_input = input ("Enter your monthly savings amount: ")
try:    
    monthly = int(user_input.strip())
    yearly = monthly * 12
    total = yearly * 1.008
    print(f"You will save £{yearly} every year.")
    print(f"With interest, you will save £{total:.2f} per year.")
except ValueError:
        print("Invalid amount")


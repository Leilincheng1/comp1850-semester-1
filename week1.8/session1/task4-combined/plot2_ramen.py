'''
This will combine some basic data handling, plotting, and writing functions.
You will probably want to have the docs/help open to support you!

The base code is provided at the bottom - you can add to this, change it, or remove it and write your own if you prefer!

You are welcome to add more options to the menu and create your own graphs - think of how you can use the different styles of graph.

For example - you could add box and whisker diagrams to show averages, or scatter plots to show outliers.

The data set 'ramen-ratings.csv' draws from a popular blog rating instant ramen products.
'''
import pandas as pd
from pathlib import Path
import matplotlib.pyplot as plt
import random


def show_histogram_of_ramen_scores(data):
    '''
    Create a histogram to show the distribution of numbers of stars given to ramen.
    '''
    ax = data["Stars"].plot.hist(bins=10, range=(0, 5), title="Distribution of ramen ratings", ax=plt.subplots()[1])
    ax.set_xlabel("Stars")
    plt.show()

def show_bar_chart_stars_per_manufacturer(data):
    '''
    Create a bar chart showing the average rating per manufacturer
    '''
    means = data.groupby("Brand")["Stars"].mean().dropna().sort_index()
    # Split the long list so every manufacturer has a readable label.
    for start in range(0, len(means), 35):
        brands = means.iloc[start:start + 35]
        ax = brands.plot.barh(ax=plt.subplots(figsize=(9, 9))[1], xlim=(0, 5))
        ax.set(xlabel="Mean stars", title=f"Manufacturers from {brands.index[0]} to {brands.index[-1]}")
        plt.tight_layout()
    plt.show()

def show_bar_chart_stars_per_country(data):
    '''
    Create a bar chart showing the average rating per country
    '''
    means = data.groupby("Country")["Stars"].mean().sort_values()
    ax = means.plot.barh(ax=plt.subplots(figsize=(8, 9))[1], title="Mean rating by country")
    ax.set_xlabel("Mean stars")
    plt.tight_layout()
    plt.show()

def find_best_per_country(data, country):
    '''
    Find and return the index of the row with the highest rating per country.
    If there are two with equal rating, you can return either.
    '''
    ratings = data.loc[data["Country"].str.casefold() == country.casefold(), "Stars"].dropna()
    return ratings.idxmax() if not ratings.empty else None

def find_worst_per_country(data, country):
    '''
    Find and return the index of the row with the lowest rating per country.
    '''
    ratings = data.loc[data["Country"].str.casefold() == country.casefold(), "Stars"].dropna()
    return ratings.idxmin() if not ratings.empty else None

def show_piechart_of_manufacturers_by_country(data, country):
    '''
    Create a pie chart showing the percentage of each manufacturer in the country
    '''

    counts = data.loc[data["Country"].str.casefold() == country.casefold(), "Brand"].value_counts()
    if not counts.empty:
        counts.plot.pie(ax=plt.subplots()[1], autopct="%1.0f%%", ylabel="", title=f"Manufacturers in {country}")
        plt.tight_layout()
        plt.show()


def print_ramen_rating(rating):
    '''
    Print out a row from the dataframe ('rating') in a more human-readable format, e.g.:

    Name: 
    Type of ramen:
    Manufacturer:
    Country of Origin:
    Stars:
    '''
    for label, field in [("Name", "Variety"), ("Type of ramen", "Style"),
                         ("Manufacturer", "Brand"), ("Country of Origin", "Country"),
                         ("Stars", "Stars")]:
        print(f"{label}: {rating[field]}")

def show_top_ten(data):
    '''
    Select the top-ten ramen and print them out in order of lowest rating to highest
    You may want to call your print_ramen_rating() function for this.
    '''
    for _, rating in data.nlargest(10, "Stars").sort_values("Stars").iterrows():
        print_ramen_rating(rating)

def random_ramen_review(data):
    '''
    Pick a random ramen from the dataframe and give it's basic information.
    You could also add:
        How it compares to its country and manufacturer averages
        A graph showing where it is on the histogram (you can add a vertical line at a specific value)
        Anything else you think would be interesting!
    '''
    print_ramen_rating(data.loc[random.choice(data.index.tolist())])


def menu():
    ''' Displays menu and allows user to enter choice to be returned to main - if you add more, remember to add them to the 'while choice not in' line! '''
    print("~ ramen rating database ~")
    print("1 - See distribution of scores")
    print("2 - see average score per country")
    print("3 - see average score per manufacturer")
    print("4 - Get a breakdown of a specific country")
    print("5 - See the top ten ramens")
    print("6 - See a random Ramen")
    choice = ""
    while choice not in ["1", "2", "3", "4", "5", "6", "Q"]:
        choice = input("Pick an option: ").upper()
    return choice

# the main program is below - complete the functions one at a time and test them!

ramen_data = pd.read_csv(Path(globals().get("__file__", "plot2_ramen.py")).with_name("ramen-ratings.csv"))

ramen_data["Stars"] = pd.to_numeric(ramen_data["Stars"], errors="coerce")

while True:
    choice = menu()
    match choice:
        case "1":
            show_histogram_of_ramen_scores(ramen_data)
        case "2":
            show_bar_chart_stars_per_country(ramen_data)
        case "3":
            show_bar_chart_stars_per_manufacturer(ramen_data)
        case "4":
            country = input("Enter country: ").title()
            best = find_best_per_country(ramen_data, country)
            worst = find_worst_per_country(ramen_data, country)
            if best is None:
                print("No rated ramen found for this country.")
                continue
            print("Highest rated:")
            print_ramen_rating(ramen_data.loc[best])
            print("Lowest rated:")
            print_ramen_rating(ramen_data.loc[worst])
            show_piechart_of_manufacturers_by_country(ramen_data, country)
        case "5":
            show_top_ten(ramen_data)
        case "6":
            random_ramen_review(ramen_data)
        case "Q":
            break

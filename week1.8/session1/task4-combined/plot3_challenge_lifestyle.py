'''
This is a difficult activity which will involve some relatively challenging filtering/sorting of data
You will want to have the docs or a guide on using matplotlib/pandas available, it is not expected that you do this completely independently.
chatGPT is very good when debugging Pandas, as it decodes error messages into more readable explanations- so if you are struggling to understand what 
you have done wrong I recommend pasting error messages into it!

All the basic program code has been included, you should be able to simply write the code to filter the data into an appropriate dataframe and then
plot and show the graphs.
'''

import pandas as pd
from pathlib import Path
import matplotlib.pyplot as plt

def average_bar_chart(data):
    '''
    Complete this code to produce a bar chart of the total of each 'hours per day' column
    '''
    hours = data.filter(regex="_Hours_Per_Day$")
    hours.sum().plot.bar(ax=plt.subplots()[1], title="Total daily hours across students", ylabel="Hours")
    plt.tight_layout()
    plt.show()

def hours_histogram(data, column_name):
    '''
    Complete this code so that it can display a histogram of any given 'hours per day' column
    '''
    hours = data.filter(regex="_Hours_Per_Day$")
    if column_name not in hours:
        print("Choose one of:", ", ".join(hours.columns))
        return
    hours[column_name].plot.hist(ax=plt.subplots()[1], title=column_name, bins=10)
    plt.xlabel("Hours per day")
    plt.show()

def hours_pie_chart(data, student_id):
    '''
    Complete this code so that it produces a pie chart of any given student's hours per day - this should be selected by student ID (the first column)
    '''
    if student_id not in data.index:
        print("Unknown student ID.")
        return
    hours = data.filter(regex="_Hours_Per_Day$").loc[student_id]
    hours.plot.pie(ax=plt.subplots()[1], autopct="%1.0f%%", ylabel="", title=f"Student {student_id}")
    plt.tight_layout()
    plt.show()

def total_hours_per_stress_level(data, stress_level):
    '''
    Complete this code to create a stacked bar chart showing a breakdown of the total hours worked by students, grouped by their reported stress level.
    '''
    hours = data.filter(regex="_Hours_Per_Day$")
    totals = hours.groupby(data["Stress_Level"]).sum()
    if stress_level not in totals.index:
        print("Choose one of:", ", ".join(totals.index))
        return
    totals.loc[[stress_level]].plot.bar(stacked=True, ax=plt.subplots()[1], ylabel="Hours")
    plt.tight_layout()
    plt.show()

def display_menu():
    print("Student Lifestyle Data Analysis")
    print("1 - view total hours per activity")
    print("2 - view specific activity")
    print("3 - view per-student breakdown")
    print("4 - view per stress level breakdown")
    print("Q - quit")
    choice = 0
    while choice not in ["1","2","3","4","Q"]:
        choice = input("Select option: ").upper()
    return choice


## main program:

data = pd.read_csv(Path(globals().get("__file__", "plot3_challenge_lifestyle.py")).with_name("lifestyle_data.csv"))
# This CSV has no ID column. Number students from 1 in file order.
data.index = pd.RangeIndex(1, len(data) + 1, name="Student_ID")

# Note - when you run this in Interactive mode, the 'input' will be through a pop up instead of the terminal.
while True:
    choice = display_menu()
    match choice:
        case "Q":
            break
        case "1":
            average_bar_chart(data)
        case "2":
            col = input("Enter Hours Per column to analyse: ")
            hours_histogram(data, col)
        case "3":
            student = input("Enter student ID: ").strip()
            if not student.isdecimal():
                print("Enter a whole-number student ID.")
                continue
            stid = int(student)
            hours_pie_chart(data, stid)
        case "4":
            stress_level = input("Enter stress level: ").title()
            total_hours_per_stress_level(data, stress_level)

import pandas
from pathlib import Path

data = pandas.read_csv(Path(globals().get("__file__", "lifestyle.py")).with_name("lifestyle_data.csv"))

# What data type is `data` as output from the `read_csv()` method?
print(type(data))  # pandas.DataFrame

# For each of the following pieces of information, try and use pandas to find the answer from the dataset in 'data'
# - You can open the csv file to see what data is available.
# - Use the pandas documentation to explore functions that you can use.
# - Leave your code under the comments.

# Find the total number of students
print("Students:", len(data))

# Find the mean average GPA of the students
print("Mean GPA:", data["GPA"].mean())

# Find the standard deviation of how much sleep students get per day
print("Sleep standard deviation:", data["Sleep_Hours_Per_Day"].std())

# Find the maximum amount of study hours per day
print("Maximum study hours:", data["Study_Hours_Per_Day"].max())

# Sort the students by social hours per day ascending (lowest -> highest)
print(data.sort_values("Social_Hours_Per_Day"))

# Add a column 'Total_hours' which adds together all the Hours_Per_Day columns into one
data["Total_hours"] = data.filter(regex="_Hours_Per_Day$").sum(axis=1)
print(data["Total_hours"])

# Filter all students with a 'high' stress level, and all the students with a 'low' stress level.
# Can you work out whether having a higher stress level leads to a higher GPA?
groups = data[data["Stress_Level"].isin(["High", "Low"])]
print(groups.groupby("Stress_Level")["GPA"].mean())
# The group means describe an association. This survey cannot establish causation.

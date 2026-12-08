# Worksheet 1.3: Task 3

# Your code for the overall grade classification
import csv

# ask for filename of the student file
filename = input("Student CSV filename: ")

# open the file
with open(filename, newline="", encoding="utf-8-sig") as source:
    students = csv.reader(source)
    next(students, None)  # Skip the column headings.

# read in the data, and for each student calculate their average grade and classification
    results = []
    for student_id, *modules in students:
        marks = [int(mark) for mark in modules if mark.strip()]
        average = sum(marks) / len(marks)
        if average >= 70:
            classification = "1"
        elif average >= 60:
            classification = "2:1"
        elif average >= 50:
            classification = "2:2"
        elif average >= 40:
            classification = "3"
        else:
            classification = "F"
        results.append((student_id, f"{average:.2f}", classification))


# write out this calculated data in the format without a header:
#      student_id,average_grade,classification - replace this with actual value
#      The average grade should be given to 2 decimal places
#      this can be achieved by using the following in an fstring: {variable_name:.2f}


# write this data out to a file named input_file_name + _out.csv - e.g. the input file name 'student_data.csv' -> 'student_data.csv_out.csv'
with open(filename + "_out.csv", "w", newline="", encoding="utf-8") as output:
    csv.writer(output, lineterminator="\n").writerows(results)

# You can compare your output files with the 4 example files in example_outfiles folder
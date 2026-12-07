"""Search Leeds Eats restaurants, export matching rows and chart their cuisines."""
import csv
from pathlib import Path
import sqlite3


def explore(database):
    with sqlite3.connect(database.resolve().as_uri() + "?mode=ro", uri=True) as db:
        while True:
            term = input("Search name, postcode or cuisine (Enter for all, Q to quit): ").strip()
            if term.casefold() == "q":
                return
            query = """
                SELECT name, cuisine, postcode, hygiene_rating FROM restaurants
                WHERE instr(lower(name), lower(?)) > 0
                   OR instr(lower(postcode), lower(?)) > 0
                   OR instr(lower(cuisine), lower(?)) > 0
                ORDER BY name
            """
            matches = db.execute(query, (term, term, term))
            columns = [field[0] for field in matches.description]
            rows = matches.fetchall()
            if not rows:
                print("No matching restaurants.")
                continue
            for row in rows:
                print(*row, sep=" | ")
            if input("Export these rows to CSV? (y/n): ").strip().lower() == "y":
                path = Path(input("CSV filename: ").strip())
                try:
                    with path.open("x", encoding="utf-8", newline="") as output:
                        writer = csv.writer(output)
                        writer.writerow(columns)
                        writer.writerows(rows)
                except OSError as error:
                    print(f"Could not create CSV: {error}")
            if input("Plot cuisine shares? (y/n): ").strip().lower() == "y":
                from collections import Counter
                import matplotlib.pyplot as plt
                counts = Counter(row[1] or "Unknown" for row in rows)
                fig, ax = plt.subplots()
                ax.pie(counts.values(), labels=counts.keys(), autopct="%1.0f%%")
                ax.set_title("Cuisines among matching restaurants")
                plt.show()


if __name__ == "__main__":
    explore(Path(__file__).with_name("leeds_eats.db"))


import os
from datetime import date, timedelta
import httpx
import pandas as pd
import matplotlib.pyplot as plt

api_key="U6KXJTZC2E8VGH39PD7UMG4BZ"   # your API key
api_key = os.getenv("VISUAL_CROSSING_API_KEY") or api_key

city="Leeds"     # city location
country="UK"     # country location

elements = "include=days&unitGroup=us&elements=datetime,tempmax,tempmin,temp,precip"   # request history of temperature data for Leeds

# URL location of the API for time history forecasts
base = "https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline/"

# construct the URL string for the API call
if not api_key:
    raise SystemExit("Set VISUAL_CROSSING_API_KEY to your Visual Crossing API key.")
end = date.today() - timedelta(days=1)
start = end - timedelta(days=13)
url = f"{base}{city},{country}/{start}/{end}?key={api_key}&{elements}"

# http request
try:
    response = httpx.get(url, timeout=15)
except httpx.RequestError as error:
    raise SystemExit(f"Weather request failed: {type(error).__name__}") from None

# status code (should be checked)
print(response.status_code)
if response.status_code != 200:
    raise SystemExit(f"Weather service returned HTTP {response.status_code}")

# json data
data = response.json()

# raw data output
print(data)

# extract the temperature data as lists from the JSON dictionary
temp_data = data['days']

print(temp_data)

# use pandas to convert data to  dataframe

df = pd.DataFrame(temp_data)
print(df)

# using matplotlib plot the 3 data sets: (tempmin,temp,tempmax) as line graphs
temperatures = df.set_index("datetime")[["tempmin", "temp", "tempmax"]]
# annotate the graph with axis labels

# note that temperature is in Farenheit (F)
# convert to Celcius before plotting 
celsius = (temperatures - 32) * 5 / 9
ax = celsius.plot(title=f"Daily temperatures in {city}")
ax.set(xlabel="Date", ylabel="Temperature (°C)")
plt.tight_layout()
plt.show()

# using the documentation explore other data, eg. rainfall
ax = df.plot.bar(x="datetime", y="precip", title=f"Daily precipitation in {city}", legend=False)
ax.set(xlabel="Date", ylabel="Precipitation (inches)")
plt.tight_layout()
plt.show()

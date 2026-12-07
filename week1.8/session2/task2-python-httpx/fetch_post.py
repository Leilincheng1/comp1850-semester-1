"""
Task 2: Fetch and display a post Using GET Request
"""

import httpx

url = "https://httpbin.io/json"

def fetch_post(url, get=httpx.get):
    """Inspect the response in Python. The CLI displays the headers and body directly."""
    try:
        response = get(url)   # httpx object, get() method, returns a response object
    except httpx.RequestError as error:
        print(f"Request failed: {type(error).__name__}")
        return
    print(response.status_code)
    if response.status_code == 200:
        print(response.json())      # response object, json() method
    else:
        print(f"Could not fetch the post (HTTP {response.status_code}).")


if __name__ == "__main__":
    fetch_post(url)

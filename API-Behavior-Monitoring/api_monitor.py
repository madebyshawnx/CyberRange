"""Send a few requests to one address and warn when its behavior looks wrong."""
import time

import requests

URL = "https://httpbin.org/status/403"  # change this to the address you want to test
REQUESTS_TO_SEND = 5
SLOW_AFTER_SECONDS = 2
LARGE_AFTER_CHARACTERS = 5000
FAILURES_BEFORE_WARNING = 3


def main():
    failures = 0

    for number in range(1, REQUESTS_TO_SEND + 1):
        print(f"Request {number}:")
        start = time.perf_counter()

        try:
            response = requests.get(URL, timeout=5)
        except requests.RequestException as error:
            # No answer at all counts as a failure too
            failures += 1
            print("WARNING: Request failed:", type(error).__name__)
            continue

        response_time = time.perf_counter() - start
        length = len(response.text)

        print("Status Code:", response.status_code)
        print(f"Response time: {response_time:.2f} seconds")
        print("Response length:", length)

        if response.status_code != 200:
            failures += 1
            print("WARNING: Unexpected status code")

        if response_time > SLOW_AFTER_SECONDS:
            print("WARNING: Slow response detected")

        if length > LARGE_AFTER_CHARACTERS:
            print("WARNING: Unusually large response")
        elif length == 0:
            print("WARNING: Empty response")

    if failures >= FAILURES_BEFORE_WARNING:
        print("WARNING: High number of failed requests detected")
    else:
        print("Failure rate normal")


if __name__ == "__main__":
    main()

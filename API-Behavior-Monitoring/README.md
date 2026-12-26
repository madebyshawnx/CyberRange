# API Behavior Monitoring in Python

By Shawn Thomas · [All labs](../README.md)

## Objective

The goal of this lab was to design and test a Python-based monitoring script capable of evaluating the behavior of a remote API endpoint. The lab focused on building a basic monitoring system that sends HTTP requests to an endpoint and evaluates whether the service is responding normally. In addition to verifying connectivity, the script measures response time, evaluates response size, and detects abnormal conditions such as repeated failures or unexpected status codes. This exercise introduced practical concepts related to service monitoring, API behavior analysis, and basic anomaly detection.

**This project demonstrates how basic monitoring logic can detect abnormal API behavior such as latency spikes, unexpected response codes, and repeated failures. Similar techniques are used in security monitoring systems to identify service degradation, abuse patterns, and potential denial-of-service conditions.**

---

## Part 1 – Environment Setup and Initial Script

The first step in the lab involved configuring the development environment and creating a basic Python script capable of making HTTP requests. The requests Python library was used to send a GET request to a test endpoint provided by httpbin. This allowed the script to retrieve information about the server response, including the HTTP status code.

The initial version of the script simply verified whether the API endpoint responded successfully. A status code of 200 indicated that the server received, processed, and returned a valid response to the request.

Example logic used in the script:

    import requests

    url = "https://httpbin.org/get"

    response = requests.get(url, timeout=5)

    print("Status Code:", response.status_code)

    if response.status_code == 200:
        print("OK")
    else:
        print("NOT OK")

This portion of the lab established a baseline for determining whether the service was operational and responding correctly.

---

## Part 2 – Measuring Response Time

The next phase of the lab involved measuring how long the server took to respond to requests. This was done by recording timestamps before and after sending the request using Python’s time module. The difference between the start and end time provided the total response latency.

Example implementation:

    start_time = time.time()

    response = requests.get(url, timeout=5)

    end_time = time.time()

    response_time = end_time - start_time
    

Monitoring response latency is important because unusually slow responses may indicate service degradation, infrastructure issues, or potential denial-of-service conditions.

A threshold was implemented so the script could flag slow responses automatically.

---

## Part 3 – Detecting Abnormal Response Size

Another monitoring feature added during the lab was response size analysis. The script measured the length of the response body to determine whether the output was unusually large or unexpectedly empty.

Example logic:

    body = response.text
    length = len(body)

Two anomaly checks were added:

- Empty response detection – which could indicate server errors or blocked responses.

- Unusually large responses – which may signal abnormal behavior or misconfigured endpoints.

This step demonstrated how simple heuristics can help detect unexpected application behavior.

---

## Part 4 – Repeated Failure Detection

The next improvement involved detecting patterns of failure rather than isolated errors. Instead of sending a single request, the script executed multiple requests in a loop and counted how many responses returned an unexpected status code.

Example structure:

    failures = 0

    for i in range(5):

      response = requests.get(url, timeout=5)

      if response.status_code != 200:
        failures += 1

After the loop completed, the script evaluated whether the number of failures exceeded a predefined threshold.

    if failures >= 3:
        print("WARNING: High number of failed requests detected")

This demonstrates the concept of pattern-based detection, which is commonly used in security monitoring systems. Many security tools do not alert on a single event but instead trigger alerts when abnormal patterns emerge over time.

---

## Part 5 – Testing Abnormal Conditions

The script was tested against multiple simulated scenarios using endpoints provided by httpbin:

403 Forbidden endpoint:

  - https://httpbin.org/status/403

This endpoint consistently returns a 403 response, allowing the script to simulate repeated access failures. The script successfully detected multiple failed responses and triggered the failure-rate warning.

Delayed response endpoint:

  - https://httpbin.org/delay/3

This endpoint introduces a three-second delay before responding. When tested, the script correctly identified the slow response and triggered the latency warning.

These tests demonstrated that the monitoring logic successfully identified abnormal service behavior.

---

## Full Script

This is a tidied version of the lab's script, written in December 2026. It is also in this folder as [api_monitor.py](api_monitor.py). It needs Python 3. Install the library with `python -m pip install requests`, then run `python api_monitor.py`.

```python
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
```

## Output:

This output is from the version used in the lab, against two different addresses. The script above checks the same things for every request, so its lines come in a different order.

    Response time: 2.58
    Status Code: 200
    WARNING: Slow response detected
    Response length: 307
    Response size normal

and

    Status Code: 403
    WARNING: Unexpected status code
    WARNING: High number of failed requests detected

---

## Key Findings & Security Implications (Reflection)

 One challenge encountered during this lab was troubleshooting environment configuration issues when working between Windows and the Linux-based WSL environment. Permission errors and interpreter mismatches initially prevented the script from running correctly. Resolving       these issues helped improve my understanding of how development environments and file permissions affect script execution.

 This lab also demonstrated how simple Python logic can be used to monitor API behavior. By measuring response time, evaluating response size, and detecting repeated failures, the script was able to identify abnormal conditions such as delayed responses and forbidden           requests. These concepts relate directly to how monitoring systems detect service disruptions or suspicious activity.

 Overall, this lab reinforced how scripting can be used to automate monitoring tasks and detect abnormal behavior in networked services, which is an important capability in cybersecurity and system monitoring.

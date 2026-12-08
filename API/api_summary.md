
# API Integration Summary

## 1. Introduction

This project demonstrates API integration using Python.
It fetches data from two public APIs and stores the
responses in JSON files.

## 2. APIs Used

### A. GitHub REST API

- URL: https://api.github.com/users/anshrathore18
- Purpose: Fetches GitHub profile information.
- Output: API/github_profile.json

### B. JSONPlaceholder API

- URL: https://jsonplaceholder.typicode.com/posts?_limit=5
- Purpose: Fetches five sample posts.
- Output: API/sample_posts.json

## 3. Python Libraries Used

- urllib.request: Sends HTTP requests.
- json: Reads and writes JSON data.

## 4. Working

1. The Python script sends requests to both APIs.
2. The API responses are received in JSON format.
3. The responses are converted into Python data.
4. The data is saved into separate JSON files.
5. Error handling manages request failures.

## 5. Execution

Command:

python3 API/fetch_api.py

## 6. Conclusion

This project demonstrates how Python can communicate
with external APIs, retrieve information, and store
the collected data in JSON format.


import json
import urllib.request

# GitHub Profile API
github_url = "https://api.github.com/users/anshrathore18"

# JSONPlaceholder API
posts_url = "https://jsonplaceholder.typicode.com/posts?_limit=5"


def fetch_data(url):
    request = urllib.request.Request(
        url,
        headers={"User-Agent": "DeveloperPortfolio"}
    )

    with urllib.request.urlopen(request, timeout=15) as response:
        return json.loads(response.read().decode("utf-8"))


try:
    # Fetch GitHub profile
    profile = fetch_data(github_url)

    with open("API/github_profile.json", "w") as file:
        json.dump(profile, file, indent=4)

    print("GitHub profile fetched successfully!")

    # Fetch sample posts
    posts = fetch_data(posts_url)

    with open("API/sample_posts.json", "w") as file:
        json.dump(posts, file, indent=4)

    print("Sample posts fetched successfully!")

except Exception as error:
    print("Error:", error)

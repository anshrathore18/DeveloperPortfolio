import json
from collections import Counter

FILE_PATH = "API/sample_posts.json"

try:
    with open(FILE_PATH, "r", encoding="utf-8") as file:
        posts = json.load(file)

    if not isinstance(posts, list) or not posts:
        print("No posts available for analysis.")
        raise SystemExit

    print("=" * 45)
    print("       SAMPLE POSTS ANALYSIS")
    print("=" * 45)

    print(f"\nTotal posts analysed: {len(posts)}")

    user_counts = Counter(
        post.get("userId", "Unknown") for post in posts
    )

    print("\nPosts grouped by user:")
    for user, count in sorted(user_counts.items()):
        print(f"User {user}: {count} post(s)")

    print("\nPost titles:")
    for number, post in enumerate(posts, start=1):
        print(f"{number}. {post.get('title', 'No title')}")

    print("\nAnalysis completed successfully!")

except FileNotFoundError:
    print(f"Error: {FILE_PATH} was not found.")

except json.JSONDecodeError:
    print("Error: The JSON file contains invalid data.")

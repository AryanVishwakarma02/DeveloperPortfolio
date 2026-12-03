import requests
import json

url = "https://jsonplaceholder.typicode.com/users"
response = requests.get(url)
users = response.json()

with open("API/response.json", "w") as file:
    json.dump(users, file, indent=2)

for user in users[:5]:
    print("Name:", user.get("name"))
    print("Email:", user.get("email"))
    print()

import requests
import sys

username = sys.argv[1]
password = sys.argv[2]
expected_code = int(sys.argv[3])

# username = "tomsmith"
# password = "SuperSecretPassword!"
# expected_code = "200"

response = requests.post("https://the-internet.herokuapp.com/login", json={
    "username": username,
    "password": password
})

assert response.status_code == expected_code, \
    f"Expected {expected_code}, got {response.status_code}"


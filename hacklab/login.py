import hashlib
import time

def hash_password(password):
    return hashlib.sha256(password.encode()).hexdigest()

users = {}

with open("users.txt", "r") as f:
    for line in f:
        username, password = line.strip().split(":")
        users[username] = hash_password(password)

attempts = 3

while attempts > 0:
    username = input("Username: ")
    password = input("Password: ")

    if username in users and hash_password(password) == users[username]:
        print("Login success")
        break
    else:
        attempts -= 1
        print("Login failed. Attempts left:", attempts)
        time.sleep(2)

if attempts == 0:
    print("Account locked")

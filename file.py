import os
path = input("Enter a path: ")
if os.path.isfile(path):
    print("It is a File")
elif os.path.isdir(path):
    print("It is a Directory")
else:
    print("Path does not exist")
import os

directory = os.fsencode("D:/nand2tetris/projects/project3/b")

for file in os.listdir(directory):
    filename = os.fsdecode(file)
    if filename.endswith(".hdl"):
        print("{} - The {} chip.".format(filename, filename.split(".")[0]))
        continue
    else:
        continue
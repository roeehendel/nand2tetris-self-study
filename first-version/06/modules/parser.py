import re

def discard_line(line):
    return line.startswith(Parser.COMMENT_START) or line.strip() == ""

def clean_line(line):
    line = line.split(Parser.COMMENT_START)[0]
    line = line.strip()
    line = line.replace(" ", "")
    return line

class Parser:
    COMMENT_START = "//"
    A_COMMAND_START = "@"
    L_COMMAND_START = "("

    A_COMMAND = 0
    C_COMMAND = 1
    L_COMMAND = 2

    def __init__(self, assemblyFile):
        fileLines = assemblyFile.readlines()
        # you may also want to remove whitespace characters like `\n` at the end of each line
        self.lines = [clean_line(line) for line in fileLines
                      if not discard_line(line)]
        self.currentLine = -1
        self.linesNum = len(self.lines)

    def reset(self):
        self.currentLine = -1

    def hasMoreCommands(self):
        return self.currentLine < self.linesNum - 1

    def advance(self):
        self.currentLine += 1

        self.lineparts = [None] * 3
        if self.commandType() == Parser.C_COMMAND:
            # parse c command to its parts
            currentLine = self.getLine()

            splitLine = re.split("[=;]", currentLine)

            if currentLine.find("=") != -1:
                # has dest
                self.lineparts[0] = splitLine[0]
                self.lineparts[1] = splitLine[1]
            else:
                self.lineparts[1] = splitLine[0]

            if currentLine.find(";") != -1:
                # has dest
                self.lineparts[2] = splitLine[-1]

            self.lineparts = [x.strip() if x is not None else None
                              for x in self.lineparts]

    def getLine(self):
        return self.lines[self.currentLine]

    def commandType(self):
        currentLine = self.getLine()
        if currentLine.startswith(Parser.A_COMMAND_START):
            return Parser.A_COMMAND
        elif currentLine.startswith(Parser.L_COMMAND_START):
            return Parser.L_COMMAND
        return Parser.C_COMMAND

    def symbol(self):
        currentLine = self.getLine()
        if self.commandType() == Parser.L_COMMAND:
            currentLine = currentLine[:-1]
        currentLine = currentLine[1:]
        return currentLine

    def dest(self):
        return self.lineparts[0]

    def comp(self):
        return self.lineparts[1]

    def jump(self):
        return self.lineparts[2]
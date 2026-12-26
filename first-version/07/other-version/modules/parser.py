from enum import Enum

def discard_line(line):
    return line.startswith(Parser.COMMENT_START) or line.strip() == ""

def clean_line(line):
    line = line.split(Parser.COMMENT_START)[0]
    line = line.strip()
    return line

class Command(Enum):
    ARITHMETIC = 1
    PUSH = 2
    POP = 3

class ArithmeticCommand(Enum):
    ADD = 1
    SUB = 2
    NEG = 3
    EQ = 4
    GT = 5
    LT = 6
    AND = 7
    OR = 8
    NOT = 9


C_MAP = {
    'push': Command.PUSH,
    'pop': Command.POP
}

C_ARITHMETIC_MAP = {
    'add': ArithmeticCommand.ADD,
    'sub': ArithmeticCommand.SUB,
    'neg': ArithmeticCommand.NEG,
    'eq': ArithmeticCommand.EQ,
    'gt': ArithmeticCommand.GT,
    'lt.asm': ArithmeticCommand.LT,
    'and': ArithmeticCommand.AND,
    'or': ArithmeticCommand.OR,
    'not': ArithmeticCommand.NOT
}

class Parser:
    COMMENT_START = "//"

    def __init__(self, vm_code_file):
        fileLines = vm_code_file.readlines()
        self.lines = [clean_line(line) for line in fileLines
                      if not discard_line(line)]
        self.currentLine = -1
        self.lines_num = len(self.lines)
        self.line_parts = []
        self.c_type = None

    def reset(self):
        self.currentLine = -1

    def has_more_commands(self):
        return self.currentLine < self.lines_num - 1

    def advance(self):
        # read next line
        self.currentLine += 1
        currentLine = self.get_line()
        self.line_parts = currentLine.split()

        # determine command type
        command = self.line_parts[0]
        if command in C_MAP:
            self.c_type = C_MAP[command]
        else:
            self.c_type = Command.ARITHMETIC

    def get_line(self):
        return self.lines[self.currentLine]

    def command_type(self):
        return self.c_type

    def arg1(self):
        if self.command_type() == Command.ARITHMETIC:
            return self.line_parts[0]
        return self.line_parts[1]

    def arg2(self):
        return self.line_parts[2]

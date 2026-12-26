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
    # Flow Control
    LABEL = 4
    GOTO = 5
    IF_GOTO = 6
    # Subroutines
    FUNCTION = 7
    CALL = 8
    RETURN = 9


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
    'pop': Command.POP,
    # Flow Control
    'label': Command.LABEL,
    'goto': Command.GOTO,
    'if-goto': Command.IF_GOTO,
    # Subroutines
    'function': Command.FUNCTION,
    'call': Command.CALL,
    'return': Command.RETURN
}

C_ARITHMETIC_MAP = {
    'add': ArithmeticCommand.ADD,
    'sub': ArithmeticCommand.SUB,
    'neg': ArithmeticCommand.NEG,
    'eq': ArithmeticCommand.EQ,
    'gt': ArithmeticCommand.GT,
    'lt': ArithmeticCommand.LT,
    'and': ArithmeticCommand.AND,
    'or': ArithmeticCommand.OR,
    'not': ArithmeticCommand.NOT
}


class Parser:
    COMMENT_START = "//"

    def __init__(self, vm_code_file):
        file_lines = vm_code_file.readlines()
        self.lines = [clean_line(line) for line in file_lines
                      if not discard_line(line)]
        self.current_line = -1
        self.lines_num = len(self.lines)
        self.line_parts = []
        self.c_type = None
        self.current_function_name = None

    def reset(self):
        self.current_line = -1

    def has_more_commands(self):
        return self.current_line < self.lines_num - 1

    def advance(self):
        # read next line
        self.current_line += 1
        current_line = self.get_line()
        self.line_parts = current_line.split()

        # determine command type
        command = self.line_parts[0]
        if command in C_MAP:
            self.c_type = C_MAP[command]
            if self.c_type == C_MAP['function']:
                self.current_function_name = self.arg1()
        else:
            self.c_type = Command.ARITHMETIC

    def get_line(self):
        return self.lines[self.current_line]

    def command_type(self):
        return self.c_type

    def arg1(self):
        if self.command_type() == Command.ARITHMETIC:
            return self.line_parts[0]
        return self.line_parts[1]

    def arg2(self):
        return self.line_parts[2]

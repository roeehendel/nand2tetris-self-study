from enum import Enum, auto


class Segment(Enum):
    CONST = auto()
    ARG = auto()
    LOCAL = auto()
    STATIC = auto()
    THIS = auto()
    THAT = auto()
    POINTER = auto()
    TEMP = auto()


SEGMENT_TO_CODE = {
    Segment.CONST: 'constant',
    Segment.ARG: 'argument',
    Segment.LOCAL: 'local',
    Segment.STATIC: 'static',
    Segment.THIS: 'this',
    Segment.THAT: 'that',
    Segment.POINTER: 'pointer',
    Segment.TEMP: 'temp'
}


class ArithmeticCommand:
    ADD = auto()
    SUB = auto()
    NEG = auto()
    EQ = auto()
    GT = auto()
    LT = auto()
    AND = auto()
    OR = auto()
    NOT = auto()


ARITHMETIC_COMMAND_TO_CODE = {
    ArithmeticCommand.ADD: 'add',
    ArithmeticCommand.SUB: 'sub',
    ArithmeticCommand.NEG: 'neg',
    ArithmeticCommand.EQ: 'eq',
    ArithmeticCommand.GT: 'gt',
    ArithmeticCommand.LT: 'lt',
    ArithmeticCommand.AND: 'and',
    ArithmeticCommand.OR: 'or',
    ArithmeticCommand.NOT: 'not'
}


class VMWriter:
    def __init__(self, output_file):
        self.output_file = output_file

    def write(self, line):
        self.output_file.write(line + '\n')

    def write_push(self, segment, index):
        self.write('push {} {}'.format(SEGMENT_TO_CODE[segment], index))

    def write_pop(self, segment, index):
        self.write('pop {} {}'.format(SEGMENT_TO_CODE[segment], index))

    def write_arithmetic(self, command):
        self.write(ARITHMETIC_COMMAND_TO_CODE[command])

    def write_label(self, label):
        self.write('label {}'.format(label))

    def write_goto(self, label):
        self.write('goto {}'.format(label))

    def write_if(self, label):
        self.write('if-goto {}'.format(label))

    def write_call(self, name, n_args):
        self.write('call {} {}'.format(name, n_args))

    def write_function(self, name, n_locals):
        self.write('function {} {}'.format(name, n_locals))

    def write_return(self):
        self.write('return')

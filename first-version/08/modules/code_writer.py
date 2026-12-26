import os
from enum import Enum

from modules.parser import Command

ASM_SUFFIX = ".asm"


class MemorySegment(Enum):
    CONSTANT = 1
    ARGUMENT = 2
    LOCAL = 3
    STATIC = 4
    THIS = 5
    THAT = 6
    POINTER = 7
    TEMP = 8


class CodeWriter:
    HACK_COMMAND_CODE_DIR = "hack_command_code"

    MEMORY_SEGMENTS_MAP = {
        'argument': MemorySegment.ARGUMENT,
        'local': MemorySegment.LOCAL,
        'static': MemorySegment.STATIC,
        'constant': MemorySegment.CONSTANT,
        'this': MemorySegment.THIS,
        'that': MemorySegment.THAT,
        'pointer': MemorySegment.POINTER,
        'temp': MemorySegment.TEMP
    }

    VIRTUAL_SEGMENTS_BASE = {
        MemorySegment.ARGUMENT: 'ARG',
        MemorySegment.LOCAL: 'LCL',
        MemorySegment.THIS: 'THIS',
        MemorySegment.THAT: 'THAT',
    }

    STATIC_SEGMENTS_BASE = {
        MemorySegment.POINTER: 3,
        MemorySegment.TEMP: 5
    }

    def __init__(self, assembly_file):
        self.assembly_file = assembly_file
        self.file_name = None
        self.vm_command_count = 0
        self.return_address_count = 0

    def set_file_name(self, file_name):
        self.file_name = file_name

    def write_raw_command(self, line):
        self.assembly_file.write(line)

    def write_pre_command(self, vm_command):
        self.assembly_file.write('// ' + vm_command + '\n')

    def write_post_command(self, vm_command):
        self.assembly_file.write('\n// END ' + vm_command + '\n')

    def write_command(self, command_file_name, params=None):
        self.assembly_file.write('\n')
        if params is None:
            params = {}

        file_path = os.path.join(CodeWriter.HACK_COMMAND_CODE_DIR,
                                 command_file_name + ASM_SUFFIX)
        with open(file_path) as command_file:
            lines = [line.format(
                **{**params, **{'vm_command_count': self.vm_command_count}})
                for line in command_file.readlines()]
            self.assembly_file.writelines(lines)
        self.assembly_file.write('\n')
        self.vm_command_count += 1

    def write_arithmetic(self, command):
        self.write_command(command)

    def write_push_pop(self, command, segment, index):
        memory_segment = CodeWriter.MEMORY_SEGMENTS_MAP[segment]
        # find memory address
        if memory_segment == MemorySegment.CONSTANT:
            self.write_command('push_constant', {'constant': index})
        else:
            if memory_segment in [MemorySegment.LOCAL, MemorySegment.ARGUMENT,
                                  MemorySegment.THIS, MemorySegment.THAT]:
                self.write_command('address_virtual_segment', {
                    'base':
                        CodeWriter.VIRTUAL_SEGMENTS_BASE[
                            memory_segment],
                    'index': index
                })
            elif memory_segment == MemorySegment.STATIC:
                self.write_command('address_static', {
                    'file_name': self.file_name,
                    'index': index
                })
            elif memory_segment in [MemorySegment.POINTER, MemorySegment.TEMP]:
                self.write_command('address_static_segment', {
                    'address': CodeWriter.STATIC_SEGMENTS_BASE[memory_segment] + int(index)
                })

            # push or pop
            if command == Command.PUSH:
                self.write_command('push')
            else:
                self.write_command('pop')

    def write_label(self, label):
        self.write_command('label', {'label': label})

    def write_goto(self, label):
        self.write_command('goto', {'label': label})

    def write_if(self, label):
        self.write_command('if', {'label': label})

    def write_call(self, function_name, num_args):
        # create a unique return address label
        return_address_label = 'RETURN-ADDRESS-' + str(self.return_address_count)
        self.return_address_count += 1

        self.write_command('call', {
            'return_address': return_address_label,
            'function_name': function_name,
            'num_args': num_args
        })

    def write_return(self):
        self.write_command('return')

    def write_function(self, function_name, num_locals):
        self.write_raw_command('(' + function_name + ')')
        for _ in range(int(num_locals)):
            self.write_push_pop('push', 'constant', 0)

    def write_init(self):
        self.write_command('init')
        self.write_call('Sys.init', 0)

import os
import sys

from modules.code_writer import CodeWriter
from modules.parser import Parser, Command

ASM_SUFFIX = ".asm"
VM_SUFFIX = ".vm"


def vm_translate(vm_code_file_path, code_writer):
    with open(vm_code_file_path) as vm_code_file:
        parser = Parser(vm_code_file)

    # Write bootstrap code
    code_writer.write_init()

    while parser.has_more_commands():
        parser.advance()
        code_writer.write_pre_command(parser.get_line())
        c_type = parser.command_type()
        # Arithmetic and Memory
        if c_type == Command.ARITHMETIC:
            command = parser.arg1()
            code_writer.write_arithmetic(command)
        elif c_type in [Command.PUSH, Command.POP]:
            code_writer.write_push_pop(c_type, parser.arg1(), parser.arg2())
        # Flow Control
        elif c_type in [Command.LABEL, Command.GOTO, Command.IF_GOTO]:
            # generate function-unique label
            if parser.current_function_name is not None:
                label = parser.current_function_name + '$' + parser.arg1()
            else:
                label = parser.arg1()
            # write command
            if c_type == Command.LABEL:
                code_writer.write_label(label)
            elif c_type == Command.GOTO:
                code_writer.write_goto(label)
            elif c_type == Command.IF_GOTO:
                code_writer.write_if(label)
        # Subroutines
        elif c_type == Command.CALL:
            code_writer.write_call(parser.arg1(), parser.arg2())
        elif c_type == Command.FUNCTION:
            code_writer.write_function(parser.arg1(), parser.arg2())
        elif c_type == Command.RETURN:
            code_writer.write_return()

        code_writer.write_post_command(parser.get_line())


if __name__ == '__main__':
    path = sys.argv[1]
    if os.path.isdir(path):
        # determine hack file path
        dir_name = os.path.basename(os.path.normpath(path))
        hack_file_path = os.path.join(path, dir_name + ASM_SUFFIX)

        # process files
        with open(hack_file_path, 'w') as hack_file:
            code_writer = CodeWriter(hack_file)
            for file_name in os.listdir(path):
                code_writer.set_file_name(file_name)
                if file_name.endswith(VM_SUFFIX):
                    file_path = os.path.join(path, file_name)
                    vm_translate(file_path, code_writer)
    else:
        # determine hack file path
        file_dir = os.path.dirname(path)
        file_name = os.path.basename(path)
        base_file_name = str(file_name.split(".")[0])
        hack_file_path = os.path.join(file_dir, base_file_name + ASM_SUFFIX)

        # process file
        with open(hack_file_path, 'w') as hack_file:
            code_writer = CodeWriter(hack_file)
            code_writer.set_file_name(base_file_name)
            vm_translate(path, code_writer)

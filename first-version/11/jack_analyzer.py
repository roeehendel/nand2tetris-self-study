import os
import sys

from modules.tokenizer import Tokenizer
from modules.compilation_engine import CompilationEngine

JACK_SUFFIX = ".jack"
VM_SUFFIX = ".vm"


def jack_translate(jack_code_file_path, vm_file_path):
    with open(jack_code_file_path) as jack_code_file, open(vm_file_path, 'w+') as vm_file:
        tokenizer = Tokenizer(jack_code_file)

        compilation_engine = CompilationEngine(tokenizer, vm_file)

        compilation_engine.compile_class()


if __name__ == '__main__':
    path = sys.argv[1]

    if os.path.isdir(path):
        # process files
        for file_name in os.listdir(path):
            if file_name.endswith(JACK_SUFFIX):
                base_file_name = str(file_name.split(".")[0])
                vm_file_path = os.path.join(path, base_file_name + VM_SUFFIX)
                file_path = os.path.join(path, file_name)
                jack_translate(file_path, vm_file_path)
    else:
        # determine xml file path
        file_dir = os.path.dirname(path)
        file_name = os.path.basename(path)
        base_file_name = str(file_name.split(".")[0])
        vm_file_path = os.path.join(file_dir, base_file_name + VM_SUFFIX)

        # process file
        jack_translate(path, vm_file_path)

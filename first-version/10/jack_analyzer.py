import os
import sys

from modules.tokenizer import Tokenizer
from modules.compilation_engine import CompilationEngine
from lxml import etree

JACK_SUFFIX = ".jack"
XML_SUFFIX = ".xml"


def jack_translate(jack_code_file_path, xml_file_path):
    with open(jack_code_file_path) as jack_code_file:
        tokenizer = Tokenizer(jack_code_file)

        compilation_engine = CompilationEngine(tokenizer, None)

        compilation_engine.compile_class()

        tree = etree.ElementTree(compilation_engine.root)

        for elem in tree.iter():
            if elem.text is None and len(list(elem)) == 0:
                elem.text = '\n'

        tree.write(xml_file_path, xml_declaration=False, pretty_print=True)


if __name__ == '__main__':
    path = sys.argv[1]

    if os.path.isdir(path):
        # process files
        for file_name in os.listdir(path):
            if file_name.endswith(JACK_SUFFIX):
                base_file_name = str(file_name.split(".")[0])
                xml_file_path = os.path.join(path, base_file_name + XML_SUFFIX)
                file_path = os.path.join(path, file_name)
                jack_translate(file_path, xml_file_path)
    else:
        # determine xml file path
        file_dir = os.path.dirname(path)
        file_name = os.path.basename(path)
        base_file_name = str(file_name.split(".")[0])
        xml_file_path = os.path.join(file_dir, base_file_name + XML_SUFFIX)

        # process file
        jack_translate(path, xml_file_path)

import os
import sys

import re

from modules.parser import Parser
from modules.code import dest, comp, jump
from modules.symbol_table import SymbolTable

HACK_SUFFIX = ".hack"


def numToBinaryString(num):
    return "{0:015b}".format(num)


def assemble(filePath):
    with open(filePath) as assemblyFile:
        p = Parser(assemblyFile)

    fileDir = os.path.dirname(filePath)
    fileName = os.path.basename(filePath)
    baseFileName = str(fileName.split(".")[0])

    symbolTable = SymbolTable()

    varAddress = 16

    with open(os.path.join(fileDir, baseFileName + HACK_SUFFIX), 'w') \
            as hackFile:
        # first pass
        lineCount = 0
        while p.hasMoreCommands():
            p.advance()
            if p.commandType() == Parser.L_COMMAND:
                symbolTable.addEntry(p.symbol(), lineCount)
            else:
                lineCount += 1

        p.reset()
        # second pass
        while p.hasMoreCommands():
            p.advance()
            binLine = None
            if p.commandType() == Parser.C_COMMAND:
                compBits, shift = comp(p.comp())
                shiftBits = "01" if shift else "11"
                binLine = "1" + shiftBits + compBits + dest(p.dest()) \
                          + jump(p.jump())
            elif p.commandType() == Parser.A_COMMAND:
                if re.match("^[0-9]*$", p.symbol()):
                    value = int(p.symbol())
                else:
                    if symbolTable.contains(p.symbol()):
                        value = symbolTable.getAddress(p.symbol())
                    else:
                        symbolTable.addEntry(p.symbol(), varAddress)
                        value = varAddress
                        varAddress += 1

                binLine = "0" + numToBinaryString(value)

            # print("Line: " + p.getLine())
            if binLine is not None:
                hackFile.write(binLine + '\n')


if __name__ == '__main__':
    path = sys.argv[1]
    if os.path.isdir(path):
        for filename in os.listdir(path):
            if filename.endswith(".asm"):
                filePath = os.path.join(path, filename)
                assemble(filePath)
    else:
        assemble(path)

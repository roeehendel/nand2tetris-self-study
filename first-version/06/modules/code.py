import re

JUMP = {
    None: "000",
    "JGT": "001",
    "JEQ": "010",
    "JGE": "011",
    "JLT": "100",
    "JNE": "101",
    "JLE": "110",
    "JMP": "111"
}

COMP = {
    '0': '101010',
    '1': '111111',
    '-1': '111010',
    'D': '001100',
    '[AM]': '110000',
    '!D': '001101',
    '![AM]': '110001',
    '-D': '001111',
    '-[AM]': '110011',
    'D+1': '011111',
    '[AM]+1': '110111',
    'D-1': '001110',
    '[AM]-1': '110010',
    'D+[AM]': '000010',
    'D-[AM]': '010011',
    '[AM]-D': '000111',
    'D&[AM]': '000000',
    'D|[AM]': '010101',
    'D<<': '110000',
    'D>>': '010000',
    '[AM]<<': '100000',
    '[AM]>>': '000000'
}


def dest(mnemonic):
    if mnemonic == None:
        return "000"

    d1 = mnemonic.find("A") != -1
    d2 = mnemonic.find("D") != -1
    d3 = mnemonic.find("M") != -1

    destString = [""] * 3

    destString[0] = "1" if d1 else "0"
    destString[1] = "1" if d2 else "0"
    destString[2] = "1" if d3 else "0"

    return "".join(destString)


def comp(mnemonic):
    aBit = "1" if mnemonic.find("M") != -1 else "0"
    shift = mnemonic.find(">>") != -1 or mnemonic.find("<<") != -1
    mnemonic = re.sub("[AM]", "[AM]", mnemonic)
    return aBit + COMP[mnemonic], shift


def jump(mnemonic):
    return JUMP[mnemonic]

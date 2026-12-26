PREDEFINED_SYMBOLS = {
    "SP": 0,
    "LCL": 1,
    "ARG": 2,
    "THIS": 3,
    "THAT": 4,
    "SCREEN": 16384,
    "KBD": 24576
}

PREDEFINED_REGISTERS = {"R" + str(i) : i for i in range(16)}

class SymbolTable:
    def __init__(self):
        t = PREDEFINED_SYMBOLS.copy()
        t.update(PREDEFINED_REGISTERS)
        self.table = t

    def addEntry(self, symbol, address):
        self.table[symbol] = address

    def contains(self, symbol):
        return symbol in self.table

    def getAddress(self, symbol):
        return self.table[symbol]

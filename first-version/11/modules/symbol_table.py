from enum import Enum, auto


class SymbolKinds(Enum):
    STATIC = auto()
    FIELD = auto()
    ARG = auto()
    VAR = auto()


class Symbol:
    def __init__(self, symtype, kind, index):
        self.symtype = symtype
        self.kind = kind
        self.index = index


class SymbolTable:
    def __init__(self):
        self.class_vars = {}
        self.subroutine_vars = {}
        self.class_idx = {kind: 0 for kind in SymbolKinds}
        self.subroutine_idx = {kind: 0 for kind in SymbolKinds}

    def start_subroutine(self):
        self.subroutine_vars = {}
        self.subroutine_idx = {kind: 0 for kind in SymbolKinds}

    def define(self, name, symtype, kind):
        if kind in [SymbolKinds.STATIC, SymbolKinds.FIELD]:
            self.class_vars[name] = Symbol(symtype, kind, self.class_idx[kind])
            self.class_idx[kind] += 1
        else:
            self.subroutine_vars[name] = Symbol(symtype, kind, self.subroutine_idx[kind])
            self.subroutine_idx[kind] += 1

    def var_count(self, kind):
        if kind in [SymbolKinds.STATIC, SymbolKinds.FIELD]:
            return self.class_idx[kind]
        return self.subroutine_idx[kind]

    def find_symbol(self, name):
        if name in self.subroutine_vars:
            return self.subroutine_vars[name]
        elif name in self.class_vars:
            return self.class_vars[name]
        return None

    def kind_of(self, name):
        symbol = self.find_symbol(name)
        if symbol:
            return symbol.kind
        return None

    def type_of(self, name):
        symbol = self.find_symbol(name)
        if symbol:
            return symbol.symtype
        return None

    def index_of(self, name):
        symbol = self.find_symbol(name)
        if symbol:
            return symbol.index
        return None

from enum import Enum, auto

from modules.symbol_table import SymbolTable, Symbol, SymbolKinds
from modules.tokenizer import TokenTypes
from modules.vm_writer import VMWriter, ArithmeticCommand, Segment


class NonTerminal(Enum):
    CLASS = auto()
    CLASS_VAR_DEC = auto()
    SUBROUTINE_DEC = auto()
    PARAMETER_LIST = auto()
    VAR_DEC = auto()
    STATEMENTS = auto()
    STATEMENT = auto()
    LET_STATEMENT = auto()
    IF_STATEMENT = auto()
    WHILE_STATEMENT = auto()
    DO_STATEMENT = auto()
    RETURN_STATEMENT = auto()
    EXPRESSION_LIST = auto()
    EXPRESSION = auto()
    TERM = auto()


NON_TERMINAL_TAGS = {
    NonTerminal.CLASS: 'classVarDec',
    NonTerminal.CLASS_VAR_DEC: 'classVarDec',
    NonTerminal.SUBROUTINE_DEC: 'subroutineDec',
    NonTerminal.PARAMETER_LIST: 'parameterList',
    NonTerminal.VAR_DEC: 'varDec',
    NonTerminal.STATEMENTS: 'statements',
    NonTerminal.STATEMENT: 'statement',
    NonTerminal.LET_STATEMENT: 'letStatement',
    NonTerminal.IF_STATEMENT: 'ifStatement',
    NonTerminal.WHILE_STATEMENT: 'whileStatement',
    NonTerminal.DO_STATEMENT: 'doStatement',
    NonTerminal.RETURN_STATEMENT: 'returnStatement',
    NonTerminal.EXPRESSION_LIST: 'expressionList',
    NonTerminal.EXPRESSION: 'expression',
    NonTerminal.TERM: 'term',
}

KIND_KEYWORD_TO_KIND = {
    'static': SymbolKinds.STATIC,
    'field': SymbolKinds.FIELD,
}

JACK_UNARY_ARITHMETIC_TO_ENUM_VAL = {
    '-': ArithmeticCommand.NEG,
    '~': ArithmeticCommand.NOT,
}

JACK_BINARY_ARITHMETIC_TO_ENUM_VAL = {
    '+': ArithmeticCommand.ADD,
    '-': ArithmeticCommand.SUB,
    '=': ArithmeticCommand.EQ,
    '>': ArithmeticCommand.GT,
    '<': ArithmeticCommand.LT,
    '&': ArithmeticCommand.AND,
    '|': ArithmeticCommand.OR,
}

JACK_BIN_ARITHMETIC_TO_FUNCTION_CALL = {
    '*': 'Math.multiply',
    '/': 'Math.divide'
}

KIND_TO_SEGMENT = {
    SymbolKinds.VAR: Segment.LOCAL,
    SymbolKinds.ARG: Segment.ARG,
    SymbolKinds.FIELD: Segment.THIS,
    SymbolKinds.STATIC: Segment.STATIC
}


class CompilationEngine:
    def __init__(self, tokenizer, output_file):
        self.tokenizer = tokenizer
        self.symbol_table = SymbolTable()
        self.vm_writer = VMWriter(output_file)
        self.class_name = None
        self.label_index = 0
        self.compile_functions = {
            NonTerminal.CLASS: self.compile_class,
            NonTerminal.CLASS_VAR_DEC: self.compile_class_var_dec,
            NonTerminal.SUBROUTINE_DEC: self.compile_subroutine_dec,
            NonTerminal.PARAMETER_LIST: self.compile_parameter_list,
            NonTerminal.VAR_DEC: self.compile_var_dec,
            NonTerminal.STATEMENTS: self.compile_statements,
            NonTerminal.STATEMENT: self.compile_statement,
            NonTerminal.LET_STATEMENT: self.compile_let,
            NonTerminal.IF_STATEMENT: self.compile_if,
            NonTerminal.WHILE_STATEMENT: self.compile_while,
            NonTerminal.DO_STATEMENT: self.compile_do,
            NonTerminal.RETURN_STATEMENT: self.compile_return,
            NonTerminal.EXPRESSION_LIST: self.compile_expression_list,
            NonTerminal.EXPRESSION: self.compile_expression,
            NonTerminal.TERM: self.compile_term,
        }

    def next_label(self):
        self.label_index += 1
        return 'L' + str(self.label_index)

    def safe_advance_tokenizer(self):
        if self.tokenizer.has_more_tokens():
            token = self.tokenizer.token()
            self.tokenizer.advance()
            return token
        return None

    def create_non_terminal(self, non_terminal):
        self.start_non_terminal(NON_TERMINAL_TAGS[non_terminal])
        result = self.compile_functions[non_terminal]()
        self.end_non_terminal()
        return result

    def start_non_terminal(self, tag):
        pass
        # self.path_to_root.append(self.current_element)
        # self.current_element = etree.SubElement(self.current_element, tag)

    def end_non_terminal(self):
        pass
        # self.current_element = self.path_to_root.pop()

    def compile_class(self):
        self.safe_advance_tokenizer()  # 'class'
        self.class_name = self.safe_advance_tokenizer()  # className
        self.safe_advance_tokenizer()  # '{'
        CLASS_VAR_DEC_PREFIXES = ['static', 'field']
        while self.tokenizer.token() in CLASS_VAR_DEC_PREFIXES:
            self.create_non_terminal(NonTerminal.CLASS_VAR_DEC)
        SUBROUTINE_DEC_PREFIXES = ['constructor', 'function', 'method']
        while self.tokenizer.token() in SUBROUTINE_DEC_PREFIXES:
            self.create_non_terminal(NonTerminal.SUBROUTINE_DEC)
        self.safe_advance_tokenizer()  # '}'

    def compile_class_var_dec(self):
        kind = KIND_KEYWORD_TO_KIND[self.tokenizer.token()]
        self.safe_advance_tokenizer()  # ('static' | 'field')
        symtype = self.safe_advance_tokenizer()  # type
        name = self.safe_advance_tokenizer()  # varName
        self.symbol_table.define(name, symtype, kind)
        while self.tokenizer.token() == ',':
            self.safe_advance_tokenizer()  # ','
            name = self.safe_advance_tokenizer()  # varName
            self.symbol_table.define(name, symtype, kind)
        self.safe_advance_tokenizer()  # ';'

    def compile_subroutine_dec(self):
        self.symbol_table.start_subroutine()
        subroutine_type = self.safe_advance_tokenizer()  # ('constructor' | 'function' | 'method')
        return_type = self.safe_advance_tokenizer()  # ('void' | type)
        subroutine_name = self.class_name + '.' + self.safe_advance_tokenizer()  # subroutineName
        self.safe_advance_tokenizer()  # '('
        if subroutine_type == 'method':
            # Add this argument
            self.symbol_table.define('this', self.class_name, SymbolKinds.ARG)
        self.create_non_terminal(NonTerminal.PARAMETER_LIST)
        self.safe_advance_tokenizer()  # ')'
        # Subroutine body
        self.safe_advance_tokenizer()  # '{'
        # Local variables
        while self.tokenizer.token() == 'var':
            self.create_non_terminal(NonTerminal.VAR_DEC)
        # Method header
        n_locals = self.symbol_table.var_count(SymbolKinds.VAR)
        self.vm_writer.write_function(subroutine_name, n_locals)
        if subroutine_type == 'method':
            # Set pointer 0 (this) to current object
            self.vm_writer.write_push(Segment.ARG, 0)
            self.vm_writer.write_pop(Segment.POINTER, 0)
        elif subroutine_type == 'constructor':
            self.vm_writer.write_push(Segment.CONST, self.symbol_table.var_count(SymbolKinds.FIELD))
            self.vm_writer.write_call('Memory.alloc', 1)
            self.vm_writer.write_pop(Segment.POINTER, 0)
        # Statements
        self.create_non_terminal(NonTerminal.STATEMENTS)
        self.safe_advance_tokenizer()  # '}'
        if return_type == 'void':
            self.vm_writer.write_push(Segment.CONST, 0)

    def compile_parameter_list(self):
        length = 0
        if self.tokenizer.token() != ')':
            length += 1
            symtype = self.safe_advance_tokenizer()  # type
            name = self.safe_advance_tokenizer()  # varName
            self.symbol_table.define(name, symtype, SymbolKinds.ARG)
        while self.tokenizer.token() != ')':
            length += 1
            self.safe_advance_tokenizer()  # ','
            symtype = self.safe_advance_tokenizer()  # type
            name = self.safe_advance_tokenizer()  # varName
            self.symbol_table.define(name, symtype, SymbolKinds.ARG)
        return length

    def compile_var_dec(self):
        self.safe_advance_tokenizer()  # 'var'
        symtype = self.safe_advance_tokenizer()  # type
        name = self.safe_advance_tokenizer()  # varName
        self.symbol_table.define(name, symtype, SymbolKinds.VAR)
        while self.tokenizer.token() != ';':
            self.safe_advance_tokenizer()  # ','
            name = self.safe_advance_tokenizer()  # varName
            self.symbol_table.define(name, symtype, SymbolKinds.VAR)
        self.safe_advance_tokenizer()  # ';'

    def compile_statements(self):
        while self.tokenizer.token() != '}':
            self.compile_statement()

    def compile_statement(self):
        first_token = self.tokenizer.token()
        if first_token == 'let':
            self.create_non_terminal(NonTerminal.LET_STATEMENT)
        elif first_token == 'if':
            self.create_non_terminal(NonTerminal.IF_STATEMENT)
        elif first_token == 'while':
            self.create_non_terminal(NonTerminal.WHILE_STATEMENT)
        elif first_token == 'do':
            self.create_non_terminal(NonTerminal.DO_STATEMENT)
        elif first_token == 'return':
            self.create_non_terminal(NonTerminal.RETURN_STATEMENT)

    def compile_do(self):
        self.safe_advance_tokenizer()  # 'do'
        self.compile_subroutine_call()
        self.vm_writer.write_pop(Segment.TEMP, 0)
        self.safe_advance_tokenizer()  # ';'

    def compile_subroutine_call(self):
        is_a_method = True
        subroutine_object_or_class_name = self.class_name
        subroutine_name = self.safe_advance_tokenizer()  # subroutineName | className | varName
        subroutine_full_name = subroutine_object_or_class_name + '.' + subroutine_name
        if self.tokenizer.token() == '.':
            self.safe_advance_tokenizer()  # '.'
            subroutine_object_or_class_name = subroutine_name
            subroutine_name = self.safe_advance_tokenizer()  # subroutineName
            subroutine_object_type = self.symbol_table.type_of(subroutine_object_or_class_name)
            if subroutine_object_type:
                subroutine_full_name = subroutine_object_type + '.' + subroutine_name
            else:
                is_a_method = False
                subroutine_full_name = subroutine_object_or_class_name + '.' + subroutine_name
        n_args = 0
        if is_a_method:
            # add this as an argument to the subroutine
            n_args = 1
            if subroutine_object_or_class_name == self.class_name:
                self.vm_writer.write_push(Segment.POINTER, 0)
            else:
                self.vm_writer.write_push(*self.symbol_segment_and_index(subroutine_object_or_class_name))

        self.safe_advance_tokenizer()  # '('
        n_args += self.create_non_terminal(NonTerminal.EXPRESSION_LIST)
        self.safe_advance_tokenizer()  # ')'
        self.vm_writer.write_call(subroutine_full_name, n_args)

    def symbol_segment_and_index(self, name):
        kind = self.symbol_table.kind_of(name)
        index = self.symbol_table.index_of(name)
        segment = KIND_TO_SEGMENT[kind]

        return segment, index

    def compile_let(self):
        self.safe_advance_tokenizer()  # 'let'
        name = self.safe_advance_tokenizer()  # varName

        left_side_is_array = False

        if self.tokenizer.token() == '[':
            self.safe_advance_tokenizer()  # '['
            self.create_non_terminal(NonTerminal.EXPRESSION)
            self.safe_advance_tokenizer()  # ']'

            self.vm_writer.write_push(*self.symbol_segment_and_index(name))
            self.vm_writer.write_arithmetic(ArithmeticCommand.ADD)
            self.vm_writer.write_pop(Segment.TEMP, 1)
            left_side_is_array = True

        self.safe_advance_tokenizer()  # '='
        self.create_non_terminal(NonTerminal.EXPRESSION)
        self.safe_advance_tokenizer()  # ';'
        if left_side_is_array:
            self.vm_writer.write_push(Segment.TEMP, 1)
            self.vm_writer.write_pop(Segment.POINTER, 1)
            self.vm_writer.write_pop(Segment.THAT, 0)
        else:
            self.vm_writer.write_pop(*self.symbol_segment_and_index(name))

    def compile_while(self):
        loop_label = self.next_label()
        end_label = self.next_label()
        self.vm_writer.write_label(loop_label)  # label L#
        self.safe_advance_tokenizer()  # 'while'
        self.safe_advance_tokenizer()  # '('
        self.create_non_terminal(NonTerminal.EXPRESSION)
        self.safe_advance_tokenizer()  # ')'
        self.vm_writer.write_arithmetic(ArithmeticCommand.NOT)  # ~(cond)
        self.vm_writer.write_if(end_label)
        self.safe_advance_tokenizer()  # '{'
        self.create_non_terminal(NonTerminal.STATEMENTS)
        self.safe_advance_tokenizer()  # '}'
        self.vm_writer.write_goto(loop_label)
        self.vm_writer.write_label(end_label)

    def compile_return(self):
        self.safe_advance_tokenizer()  # 'return'
        if self.tokenizer.token() != ';':
            self.create_non_terminal(NonTerminal.EXPRESSION)
        self.safe_advance_tokenizer()  # ';'
        self.vm_writer.write_return()

    def compile_if(self):
        else_label = self.next_label()
        end_label = self.next_label()
        self.safe_advance_tokenizer()  # 'if'
        self.safe_advance_tokenizer()  # '('
        self.create_non_terminal(NonTerminal.EXPRESSION)  # cond
        self.safe_advance_tokenizer()  # ')'
        self.vm_writer.write_arithmetic(ArithmeticCommand.NOT)  # ~(cond)
        self.vm_writer.write_if(else_label)
        self.safe_advance_tokenizer()  # '{'
        self.create_non_terminal(NonTerminal.STATEMENTS)  # executed if cond. holds
        self.safe_advance_tokenizer()  # '}'
        self.vm_writer.write_goto(end_label)
        self.vm_writer.write_label(else_label)
        if self.tokenizer.token() == 'else':
            self.safe_advance_tokenizer()  # 'else'
            self.safe_advance_tokenizer()  # '{'
            self.create_non_terminal(NonTerminal.STATEMENTS)
            self.safe_advance_tokenizer()  # '}'
        self.vm_writer.write_label(end_label)

    def compile_expression(self):
        self.create_non_terminal(NonTerminal.TERM)
        OPERATORS = ['+', '-', '*', '/', '&', '|', '<', '>', '=']
        while self.tokenizer.token() in OPERATORS:
            operator = self.safe_advance_tokenizer()  # op
            self.create_non_terminal(NonTerminal.TERM)
            if operator in JACK_BINARY_ARITHMETIC_TO_ENUM_VAL:
                self.vm_writer.write_arithmetic(JACK_BINARY_ARITHMETIC_TO_ENUM_VAL[operator])
            else:
                self.vm_writer.write_call(JACK_BIN_ARITHMETIC_TO_FUNCTION_CALL[operator], 2)

    def compile_term(self):
        UNARY_OPERATORS = ['-', '~']
        if self.tokenizer.token() == '(':
            self.safe_advance_tokenizer()  # '('
            self.create_non_terminal(NonTerminal.EXPRESSION)
            self.safe_advance_tokenizer()  # ')'
        elif self.tokenizer.token() in UNARY_OPERATORS:
            operator = self.safe_advance_tokenizer()  # unaryOp
            self.create_non_terminal(NonTerminal.TERM)
            self.vm_writer.write_arithmetic(JACK_UNARY_ARITHMETIC_TO_ENUM_VAL[operator])
        else:
            # Perform lookahead
            self.tokenizer.advance()
            lookahead_token = self.tokenizer.token()
            self.tokenizer.reverse()
            SUBROUTINE_CALL_LOOKAHEAD_IDENTIFIERS = ['(', '.']
            if lookahead_token in SUBROUTINE_CALL_LOOKAHEAD_IDENTIFIERS:
                self.compile_subroutine_call()
            elif lookahead_token == '[':
                name = self.safe_advance_tokenizer()
                self.safe_advance_tokenizer()  # '['
                self.create_non_terminal(NonTerminal.EXPRESSION)
                self.safe_advance_tokenizer()  # ']'

                self.vm_writer.write_push(*self.symbol_segment_and_index(name))
                self.vm_writer.write_arithmetic(ArithmeticCommand.ADD)
                self.vm_writer.write_pop(Segment.POINTER, 1)

                self.vm_writer.write_push(Segment.THAT, 0)

            else:
                term = self.tokenizer.token()  # integerConstant | stringConstant | keywordConstant | varName
                if self.tokenizer.token_type() == TokenTypes.INT_CONST:
                    # Integer constant
                    self.vm_writer.write_push(Segment.CONST, term)
                elif self.tokenizer.token_type() == TokenTypes.STR_CONST:
                    # String constant
                    length = len(term)
                    self.vm_writer.write_push(Segment.CONST, length)
                    self.vm_writer.write_call('String.new', 1)
                    for c in term:
                        self.vm_writer.write_push(Segment.CONST, ord(c))
                        self.vm_writer.write_call('String.appendChar', 2)
                elif self.tokenizer.token_type() == TokenTypes.IDENTIFIER:
                    # Variable
                    self.vm_writer.write_push(*self.symbol_segment_and_index(term))
                elif self.tokenizer.token_type() == TokenTypes.KEYWORD:
                    # Keyword constant
                    zero_const = ['null', 'false']
                    negone_const = ['true']
                    if term in zero_const:
                        self.vm_writer.write_push(Segment.CONST, 0)
                    elif term in negone_const:
                        self.vm_writer.write_push(Segment.CONST, 1)
                        self.vm_writer.write_arithmetic(ArithmeticCommand.NEG)
                    else:
                        # this
                        self.vm_writer.write_push(Segment.POINTER, 0)

                self.safe_advance_tokenizer()

    def compile_expression_list(self):
        length = 0
        if self.tokenizer.token() != ')':
            length += 1
            self.create_non_terminal(NonTerminal.EXPRESSION)
        while self.tokenizer.token() != ')':
            length += 1
            self.safe_advance_tokenizer()  # ','
            self.create_non_terminal(NonTerminal.EXPRESSION)
        return length

from enum import Enum, auto

from lxml import etree

from modules.tokenizer import TokenTypes


class NonTerminal(Enum):
    CLASS = auto()
    CLASS_VAR_DEC = auto()
    SUBROUTINE_DEC = auto()
    SUBROUTINE_BODY = auto()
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
    NonTerminal.SUBROUTINE_BODY: 'subroutineBody',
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


class CompilationEngine:
    def __init__(self, tokenizer, output_file):
        self.tokenizer = tokenizer
        self.output_file = output_file
        self.root = etree.Element("class")
        self.current_element = self.root
        self.path_to_root = []
        self.compile_functions = {
            NonTerminal.CLASS: self.compile_class,
            NonTerminal.CLASS_VAR_DEC: self.compile_class_var_dec,
            NonTerminal.SUBROUTINE_DEC: self.compile_subroutine_dec,
            NonTerminal.SUBROUTINE_BODY: self.compile_subroutine_body,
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

    def create_terminal(self):
        token_type = self.tokenizer.token_type_string()
        token = self.tokenizer.token()
        etree.SubElement(self.current_element, token_type).text = token
        if self.tokenizer.has_more_tokens():
            self.tokenizer.advance()

    def create_non_terminal(self, non_terminal):
        self.start_non_terminal(NON_TERMINAL_TAGS[non_terminal])
        self.compile_functions[non_terminal]()
        self.end_non_terminal()

    def start_non_terminal(self, tag):
        self.path_to_root.append(self.current_element)
        self.current_element = etree.SubElement(self.current_element, tag)

    def end_non_terminal(self):
        self.current_element = self.path_to_root.pop()

    def compile_class(self):
        self.create_terminal()  # 'class'
        self.create_terminal()  # className
        self.create_terminal()  # '{'
        CLASS_VAR_DEC_PREFIXES = ['static', 'field']
        while self.tokenizer.token() in CLASS_VAR_DEC_PREFIXES:
            self.create_non_terminal(NonTerminal.CLASS_VAR_DEC)
        SUBROUTINE_DEC_PREFIXES = ['constructor', 'function', 'method']
        while self.tokenizer.token() in SUBROUTINE_DEC_PREFIXES:
            self.create_non_terminal(NonTerminal.SUBROUTINE_DEC)
        self.create_terminal()  # '}'

    def compile_class_var_dec(self):
        self.create_terminal()  # ('static' | 'field')
        self.create_terminal()  # type
        self.create_terminal()  # varName
        while self.tokenizer.token() == ',':
            self.create_terminal()  # ','
            self.create_terminal()  # varName
        self.create_terminal()  # ';'

    def compile_subroutine_dec(self):
        self.create_terminal()  # ('constructor' | 'function' | 'method')
        self.create_terminal()  # ('void' | type)
        self.create_terminal()  # subroutineName
        self.create_terminal()  # '('
        self.create_non_terminal(NonTerminal.PARAMETER_LIST)
        self.create_terminal()  # ')'
        self.create_non_terminal(NonTerminal.SUBROUTINE_BODY)

    def compile_subroutine_body(self):
        self.create_terminal()  # '{'
        while self.tokenizer.token() == 'var':
            self.create_non_terminal(NonTerminal.VAR_DEC)
        self.create_non_terminal(NonTerminal.STATEMENTS)
        self.create_terminal()  # '}'

    def compile_parameter_list(self):
        if self.tokenizer.token() != ')':
            self.create_terminal()  # type
            self.create_terminal()  # varName
        while self.tokenizer.token() != ')':
            self.create_terminal()  # ','
            self.create_terminal()  # type
            self.create_terminal()  # varName

    def compile_var_dec(self):
        self.create_terminal()  # 'var'
        self.create_terminal()  # type
        self.create_terminal()  # varName
        while self.tokenizer.token() != ';':
            self.create_terminal()  # ','
            self.create_terminal()  # varName
        self.create_terminal()  # ';'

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
        self.create_terminal()  # 'do'
        self.compile_subroutine_call()
        self.create_terminal()  # ';'

    def compile_subroutine_call(self):
        self.create_terminal()  # subroutineName | className | varName
        if self.tokenizer.token() == '.':
            self.create_terminal()  # '.'
            self.create_terminal()  # subroutineName
        self.create_terminal()  # '('
        self.create_non_terminal(NonTerminal.EXPRESSION_LIST)
        self.create_terminal()  # ')'

    def compile_let(self):
        self.create_terminal()  # 'let'
        self.create_terminal()  # varName
        if self.tokenizer.token() == '[':
            self.create_terminal()  # '['
            self.create_non_terminal(NonTerminal.EXPRESSION)
            self.create_terminal()  # ']'
        self.create_terminal()  # '='
        self.create_non_terminal(NonTerminal.EXPRESSION)
        self.create_terminal()  # ';'

    def compile_while(self):
        self.create_terminal()  # 'while'
        self.create_terminal()  # '('
        self.create_non_terminal(NonTerminal.EXPRESSION)
        self.create_terminal()  # ')'
        self.create_terminal()  # '{'
        self.create_non_terminal(NonTerminal.STATEMENTS)
        self.create_terminal()  # '}'

    def compile_return(self):
        self.create_terminal()  # 'return'
        if self.tokenizer.token() != ';':
            self.create_non_terminal(NonTerminal.EXPRESSION)
        self.create_terminal()  # ';'

    def compile_if(self):
        self.create_terminal()  # 'if'
        self.create_terminal()  # '('
        self.create_non_terminal(NonTerminal.EXPRESSION)
        self.create_terminal()  # ')'
        self.create_terminal()  # '{'
        self.create_non_terminal(NonTerminal.STATEMENTS)
        self.create_terminal()  # '}'
        if self.tokenizer.token() == 'else':
            self.create_terminal()  # 'else'
            self.create_terminal()  # '{'
            self.create_non_terminal(NonTerminal.STATEMENTS)
            self.create_terminal()  # '}'

    def compile_expression(self):
        self.create_non_terminal(NonTerminal.TERM)
        OPERATORS = ['+', '-', '*', '/', '&', '|', '<', '>', '=']
        while self.tokenizer.token() in OPERATORS:
            self.create_terminal()  # op
            self.create_non_terminal(NonTerminal.TERM)

    def compile_term(self):
        UNARY_OPERATORS = ['-', '~']
        if self.tokenizer.token() == '(':
            self.create_terminal()  # '('
            self.create_non_terminal(NonTerminal.EXPRESSION)
            self.create_terminal()  # ')'
        elif self.tokenizer.token() in UNARY_OPERATORS:
            self.create_terminal()  # unaryOp
            self.create_non_terminal(NonTerminal.TERM)
        else:
            # Perform lookahead
            self.tokenizer.advance()
            lookahead_token = self.tokenizer.token()
            self.tokenizer.reverse()
            SUBROUTINE_CALL_LOOKAHEAD_IDENTIFIERS = ['(', '.']
            if lookahead_token in SUBROUTINE_CALL_LOOKAHEAD_IDENTIFIERS:
                self.compile_subroutine_call()
            elif lookahead_token == '[':
                self.create_terminal()  # varName
                self.create_terminal()  # '['
                self.create_non_terminal(NonTerminal.EXPRESSION)
                self.create_terminal()  # ']'
            else:
                self.create_terminal()  # integerConstant | stringConstant | keywordConstant | varName

    def compile_expression_list(self):
        if self.tokenizer.token() != ')':
            self.create_non_terminal(NonTerminal.EXPRESSION)
        while self.tokenizer.token() != ')':
            self.create_terminal()  # ','
            self.create_non_terminal(NonTerminal.EXPRESSION)

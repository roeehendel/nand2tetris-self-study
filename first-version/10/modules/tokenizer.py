import re
from enum import Enum, auto

INLINE_COMMENT_START = "//"
MULTILINE_COMMENT_START = '/*'
MULTILINE_COMMENT_END = '*/'


def string_is_empty(line):
    return line.strip() == ''


def clean_single_line_comments(line):
    line = line.split(INLINE_COMMENT_START)[0]
    line = line.strip()
    return line


def clean_multiline_comments(file_text):
    return re.sub(r'/\*.*?\*/', '', file_text, flags=re.S)


class TokenTypes(Enum):
    KEYWORD = auto()
    SYMBOL = auto()
    INT_CONST = auto()
    STR_CONST = auto()
    IDENTIFIER = auto()


TOKEN_TYPE_TO_STRING = {
    TokenTypes.KEYWORD: 'keyword',
    TokenTypes.SYMBOL: 'symbol',
    TokenTypes.INT_CONST: 'integerConstant',
    TokenTypes.STR_CONST: 'stringConstant',
    TokenTypes.IDENTIFIER: 'identifier',
}

KEYWORDS_LIST = ['class', 'constructor', 'function',
                 'method', 'field', 'static', 'var',
                 'int', 'char', 'boolean', 'void', 'true',
                 'false', 'null', 'this', 'let', 'do',
                 'if', 'else', 'while', 'return']

SYMBOLS_LIST = ['{', '}', '(', ')', '[', ']', '.',
                ',', ';', '+', '-', '*', '/', '&',
                '|', '<', '>', '=', '~']

TOKEN_TYPE_TOKENS = {
    TokenTypes.KEYWORD: KEYWORDS_LIST,
    TokenTypes.SYMBOL: SYMBOLS_LIST
}


class Tokenizer:
    def __init__(self, jack_code_file):
        file_lines = jack_code_file.readlines()
        # Remove single line comments and empty lines
        lines_without_single_line_comments = [clean_single_line_comments(line) for line in file_lines
                                              if not string_is_empty(clean_single_line_comments(line))]
        # Remove multiline comments
        file_text = '\n'.join(lines_without_single_line_comments)
        clean_file_text = clean_multiline_comments(file_text)
        # Remove empty lines
        clean_file_text = '\n'.join([l for l in clean_file_text.split('\n') if not string_is_empty(l)])

        self.file_text = clean_file_text
        self.current_index = 0
        self.current_token_type = None
        self.current_token = None
        self.last_index = self.current_index
        self.last_token_type = self.current_token_type
        self.last_token = self.current_token
        self.advance()

    @staticmethod
    def token_type_to_string(token_type):
        return TOKEN_TYPE_TO_STRING[token_type]

    def has_more_tokens(self):
        return self.current_index < len(self.file_text)

    def token_type_at_index(self, i):
        keyword_regex = re.compile('(^' + '|'.join(k for k in KEYWORDS_LIST) + ')[^a-zA-Z0-9_]')
        ESCAPED_SYMBOL_LIST = [re.escape(s) for s in SYMBOLS_LIST]
        symbol_regex = re.compile('(^' + '|'.join([s for s in ESCAPED_SYMBOL_LIST]) + ')')
        int_const_regex = re.compile('(^[0-9]+)')
        str_const_regex = re.compile('^"(.*)"')

        regexes = [keyword_regex, symbol_regex, int_const_regex, str_const_regex]
        regexes_token_type = [TokenTypes.KEYWORD, TokenTypes.SYMBOL, TokenTypes.INT_CONST, TokenTypes.STR_CONST]
        regex_results = [r.match(self.file_text[i:]) for r in regexes]
        regex_matches = [rr is not None for rr in regex_results]

        if True in regex_matches:
            match_idx = regex_matches.index(True)
            return regexes_token_type[match_idx], regex_results[match_idx].group(1)
        else:
            return TokenTypes.IDENTIFIER, self.file_text[i]

    def reverse(self):
        self.current_index = self.last_index
        self.current_token_type = self.last_token_type
        self.current_token = self.last_token
    def advance(self):
        self.last_index = self.current_index
        self.last_token_type = self.current_token_type
        self.last_token = self.current_token

        while string_is_empty(self.file_text[self.current_index]):
            self.current_index += 1

        token_type, token = self.token_type_at_index(self.current_index)

        if token_type != TokenTypes.IDENTIFIER:
            self.current_token_type = token_type
            self.current_token = token
            self.current_index += len(self.current_token)
            if token_type == TokenTypes.STR_CONST:
                self.current_index += 2
        else:
            self.current_token_type = TokenTypes.IDENTIFIER
            identifier = ''
            while token_type == TokenTypes.IDENTIFIER and not string_is_empty(token):
                identifier += token
                self.current_index += 1
                token_type, token = self.token_type_at_index(self.current_index)
            self.current_token = identifier

    def token_type(self):
        return self.current_token_type

    def token_type_string(self):
        return Tokenizer.token_type_to_string(self.current_token_type)

    def token(self):
        return self.current_token

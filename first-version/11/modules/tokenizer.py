import re
from enum import Enum, auto

INLINE_COMMENT_START = "//"
MULTILINE_COMMENT_START = '/*'
MULTILINE_COMMENT_END = '*/'
INLINE_COMMENT_END = '\n'


def string_is_empty(s):
    return s.strip() == ''


def clean_comments(file_text):
    clean_file_text = ''
    i = 0
    while i < len(file_text):
        if file_text[i] == '"':
            j = file_text[i + 1:].index('"')
            clean_file_text += file_text[i:i + j + 2]
            i = i + j + 2
        elif file_text[i:].startswith(INLINE_COMMENT_START):
            j = file_text[i + 2:].index(INLINE_COMMENT_END)
            i = i + j + 2
        elif file_text[i:].startswith(MULTILINE_COMMENT_START):
            j = file_text[i + 2:].index(MULTILINE_COMMENT_END)
            i = i + j + 4
        else:
            clean_file_text += file_text[i]
            i += 1
    return clean_file_text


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
        # Remove comments and empty lines
        file_text = ''.join(file_lines)
        clean_file_text = clean_comments(file_text)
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

        match_idx = regex_matches.index(True) if True in regex_matches else -1

        should_not_cut_identifier = [TokenTypes.KEYWORD, TokenTypes.INT_CONST]

        if match_idx != -1 and not (self.token_type() == TokenTypes.IDENTIFIER
                                    and regexes_token_type[match_idx] in should_not_cut_identifier):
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

%%{
machine formula;

main := |*
    ('-'?[0-9]+('.'[0-9]+)?) {
        Parse(parser, LITERAL, atof(ts), context);
    };
    '+' { Parse(parser, ADD, 0, context); };
    '-' { Parse(parser, SUB, 0, context); };
    '*' { Parse(parser, MUL, 0, context); };
    '/' { Parse(parser, DIV, 0, context); };
    '(' { Parse(parser, LPAREN, 0, context); };
    ')' { Parse(parser, RPAREN, 0, context); };
    space { /* ignore whitespace */ };
    any {
        context->error = 1;
        return 0;
    };
*|;
}%%

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "context.h"
#include "parser.h"

void Parse(void *parser, int kind, double value, Context *context);
void *ParseAlloc(void *(*mallocProc)(size_t));
void ParseFree(void *parser, void (*freeProc)(void *));

int calculate(void *parser, const char *input, Context *context) {
    int cs;
    const char *ts;
    const char *te;
    int act;
    const char *p = input;
    const char *pe = input + strlen(input);
    const char *eof = pe;

    %% write data;
    %% write init;
    %% write exec;

    Parse(parser, 0, 0, context);
    return !context->error;
}

int main(int argc, char **argv) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s \"expression\"\n", argv[0]);
        return 1;
    }

    void *parser = ParseAlloc(malloc);
    Context context = {0, 0};

    if (!calculate(parser, argv[1], &context) || context.error) {
        fprintf(stderr, "Error: Invalid input.\n");
        ParseFree(parser, free);
        return 1;
    }

    printf("%.15g\n", context.result);
    ParseFree(parser, free);
    return 0;
}

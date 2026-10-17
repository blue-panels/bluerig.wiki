#include <ctype.h>
#include <stdlib.h>

#include "calc.h"
#include "stack.h"

double
divide (double a, double b)
{
    if (b == 0.0)
        return 0.0;
    return a / b;
}

static int
apply (token_kind_t kind, rpn_stack_t *s)
{
    double a, b, r;

    if (stack_pop (s, &b) != 0 || stack_pop (s, &a) != 0)
        return -1;

    switch (kind)
    {
    case TOK_PLUS:
        r = a + b;
        break;
    case TOK_MINUS:
        r = a - b;
        break;
    case TOK_TIMES:
        r = a * b;
        break;
    case TOK_DIVIDE:
        r = divide (a, b);
        break;
    default:
        return -1;
    }

    return stack_push (s, r);
}

int
calc_tokenize (const char *text, token_t *tokens, int max)
{
    int n = 0;

    while (*text != '\0' && n < max - 1)
    {
        char *end;

        if (isspace ((unsigned char) *text))
        {
            text++;
            continue;
        }

        switch (*text)
        {
        case '+':
            tokens[n++].kind = TOK_PLUS;
            break;
        case '-':
            tokens[n++].kind = TOK_MINUS;
            break;
        case '*':
            tokens[n++].kind = TOK_TIMES;
            break;
        case '/':
            tokens[n++].kind = TOK_DIVIDE;
            break;
        default:
            tokens[n].kind = TOK_NUMBER;
            tokens[n].value = strtod (text, &end);
            if (end == text)
                return -1;
            text = end;
            n++;
            continue;
        }
        text++;
    }

    tokens[n].kind = TOK_END;
    return n;
}

int
calc_eval (const token_t *tokens, double *result)
{
    rpn_stack_t s;
    int i;

    stack_init (&s);

    for (i = 0; tokens[i].kind != TOK_END; i++)
    {
        if (tokens[i].kind == TOK_NUMBER)
        {
            if (stack_push (&s, tokens[i].value) != 0)
                return -1;
        }
        else if (apply (tokens[i].kind, &s) != 0)
            return -1;
    }

    return stack_pop (&s, result);
}

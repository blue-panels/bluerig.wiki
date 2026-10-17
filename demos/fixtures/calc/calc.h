#ifndef CALC_H
#define CALC_H

/* A token of an expression in reverse Polish notation. */
typedef enum token_kind
{
    TOK_NUMBER,
    TOK_PLUS,
    TOK_MINUS,
    TOK_TIMES,
    TOK_DIVIDE,
    TOK_END
} token_kind_t;

typedef struct token
{
    token_kind_t kind;
    double value;
} token_t;

int calc_tokenize (const char *text, token_t *tokens, int max);
int calc_eval (const token_t *tokens, double *result);
double divide (double a, double b);

#endif

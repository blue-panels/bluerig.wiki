#include <stdio.h>
#include <string.h>

#include "calc.h"

#define MAX_TOKENS 128

int
main (int argc, char **argv)
{
    char line[256];
    token_t tokens[MAX_TOKENS];
    double result;

    (void) argc;
    (void) argv;

    printf ("rpn calculator, an empty line quits\n");

    while (fgets (line, sizeof (line), stdin) != NULL)
    {
        line[strcspn (line, "\n")] = '\0';
        if (line[0] == '\0')
            break;

        if (calc_tokenize (line, tokens, MAX_TOKENS) < 0
            || calc_eval (tokens, &result) != 0)
        {
            printf ("error\n");
            continue;
        }

        printf ("= %g\n", result);
    }

    return 0;
}

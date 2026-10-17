#include "stack.h"

void
stack_init (rpn_stack_t *s)
{
    s->top = 0;
}

int
stack_push (rpn_stack_t *s, double v)
{
    if (s->top == STACK_MAX)
        return -1;
    s->items[s->top++] = v;
    return 0;
}

int
stack_pop (rpn_stack_t *s, double *v)
{
    if (s->top == 0)
        return -1;
    *v = s->items[--s->top];
    return 0;
}

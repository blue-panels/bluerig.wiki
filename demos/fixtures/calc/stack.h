#ifndef STACK_H
#define STACK_H

#define STACK_MAX 64

typedef struct rpn_stack
{
    double items[STACK_MAX];
    int top;
} rpn_stack_t;

void stack_init (rpn_stack_t *s);
int stack_push (rpn_stack_t *s, double v);
int stack_pop (rpn_stack_t *s, double *v);

#endif

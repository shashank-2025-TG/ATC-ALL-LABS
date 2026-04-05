%{
#include <stdio.h>
#include <stdlib.h>

typedef struct node {
    char op;
    struct node *left, *right;
} node;

node* newNode(char op, node* l, node* r) {
    node* n = malloc(sizeof(node));
    n->op = op; n->left = l; n->right = r;
    return n;
}
%}

%%
expr: expr '+' expr { $$ = newNode('+', $1, $3); }
    | 'a'           { $$ = newNode('a', NULL, NULL); }
    ;
%%

int main() { yyparse(); }
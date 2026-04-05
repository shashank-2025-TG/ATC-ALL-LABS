%{
#include <stdio.h>
%}

%%
S: S '+' S
 | 'a'
 ;

%%
int main() {
    printf("Checking grammar...\n");
    yyparse();
}

int yyerror() {
    printf("Invalid\n");
}
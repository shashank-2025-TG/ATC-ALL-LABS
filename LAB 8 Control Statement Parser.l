%{
#include "y.tab.h"
%}

%%
"if" return IF;
"else" return ELSE;
[a-z]+ return ID;
";" return ';';
%%

int yywrap() { return 1; }





%{
#include <stdio.h>
%}

%token IF ELSE ID

%%
stmt: IF '(' ID ')' stmt
    | IF '(' ID ')' stmt ELSE stmt
    | ID ';'
    ;
%%

int main() { yyparse(); }
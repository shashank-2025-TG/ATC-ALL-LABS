%{
#include <stdio.h>
%}

%%
"int"|"float"|"if"|"else"|"while"   { printf("Keyword: %s\n", yytext); }
[a-zA-Z_][a-zA-Z0-9_]*             { printf("Identifier: %s\n", yytext); }
[0-9]+                             { printf("Number: %s\n", yytext); }
"+"|"-"|"*"|"/"|"="                { printf("Operator: %s\n", yytext); }
[ \t\n]                            ;
.                                  { printf("Unknown: %s\n", yytext); }
%%

int main() {
    yylex();
    return 0;
}
%{
#include <stdio.h>
int lines=0, words=0, chars=0;
%}

%%
\n        { lines++; chars++; }
[ \t]+    { chars++; }
[^ \t\n]+ { words++; chars += yyleng; }
%%

int main() {
    yylex();
    printf("Lines: %d\nWords: %d\nChars: %d\n", lines, words, chars);
    return 0;
}
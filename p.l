%{
#include <stdio.h>

int lines = 0;
int spaces = 0;
int tabs = 0;
int chars = 0;
int words = 0;
%}

%%
[a-zA-Z]+ { words++; }
\n      { lines++; }
" "     { spaces++; }
\t      { tabs++; }
.       { chars++; }
%%

int yywrap() {
    return 1;
}

int main() {
    yylex();

    printf("Lines      : %d\n", lines);
    printf("Spaces     : %d\n", spaces);
    printf("Tabs       : %d\n", tabs);
    printf("Words      : %d\n", words);
    printf("Characters : %d\n", chars);

    return 0;
}
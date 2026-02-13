%{
#include <stdio.h>
%}

%%
[ \t\n]+    { fputc(' ', yyout); }   /* collapse all whitespaces into one space */
.           { fputc(yytext[0], yyout); }
%%

int main() {
    yyin  = fopen("input.txt", "r");
    yyout = fopen("Output.txt", "w");

    if(!yyin || !yyout) return 1;

    yylex();

    fclose(yyin);
    fclose(yyout);
    return 0;
}

int yywrap() {
    return 1;
}
%{
#include <stdio.h>
%}

%%
"<"[^>]*">"      { fprintf(yyout, "%s\n", yytext); }   /* print each HTML tag on new line */
.|\n             { /* ignore normal text */ }
%%

int main() {
    yyin  = fopen("input.html", "r");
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

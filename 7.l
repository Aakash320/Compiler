%{
#include <stdio.h>
%}

%x COMMENT

%%
"//".*                  { /* ignore single-line comment */ }

"/*"                    { BEGIN(COMMENT); }

<COMMENT>"*/"           { BEGIN(INITIAL); }

<COMMENT>\n             { fputc('\n', yyout); }

<COMMENT>.              { /* ignore comment content */ }

.|\n                    { fputc(yytext[0], yyout); }
%%

int main() {
    yyin  = stdin;                     /* C program given at runtime */
    yyout = fopen("output7.c", "w");   /* store cleaned code */

    if(!yyout) return 1;

    yylex();

    fclose(yyout);
    return 0;
}

int yywrap() {
    return 1;
}
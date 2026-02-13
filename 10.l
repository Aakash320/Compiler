%{
#include <stdio.h>
#include <stdlib.h>

/* Declare input and output streams */
extern FILE *yyin;
extern FILE *yyout;
%}

/* ---------- DEFINITIONS ---------- */

KEYWORD     (if|else|while|for|int|float|char|string|return|double|break|continue)
IDENTIFIER  [a-zA-Z_][a-zA-Z0-9_]*
NUMBER      [0-9]+(\.[0-9]+)?
STRING      \"([^\"\n])*\" 
LITERAL     \'([^\'\n])\'

%%

{KEYWORD}      { fprintf(yyout, "KEYWORD : %s\n", yytext); }

{NUMBER}       { fprintf(yyout, "CONSTANT : %s\n", yytext); }

{STRING}       { fprintf(yyout, "STRING : %s\n", yytext); }

{LITERAL}      { fprintf(yyout, "LITERAL : %s\n", yytext); }

{IDENTIFIER}   { fprintf(yyout, "IDENTIFIER : %s\n", yytext); }

[ \t\n]+       ;   /* ignore whitespace */

.              { fprintf(yyout, "UNKNOWN : %s\n", yytext); }

%%

int yywrap() {
    return 1;
}

int main() {
    yyin = fopen("10input.txt", "r");
    yyout = fopen("10output.txt", "w");

    if (!yyin) {
        printf("Input file not found\n");
        return 0;
    }

    yylex();

    fclose(yyin);
    fclose(yyout);

    return 0;
}

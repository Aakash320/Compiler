%{
#include <stdio.h>
%}

/* Definitions */
KEYWORD	int|float|char|double|if|else|for|while|return 
ID	[a-zA-Z_][a-zA-Z0-9_]*
NUM	[0-9]+ 
OPERATOR	[=+\-*/] 
SEPARATOR [;,(){}]

%%
{KEYWORD}	{ printf("%s is a keyword.\n", yytext); }
{ID}	{ printf("%s is an identifier.\n", yytext); }
{NUM}	{ printf("%s is a constant.\n", yytext); }
{OPERATOR}	{ printf("%s is an operator.\n", yytext); }
{SEPARATOR} { printf("%s is a separator.\n", yytext); } 
[ \t\n]+	; /* Ignore whitespace */
.	; /* Ignore other characters */
%%

int main() {
printf("Enter C code:\n"); yylex();
return 0;
}

int yywrap()
{
return 1;
}

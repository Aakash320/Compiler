%{
#include <stdio.h>
%}

%%
[0-9]+   {
            int n = atoi(yytext);
            if(n % 2 == 0)
                printf("Even Number\n");
            else
                printf("Odd Number\n");
         }
\n        { }
%%

int main() {
    printf("Enter a number: ");
    yylex();     /* input taken at runtime */
    return 0;
}

int yywrap() {
    return 1;
}
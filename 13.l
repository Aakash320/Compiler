%{
#include <stdio.h>
%}

%%
^[a-zA-Z0-9]+(\.[a-zA-Z0-9]+)*@[a-zA-Z0-9]+\.[a-zA-Z0-9]+$ {
    printf("%s is a valid email.\n", yytext);
}

.+ {
    printf("%s is not a valid email.\n", yytext);
}
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter a string: ");
    yylex();
    return 0;
}

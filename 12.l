%{
#include <stdio.h>
int vowels = 0;
int consonants = 0;
%}

%%
[AEIOUaeiou]        { vowels++; }
[BCDFGHJKLMNPQRSTVWXYZbcdfghjklmnpqrstvwxyz] { consonants++; }
\n                  { /* ignore */ }
.                   { /* ignore other characters */ }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter a string: ");
    yylex();
    printf("Total number of Vowels are: %d\n", vowels);
    printf("Total number of Consonants are: %d\n", consonants);
    return 0;
}

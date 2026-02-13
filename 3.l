%{
#include <stdio.h>
%}

%%
^[0-9]+$	{ printf("This is an Integer Number\n"); }
^[0-9]+\.[0-9]+$	{ printf("This is a Floating Point Number\n"); }
.*	{ printf("This is not a Valid Number\n"); }
%%

int main() {
printf("Enter any number you want to check:\n"); yylex();	return 0;
}

int yywrap()
{	return 1;
}
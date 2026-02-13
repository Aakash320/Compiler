%{
#include <stdio.h> 
int characters = 0; 
int words = 0;
int whitespaces = 0;
%}
%%
[ \t\n]+	{ whitespaces += yyleng; }
[A-Za-z0-9]+	{ words++; characters += yyleng; }
.	{ characters++; }
%%
int main()
{
FILE *fp = fopen("Input.txt", "r"); 
if (!fp){
printf("Error opening file\n"); return 1;
}
yyin = fp; 
yylex();
printf("The number of total characters in the given input file is: %d\n", characters);
printf("The number of total words in the given input file is: %d\n", words); 
printf("The number of total white spaces in the given input file is: %d\n", whitespaces);

fclose(fp); return 0;
}

int yywrap()
{
return 1;
}
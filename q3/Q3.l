%{
#include <stdio.h>
%}

%%

"if"       { printf("IF\n"); }
"else"     { printf("ELSE\n"); }
"while"    { printf("WHILE\n"); }
"return"   { printf("RETURN\n"); }

[A-Za-z_][A-Za-z0-9_]*    { printf("ID %s\n", yytext); }
[0-9]+(\.[0-9]+)?         { printf("NUMBER %s\n", yytext); }

"//".*                     
[ \t\n]+               
.    { printf("SIMBOLO %s\n", yytext); }    


%%

int main() {
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}
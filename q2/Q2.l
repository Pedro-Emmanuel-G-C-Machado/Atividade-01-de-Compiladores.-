%{
#include <stdio.h>
%}

%%
 
"+"    { printf("PLUS\n"); }
"-"    { printf("MINUS\n"); }
"*"    { printf("TIMES\n"); }
"/"    { printf("DIVIDE\n"); }
"|"    { printf("ABS\n"); }
[0-9]+    { printf("NUMBER %s\n", yytext); }
\n    { printf("NEWLINE\n"); }
[ \t]+    { /* ignora espaços e tabs */ }
     "("    { printf("LPAREN\n"); }
     ")"    { printf("RPAREN\n"); }
"%"    { printf("MOD\n"); }
"^"    { printf("POWER\n"); }
"<="    { printf("REL_OP %s\n", yytext); }
">="    { printf("REL_OP %s\n", yytext); }
"=="    { printf("REL_OP %s\n", yytext); }
"!="    { printf("REL_OP %s\n", yytext); }
"<"    { printf("REL_OP %s\n", yytext); }
">"    { printf("REL_OP %s\n", yytext); }

.    { printf("Mystery character %s\n", yytext); }
  
%%

int main() {
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}
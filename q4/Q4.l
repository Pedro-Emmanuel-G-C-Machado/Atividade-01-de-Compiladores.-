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

int main(int argc, char *argv[]) {

    if (argc != 2) {
        printf("Uso: %s <arquivo>\n", argv[0]);
        return 1;
    }
    
    FILE *arquivo = fopen(argv[1], "r");

    if (arquivo == NULL) {
    printf("Erro: nao foi possivel abrir o arquivo %s\n", argv[1]);
    return 1;
}
    yyin = arquivo;

    yylex();

    fclose(arquivo);

    return 0;
}

int yywrap() {
    return 1;
}
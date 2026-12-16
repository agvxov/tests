/* @BAKE
    flex --debug -o ape.yy.c $@
    g++ -std=c++20 -o $*.out ape.yy.c
   @STOP
 */
/* -- test.c
    #include <stdio.h>
    #pragma define-paren e 1

    void e(const char * s) {
        puts(s);
    }

    void main(void) {
        puts(e "test");
    }
 */
%{
    #include <stdio.h>
    #include <unordered_map>
    #include <string>
    #include <string_view>
    #include <chad/XXX.h>

    using namespace std;

    string paren_macro_str_buf;
    int paren_macro_n_buf;
    
    unordered_map<string, int> paren_macro_table;

    bool is_paren_macro(const char *s) {
        return paren_macro_table.find(s) != paren_macro_table.end();
    }
%}

ws          [ \t\r\v\f]
wsnl        [ \t\r\v\f\n]
identifier  [$_a-zA-Z][_a-zA-Z0-9]*
defparen    #pragma{ws}+define-paren
size        [1-9][0-9]*

%x IN_DEFINE_NAME IN_DEFINE_N IN_DEFINE_END
%x IN_PAREN_MACRO IN_PAREN_MACRO_COUNT_DOWN

%option noyywrap
%%

{defparen} {
            BEGIN IN_DEFINE_NAME;
        }
{identifier} {
            ECHO;

            if (is_paren_macro(yytext)) {
                BEGIN IN_PAREN_MACRO;
                break;
            }
        }
.|\n    {
            ECHO;
        }

<IN_DEFINE_NAME>{
{ws}    { ; }
{identifier} {
            paren_macro_str_buf = yytext;
            BEGIN IN_DEFINE_N;
        }
.|\n    {
            XXX;
        }
}

<IN_DEFINE_N>{
{ws}    { ; }
{size}  {
            paren_macro_n_buf = stoi(yytext);
            BEGIN IN_DEFINE_END;
        }
.|\n    {
            XXX;
        }
}

<IN_DEFINE_END>{
\n      {
            paren_macro_table[paren_macro_str_buf] = paren_macro_n_buf;
            BEGIN INITIAL;
        }
.       {
            XXX;
        }
}

<IN_PAREN_MACRO>{
{ws}    {
            ECHO;
        }
(       {
            ECHO;
            BEGIN INITIAL;
        }
.       {
            yyless(0);
            BEGIN IN_PAREN_MACRO_COUNT_DOWN;
        }
}

<IN_PAREN_MACRO_COUNT_DOWN>{
{identifier} {

        }
.|\n    {
            ECHO;
        }
}

%%

signed main(void) {
    yylex();
    for (auto & [k, v] : paren_macro_table) {
        puts(k.c_str());
    }
    return 0;
}

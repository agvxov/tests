%{
	#include <stdio.h>
	FILE* out;

	void copy(){
		static long long last_copy = 0;
		const long long saved_cursor = ftell(yyin);
		fseek(yyin, last_copy, SEEK_SET);
		const long long copy_len = saved_cursor - last_copy;
		char buffer[copy_len+1];
		fread(buffer, copy_len, sizeof(char), yyin);
		buffer[copy_len] = '\00';
		//fseek(yyin, saved_cursor, SEEK_SET);
		fwrite(out, buffer);
	}

	char* expand_special(const char const* special){
		return NULL;
	}
	//
	const char propagator[] = "foo";
	//
%}

%x INITIAL TAG PASS SPECIAL

%%
<INITIAL><				{ BEGIN TAG; }
<INITIAL>.				{ }

<TAG>@					{
							copy();
							BEGIN SPECIAL;
						}
<SPECIAL>[[:alnum:]]+	{
							char const* special = expand_special(yytext);
							fwrite(out, special);
							free(special);
							BEGIN TAG;
						}
<TAG>>					{ BEGIN INITIAL; }
<TAG>\"					{ BEGIN PASS; }
<TAG>\'					{ BEGIN PASS; }

<PASS>\\\'				{ }
<PASS>\\\"				{ }
<PASS>\'				{ BEGIN TAG; }
<PASS>\"				{ BEGIN TAG; }
<INITIAL,TAG,PASS>\n	{ }
%%

signed main(const int argc, const char** argv){
	yyin = fopen(argv[1], "r");
	out = fopen(argv[2], "w");
	yylex();
	copy();

	return 0;
}

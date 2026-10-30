// @BAKE gcc $@ -o $*.out -ltree-sitter -ltree-sitter-markdown
#include <stdio.h>
#include <stdlib.h>
#include <tree_sitter/api.h>

// Declare the external function for the Markdown grammar
extern TSLanguage *tree_sitter_markdown();

int main(int argc, char *argv[]) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <file.md>\n", argv[0]);
        return 1;
    }

    // Open the Markdown file
    FILE *file = fopen(argv[1], "r");
    if (!file) {
        perror("Failed to open file");
        return 1;
    }

    // Read the file content into a string
    fseek(file, 0, SEEK_END);
    long file_size = ftell(file);
    fseek(file, 0, SEEK_SET);
    char *content = (char *)malloc(file_size + 1);
    fread(content, 1, file_size, file);
    content[file_size] = '\0';
    fclose(file);

    // Initialize the parser
    TSParser *parser = ts_parser_new();
    ts_parser_set_language(parser, tree_sitter_markdown());

    // Parse the content
    TSTree *tree = ts_parser_parse_string(parser, NULL, content, file_size);

    // Print the syntax tree
    char *tree_string = ts_node_string(ts_tree_root_node(tree));
    printf("Syntax Tree:\n%s\n", tree_string);

    // Cleanup
    free(tree_string);
    ts_tree_delete(tree);
    ts_parser_delete(parser);
    free(content);

    return 0;
}

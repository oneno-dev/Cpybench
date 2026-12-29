/* SPDX-License-Identifier: MIT
 * Minimal command-line host for the system's libduktape (an ES5.1 JavaScript
 * interpreter without a JIT). Provides console.log and process.argv so that the
 * same benchmark sources run unchanged under node, bun and Duktape.
 *
 * Prototypes and flag values follow the Duktape 2.x public API (libduktape.so.207).
 */
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct duk_hthread duk_context;
typedef int duk_ret_t;
extern duk_context *duk_create_heap(void *, void *, void *, void *, void *);
extern void duk_destroy_heap(duk_context *);
extern int duk_eval_raw(duk_context *, const char *, size_t, unsigned int);
extern int duk_push_c_function(duk_context *, duk_ret_t (*)(duk_context *), int);
extern int duk_put_global_string(duk_context *, const char *);
extern const char *duk_safe_to_lstring(duk_context *, int, size_t *);
extern int duk_push_array(duk_context *);
extern const char *duk_push_string(duk_context *, const char *);
extern int duk_put_prop_index(duk_context *, int, unsigned int);

#define DUK_VARARGS (-1)
#define DUK_COMPILE_EVAL (1u << 3)
#define DUK_COMPILE_SAFE (1u << 7)
#define DUK_COMPILE_NOSOURCE (1u << 9)
#define DUK_COMPILE_NOFILENAME (1u << 11)

static duk_ret_t native_write(duk_context *ctx) {
    size_t len = 0;
    const char *s = duk_safe_to_lstring(ctx, 0, &len);
    fwrite(s, 1, len, stdout);
    fputc('\n', stdout);
    return 0;
}

static int eval(duk_context *ctx, const char *src, size_t len) {
    unsigned int flags = DUK_COMPILE_EVAL | DUK_COMPILE_SAFE | DUK_COMPILE_NOSOURCE | DUK_COMPILE_NOFILENAME;
    if (duk_eval_raw(ctx, src, len, flags) != 0) {
        fprintf(stderr, "duk_host: %s\n", duk_safe_to_lstring(ctx, -1, NULL));
        return 1;
    }
    return 0;
}

static char *read_file(const char *path, size_t *len) {
    FILE *f = fopen(path, "rb");
    if (f == NULL) return NULL;
    size_t cap = 4096, n = 0;
    char *buf = malloc(cap);
    while (buf != NULL) {
        n += fread(buf + n, 1, cap - n, f);
        if (n < cap) break;
        cap *= 2;
        char *bigger = realloc(buf, cap);
        if (bigger == NULL) free(buf);
        buf = bigger;
    }
    fclose(f);
    *len = n;
    return buf;
}

int main(int argc, char **argv) {
    if (argc == 2 && strcmp(argv[1], "-v") == 0) {
        puts("Duktape 2.x (system libduktape via cpybench duk_host)");
        return 0;
    }
    if (argc < 2) {
        fputs("usage: duk_host SCRIPT [ARGS...]\n", stderr);
        return 2;
    }
    size_t len = 0;
    char *src = read_file(argv[1], &len);
    if (src == NULL) { perror(argv[1]); return 2; }
    duk_context *ctx = duk_create_heap(NULL, NULL, NULL, NULL, NULL);
    if (ctx == NULL) { free(src); return 1; }

    duk_push_c_function(ctx, native_write, DUK_VARARGS);
    duk_put_global_string(ctx, "__write");
    duk_push_array(ctx);
    for (int i = 0; i < argc; i++) {
        duk_push_string(ctx, argv[i]);
        duk_put_prop_index(ctx, -2, (unsigned int)i);
    }
    duk_put_global_string(ctx, "__argv");
    static const char prelude[] =
        "var console = {log: function () { __write(Array.prototype.join.call(arguments, ' ')); }};"
        "var process = {argv: __argv};";
    int rc = eval(ctx, prelude, sizeof prelude - 1);
    if (rc == 0) rc = eval(ctx, src, len);
    duk_destroy_heap(ctx);
    free(src);
    return rc;
}

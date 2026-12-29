/* SPDX-License-Identifier: MIT
 * Minimal stand-in for the `lua` command, for systems that ship liblua5.4 but not
 * the interpreter binary. The VM is the system's own liblua; this only loads a
 * script and fills the global `arg` table.
 *
 * The prototypes are declared here so that the -dev headers are not needed.
 * They match the Lua 5.4 ABI; do not link this against another Lua version.
 */
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

typedef struct lua_State lua_State;
extern lua_State *luaL_newstate(void);
extern void luaL_openlibs(lua_State *L);
extern int luaL_loadfilex(lua_State *L, const char *filename, const char *mode);
extern int lua_pcallk(lua_State *L, int nargs, int nresults, int errfunc, intptr_t ctx, void *k);
extern const char *lua_tolstring(lua_State *L, int idx, size_t *len);
extern void lua_createtable(lua_State *L, int narr, int nrec);
extern const char *lua_pushstring(lua_State *L, const char *s);
extern void lua_rawseti(lua_State *L, int idx, long long n);
extern void lua_setglobal(lua_State *L, const char *name);
extern void lua_close(lua_State *L);

int main(int argc, char **argv) {
    if (argc == 2 && strcmp(argv[1], "-v") == 0) {
        puts("Lua 5.4 (system liblua via cpybench lua_host)");
        return 0;
    }
    if (argc < 2) {
        fputs("usage: lua_host SCRIPT [ARGS...]\n", stderr);
        return 2;
    }
    lua_State *L = luaL_newstate();
    if (L == NULL) return 1;
    luaL_openlibs(L);
    lua_createtable(L, argc - 2, 1);
    for (int i = 1; i < argc; i++) {
        lua_pushstring(L, argv[i]);
        lua_rawseti(L, -2, i - 1);
    }
    lua_setglobal(L, "arg");
    int rc = luaL_loadfilex(L, argv[1], NULL);
    if (rc == 0) rc = lua_pcallk(L, 0, 0, 0, 0, NULL);
    if (rc != 0) fprintf(stderr, "lua_host: %s\n", lua_tolstring(L, -1, NULL));
    lua_close(L);
    return rc == 0 ? 0 : 1;
}

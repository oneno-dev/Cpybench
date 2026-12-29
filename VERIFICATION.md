# What has been checked

Everything ran on one Linux x86_64 virtual machine (2 CPUs, 7.8 GB) on 2026-12-28 and 29, with Cpy2
2.0.0-dev.20. Nothing has been run on the repo owner's own machine.

| What | Command | Outcome |
| --- | --- | --- |
| Fresh copy, build and test with gcc | `make && make check` | 20/20 tests, 336 cells right, 0 wrong |
| The same with clang | `make check CC=clang` | 20/20 tests, 336 cells right, 0 wrong |
| Answers at the middle size | `./cpybench verify --profile small` | 336 right |
| Answers at the large size | `./cpybench run --profile default` | 331 right, no timeouts |
| Machine without Node, Bun, Ruby | `PATH=/usr/bin:/bin make check` | 20/20 tests, 216 right, the rest `unavailable` |
| PGO build | `make cpy2-pgo && make test` | 20/20 tests |

A cell is one benchmark on one runtime. The 13 runtimes are Cpy2, CPython, Node with and without JIT, Bun,
Duktape, Lua, Ruby, Perl, PHP with and without JIT, AWK and Bash. The `default` size leaves Bash out because it
is too slow, which leaves 331.

## Does the checker catch mistakes?

The tests in `tests/run.cpi` build programs that deliberately print the wrong thing, crash or loop forever, and
require each to be reported. The code was also broken on purpose once: removing the answer comparison turned 2
tests red, and disabling the process group kill turned 1 red.

## The measurements

The median, standard deviation and sample count of all 331 cells were recomputed from the raw samples with
CPython's `statistics` module, with no disagreement. For the measuring program, `sleep 0.3` reads at least 0.29
seconds with almost no CPU, and allocating 100 MB raises peak memory by 90 to 130 MB.

Against a Cpy2 built with `-O0`, `compare` caught 29 of 30 benchmarks, 2.3 times slower on average
([file](results/evidence/compare-O2-vs-O0.md)). One binary measured in two separate runs gave 2 false alarms
([file](results/evidence/compare-same-binary-sequential.md)); interleaved with `ab` it gave none
([file](results/evidence/ab-same-binary.md)).

The numbers in `results/reference/` were measured at the repo's first commit. `results.json` records
`28848d9`, that commit's id before the author name was changed; its file tree was `96299f8daea7`. The text in
`results/` was later translated from Vietnamese. No measured value was edited. After the run, the `ab` command
was added; the benchmarks and the way they are measured stayed the same.

## Not checked

- CI on GitHub has never run.
- Termux, arm64, macOS.
- PyPy, LuaJIT, Ruby YJIT.
- A real `lua` command. Lua ran here through `native/lua_host.c` and `liblua5.4`.
- Nobody who knows each language well has reviewed the benchmark code. The known unevenness is listed in
  [docs/METHODOLOGY.md](docs/METHODOLOGY.md).

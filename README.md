# cpybench

This repo measures how fast Cpy2 runs next to Python, JavaScript, Lua, Ruby, Perl, PHP, AWK and Bash.
There are 30 benchmarks. Each one is rewritten in every language with the same algorithm, and a run only gets a
time if it prints the right answer. The code that drives the measurements is written in Cpy2 too, which gives
the interpreter one more real program to run.

## Running it

You need Linux, gcc or clang, make and python3. The Cpy2 source is already in `third_party/cpy2`, so a fresh
clone builds as it is.

```sh
git clone https://github.com/oneno-dev/cpybench
cd cpybench
make
make check    # test the tool, then check the answer of every benchmark
make quick    # small inputs, written to results/quick/
make bench    # full run into results/latest/, about 20 minutes on a 2 CPU virtual machine
```

If a runtime isn't installed, cpybench skips it and says why in the report. On Ubuntu or Debian this gets you
most of them:

```sh
sudo apt install nodejs ruby perl php-cli lua5.4 mawk
```

## Other commands

```sh
./cpybench list                     # benchmark names
./cpybench langs                    # which runtimes this machine has
./cpybench verify --profile small   # check answers only, no timing
./cpybench run --lang cpython,lua --bench 'fib,nbody' --runs 10
./cpybench run --category oop,strings
./cpybench report results/latest/results.json --format csv
```

Commands exit with 0 when all is well, 1 for a wrong answer, an error or a slowdown, 2 for a bad command line
or configuration, and 130 when interrupted. `run` alone does not treat a timeout as failure; it just records it
in the report.

## Where Cpy2 stands

These numbers are for Cpy2 2.0.0-dev.20 built with `-O2`, measured on a 2 CPU x86_64 virtual machine with the
`default` input sizes. As a geometric mean over the 30 benchmarks, CPython 3.13 takes 0.51 times as long as
Cpy2, Lua 5.4 takes 0.34 times and Ruby 0.80 times. Cpy2 is light on memory, though: CPython's peak is 2.36
times higher.

The four worst gaps against CPython are `json_roundtrip` (about 23 times slower), `regex` (5 times),
`inheritance` (3.7 times) and `exceptions` (3.5 times).

A PGO build is about 12% faster than `-O2`, except on `str_ops`, which gets nearly 28% slower. The program
Cpy2 uses to train PGO never calls `upper` or `replace`. The [timings are here](results/evidence/pgo-strings.txt).

The full table is in [results/reference/report.md](results/reference/report.md). Another machine will give other
numbers, so run `make bench` on yours before drawing conclusions.

## Comparing two Cpy2 builds

If you still have the old binary, use `ab`. It alternates between the old and new builds, so when the machine
speeds up or slows down both feel it.

```sh
cp third_party/cpy2/bin/cpy2 /tmp/cpy2-old
# change Cpy2 and rebuild
./cpybench ab /tmp/cpy2-old /path/to/cpy2-new
```

When all you have is a results file from an earlier run:

```sh
CPY2=/path/to/cpy2-new ./cpybench run --lang cpy2 --out results/new
./cpybench compare results/old/results.json results/new/results.json
```

The second way raises more false alarms. In one trial the same binary was measured twice, and it reported 2 of
the 30 benchmarks as slower.

## Reading the numbers

A ratio above 1 means slower than Cpy2. Node, Bun and PHP JIT compile while running. To compare interpreters
with interpreters, look at CPython, Lua, Ruby, Perl, plain PHP, `node-jitless` and Duktape. Times include
starting the runtime. `make` builds Cpy2 with `-O2`; `make cpy2-pgo` gives you the PGO build.

## More reading

- [Spec.md](Spec.md): how the tool behaves
- [Roadmap.md](Roadmap.md): what comes next
- [VERIFICATION.md](VERIFICATION.md): what has been checked and what hasn't
- [docs/METHODOLOGY.md](docs/METHODOLOGY.md): how timing works, and where the comparison is uneven
- [docs/ADDING.md](docs/ADDING.md): adding a language or a benchmark
- [CONTRIBUTING.md](CONTRIBUTING.md)

## License

Code and documentation are under the [MIT license](LICENSE), copyright oneno-dev. `third_party/cpy2` belongs to
the author of Cpy2 and keeps its own license and copyright.

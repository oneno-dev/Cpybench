# How cpybench behaves

This describes version 0.1.0. To change a behaviour, edit this file first and the code second.

## Scope

cpybench measures Cpy2 and other scripting languages, one single-threaded program at a time. Right answers come
first, then a fair comparison, then working straight after a clone. It does not measure threading or
networking, does not run on Windows, and does not compare against ahead-of-time compiled languages.

It has only been run on Linux x86_64. Termux will probably work, but nobody has tried. macOS won't yet, because
`measure.c` uses `pipe2` and reads `ru_maxrss` in Linux units.

## Parts

```
cpybench            sh script that starts the harness on the bundled Cpy2 (override: CPYBENCH_HOST)
harness/            written in Cpy2: find runtimes, run, check, compute statistics, report
native/measure.c    runs one process, records time and memory, kills it on timeout
native/lua_host.c   stands in for the lua command when only liblua5.4 is installed
native/duk_host.c   command line for libduktape
benchmarks/         one folder per benchmark
languages.json      the list of runtimes
```

The harness always runs on the bundled Cpy2. The Cpy2 being measured comes from the `CPY2` variable, so a
half-finished build that crashes does not take the measuring tool down with it.

## languages.json

`baseline` is the id that ratios are computed against. An entry in `languages` looks like this:

```jsonc
{
  "id": "lua",                 // required, unique
  "name": "Lua 5.4",           // required, shown in reports
  "ext": "lua",                // required, benchmarks provide main.lua
  "exe": ["lua5.4", "lua"],    // required, the first usable one wins; {root} is the repo root
  "version": ["-v"],           // required, arguments that print the version
  "args": [],                  // inserted before the script path
  "env": "LUA",                // environment variable that points somewhere else
  "probe": ["-v"],             // must exit 0 for the runtime to count, used to test for a JIT
  "expect_version": "Lua 5.4", // text the version output has to contain
  "max_profile": "small",      // largest input size this runtime takes part in
  "partial": true,             // may lack benchmarks without giving a reason
  "verified": true             // the adapter has been run for real
}
```

A path is taken from `--exe id=path` first, then the `env` variable, then `exe`.

## A benchmark

```
benchmarks/<name>/
  bench.json               category, description, n for test/small/default, skip
  main.<ext>               one file per language
  expected/<profile>.txt   the answers
```

`skip` gives the reason a language is left out. Its keys are language ids or file extensions.

The program receives exactly one integer `N`, prints its result to stdout and exits with 0. The result must not
depend on the clock, on memory addresses or on an iteration order the language doesn't promise. All languages
use the same algorithm; where one is forced to differ (Lua has no `map`), the file says so in a comment.
Intermediate integers stay below 2^53, except in `bigint`. Random-looking data comes from MINSTD,
`x = x * 48271 % 2147483647`, starting at 1.

Cpy2, CPython and PyPy run the same `main.cpi` file.

## Running and checking

Each run is `exe args... /path/to/main.ext N`, inside a temporary directory that is deleted after the benchmark,
with stdin set to `/dev/null`. For one benchmark, cpybench does `warmup + runs` rounds, and each round goes
through all the languages in turn. Warmup runs are checked as well. A language that fails once sits out the rest
of that benchmark.

When answers are compared, a `\r` before `\n`, trailing spaces on a line and blank lines at the end are ignored.
Everything else has to match character for character.

Each cell (benchmark, language) gets one status:

- `ok`: every run was right, and only these cells go into the statistics
- `mismatch`: exit 0 with the wrong output
- `error`: non-zero exit, or killed by a signal
- `timeout`: over `--timeout`; the whole process group gets `SIGKILL`
- `skipped`: the benchmark has no version for this language, or the input is too big for it
- `unavailable`: the machine doesn't have the runtime

## What is measured

Wall time comes from `CLOCK_MONOTONIC`, from `fork` until `wait4` returns. CPU is `ru_utime + ru_stime`. Peak
memory is `ru_maxrss`, which can't go below about 1.5 MB because that is the size of the measuring process.

The headline figure is the median. Alongside it are the min, max, mean, sample standard deviation, MAD and a 95%
confidence interval for the median (bootstrap, 500 resamples, fixed seed).

To combine benchmarks, take every benchmark where both language X and the baseline are `ok`, divide X's median
by the baseline's, and take the geometric mean of those ratios. The report also says how many benchmarks went
into it.

## results.json, schema 1

```
schema, tool, created, profile, runs, warmup, timeout, baseline
environment   os, arch, cpus, cpu_model, memory_gb, loadavg, commit
languages[]   id, name, ext, verified, available, command and version (or reason)
benchmarks[]  name, category, n, description, results
  results[id]   status, detail, samples[], summary
    samples[]     wall_ns, user_us, sys_us, maxrss_kb, exit, signal, timeout
    summary       runs, wall_ms, wall_min_ms, wall_max_ms, wall_mean_ms, wall_stdev_ms,
                  wall_mad_ms, wall_ci95_ms [low, high], cpu_ms, rss_mb
```

The file is written as pure ASCII, with other characters escaped. Cpy2 reads large non-ASCII text very slowly.

## Commands

There are `list`, `langs`, `verify`, `run`, `report`, `compare` and `ab`; add `--help` to see the options. The
baseline is always run, even if `--lang` doesn't mention it.

Exit code 0 is a pass. Code 1 means a `mismatch` or `error` (`verify` counts `timeout` too), or that `compare` or
`ab` found a slowdown. Code 2 covers usage, configuration and I/O errors. Code 130 means interrupted.

## Comparing two runs

`compare old new --lang L --threshold P` needs both files to use the same profile. A benchmark counts as slower
when its median rose by more than P% and the two confidence intervals don't overlap, or when it used to work and
now fails. Benchmarks whose `N` changed, or that exist on one side only, are ignored. The default threshold is 5%.

`ab old new` takes two Cpy2 binaries, alternates them within one run (10 timed runs and 1 warmup by default) and
applies the same rule. Prefer it when you have both binaries, since two separate runs also pick up drift in
machine speed. The confidence interval only describes noise within a run, so rerun anything that lands close to
the threshold.

## Before merging code

`make check` has to pass: the tool's tests succeed, every benchmark gives the right answer on every runtime
present at size `test`, the C code builds cleanly with `-Wall -Wextra -Werror`, and any benchmark missing a
version for a non-`partial` extension records why.

## Weak spots

All the benchmarks are small and synthetic, and they don't stand in for real programs. In the `stdlib` and
`strings` groups, whether a library is written in C or in the language itself changes the numbers a great deal.
`ru_maxrss` does not split shared memory between processes. CPUs are not pinned and turbo stays on, so numbers
from a virtual or busy machine wander.

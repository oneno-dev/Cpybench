# What's next

Version 0.1.0 has 30 benchmarks, 13 runtime setups that have actually run, Markdown, CSV and HTML reports, two
ways to compare builds (`compare`, `ab`) and a test suite for the tool itself.

## First

Push to GitHub and see whether CI passes. The workflow is written but has never run.

Run it on a phone (Termux, arm64), since that is a target for Cpy2. Then try arm64 Linux.

## Then

The PyPy, LuaJIT and Ruby YJIT adapters are in `languages.json` but none has ever run. Once they do, set
`verified` to `true`.

Add languages, easiest first: QuickJS, Deno, Tcl, MicroPython, mruby, and after those Raku, Julia, Guile, Janet
and Wren.

Add benchmarks for what isn't covered: threads and `asyncio`, spawning processes, local sockets, standard
library import time, and one or two medium-sized programs.

## No hurry

Keep results for each Cpy2 release and chart the trend. Have CI block a change that slows things past a
threshold. Read hardware counters with `perf stat` and pin the CPU with `taskset` on machines that allow it.

## Notes to pass on to Cpy2

These came up while writing and measuring:

- A single non-ASCII character makes `s[i]` on that string linear, so indexing loops become quadratic. At 40,000
  characters a loop took 974 ms instead of 5 ms, and `json.loads` took 2.3 s instead of 74 ms
  ([script](results/evidence/nonascii-indexing.cpi), [output](results/evidence/nonascii-indexing.txt)).
  This is the one to fix first.
- `bench/` never calls `str.upper`, `lower` or `replace`, so PGO treats them as rarely used. With them added,
  `upper` drops from 19.2 ms to 7.0 ms.
- `json` is about 23 times slower than CPython on `json_roundtrip`. Writing the encoder and decoder in C might
  be worth it.
- `re`, `super()` and `raise` inside `try` are 3.5 to 5 times slower than CPython.
- There is no `os.wait4` or `resource` module, which is why `measure.c` exists.
- There is no `statistics` module, which is why `harness/cb/stats.cpi` exists.

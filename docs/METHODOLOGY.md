# How timing works

For a given benchmark every language gets the same `N`, runs the same algorithm and has its answer checked on
every run. The code sits inside functions, because many runtimes reach local variables faster than globals.
Rounds are interleaved across languages.

## Where the comparison is uneven

Keep these in mind when reading the numbers:

- `map_filter`: Lua and Perl are written their usual way and don't use `map`/`filter` like the other versions.
- `regex`: Lua uses Lua patterns, which are not regular expressions.
- `generators`: Ruby uses an internally iterating Enumerator. Perl and Duktape sit this one out.
- `file_io`: the JavaScript version reads the whole file and then splits it into lines.
- `json_roundtrip`: each JSON library is written in a different language, some of them in C.
- `binary_trees`: a tree node is a tuple, an array or a table depending on the language.
- `inheritance`: each language calls the parent class through its own mechanism.
- `fannkuch`, `matmul`, `quicksort` and a few others: the Lua versions index from 0 to match the original
  algorithm, so element 0 lives in the hash part of the table. Indexing from 1 might be slightly faster.

`lua_host` and `duk_host` run the VM from the system library, though its compile flags may differ from a packaged
`lua` or `duk` command. If the machine has a `lua` command, cpybench uses that.

## Building Cpy2

`make` calls Cpy2's Makefile with `-O2`. `make cpy2-pgo` builds with PGO and LTO. PGO is trained on Cpy2's
`bench/` folder, which holds some benchmarks similar to the ones here, so PGO numbers flatter Cpy2 a little. Say
which build you used when you publish numbers.

## Noise

On the virtual machine used for the reference numbers, the median coefficient of variation was about 7% and the
90th percentile about 20%. Measuring one binary twice and running `compare` raised 2 false alarms out of 30
([file](../results/evidence/compare-same-binary-sequential.md)). Measuring with `ab` raised none
([file](../results/evidence/ab-same-binary.md)), though one clean trial doesn't mean every trial will be clean.

For steadier numbers, close other applications, plug the machine in and raise `--runs`. A difference of a few
percent is usually noise, so check the confidence interval.

## Where the answers come from

The `expected/*.txt` files were generated once with CPython. The versions written separately in other languages
all have to produce the same thing. No command overwrites the answers automatically; whoever changes one has to
have it reviewed by eye.

# Adding a language or a benchmark

## A language

Add an entry to `languages.json`. QuickJS, for example:

```json
{"id": "qjs", "name": "QuickJS", "ext": "qjs", "exe": ["qjs"], "version": ["-h"], "verified": false}
```

Then write `benchmarks/<name>/main.qjs`, or record the reason for leaving it out in that benchmark's `skip`. If
you don't plan to write all 30, set `"partial": true`. Check with `./cpybench langs` and
`./cpybench verify --lang qjs`.

When a runtime can run another language's files (PyPy runs `.cpi`), setting `ext` to match is enough.

## A benchmark

Create `benchmarks/<name>/` with a `bench.json` and the `main.<ext>` files, following the rules in `Spec.md`.
Generate the answers:

```sh
cd benchmarks/<name> && mkdir -p expected
python3 main.cpi 10   > expected/test.txt
python3 main.cpi 100  > expected/small.txt
python3 main.cpi 1000 > expected/default.txt
```

Read the answers to see that they make sense, then run `./cpybench verify --bench <name>` with all three
profiles. Pick the `default` value of `N` so that Cpy2 takes roughly 0.1 to 1 second.

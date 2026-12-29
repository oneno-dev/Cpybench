# Sending changes

If you change how the tool behaves, edit `Spec.md` first. Every change needs a test in `tests/run.cpi`; for a
bug, write the test, watch it fail, then fix it. Run `make check` before sending.

Speeding up a benchmark in your favourite language is fine as long as it still runs the same algorithm as the
others. Don't commit `build/`, `results/latest/` or `results/quick/`.

What you send is released under the MIT license, like the rest of the repo.

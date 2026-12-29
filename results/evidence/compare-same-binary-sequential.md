# Comparing cpy2: threshold 5.0%

| Benchmark | Old ms | New ms | Change | Verdict |
| --- | ---: | ---: | ---: | ---: |
| bigint | 165.2 | 162.0 | -1.9% | ~ |
| binary_trees | 936.7 | 926.5 | -1.1% | ~ |
| closures | 266.6 | 268.4 | +0.7% | ~ |
| collatz | 881.0 | 881.4 | +0.0% | ~ |
| dict_int | 290.8 | 282.5 | -2.9% | ~ |
| dijkstra | 337.4 | 328.8 | -2.6% | ~ |
| exceptions | 240.7 | 235.9 | -2.0% | ~ |
| fannkuch | 1290.6 | 1213.2 | -6.0% | faster |
| fib | 223.6 | 195.2 | -12.7% | ~ |
| file_io | 299.8 | 256.7 | -14.4% | faster |
| generators | 187.7 | 177.1 | -5.7% | faster |
| hello | 2.2 | 1.8 | -20.5% | faster |
| inheritance | 353.2 | 338.6 | -4.1% | ~ |
| json_roundtrip | 947.5 | 957.1 | +1.0% | ~ |
| loop_arith | 220.9 | 215.7 | -2.4% | ~ |
| mandelbrot | 143.4 | 142.7 | -0.5% | ~ |
| map_filter | 244.4 | 225.1 | -7.9% | ~ |
| matmul | 220.9 | 219.6 | -0.6% | ~ |
| method_call | 245.1 | 248.6 | +1.4% | ~ |
| nbody | 805.7 | 726.8 | -9.8% | faster |
| nqueens | 231.1 | 215.5 | -6.8% | faster |
| quicksort | 223.6 | 232.5 | +4.0% | ~ |
| regex | 289.8 | 280.8 | -3.1% | ~ |
| sieve | 352.4 | 356.0 | +1.0% | ~ |
| sort_builtin | 182.1 | 182.7 | +0.4% | ~ |
| spectral_norm | 580.0 | 587.2 | +1.2% | ~ |
| str_build | 279.7 | 287.1 | +2.7% | ~ |
| str_ops | 211.0 | 210.0 | -0.5% | ~ |
| tak | 311.5 | 330.2 | +6.0% | SLOWER |
| word_freq | 345.0 | 362.7 | +5.1% | SLOWER |

Geometric mean new/old: 0.971
Regressions: 2

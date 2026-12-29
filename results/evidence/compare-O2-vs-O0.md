# Comparing cpy2: threshold 5.0%

| Benchmark | Old ms | New ms | Change | Verdict |
| --- | ---: | ---: | ---: | ---: |
| bigint | 165.2 | 279.8 | +69.4% | SLOWER |
| binary_trees | 936.7 | 2185.1 | +133.3% | SLOWER |
| closures | 266.6 | 673.2 | +152.5% | SLOWER |
| collatz | 881.0 | 2654.7 | +201.3% | SLOWER |
| dict_int | 290.8 | 824.9 | +183.6% | SLOWER |
| dijkstra | 337.4 | 977.1 | +189.6% | SLOWER |
| exceptions | 240.7 | 559.2 | +132.3% | SLOWER |
| fannkuch | 1290.6 | 3885.3 | +201.0% | SLOWER |
| fib | 223.6 | 430.3 | +92.5% | SLOWER |
| file_io | 299.8 | 530.3 | +76.9% | SLOWER |
| generators | 187.7 | 552.9 | +194.5% | SLOWER |
| hello | 2.2 | 2.2 | -0.4% | ~ |
| inheritance | 353.2 | 740.3 | +109.6% | SLOWER |
| json_roundtrip | 947.5 | 2066.7 | +118.1% | SLOWER |
| loop_arith | 220.9 | 620.6 | +181.0% | SLOWER |
| mandelbrot | 143.4 | 490.2 | +241.8% | SLOWER |
| map_filter | 244.4 | 622.0 | +154.5% | SLOWER |
| matmul | 220.9 | 706.1 | +219.7% | SLOWER |
| method_call | 245.1 | 566.6 | +131.1% | SLOWER |
| nbody | 805.7 | 2152.3 | +167.1% | SLOWER |
| nqueens | 231.1 | 555.5 | +140.3% | SLOWER |
| quicksort | 223.6 | 599.0 | +167.9% | SLOWER |
| regex | 289.8 | 694.6 | +139.7% | SLOWER |
| sieve | 352.4 | 844.5 | +139.6% | SLOWER |
| sort_builtin | 182.1 | 376.2 | +106.6% | SLOWER |
| spectral_norm | 580.0 | 1627.5 | +180.6% | SLOWER |
| str_build | 279.7 | 510.9 | +82.7% | SLOWER |
| str_ops | 211.0 | 358.8 | +70.0% | SLOWER |
| tak | 311.5 | 676.8 | +117.2% | SLOWER |
| word_freq | 345.0 | 685.1 | +98.6% | SLOWER |

Geometric mean new/old: 2.333
Regressions: 29

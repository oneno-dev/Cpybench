# Comparing old → new: threshold 5.0%

| Benchmark | Old ms | New ms | Change | Verdict |
| --- | ---: | ---: | ---: | ---: |
| bigint | 125.4 | 127.6 | +1.8% | ~ |
| binary_trees | 694.5 | 635.1 | -8.5% | faster |
| closures | 193.8 | 188.4 | -2.8% | ~ |
| collatz | 626.1 | 506.5 | -19.1% | faster |
| dict_int | 195.4 | 162.0 | -17.1% | faster |
| dijkstra | 241.4 | 198.8 | -17.7% | faster |
| exceptions | 168.5 | 157.3 | -6.6% | faster |
| fannkuch | 894.2 | 741.9 | -17.0% | faster |
| fib | 138.1 | 116.8 | -15.4% | faster |
| file_io | 182.9 | 184.2 | +0.7% | ~ |
| generators | 129.6 | 117.2 | -9.6% | faster |
| hello | 1.4 | 1.3 | -2.2% | ~ |
| inheritance | 243.6 | 205.5 | -15.6% | faster |
| json_roundtrip | 674.0 | 630.5 | -6.5% | faster |
| loop_arith | 150.3 | 116.3 | -22.6% | faster |
| mandelbrot | 103.1 | 88.2 | -14.5% | faster |
| map_filter | 159.8 | 140.4 | -12.2% | faster |
| matmul | 150.5 | 122.3 | -18.8% | faster |
| method_call | 174.4 | 144.9 | -16.9% | faster |
| nbody | 529.3 | 418.8 | -20.9% | faster |
| nqueens | 153.8 | 128.9 | -16.2% | faster |
| quicksort | 151.9 | 131.0 | -13.8% | faster |
| regex | 195.1 | 185.4 | -5.0% | ~ |
| sieve | 213.6 | 181.4 | -15.1% | faster |
| sort_builtin | 135.5 | 123.8 | -8.7% | faster |
| spectral_norm | 409.4 | 307.3 | -24.9% | faster |
| str_build | 204.4 | 185.8 | -9.1% | faster |
| str_ops | 138.6 | 177.3 | +27.9% | SLOWER |
| tak | 216.4 | 176.4 | -18.5% | faster |
| word_freq | 260.3 | 239.0 | -8.2% | faster |

Geometric mean new/old: 0.884
Regressions: 1

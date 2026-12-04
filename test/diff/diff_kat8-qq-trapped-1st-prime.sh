#!/usr/bin/env bash

file=kat8-qq-trapped-1st-prime

source ${srcdir:-.}/test/diff/diff_source.sh

# kat8-qq-trapped-L with its linear equation multiplied by 3 and the
# constant term -3 + P, P the product of the first 14 primes drawn with
# --random-seed 7: modulo these primes the input is kat8-qq-truncate. When
# the first prime is one of them, the trace learned from it fails modulo
# the other primes, which are seen as bad, while the primes of P agree
# with it.
# Without -L, the bad primes end up outnumbering the good ones and the
# computation restarts with another first prime. With -L 1, the matrix
# lifted from the primes of P gave images which agreed with the trace, so
# that no bad prime was seen any more and, with one thread, the
# parametrization of kat8-qq-truncate was returned. Now -L is given up as
# soon as a prime which ran F4 is bad, and the computation restarts as
# without -L. The reference output is computed with -L 0. The seed is fixed
# since the trap depends on the primes (those of rand() of the GNU C
# library); the output does not depend on them.
run_diff 1 7 $file.P2.res -P 2 -L 0 -t 1
run_diff 3 7 $file.P2.res -P 2 -L 0 -t 2
run_diff 5 7 $file.P2.res -P 2 -L 1 -t 1
run_diff 7 7 $file.P2.res -P 2 -L 1 -t 2

normal_exit

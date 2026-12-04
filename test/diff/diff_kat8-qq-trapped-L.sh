#!/usr/bin/env bash

file=kat8-qq-trapped-L

source ${srcdir:-.}/test/diff/diff_source.sh

# kat8-qq-truncate with the product of the first 14 primes drawn with
# --random-seed 7 added to a constant term: modulo these primes the input
# is kat8-qq-truncate, so that the matrix lifted by -L 1 from them is
# wrong. With 2 threads, the other prime of the batch in which the lifting
# completes ran F4: it is checked against the lifted matrix, -L is given
# up, and the lifting terminates (it did not before). The seed is fixed
# since the trap depends on the primes; the output does not depend on
# them.
run_diff 1 7 $file.res -P 2 -L 1 -t 2

normal_exit

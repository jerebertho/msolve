#!/usr/bin/env bash

file=kat8-qq-trapped-L

source ${srcdir:-.}/test/diff/diff_source.sh

# kat8-qq-truncate with the constant term -1 of its linear equation
# replaced by 3 + P, P the product of the first 14 primes drawn with
# --random-seed 7: modulo these primes the input is kat8-qq-truncate with
# 3 as constant term, so that the matrix lifted by -L 1 from them is
# wrong. When the lifting completes, a prime that is not one of them
# checks the lifted matrix, -L is given up, and the lifting terminates
# (it did not before). The constant is not -1: modulo these primes the
# input would then be kat8-qq-truncate, whose trace fails modulo the other
# primes, so that -L would be given up because these are seen as bad (see
# kat8-qq-trapped-1st-prime), and not by the check of the lifted matrix.
# The seed is fixed since the trap depends on the primes (those of rand()
# of the GNU C library); the output does not depend on them.
run_diff 1 7 $file.P2.res -P 2 -L 0 -t 1
run_diff 3 7 $file.P2.res -P 2 -L 0 -t 2
run_diff 5 7 $file.P2.res -P 2 -L 1 -t 1
run_diff 7 7 $file.P2.res -P 2 -L 1 -t 2

normal_exit

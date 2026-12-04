#!/usr/bin/env bash

# Groebner basis over QQ (-g 2) of Cyclic 7, truncated to its first 100
# elements (-N 100), with primes of 31 and 52 bits (option
# --gb-prime-bits): the output does not depend on the size of the primes.
# With both sizes, some coefficients are reconstructed by LLL, and some
# attempts of LLL find no candidate. Without AVX-512 IFMA the default is
# 31 bits, so that the primes of 52 bits are only tested here.

file=cyclic7-qq-truncate

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.res -g 2 -N 100 --gb-prime-bits 31 -t 1
run_diff 3 $seed $file.res -g 2 -N 100 --gb-prime-bits 31 -t 2
run_diff 5 $seed $file.res -g 2 -N 100 --gb-prime-bits 52 -t 1
run_diff 7 $seed $file.res -g 2 -N 100 --gb-prime-bits 52 -t 2

normal_exit

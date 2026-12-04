#!/usr/bin/env bash

# Groebner bases over Q lifted from their images modulo primes by CRT
# and rational reconstruction of each coefficient (--gb-lifting 0) must
# be the same as with the other liftings.

source ${srcdir:-.}/test/diff/diff_source.sh

file=kat7-qq
run_diff 1 $seed $file.g2.res --gb-lifting 0 -g 2 -t 1
file=cyclic5-qq
run_diff 3 $seed $file.g2.res --gb-lifting 0 -g 2 -t 1
file=henrion5-qq
run_diff 5 $seed $file.g2.res --gb-lifting 0 -g 2 -t 1
file=bug-2nd-prime-bad
run_diff 7 $seed $file.g2.res --gb-lifting 0 -g 2 -t 1

normal_exit

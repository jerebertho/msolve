#!/usr/bin/env bash

# The exact sparse-dense linear algebra (-l 1) records no trace, but the
# tracer used to be learned and applied with it over the rationals: the
# empty trace made F4 stop after the input generators for the next primes,
# then msolve read uninitialized basis elements and crashed (issue #378).

file=cyclic5-qq

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed -g 2 -l 1 -t 1
run_diff 3 $seed -g 2 -l 1 -t 2
run_diff 5 $seed -P 2 -d 4 -l 1 -L 0 -t 1
run_diff 7 $seed -P 2 -d 4 -l 1 -L 0 -t 2

normal_exit

#!/usr/bin/env bash

file=nonradical-radicalshape-no-square-31

source ${srcdir:-.}/test/diff/diff_source.sh

# Without genericity handling (-c 0) the computation fails: msolve has to
# exit with a nonzero status and write an empty output file.

run_diff_fail 1 $seed -P 2 -c 0 -l 2 -t 1
run_diff_fail 3 $seed -P 2 -c 0 -l 2 -t 2
run_diff_fail 5 $seed -P 2 -c 0 -l 44 -t 1
run_diff_fail 7 $seed -P 2 -c 0 -l 44 -t 2

normal_exit

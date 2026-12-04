#!/usr/bin/env bash

file=nonradical-radicalshape-no-square-31

source ${srcdir:-.}/test/diff/diff_source.sh

# Without genericity handling (-c 0) the computation fails: msolve has to
# exit with a nonzero status and write an empty output file.

run_diff_fail 1 $seed $file.c0.res -P 2 -l 2 -t 1 -c 0
run_diff_fail 3 $seed $file.c0.res -P 2 -l 2 -t 2 -c 0
run_diff_fail 5 $seed $file.c0.res -P 2 -l 44 -t 1 -c 0
run_diff_fail 7 $seed $file.c0.res -P 2 -l 44 -t 2 -c 0

normal_exit

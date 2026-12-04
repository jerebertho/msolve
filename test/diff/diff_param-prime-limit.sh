#!/usr/bin/env bash

file=param-prime-limit

source ${srcdir:-.}/test/diff/diff_source.sh

# Rational parametrizations are not available for a characteristic
# >= 1515531528 (sparse-FGLM): msolve has to stop with a nonzero status
# and write an empty output file, instead of changing coordinates forever.
run_diff_fail 1 $seed $file.res -t 1
run_diff_fail 3 $seed $file.res -t 2

normal_exit

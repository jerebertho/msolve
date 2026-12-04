#!/usr/bin/env bash

# With this seed and glibc's rand(), the Hankel matrix used to compute the
# parametrizations has a singular sub-block of size dim - 1, so that the
# computation must fall back to another method.

file=cyclic5-16

SEED=1790795968

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.P2.d4.res -P 2 -d 4 -L 0 -l 44 -t 1

normal_exit

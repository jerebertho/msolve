#!/usr/bin/env bash

# the input has a constant generator, so the ideal is the whole ring: the
# saturation must give [1] without any saturation step, which needs a
# basis element of positive degree (two generators with the same lead
# term left a pair to reduce, the round gave no new element and the
# saturation step then read outside of its data)

file=f4sat-constant-input

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.res -S -g 2 -t 1 -l 2
run_diff 3 $seed $file.res -S -g 2 -t 1 -l 44
run_diff 5 $seed $file.res -S -g 2 -t 2 -l 2
run_diff 7 $seed $file.res -S -g 2 -t 2 -l 44

normal_exit

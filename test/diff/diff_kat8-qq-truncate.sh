#!/usr/bin/env bash

file=kat8-qq-truncate

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.res -N 5 -g 2 -l 2 -t 1
run_diff 3 $seed $file.res -N 5 -g 2 -l 2 -t 2
run_diff 5 $seed $file.res -N 5 -g 2 -l 44 -t 1
run_diff 7 $seed $file.res -N 5 -g 2 -l 44 -t 2

normal_exit

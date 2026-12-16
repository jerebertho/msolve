#!/usr/bin/env bash

file=f4sat-byone-31

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed -g 2 -S -l 2 -t 1
run_diff 3 $seed -g 2 -S -l 2 -t 2
run_diff 5 $seed -g 2 -S -l 44 -t 1
run_diff 7 $seed -g 2 -S -l 44 -t 2

normal_exit

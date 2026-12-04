#!/usr/bin/env bash

file=elim-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-elim-red.sh

check_gb_elim_red 1

# tiny initial hash table (-s 1): it must be enlarged while learning the trace
run_diff 17 $seed -g 2 -e 1 -s 1 -t 1
run_diff 19 $seed -g 2 -e 1 -s 1 -t 2

normal_exit

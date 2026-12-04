#!/usr/bin/env bash

file=elim-drl-31

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-elim-drl.sh

check_gb_elim_drl 1

# without DRL Groebner basis first
run_diff 17 $seed $file.g2.e4.res -e 4 -g 2 --elim-drl 0 -t 1

normal_exit

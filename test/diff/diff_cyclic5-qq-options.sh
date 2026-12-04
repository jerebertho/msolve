#!/usr/bin/env bash

# options --separating-element, --dense-route and --split on cyclic5-qq:
# the last variable is not separating, a separating linear form is found
# (0 4 3 2 1) and the multi-modular steps use the original system; the
# solutions split into 6 components, the largest one of degree 20 out of
# 70, so that the splitting is not used by default. Without the search,
# the changes of variable order fail and the linear form 1 2 3 4 5 is
# added: the parametrization differs. The other options do not change it.

file=cyclic5-qq

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.P2.d4.sep0.res -P 2 -d 4 -L 0 -l 2 --separating-element 0 -t 1
run_diff 3 $seed $file.P2.d4.sep0.res -P 2 -d 4 -L 0 -l 2 --separating-element 0 -t 2
run_diff 5 $seed $file.P2.d4.res -P 2 -d 4 -L 0 -l 2 --separating-element 1 -t 1
run_diff 7 $seed $file.P2.d4.res -P 2 -d 4 -L 0 -l 2 --dense-route 1 -t 1
run_diff 9 $seed $file.P2.d4.res -P 2 -d 4 -L 0 -l 2 --dense-route 1 -t 2
run_diff 11 $seed $file.P2.d4.res -P 2 -d 4 -L 0 -l 2 --dense-route 2 -t 1
run_diff 13 $seed $file.P2.d4.res -P 2 -d 4 -L 0 -l 2 --split 1 -t 1
run_diff 15 $seed $file.P2.d4.res -P 2 -d 4 -L 0 -l 2 --split 2 -t 1
run_diff 17 $seed $file.P2.d4.res -P 2 -d 4 -L 0 -l 2 --split 2 -t 2

normal_exit

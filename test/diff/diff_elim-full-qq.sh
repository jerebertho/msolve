#!/usr/bin/env bash

file=elim-full-qq

source ${srcdir:-.}/test/diff/diff_source.sh

# full Groebner basis w.r.t. an elimination order over the rationals,
# not only the basis of the elimination ideal
run_diff 1 $seed $file.g2.e1.res -g 2 -e 1 --elim-full-basis -l 2 -t 1
run_diff 3 $seed $file.g2.e1.res -g 2 -e 1 --elim-full-basis -l 44 -t 1
run_diff 5 $seed $file.g2.e1.res -g 2 -e 1 --elim-full-basis -l 2 -t 2
run_diff 7 $seed $file.g2.e1.res -g 2 -e 1 --elim-full-basis -l 44 -t 2
# --elim-full-basis is only known to the default lifting, which is
# then used whatever --gb-lifting is
run_diff 9 $seed $file.g2.e1.res -g 2 -e 1 --elim-full-basis --gb-lifting 0
run_diff 11 $seed $file.g2.e1.res -g 2 -e 1 --elim-full-basis --gb-lifting 1
run_diff 13 $seed $file.g2.e2.res -g 2 -e 2 --elim-full-basis -l 2 -t 1
run_diff 15 $seed $file.g2.e2.res -g 2 -e 2 --elim-full-basis -l 44 -t 1
run_diff 17 $seed $file.g2.e2.res -g 2 -e 2 --elim-full-basis -l 2 -t 2
run_diff 19 $seed $file.g2.e2.res -g 2 -e 2 --elim-full-basis -l 44 -t 2
run_diff 21 $seed $file.g2.e2.res -g 2 -e 2 --elim-full-basis --gb-lifting 0
run_diff 23 $seed $file.g2.e2.res -g 2 -e 2 --elim-full-basis --gb-lifting 1

normal_exit

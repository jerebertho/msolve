#!/usr/bin/env bash

#test file for real root extraction with adaptative precision
#For this test file, one coordinate of one solution is very close to 0
#msolve's real root extraction should be able to make the distinction

#test file for the real roots with the precision -p 0: the coordinates
#are computed to 2^0.

file=realroot1

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-real.sh

check_real 1
run_diff 33 $seed $file.p0.res -p 0 -L 0 -l 2 -t 1
run_diff 35 $seed $file.p0.res -p 0 -L 0 -l 2 -t 2
run_diff 37 $seed $file.p0.res -p 0 -L 0 -l 44 -t 1
run_diff 39 $seed $file.p0.res -p 0 -L 0 -l 44 -t 2
run_diff 41 $seed $file.p0.res -p 0 -L 1 -l 2 -t 1
run_diff 43 $seed $file.p0.res -p 0 -L 1 -l 2 -t 2
run_diff 45 $seed $file.p0.res -p 0 -L 1 -l 44 -t 1
run_diff 47 $seed $file.p0.res -p 0 -L 1 -l 44 -t 2

normal_exit

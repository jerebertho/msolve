#!/usr/bin/env bash

# Groebner bases over Q whose traces are learned guided by a signature-
# based run (--signature-f4 3, and by default with the default lifting
# --gb-lifting 2) must be the same as with traces learned by F4 alone.

source ${srcdir:-.}/test/diff/diff_source.sh

file=kat7-qq
run_diff 1 $seed $file.g2.res --signature-f4 3 --gb-lifting 1 -g 2 -t 1
run_diff 3 $seed $file.g2.res --gb-lifting 2 -g 2 -t 1
file=cyclic5-qq
run_diff 5 $seed $file.g2.res --signature-f4 3 --gb-lifting 1 -g 2 -t 1
run_diff 7 $seed $file.g2.res --gb-lifting 2 -g 2 -t 1
file=henrion5-qq
run_diff 9 $seed $file.g2.res --signature-f4 3 --gb-lifting 1 -g 2 -t 1
run_diff 11 $seed $file.g2.res --gb-lifting 2 -g 2 -t 1
file=bug-2nd-prime-bad
run_diff 13 $seed $file.g2.res --signature-f4 3 --gb-lifting 1 -g 2 -t 1
run_diff 15 $seed $file.g2.res --gb-lifting 2 -g 2 -t 1

normal_exit

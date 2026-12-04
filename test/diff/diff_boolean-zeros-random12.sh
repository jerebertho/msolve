#!/usr/bin/env bash

# Groebner basis in the boolean ring computed via the common zeros of the
# input polynomials (option --boolean-zeros), it has to be the same as
# the one computed by F4

file=boolean-random12

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.g2.res --boolean-zeros -g 2 -t 1
run_diff 3 $seed $file.g2.res --boolean-zeros -g 2 -t 2

normal_exit

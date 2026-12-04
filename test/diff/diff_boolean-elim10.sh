#!/usr/bin/env bash

# Groebner basis in the Boolean ring over GF(2) for an input file over
# GF(2) via the option --boolean, eliminating the first three variables

file=boolean-elim10

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.g2.res --boolean -e 3 -g 2 -t 1
run_diff 3 $seed $file.g2.res --boolean -e 3 -g 2 -t 2

normal_exit

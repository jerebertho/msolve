#!/usr/bin/env bash

# Groebner basis in the Boolean ring over GF(2) for an input file over
# GF(2) via the option --boolean, eliminating the first three variables

file=boolean-elim10

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed -g 2 -e 3 --boolean -t 1
run_diff 3 $seed -g 2 -e 3 --boolean -t 2

normal_exit

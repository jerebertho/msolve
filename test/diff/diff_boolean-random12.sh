#!/usr/bin/env bash

# Groebner basis in the Boolean ring over GF(2), i.e. with x^2 = x for
# all variables x, given by the field line boolean; the input contains
# powers of variables which are reduced when reading it

file=boolean-random12

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.g2.res -g 2 -t 1
run_diff 3 $seed $file.g2.res -g 2 -t 2

normal_exit

#!/usr/bin/env bash

# Groebner basis in the boolean ring w.r.t. the lexicographical order
# computed via the common zeros of the input polynomials (options
# --boolean-zeros --lex)

file=boolean-random12

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.lex.g2.res --boolean-zeros --lex -g 2 -t 1
run_diff 3 $seed $file.lex.g2.res --boolean-zeros --lex -g 2 -t 2

normal_exit

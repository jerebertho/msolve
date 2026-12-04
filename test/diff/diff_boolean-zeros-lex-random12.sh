#!/usr/bin/env bash

# Groebner basis in the boolean ring w.r.t. the lexicographical order
# computed via the common zeros of the input polynomials (options
# --boolean-zeros --lex)

file=boolean-random12

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed -g 2 --lex --boolean-zeros -t 1
run_diff 3 $seed -g 2 --lex --boolean-zeros -t 2

normal_exit

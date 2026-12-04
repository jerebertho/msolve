#!/usr/bin/env bash

#test file for real root isolation sign determination: one coordinate
#(y4) is a root extremely close to 0, msolve's real root isolation
#should still determine its sign correctly

file=univariate-sgn

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-lex-red.sh

source $srcdir/test/diff/diff_source-gb-lex-red-qq.sh

source $srcdir/test/diff/diff_source-real.sh

check_gb_lex_red 1
check_gb_lex_red_qq 9
check_real 17

normal_exit

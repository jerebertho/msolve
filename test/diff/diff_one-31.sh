#!/usr/bin/env bash

file=one-31

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-noarg.sh

source $srcdir/test/diff/diff_source-gb-lm.sh

source $srcdir/test/diff/diff_source-gb-lex-lm.sh

check_noarg 1
check_gb_lm 9
check_gb_lex_lm 17

normal_exit

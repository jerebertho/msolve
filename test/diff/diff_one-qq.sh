#!/usr/bin/env bash

file=one-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-noarg.sh

source $srcdir/test/diff/diff_source-gb-red.sh

source $srcdir/test/diff/diff_source-gb-lex-red.sh

source $srcdir/test/diff/diff_source-gb-lex-red-qq.sh

check_noarg 1
check_gb_red 9
check_gb_lex_red 17
check_gb_lex_red_qq 25

normal_exit

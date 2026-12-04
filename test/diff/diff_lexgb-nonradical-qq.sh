#!/usr/bin/env bash

file=lexgb-nonradical-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-lex-red.sh

source $srcdir/test/diff/diff_source-gb-lex-red-qq.sh

check_gb_lex_red 1
check_gb_lex_red_qq 9

normal_exit

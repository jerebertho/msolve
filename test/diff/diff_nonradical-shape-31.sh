#!/usr/bin/env bash

file=nonradical-shape-31

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-nonf.sh

source $srcdir/test/diff/diff_source-gb-lex-red.sh

check_param_nonf 1
check_gb_lex_red 9

normal_exit

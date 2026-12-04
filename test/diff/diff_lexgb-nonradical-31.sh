#!/usr/bin/env bash

file=lexgb-nonradical-31

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-lex-red.sh

check_gb_lex_red 1

normal_exit

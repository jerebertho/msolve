#!/usr/bin/env bash

file=quadrics3-zz

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-red.sh

source $srcdir/test/diff/diff_source-gb-lm.sh

check_gb_red 1
check_gb_lm 9

normal_exit

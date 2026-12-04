#!/usr/bin/env bash

file=nonradical-radicalshape-no-square-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-real-param-nonf.sh

check_real_param_nonf 1

normal_exit

#!/usr/bin/env bash

file=quadratic-nonradical-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-nonf.sh

source $srcdir/test/diff/diff_source-param-nonf-qq.sh

source $srcdir/test/diff/diff_source-real.sh

check_param_nonf 1
check_param_nonf_qq 9
check_real 17

normal_exit

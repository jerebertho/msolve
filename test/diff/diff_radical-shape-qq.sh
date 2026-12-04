#!/usr/bin/env bash

file=radical-shape-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-nonf.sh

source $srcdir/test/diff/diff_source-param-nonf-qq.sh

check_param_nonf 1
check_param_nonf_qq 9

normal_exit

#!/usr/bin/env bash

file=issue-230-squared

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-real-param-nonf.sh

check_real_param_nonf 1

normal_exit

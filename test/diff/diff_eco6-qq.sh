#!/usr/bin/env bash

file=eco6-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-fullnf.sh

source $srcdir/test/diff/diff_source-param-fullnf-qq.sh

check_param_fullnf 1
check_param_fullnf_qq 9

normal_exit

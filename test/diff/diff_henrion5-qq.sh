#!/usr/bin/env bash

file=henrion5-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-nonf.sh

source $srcdir/test/diff/diff_source-param-nonf-qq.sh

source $srcdir/test/diff/diff_source-gb-red.sh

source $srcdir/test/diff/diff_source-gb-elim-red.sh

check_param_nonf 1
check_param_nonf_qq 9
check_gb_red 17
check_gb_elim_red 25

normal_exit

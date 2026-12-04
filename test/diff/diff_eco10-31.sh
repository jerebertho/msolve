#!/usr/bin/env bash

file=eco10-31

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-nonf.sh

check_param_nonf 1

normal_exit

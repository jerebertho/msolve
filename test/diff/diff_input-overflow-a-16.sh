#!/usr/bin/env bash

file=input-overflow-a-16

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-nonf.sh

check_param_nonf 1

normal_exit

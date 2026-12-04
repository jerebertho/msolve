#!/usr/bin/env bash

file=cyclic5-31

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-fullnf.sh

check_param_fullnf 1

normal_exit

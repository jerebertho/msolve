#!/usr/bin/env bash

file=reals-close-components

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-real.sh

check_real 1

normal_exit

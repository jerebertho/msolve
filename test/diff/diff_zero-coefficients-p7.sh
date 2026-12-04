#!/usr/bin/env bash

# terms whose coefficients are zero modulo the characteristic are left
# out of the input

file=zero-coefficients-p7

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-red.sh

check_gb_red 1

normal_exit

#!/usr/bin/env bash

file=kat6-gf256

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-red.sh

source $srcdir/test/diff/diff_source-gb-sig.sh

check_gb_red 1
check_gb_sig 9

normal_exit

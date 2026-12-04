#!/usr/bin/env bash

# integer coefficients over GF(256) stand for their residues modulo 2,
# the expected result is the Groebner basis over GF(2)

file=random6-gf256-int

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-red.sh

source $srcdir/test/diff/diff_source-gb-sig.sh

check_gb_red 1
check_gb_sig 9

normal_exit

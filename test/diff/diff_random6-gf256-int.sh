#!/usr/bin/env bash

# integer coefficients over GF(256) stand for their residues modulo 2,
# the expected result is the Groebner basis over GF(2)

file=random6-gf256-int

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-red.sh

source $srcdir/test/diff/diff_source-gb-sig.sh

normal_exit

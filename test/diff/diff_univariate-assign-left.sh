#!/usr/bin/env bash

#test file for the assign_left bug fix (multivariate system whose
#rational univariate representation stresses usolve's real root
#isolation via assign_left)

file=univariate-assign-left

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-real.sh

check_real 1

normal_exit

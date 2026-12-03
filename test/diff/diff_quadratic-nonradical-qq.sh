#!/usr/bin/env bash

file=quadratic-nonradical-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-nonf.sh

source $srcdir/test/diff/diff_source-param-nonf-qq.sh

source $srcdir/test/diff/diff_source-real.sh

normal_exit

#!/usr/bin/env bash

file=maxbitsize-bug

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-noarg.sh

check_noarg 1

normal_exit

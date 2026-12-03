#!/usr/bin/env bash

file=mq-2-1

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-noarg.sh

source $srcdir/test/diff/diff_source-param-nonf.sh

normal_exit

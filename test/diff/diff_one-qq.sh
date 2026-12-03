#!/usr/bin/env bash

file=one-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-noarg.sh

source $srcdir/test/diff/diff_source-gb-red.sh

source $srcdir/test/diff/diff_source-gb-lex-red.sh

source $srcdir/test/diff/diff_source-gb-lex-red-qq.sh

normal_exit

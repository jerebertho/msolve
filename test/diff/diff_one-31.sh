#!/usr/bin/env bash

file=one-31

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-noarg.sh

source $srcdir/test/diff/diff_source-gb-lm.sh

source $srcdir/test/diff/diff_source-gb-lex-lm.sh

normal_exit

#!/usr/bin/env bash

file=kat6-32

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-red.sh

check_gb_red 1

normal_exit

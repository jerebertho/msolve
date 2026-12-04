#!/usr/bin/env bash

file=sum-squares-system

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-red.sh

check_gb_red 1

normal_exit

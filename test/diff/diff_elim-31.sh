#!/usr/bin/env bash

file=elim-31

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-elim-red.sh

check_gb_elim_red 1

normal_exit

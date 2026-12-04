#!/usr/bin/env bash

file=elim-drl-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-gb-elim-drl.sh

check_gb_elim_drl 1

normal_exit

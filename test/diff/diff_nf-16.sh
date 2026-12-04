#!/usr/bin/env bash

file=nf-16

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.res -n 2

normal_exit

#!/usr/bin/env bash

file=f4sat-field-char

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.res -S -g 2 -n 2

normal_exit

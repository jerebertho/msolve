#!/usr/bin/env bash

file=f4sat-zero-input

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff_fail 1 $seed $file.res -S -g 2 -n 2

normal_exit

#!/usr/bin/env bash

file=nf-lm-bug

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed -n 3

normal_exit

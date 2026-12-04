#!/usr/bin/env bash

file=nf-31

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed -n 2

normal_exit

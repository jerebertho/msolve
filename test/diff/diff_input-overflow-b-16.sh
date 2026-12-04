#!/usr/bin/env bash

file=input-overflow-b-16

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff_fail 1 $seed $file.res -P 2 -d 0

normal_exit

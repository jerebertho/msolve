#!/usr/bin/env bash

# f4sat over QQ (-S) on a system that is already saturated: the test of
# is_already_saturated (src/neogb/f4sat.c) answers yes during the
# multi-modular computation, then msolve exits with status 0 and writes
# nothing, the expected output is empty.
# TODO: decide what this test must check. As is, it only checks that
# msolve succeeds: the output is empty and -n 2 is not used on this path.
# It could check "already saturated: yes" in the output of -v 2.

file=f4sat-is-saturated-check

source ${srcdir:-.}/test/diff/diff_source.sh

run_diff 1 $seed $file.res -S -n 2

normal_exit

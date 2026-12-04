#!/usr/bin/env bash

# QQ lifting with a learned signature-F4 record: the application phase
# replays the record at a 61-bit prime when probing the prime size (see
# docs/superpowers/specs/2026-11-21-61bit-sigf4-tracer-replay-design.md).
# Checks that
# 1. the Groebner basis over Q is unchanged (same expected file as the
#    plain -g 2 run), and
# 2. the diagnostics contain the line of the probe, which applies the
#    record at a 61-bit prime: "...-bit primes: ... at 61 bits".
#
# The record is learned for --signature-f4 > 0 and by default for -g:
# with -1 no record is ever attached to the tracer during QQ learning,
# so the wide walk can never start.  We use kat7-qq with --signature-f4 1
# set explicitly: kat7's record replays cleanly at
# 61-bit primes (cyclic5's does not yet, see the Task 4 ruling in
# .superpowers/sdd/2026-11-21-61bit-sigf4-replay/progress.md).

file=kat7-qq

source ${srcdir:-.}/test/diff/diff_source.sh

cmd=("$(pwd)/msolve" -f "$srcdir/input_files/$file.ms"
     -o "test/diff/$file.wide.res" --random-seed "$seed"
     --signature-f4 1 --gb-lifting 1 -g 2 -v 2 -t 1)
"${cmd[@]}" > test/diff/$file.wide.log 2>&1
status=$?
if [ $status -gt 0 ]; then
    print_cmd "msolve exited with status $status" "${cmd[@]}"
    printf 'end of the log:\n'
    tail -n 20 test/diff/$file.wide.log
    rm -f test/diff/$file.wide.res test/diff/$file.wide.log
    print_exit 1
fi

differences=$(diff test/diff/$file.wide.res \
                   $srcdir/output_files/$file.g2.res 2>&1)
if [ $? -gt 0 ]; then
    print_cmd "output differs from output_files/$file.g2.res" "${cmd[@]}"
    printf '%s\n' "$differences"
    rm -f test/diff/$file.wide.res test/diff/$file.wide.log
    print_exit 2
fi
rm test/diff/$file.wide.res

if ! grep -q -- "-bit primes: .* at 61 bits" test/diff/$file.wide.log; then
    print_cmd "log without \"-bit primes: ... at 61 bits\"" "${cmd[@]}"
    grep -- "-bit primes" test/diff/$file.wide.log
    rm -f test/diff/$file.wide.log
    print_exit 2
fi
rm test/diff/$file.wide.log

normal_exit

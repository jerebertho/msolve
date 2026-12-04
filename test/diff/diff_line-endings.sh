#!/usr/bin/env bash

source ${srcdir:-.}/test/diff/diff_source.sh

# the output file should use the same line endings as the input file:
# for each pair of inputs differing only by their line endings, the output
# for the dos input must be the output for the unix input with "\r\n"

prefix=$srcdir/input_files/line_endings

check_line_endings() {
    local dos=$1 unix=$2 excode=$3 status
    local opts=($4)
    local cmd_dos=("$(pwd)/msolve" -f "$prefix/$dos.ms" -o "test/diff/$dos.res"
                   --random-seed "$seed" "${opts[@]}")
    local cmd_unix=("$(pwd)/msolve" -f "$prefix/$unix.ms" -o "test/diff/$unix.res"
                    --random-seed "$seed" "${opts[@]}")

    "${cmd_dos[@]}"
    status=$?
    if [ $status -gt 0 ]; then
        print_cmd "msolve exited with status $status" "${cmd_dos[@]}"
        print_exit $excode
    fi

    "${cmd_unix[@]}"
    status=$?
    if [ $status -gt 0 ]; then
        print_cmd "msolve exited with status $status" "${cmd_unix[@]}"
        print_exit $((excode + 1))
    fi

    if grep -q $'\r' test/diff/$unix.res; then
        print_cmd 'output with "\r"' "${cmd_unix[@]}"
        print_exit $((excode + 2))
    fi

    awk '{ printf "%s\r\n", $0 }' test/diff/$unix.res | \
        cmp -s - test/diff/$dos.res
    if [ $? -gt 0 ]; then
        print_cmd 'output not the one of the unix input with "\r\n"' \
                  "${cmd_dos[@]}"
        print_cmd "unix input" "${cmd_unix[@]}"
        print_exit $((excode + 3))
    fi

    rm test/diff/$dos.res test/diff/$unix.res
}

check_line_endings in1_dos in1_unix 1
check_line_endings in2_dos_noeol in2_unix 5
check_line_endings in3_dos in3_unix 9
check_line_endings in4_dos in4_unix 13
check_line_endings in1_dos in1_unix 17 "-g 2"
check_line_endings in1_dos in1_unix 21 "-P 1"

normal_exit

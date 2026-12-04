#!/usr/bin/env bash

# The matrices stored in the trace are compressed once the uncompressed
# ones exceed a limit, which only large computations reach. With the
# limit set to zero all of them are compressed, the Groebner bases over Q
# must be the same. The matrices of katsura-8 have enough rows for the
# compressed headers of their rows to grow.

source ${srcdir:-.}/test/diff/diff_source.sh

file=kat7-qq
NEOGB_TC_RAW_MAX=0 run_diff 1 $seed -g 2 -t 1
file=cyclic5-qq
NEOGB_TC_RAW_MAX=0 run_diff 3 $seed -g 2 -t 1
file=henrion5-qq
NEOGB_TC_RAW_MAX=0 run_diff 5 $seed -g 2 -t 1
file=bug-2nd-prime-bad
NEOGB_TC_RAW_MAX=0 run_diff 7 $seed -g 2 -t 1

file=kat8-qq-truncate
cmd_tc=("$(pwd)/msolve" -f "$srcdir/input_files/$file.ms"
        -o "test/diff/$file.tc.res" --random-seed "$seed" -g 2 -t 1)
cmd_tcc=("$(pwd)/msolve" -f "$srcdir/input_files/$file.ms"
         -o "test/diff/$file.tcc.res" --random-seed "$seed" -g 2 -t 1)
"${cmd_tc[@]}"
status=$?
if [ $status -gt 0 ]; then
    print_cmd "msolve exited with status $status" "${cmd_tc[@]}"
    rm -f test/diff/$file.tc.res
    print_exit 9
fi
NEOGB_TC_RAW_MAX=0 "${cmd_tcc[@]}"
status=$?
if [ $status -gt 0 ]; then
    NEOGB_TC_RAW_MAX=0 print_cmd "msolve exited with status $status" \
                    "${cmd_tcc[@]}"
    rm -f test/diff/$file.tc.res test/diff/$file.tcc.res
    print_exit 9
fi
differences=$(diff test/diff/$file.tcc.res test/diff/$file.tc.res 2>&1)
if [ $? -gt 0 ]; then
    NEOGB_TC_RAW_MAX=0 print_cmd "outputs differ with compressed matrices" \
                    "${cmd_tcc[@]}"
    print_cmd "uncompressed matrices" "${cmd_tc[@]}"
    printf '%s\n' "$differences"
    rm -f test/diff/$file.tc.res test/diff/$file.tcc.res
    print_exit 10
fi
rm test/diff/$file.tc.res test/diff/$file.tcc.res

normal_exit

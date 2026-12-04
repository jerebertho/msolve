#!/usr/bin/env bash

# The matrices stored in the trace are compressed once the uncompressed
# ones exceed a limit, which only large computations reach. With the
# limit set to zero all of them are compressed, the Groebner bases over Q
# must be the same. The matrices of katsura-8 have enough rows for the
# compressed headers of their rows to grow.

source ${srcdir:-.}/test/diff/diff_source.sh

file=kat7-qq
NEOGB_TC_RAW_MAX=0 run_diff 1 $seed $file.g2.res -g 2 -t 1
file=cyclic5-qq
NEOGB_TC_RAW_MAX=0 run_diff 3 $seed $file.g2.res -g 2 -t 1
file=henrion5-qq
NEOGB_TC_RAW_MAX=0 run_diff 5 $seed $file.g2.res -g 2 -t 1
file=bug-2nd-prime-bad
NEOGB_TC_RAW_MAX=0 run_diff 7 $seed $file.g2.res -g 2 -t 1

file=kat8-qq-truncate
$(pwd)/msolve -f $srcdir/input_files/$file.ms -o test/diff/$file.tc.res \
      --random-seed $seed -g 2 -t 1
if [ $? -gt 0 ]; then
    rm -f test/diff/$file.tc.res
    print_exit 9
fi
NEOGB_TC_RAW_MAX=0 $(pwd)/msolve -f $srcdir/input_files/$file.ms \
      -o test/diff/$file.tcc.res --random-seed $seed -g 2 -t 1
if [ $? -gt 0 ]; then
    rm -f test/diff/$file.tc.res test/diff/$file.tcc.res
    print_exit 10
fi
diff test/diff/$file.tcc.res test/diff/$file.tc.res
if [ $? -gt 0 ]; then
    rm -f test/diff/$file.tc.res test/diff/$file.tcc.res
    print_exit 11
fi
rm test/diff/$file.tc.res test/diff/$file.tcc.res

normal_exit

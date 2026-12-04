#!/usr/bin/env bash

file=cyclic5-qq

source ${srcdir:-.}/test/diff/diff_source.sh

source $srcdir/test/diff/diff_source-param-fullnf.sh

source $srcdir/test/diff/diff_source-param-fullnf-qq.sh

source $srcdir/test/diff/diff_source-gb-red.sh

source $srcdir/test/diff/diff_source-gb-elim-red.sh

check_param_fullnf 1
check_param_fullnf_qq 9
check_gb_red 17
check_gb_elim_red 25

# -g 2 with several threads applying the tracer to each prime
# (--local-threads)

# 2 primes in parallel, 2 threads each
run_diff 41 $seed $file.g2.res -g 2 -t 4 --local-threads 2

# 1 prime at a time, 4 threads
run_diff 43 $seed $file.g2.res -g 2 -t 4 --local-threads 4

# 3 does not divide 4: warning, one thread per prime
$(pwd)/msolve -f $srcdir/input_files/$file.ms -o test/diff/$file.45.res \
      --random-seed $seed \
      -g 2 -t 4 --local-threads 3 2> test/diff/$file.45.err
if [ $? -gt 0 ]; then
    print_exit 45
fi

grep -q "do not divide" test/diff/$file.45.err \
    && diff test/diff/$file.45.res $srcdir/output_files/$file.g2.res
if [ $? -gt 0 ]; then
    print_exit 46
fi

rm test/diff/$file.45.res test/diff/$file.45.err

normal_exit

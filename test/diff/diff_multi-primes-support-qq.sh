#!/usr/bin/env bash

# A pass applying the trace at eight primes at once compares the supports
# of the new elements with those stored in the trace, which come from a
# single prime, the first one at which the trace is applied. Modulo that
# prime a coefficient of z^2 vanishes in an element of the trace of these
# inputs (on glibc, with --random-seed 1): 1177234424 - 21 for the lifting
# --gb-lifting 1, whose first prime is then 1177234403, and 1230182320 -
# 21 for --gb-lifting 2 with primes of 31 bits, whose first prime is then
# 1230182299. The other primes have a term outside of the stored support
# although they are good. The passes took them for bad primes and the
# lifting never ended; such primes are now applied alone. On other C
# libraries the walk of the primes differs and the test runs as an
# ordinary one.

source ${srcdir:-.}/test/diff/diff_source.sh

file=multi-primes-support-qq
NEOGB_MULTI_FORCE=1 run_diff 1 1 $file.res --signature-f4 0 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 3 1 $file.res --signature-f4 0 --gb-lifting 1 -g 2 -t 2
NEOGB_MULTI_FORCE=1 run_diff 5 1 $file.res --signature-f4 -1 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 7 1 $file.res --signature-f4 -1 --gb-lifting 1 -g 2 -t 2
file=multi-primes-support2-qq
NEOGB_MULTI_FORCE=1 run_diff 9 1 $file.res --signature-f4 0 --gb-lifting 2 --gb-prime-bits 31 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 11 1 $file.res --signature-f4 0 --gb-lifting 2 --gb-prime-bits 31 -g 2 -t 2
NEOGB_MULTI_FORCE=1 run_diff 13 1 $file.res --signature-f4 -1 --gb-lifting 2 --gb-prime-bits 31 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 15 1 $file.res --signature-f4 -1 --gb-lifting 2 --gb-prime-bits 31 -g 2 -t 2

normal_exit

#!/usr/bin/env bash

# The traces, of F4 and of the signature-based F4, are applied at eight
# primes at once where this pays off, which the small inputs of the tests
# never reach. With NEOGB_MULTI_FORCE set they are applied this way
# wherever possible, by both liftings (--gb-lifting 1 and 2), the Groebner
# bases over Q must be the same.

source ${srcdir:-.}/test/diff/diff_source.sh

file=kat7-qq
NEOGB_MULTI_FORCE=1 run_diff 1 $seed $file.g2.res --signature-f4 -1 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 3 $seed $file.g2.res --signature-f4 2 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 5 $seed $file.g2.res --signature-f4 -1 --gb-lifting 2 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 7 $seed $file.g2.res --signature-f4 2 --gb-lifting 2 -g 2 -t 1
file=cyclic5-qq
NEOGB_MULTI_FORCE=1 run_diff 9 $seed $file.g2.res --signature-f4 -1 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 11 $seed $file.g2.res --signature-f4 2 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 13 $seed $file.g2.res --signature-f4 -1 --gb-lifting 2 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 15 $seed $file.g2.res --signature-f4 2 --gb-lifting 2 -g 2 -t 1
file=henrion5-qq
NEOGB_MULTI_FORCE=1 run_diff 17 $seed $file.g2.res --signature-f4 -1 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 19 $seed $file.g2.res --signature-f4 2 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 21 $seed $file.g2.res --signature-f4 -1 --gb-lifting 2 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 23 $seed $file.g2.res --signature-f4 2 --gb-lifting 2 -g 2 -t 1
file=bug-2nd-prime-bad
NEOGB_MULTI_FORCE=1 run_diff 25 $seed $file.g2.res --signature-f4 -1 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 27 $seed $file.g2.res --signature-f4 2 --gb-lifting 1 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 29 $seed $file.g2.res --signature-f4 -1 --gb-lifting 2 -g 2 -t 1
NEOGB_MULTI_FORCE=1 run_diff 31 $seed $file.g2.res --signature-f4 2 --gb-lifting 2 -g 2 -t 1

normal_exit

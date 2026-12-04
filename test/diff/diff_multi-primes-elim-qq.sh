#!/usr/bin/env bash

# With an elimination order the traces are applied at eight primes at once
# too, where this pays off, which the small inputs of the tests never
# reach: with NEOGB_MULTI_FORCE set they are applied this way wherever
# possible, for a direct computation (--elim-drl 0, and -e 1 by default)
# and via the DRL Groebner basis (--elim-drl 1, and -e 4 by default), whose
# two traces are then applied in one pass, also for the full Groebner
# basis (--elim-full-basis). The Groebner bases over Q must be the same.

source ${srcdir:-.}/test/diff/diff_source.sh

file=elim-drl-qq
NEOGB_MULTI_FORCE=1 run_diff 1 $seed $file.g2.e1.res -g 2 -e 1 -t 1
NEOGB_MULTI_FORCE=1 run_diff 3 $seed $file.g2.e1.res -g 2 -e 1 --elim-drl 1 -t 1
NEOGB_MULTI_FORCE=1 run_diff 5 $seed $file.g2.e4.res -g 2 -e 4 -t 1
NEOGB_MULTI_FORCE=1 run_diff 7 $seed $file.g2.e4.res -g 2 -e 4 --elim-drl 0 -t 1
file=elim-full-qq
NEOGB_MULTI_FORCE=1 run_diff 9 $seed $file.g2.e1.res -g 2 -e 1 --elim-full-basis --elim-drl 0 -t 1
NEOGB_MULTI_FORCE=1 run_diff 11 $seed $file.g2.e1.res -g 2 -e 1 --elim-full-basis --elim-drl 1 -t 1
NEOGB_MULTI_FORCE=1 run_diff 13 $seed $file.g2.e2.res -g 2 -e 2 --elim-full-basis --elim-drl 0 -t 1
NEOGB_MULTI_FORCE=1 run_diff 15 $seed $file.g2.e2.res -g 2 -e 2 --elim-full-basis --elim-drl 1 -t 1

normal_exit

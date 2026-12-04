# reduced Groebner basis eliminating 1 then 2 variables (-e 1, -e 2), with -l 2/44 and -t 1/2
# exit codes: N to N+15
check_gb_elim_red() {
    local n=$1
    run_diff $n $seed $file.g2.e1.res -e 1 -g 2 -l 2 -t 1
    run_diff $((n + 2)) $seed $file.g2.e2.res -e 2 -g 2 -l 2 -t 1
    run_diff $((n + 4)) $seed $file.g2.e1.res -e 1 -g 2 -l 2 -t 2
    run_diff $((n + 6)) $seed $file.g2.e2.res -e 2 -g 2 -l 2 -t 2
    run_diff $((n + 8)) $seed $file.g2.e1.res -e 1 -g 2 -l 44 -t 1
    run_diff $((n + 10)) $seed $file.g2.e2.res -e 2 -g 2 -l 44 -t 1
    run_diff $((n + 12)) $seed $file.g2.e1.res -e 1 -g 2 -l 44 -t 2
    run_diff $((n + 14)) $seed $file.g2.e2.res -e 2 -g 2 -l 44 -t 2
}

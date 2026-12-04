# reduced Groebner basis eliminating 1 then 2 variables (-e 1, -e 2), with -l 2/44 and -t 1/2
# exit codes: N to N+15
check_gb_elim_red() {
    local n=$1
    run_diff $n $seed -g 2 -e 1 -l 2 -t 1
    run_diff $((n + 2)) $seed -g 2 -e 2 -l 2 -t 1
    run_diff $((n + 4)) $seed -g 2 -e 1 -l 2 -t 2
    run_diff $((n + 6)) $seed -g 2 -e 2 -l 2 -t 2
    run_diff $((n + 8)) $seed -g 2 -e 1 -l 44 -t 1
    run_diff $((n + 10)) $seed -g 2 -e 2 -l 44 -t 1
    run_diff $((n + 12)) $seed -g 2 -e 1 -l 44 -t 2
    run_diff $((n + 14)) $seed -g 2 -e 2 -l 44 -t 2
}

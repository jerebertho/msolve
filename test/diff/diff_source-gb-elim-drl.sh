# reduced Groebner basis with an elimination order (-g 2 with -e 4, 5, 1): the
# input has more equations than variables, thus by default a DRL Groebner
# basis is computed first (option --elim-drl 2) unless only one variable
# is eliminated
# exit codes: N to N+15
check_gb_elim_drl() {
    local n=$1
    run_diff $n $seed -g 2 -e 4 -t 1
    run_diff $((n + 2)) $seed -g 2 -e 4 -t 2
    run_diff $((n + 4)) $seed -g 2 -e 4 --elim-drl 1 -t 1
    run_diff $((n + 6)) $seed -g 2 -e 5 -t 1
    run_diff $((n + 8)) $seed -g 2 -e 5 -t 2
    run_diff $((n + 10)) $seed -g 2 -e 5 --elim-drl 1 -l 44 -t 2
    run_diff $((n + 12)) $seed -g 2 -e 1 -t 1
    run_diff $((n + 14)) $seed -g 2 -e 1 --elim-drl 1 -t 2
}

# reduced Groebner basis with an elimination order (-e 4, 5, 1 -g 2): the
# input has more equations than variables, thus by default a DRL Groebner
# basis is computed first (option --elim-drl 2) unless only one variable
# is eliminated
# exit codes: N to N+15
check_gb_elim_drl() {
    local n=$1
    run_diff $n $seed $file.g2.e4.res -e 4 -g 2 -t 1
    run_diff $((n + 2)) $seed $file.g2.e4.res -e 4 -g 2 -t 2
    run_diff $((n + 4)) $seed $file.g2.e4.res -e 4 -g 2 --elim-drl 1 -t 1
    run_diff $((n + 6)) $seed $file.g2.e5.res -e 5 -g 2 -t 1
    run_diff $((n + 8)) $seed $file.g2.e5.res -e 5 -g 2 -t 2
    run_diff $((n + 10)) $seed $file.g2.e5.res -e 5 -g 2 --elim-drl 1 -l 44 -t 2
    run_diff $((n + 12)) $seed $file.g2.e1.res -e 1 -g 2 -t 1
    run_diff $((n + 14)) $seed $file.g2.e1.res -e 1 -g 2 --elim-drl 1 -t 2
}

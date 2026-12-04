# leading monomials of the Groebner basis (-g 1), with -l 2/44 and -t 1/2
# exit codes: N to N+7
check_gb_lm() {
    local n=$1
    run_diff $n $seed $file.g1.res -g 1 -l 2 -t 1
    run_diff $((n + 2)) $seed $file.g1.res -g 1 -l 2 -t 2
    run_diff $((n + 4)) $seed $file.g1.res -g 1 -l 44 -t 1
    run_diff $((n + 6)) $seed $file.g1.res -g 1 -l 44 -t 2
}

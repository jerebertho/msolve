# default options, with -l 2/44, -t 1/2
# exit codes: N to N+7
check_noarg() {
    local n=$1
    run_diff $n $seed $file.res -l 2 -t 1
    run_diff $((n + 2)) $seed $file.res -l 2 -t 2
    run_diff $((n + 4)) $seed $file.res -l 44 -t 1
    run_diff $((n + 6)) $seed $file.res -l 44 -t 2
}

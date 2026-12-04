# real roots, -p 128 and -p 1024, with -L 0/1, -l 2/44, -t 1/2
# exit codes: N to N+31
check_real() {
    local n=$1
    run_diff $n $seed $file.p128.res -p 128 -L 0 -l 2 -t 1
    run_diff $((n + 2)) $seed $file.p1024.res -p 1024 -L 0 -l 2 -t 1
    run_diff $((n + 4)) $seed $file.p128.res -p 128 -L 0 -l 2 -t 2
    run_diff $((n + 6)) $seed $file.p1024.res -p 1024 -L 0 -l 2 -t 2
    run_diff $((n + 8)) $seed $file.p128.res -p 128 -L 0 -l 44 -t 1
    run_diff $((n + 10)) $seed $file.p1024.res -p 1024 -L 0 -l 44 -t 1
    run_diff $((n + 12)) $seed $file.p128.res -p 128 -L 0 -l 44 -t 2
    run_diff $((n + 14)) $seed $file.p1024.res -p 1024 -L 0 -l 44 -t 2
    run_diff $((n + 16)) $seed $file.p128.res -p 128 -L 1 -l 2 -t 1
    run_diff $((n + 18)) $seed $file.p1024.res -p 1024 -L 1 -l 2 -t 1
    run_diff $((n + 20)) $seed $file.p128.res -p 128 -L 1 -l 2 -t 2
    run_diff $((n + 22)) $seed $file.p1024.res -p 1024 -L 1 -l 2 -t 2
    run_diff $((n + 24)) $seed $file.p128.res -p 128 -L 1 -l 44 -t 1
    run_diff $((n + 26)) $seed $file.p1024.res -p 1024 -L 1 -l 44 -t 1
    run_diff $((n + 28)) $seed $file.p128.res -p 128 -L 1 -l 44 -t 2
    run_diff $((n + 30)) $seed $file.p1024.res -p 1024 -L 1 -l 44 -t 2
}

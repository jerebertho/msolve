# real roots with parametrization (-P 1 -d 0), -p 128 and -p 1024, with -L 0/1, -l 2/44, -t 1/2
# exit codes: N to N+31
check_real_param_nonf() {
    local n=$1
    run_diff $n $seed $file.P1.d0.p128.res -P 1 -d 0 -p 128 -L 0 -l 2 -t 1
    run_diff $((n + 2)) $seed $file.P1.d0.p1024.res -P 1 -d 0 -p 1024 -L 0 -l 2 -t 1
    run_diff $((n + 4)) $seed $file.P1.d0.p128.res -P 1 -d 0 -p 128 -L 0 -l 2 -t 2
    run_diff $((n + 6)) $seed $file.P1.d0.p1024.res -P 1 -d 0 -p 1024 -L 0 -l 2 -t 2
    run_diff $((n + 8)) $seed $file.P1.d0.p128.res -P 1 -d 0 -p 128 -L 0 -l 44 -t 1
    run_diff $((n + 10)) $seed $file.P1.d0.p1024.res -P 1 -d 0 -p 1024 -L 0 -l 44 -t 1
    run_diff $((n + 12)) $seed $file.P1.d0.p128.res -P 1 -d 0 -p 128 -L 0 -l 44 -t 2
    run_diff $((n + 14)) $seed $file.P1.d0.p1024.res -P 1 -d 0 -p 1024 -L 0 -l 44 -t 2
    run_diff $((n + 16)) $seed $file.P1.d0.p128.res -P 1 -d 0 -p 128 -L 1 -l 2 -t 1
    run_diff $((n + 18)) $seed $file.P1.d0.p1024.res -P 1 -d 0 -p 1024 -L 1 -l 2 -t 1
    run_diff $((n + 20)) $seed $file.P1.d0.p128.res -P 1 -d 0 -p 128 -L 1 -l 2 -t 2
    run_diff $((n + 22)) $seed $file.P1.d0.p1024.res -P 1 -d 0 -p 1024 -L 1 -l 2 -t 2
    run_diff $((n + 24)) $seed $file.P1.d0.p128.res -P 1 -d 0 -p 128 -L 1 -l 44 -t 1
    run_diff $((n + 26)) $seed $file.P1.d0.p1024.res -P 1 -d 0 -p 1024 -L 1 -l 44 -t 1
    run_diff $((n + 28)) $seed $file.P1.d0.p128.res -P 1 -d 0 -p 128 -L 1 -l 44 -t 2
    run_diff $((n + 30)) $seed $file.P1.d0.p1024.res -P 1 -d 0 -p 1024 -L 1 -l 44 -t 2
}

# real roots with parametrization (-P 1 -d 0), -p 128 and -p 1024, with -L 0/1, -l 2/44, -t 1/2
# exit codes: N to N+31
check_real_param_nonf() {
    local n=$1
    run_diff $n $seed -P 1 -d 0 -p 128 -L 0 -l 2 -t 1
    run_diff $((n + 2)) $seed -P 1 -d 0 -p 1024 -L 0 -l 2 -t 1
    run_diff $((n + 4)) $seed -P 1 -d 0 -p 128 -L 0 -l 2 -t 2
    run_diff $((n + 6)) $seed -P 1 -d 0 -p 1024 -L 0 -l 2 -t 2
    run_diff $((n + 8)) $seed -P 1 -d 0 -p 128 -L 0 -l 44 -t 1
    run_diff $((n + 10)) $seed -P 1 -d 0 -p 1024 -L 0 -l 44 -t 1
    run_diff $((n + 12)) $seed -P 1 -d 0 -p 128 -L 0 -l 44 -t 2
    run_diff $((n + 14)) $seed -P 1 -d 0 -p 1024 -L 0 -l 44 -t 2
    run_diff $((n + 16)) $seed -P 1 -d 0 -p 128 -L 1 -l 2 -t 1
    run_diff $((n + 18)) $seed -P 1 -d 0 -p 1024 -L 1 -l 2 -t 1
    run_diff $((n + 20)) $seed -P 1 -d 0 -p 128 -L 1 -l 2 -t 2
    run_diff $((n + 22)) $seed -P 1 -d 0 -p 1024 -L 1 -l 2 -t 2
    run_diff $((n + 24)) $seed -P 1 -d 0 -p 128 -L 1 -l 44 -t 1
    run_diff $((n + 26)) $seed -P 1 -d 0 -p 1024 -L 1 -l 44 -t 1
    run_diff $((n + 28)) $seed -P 1 -d 0 -p 128 -L 1 -l 44 -t 2
    run_diff $((n + 30)) $seed -P 1 -d 0 -p 1024 -L 1 -l 44 -t 2
}

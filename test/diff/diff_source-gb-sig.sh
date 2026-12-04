# reduced Groebner basis by the signature-based F4 (--signature-f4 1),
# which is only run on request over GF(16) resp. GF(256), with -t 1/2
# exit codes: N to N+3
check_gb_sig() {
    local n=$1
    run_diff $n $seed $file.g2.res -g 2 -l 2 -t 1 --signature-f4 1
    run_diff $((n + 2)) $seed $file.g2.res -g 2 -l 2 -t 2 --signature-f4 1
}

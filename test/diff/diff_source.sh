# data files are read from $srcdir (exported by the automake test harness)
srcdir=${srcdir:-.}

seed=${SEED:-$(date +%s)}

setup_output() {

    # already initialized? -> do nothing
    [ -n "${_msolve_test_output:-}" ] && return
    _msolve_test_output=1

    # defaults (safe for logs / CI / pipes)
    isatty=0
    use_color=0
    use_cr=0

    # No colored output (default)
    colseed=""
    colexit=""
    std=""

    # Last character after normal exit
    lastcharexit="\n"

    # Detect terminal on stderr (diagnostics channel)
    if [ -t 2 ] && [ -n "$TERM" ] && [ "$TERM" != dumb ]; then
        isatty=1
        use_color=1
        use_cr=1
    fi

    # Colored output
    if [ "$use_color" -eq 1 ]; then
	# colseed='\033[0;96m' # High Intensity Light blue.
	colseed=$(tput setaf 14) # High Intensity Light blue.
	# colexit='\033[0;93m' # High Intensity Yellow.
	colexit=$(tput setaf 11) # High Intensity Yellow.
	# std='\033[0m'
	std=$(tput sgr0)
    fi

    # Carriage return afer normal exit
    if [ "$use_cr" -eq 1 ]; then
	lastcharexit="\r"
    fi
}

# print the seed in color
print_seed() {
    setup_output
    printf "${beforeseed}${colseed}SEED${std}: %-10d " $seed >&2
}

print_seed

# print a last character depending on the output stream
normal_exit() {
    printf "$lastcharexit" >&2
}


# print the exit code in color
print_exit() {
    local excode=$1
    printf "${colexit}EXIT${std}: $excode\n" >&2
    # the code, which identifies the failing call, is printed above; the
    # test always exits with 1 (FAIL): 77 and 99 are reserved by automake
    # (SKIP, hard error), and 126, 127 or >= 128 are read as shell errors
    exit 1
}

# Each diff_<name>.sh runs msolve on $file.ms with several options and
# compares the outputs with output_files/. The i-th check fails with the
# odd code N if msolve fails and with N+1 if the output differs (printed as
# "EXIT: N", the script exits with 1); the codes of a script are
# consecutive: 1, 2, then 3, 4, ...
# The helpers diff_source-<kind>.sh define check_<kind> N, which runs
# several checks with the codes N to N+2k+1 given in its comment; the
# next check of the script starts at N+2k+2.

# The expected output of a call is output_files/$file.<tags>.res: the
# options changing the result give the tags in the order of the call
# (-P 2 -d 0 gives P2.d0), the other options only change the method.
# The usual options come first, then -c, --separating-element, -S,
# --boolean and --lex, then the options of the method.

# usage: ref_name [options...]
# print the name of the expected output for the options
ref_name() {
    local name=$file tag
    while [ $# -gt 0 ]; do
        case $1 in
            # result, with a value
            -P|-d|-p|-g|-e|-x|-N|-n) tag=${1#-}$2; shift ;;
            # result, omitted for the default value
            -c) tag=c$2; [ "$2" = 2 ] && tag=; shift ;;
            --separating-element) tag=sep$2; [ "$2" = 1 ] && tag=; shift ;;
            # result, without value
            -S) tag=S ;;
            --boolean) tag=boolean ;;
            --lex) tag=lex ;;
            --elim-full-basis) tag=full ;;
            # method, with a value
            -t|-l|-L|-s|--elim-drl|--local-threads|--dense-route|--split|\
                --gb-prime-bits|--signature-f4|--gb-lifting) tag=; shift ;;
            # method, without value
            --boolean-zeros) tag= ;;
            *) echo "ref_name: unknown option $1" >&2; return 1 ;;
        esac
        shift
        [ -n "$tag" ] && name=$name.$tag
    done
    echo "$name.res"
}

# usage: run_diff N seed [options...]
# run msolve on $file.ms with --random-seed seed and the options, exit
# with N if it fails, then with N+1 if the output differs from the
# expected one (see ref_name)
run_diff() {
    run_and_diff 0 "$@"
}

# usage: run_diff_fail N seed [options...]
# same as run_diff for a computation that must fail: exit with N if
# msolve succeeds
run_diff_fail() {
    run_and_diff 1 "$@"
}

# print the message $1 and the command $2... on stderr, after the seed
# or the messages of msolve
print_cmd() {
    printf '%s, command:\n ' "$1" >&2
    shift
    # variables of the environment read by neogb (NEOGB_MULTI_FORCE, ...)
    local v
    for v in $(env | sed -n 's/^\(NEOGB_[A-Za-z0-9_]*\)=.*/\1/p'); do
        printf ' %s=%q' "$v" "${!v}" >&2
    done
    printf ' %q' "$@" >&2
    printf '\n' >&2
}

run_and_diff() {
    local fail=$1 code=$2 sd=$3 ref
    shift 3
    if ! ref=$(ref_name "$@"); then
        print_exit $code
    fi
    local out=test/diff/$(basename "$0" .sh).$code.res
    local cmd=("$(pwd)/msolve" -f "$srcdir/input_files/$file.ms" -o "$out"
               --random-seed "$sd" "$@")

    "${cmd[@]}"
    local status=$?
    if { [ $fail -eq 0 ] && [ $status -ne 0 ]; } ||
           { [ $fail -eq 1 ] && [ $status -eq 0 ]; }; then
        print_cmd "msolve exited with status $status" "${cmd[@]}"
        print_exit $code
    fi

    # the differences are printed after the command
    local differences
    differences=$(diff $out $srcdir/output_files/$ref 2>&1)
    if [ $? -gt 0 ]; then
        print_cmd "output differs from output_files/$ref" "${cmd[@]}"
        printf '%s\n' "$differences"
        print_exit $((code + 1))
    fi

    rm $out
}

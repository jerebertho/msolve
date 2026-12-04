#!/usr/bin/env bash
# Consistency of the scripts test/diff/diff_*.sh (see diff_source.sh):
# - each script is listed in checkdiff and each helper in diff_sources
#   (Makefile.am),
# - the input and expected output files used exist (and, in a git
#   checkout, are tracked); the expected output of run_diff is given by
#   ref_name of diff_source.sh,
# - the exit codes of a script are consecutive from 1: a call
#   check_<kind> N uses the codes N to N+2k+1 given in its comment, a
#   call run_diff N uses N and N+1; a print_exit may repeat the code of
#   the previous print_exit (two checks of one call).
# Errors make the test fail, warnings are only printed.

srcdir=${srcdir:-.}
dir=$srcdir/test/diff
# ref_name
source "$dir/diff_source.sh" 2> /dev/null
status=0
err() { echo "ERROR: $*"; status=1; }
warn() { echo "WARNING: $*"; }

# git checks only when $srcdir is the top of a git checkout (not in the
# unpacked tarball of make distcheck)
use_git=0
top=$(git -C "$srcdir" rev-parse --show-toplevel 2> /dev/null)
if [ -n "$top" ] && [ "$top" = "$(cd "$srcdir" && pwd -P)" ]; then
    use_git=1
fi

# lists of Makefile.am
list() {
    sed -n "/^$1 *=/,/^\$/p" "$srcdir/Makefile.am" | \
        grep -o 'test/diff/diff_[^ ]*\.sh'
}
checkdiff=$(list checkdiff)
diff_sources=$(list diff_sources)
for f in $checkdiff $diff_sources; do
    [ -f "$srcdir/$f" ] || err "$f listed in Makefile.am does not exist"
done
for f in "$dir"/diff_*.sh; do
    f=test/diff/$(basename "$f")
    case $f in
        */diff_source*) l=$diff_sources; v=diff_sources ;;
        *) l=$checkdiff; v=checkdiff ;;
    esac
    echo "$l" | grep -qx "$f" || err "$f is not listed in $v (Makefile.am)"
done

# helpers: "name source last ncalls ref..." for each check_<kind>, where
# last is K in the comment "exit codes: N to N+K" and ref contains $file
helpers=$(for h in "$dir"/diff_source-*.sh; do
    awk -v src="$(basename "$h")" '
        /^# exit codes: N to N\+[0-9]+$/ { last = substr($NF, 3) }
        /^check_[a-z0-9_]+\(\) \{/ { name = substr($1, 1, index($1, "(") - 1) }
        name != "" && $1 ~ /^run_diff(_fail)?$/ {
            gsub(/\$\(\(n \+ [0-9]+\)\)/, "N"); $0 = $0
            opts = ""
            for (i = 4; i <= NF; i++) opts = opts " " $i
            print "O" opts }
        name != "" && /^\}/ { print "D", name, src, last; name = "" }
    ' "$h"
done | (file='$file' n=0 refs=""
    while read kind rest; do
        if [ "$kind" = O ]; then
            n=$((n + 1))
            refs="$refs $(ref_name $rest 2>&1 | tr ' ' '~')"
        else
            echo "$rest $n$refs"
            n=0 refs=""
        fi
    done))

# check that a file exists and is tracked
check_file() {
    local script=$1 f=$2
    case " $seen " in *" $f "*) return ;; esac
    seen="$seen $f"
    if [ ! -e "$srcdir/$f" ]; then
        err "$script: missing $f"
    elif [ $use_git -eq 1 ] && \
             [ -z "$(git -C "$srcdir" ls-files -- "$f")" ]; then
        err "$script: $f is not tracked by git"
    fi
    used="$used $f"
}

used=""
for h in $(echo "$helpers" | awk '{ print $1 ":" $3 ":" $4 }'); do
    IFS=: read name last n <<< "$h"
    [ "$last" = $((2 * n - 1)) ] || \
        err "$name: comment says N+$last, $n calls give N+$((2 * n - 1))"
done

for s in "$dir"/diff_*.sh; do
    script=$(basename "$s")
    case $script in diff_source*) continue ;; esac
    file=""
    seen=""
    # events in order: W file (file=) | C name N | R N options | P code
    # | V (other print_exit) | F path | S sourced helper
    events=$(awk '
        /^file=[^ ]+$/ { print "W", substr($0, 6) }
        # variables set for a call: VAR=value run_diff ...
        NF > 1 { while ($1 ~ /^[A-Za-z_][A-Za-z0-9_]*=/) { $1 = ""; $0 = $0 } }
        $1 ~ /^check_[a-z0-9_]+$/ && NF == 2 { print "C", $1, $2 }
        $1 ~ /^run_diff(_fail)?$/ {
            if ($2 ~ /^[0-9]+$/) { $1 = "R"; $3 = ""; print } else print "V" }
        $1 == "print_exit" { if ($2 ~ /^[0-9]+$/) print "P", $2; else print "V" }
        /^source / { n = split($2, a, "/"); print "S", a[n] }
        { while (match($0, /\$srcdir\/(input|output)_files\/[^ "]*/)) {
              print "F", substr($0, RSTART + 8, RLENGTH - 8)
              $0 = substr($0, RSTART + RLENGTH) } }
    ' "$s")
    if ! echo "$events" | grep -q '^W'; then
        warn "$script: no file=, not checked"
        continue
    fi
    if ! echo "$events" | grep -q '^[CRPV]'; then
        warn "$script: runs no check"
        continue
    fi
    sourced=$(echo "$events" | awk '$1 == "S" { print $2 }')
    next=1 codes=1 lastp=
    echo "$events" | grep -q '^V' && codes=0
    [ $codes -eq 1 ] || warn "$script: exit codes not checked (print_exit with a variable)"
    while read kind a b; do
        case $kind in
            W) file=$a; continue ;;
            C) h=$(echo "$helpers" | awk -v n="$a" '$1 == n')
               if [ -z "$h" ]; then
                   err "$script: unknown function $a"; continue
               fi
               set -- $h
               echo "$sourced" | grep -qx "$2" || \
                   err "$script: $a called without sourcing $2"
               first=$b last=$((b + $3))
               shift 4
               check_file "$script" "input_files/$file.ms"
               for r in "$@"; do
                   case $r in
                       ref_name:*) err "$script: $a: ${r//\~/ }" ;;
                       *) check_file "$script" "output_files/${r//\$file/$file}" ;;
                   esac
               done ;;
            R) first=$a last=$((a + 1))
               check_file "$script" "input_files/$file.ms"
               if r=$(ref_name $b 2>&1); then
                   check_file "$script" "output_files/$r"
               else
                   err "$script: $r"
               fi ;;
            P) [ "$a" = "$lastp" ] && continue
               first=$a last=$a ;;
            F) f=${a//\$file/$file}
               case $f in *\$*) ;; *) check_file "$script" "$f" ;; esac
               continue ;;
            *) continue ;;
        esac
        if [ $codes -eq 1 ]; then
            [ "$first" -eq "$next" ] || \
                err "$script: exit code $first, expected $next"
            [ "$last" -le 255 ] || err "$script: exit code $last > 255"
            next=$((last + 1))
        fi
        lastp=
        [ "$kind" = P ] && lastp=$a
    done <<< "$events"
done

# input and expected output files used by no script nor C test
if [ $use_git -eq 1 ]; then
    used="$used $(grep -rho 'input_files/[^"]*' "$srcdir"/test --include='*.c')"
    for f in $(git -C "$srcdir" ls-files input_files output_files); do
        [ -e "$srcdir/$f" ] || continue
        u=0
        for x in $used; do
            case $f in "${x%/}"|"${x%/}"/*) u=1; break ;; esac
        done
        [ $u -eq 1 ] || warn "$f is used by no test"
    done
fi

exit $status

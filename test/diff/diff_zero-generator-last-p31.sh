#!/usr/bin/env bash

# the last input generator vanishes modulo the characteristic: it is left
# out of the input, but options -S, -C and -n use the last generators, so
# msolve has to stop with an error instead of using the generator before

file=zero-generator-last-p31

source ${srcdir:-.}/test/diff/diff_source.sh

code=1
for opt in "-S -g 2" "-C" "-n 1"; do
    cmd=("$(pwd)/msolve" -f "$srcdir/input_files/$file.ms"
         -o "test/diff/$file.res" --random-seed "$seed" $opt -t 1)
    "${cmd[@]}" > /dev/null 2> test/diff/$file.err
    if [ $? -eq 0 ]; then
        print_cmd "msolve exited with status 0" "${cmd[@]}"
        rm -f test/diff/$file.res test/diff/$file.err
        print_exit $code
    fi
    if ! grep -q "vanishes modulo 1073741827" test/diff/$file.err; then
        print_cmd "error message without \"vanishes modulo 1073741827\"" \
                  "${cmd[@]}"
        cat test/diff/$file.err
        rm -f test/diff/$file.res test/diff/$file.err
        print_exit $((code + 1))
    fi
    code=$((code + 2))
done
rm -f test/diff/$file.res test/diff/$file.err

normal_exit

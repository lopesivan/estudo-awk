#!/usr/bin/env bash

echo -e 'antes\nint foo(float a1, int a2, double a3, struct arg a4)' | awk '{
    if (match($0, /\(/)) {
        prefix = substr($0, 1, RSTART)   # até e incluindo o "("
        rest   = substr($0, RSTART+1)    # depois do "("
        gsub(/, */, ",\n" prefix, rest)  # insere prefixo após cada vírgula
        print prefix rest
    } else {
        print
    }
}'

#!/bin/bash

for OPTS in "" "--techmap"; do
    for X in tests/*.sv tests/*.il; do
        echo $X $OPTS
        ./process.js $OPTS $X > /dev/null || exit 1
    done
done

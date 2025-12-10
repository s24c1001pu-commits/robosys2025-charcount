#!/usr/bin/env bats

# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright 2025 takuto

setup() {
    echo "Hello World" > test1.txt
    echo "こんにちは世界" > test2.txt
}

teardown() {
    rm -f test1.txt test2.txt
}

@test "kadai counts characters in test1.txt" {
    run ./kadai test1.txt
    [ "$status" -eq 0 ]
    [ "$output" -eq 12 ]  # "Hello World\n" is 12 chars including newline
}

@test "kadai counts characters in test2.txt" {
    run ./kadai test2.txt
    [ "$status" -eq 0 ]
    [ "$output" -eq 8 ]  # "こんにちは世界\n" is 8 chars including newline
}

@test "kadai counts characters from pipe" {
    run sh -c "echo -n ABC | ./kadai"
    [ "$status" -eq 0 ]
    [ "$output" -eq 3 ]
}

@test "kadai shows usage when no input" {
    run ./kadai
    [ "$status" -eq 1 ]
    [[ "$output" =~ Usage ]]
}

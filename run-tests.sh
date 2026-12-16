#!/bin/sh
set -eu

make

for test in test-inv4 test-mixcolumn test-mul4 test-sbox
do
	balsa-c -b -I . "$test"
	breeze-sim "$test" | grep "TEST PASSED"
done

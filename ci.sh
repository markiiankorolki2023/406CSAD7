#!/usr/bin/env bash
set -eu

cmake -S . -B build -D CMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure

if [ -x ./build/hello ]; then
    hello_path=./build/hello
    printf 'Hello World\n' > build/expected-output.txt
elif [ -x ./build/Release/hello.exe ]; then
    hello_path=./build/Release/hello.exe
    printf 'Hello World\r\n' > build/expected-output.txt
else
    printf 'hello executable was not found\n' >&2
    exit 1
fi

"$hello_path" > build/actual-output.txt
if ! cmp -s build/expected-output.txt build/actual-output.txt; then
    printf 'hello output did not match exactly: Hello World\n' >&2
    exit 1
fi
cat build/actual-output.txt

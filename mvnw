#!/usr/bin/env sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
OUT="$ROOT/target/classes"
TEST_OUT="$ROOT/target/test-classes"
rm -rf "$ROOT/target"
mkdir -p "$OUT" "$TEST_OUT"
javac --release 17 -d "$OUT" "$ROOT/src/main/java/ma/tp/App.java"
javac --release 17 -cp "$OUT" -d "$TEST_OUT" "$ROOT/src/test/java/ma/tp/AppTest.java"
java -cp "$OUT:$TEST_OUT" ma.tp.AppTest
java -cp "$OUT" ma.tp.App

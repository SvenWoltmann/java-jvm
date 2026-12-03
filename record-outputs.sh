#!/usr/bin/env bash
# Records the output of every command the article quotes into results/<name>/,
# one file per command. Each file starts with the command line, then a blank
# line, then the unchanged output.
#
# Usage, from the repository root, with the JDK to record on the PATH:
#   mvn compile
#   ./record-outputs.sh jdk27
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "usage: $0 <name of the results directory, e.g. jdk27>" >&2
  exit 1
fi

out="results/$1"
mkdir -p "$out"

record() {
  local file="$out/$1"
  shift
  {
    echo "\$ $*"
    echo
    "$@" 2>&1
  } > "$file"
  echo "$file: $(($(wc -l < "$file") - 2)) lines"
}

main=eu.happycoders.jvm.TotalArea

record java-version.txt java -version
record javap-c-rectangle.txt javap -c -cp target/classes eu.happycoders.jvm.Rectangle
record javap-v-rectangle.txt javap -v -cp target/classes eu.happycoders.jvm.Rectangle
record class-load.txt java -Xlog:class+load -cp target/classes $main
record class-load-xshare-off.txt java -Xshare:off -Xlog:class+load -cp target/classes $main
record print-compilation.txt java -XX:+PrintCompilation -cp target/classes $main
record gc.txt java -Xlog:gc -cp target/classes $main
record gc-xmx32m.txt java -Xmx32m -Xlog:gc -cp target/classes $main
record print-flags-final.txt java -XX:+PrintFlagsFinal -version

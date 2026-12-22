#!/bin/sh
set -e
cd "$(dirname "$0")"
mkdir -p build/classes
javac -encoding UTF-8 -source 8 -target 8 -cp 'lib/*' -d build/classes src/erixon/*.java
cp -R src/erixon/images build/classes/erixon/
java -cp 'build/classes:lib/*' erixon.Main

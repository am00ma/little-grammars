#!/bin/bash

set -u

NAME="$1"

set -euo pipefail

mkdir tree-sitter-"$NAME"
cd tree-sitter-"$NAME" || exit

mkdir -p test/corpus
echo "
=====
hello
=====

hello

---

(source_file)
" >test/corpus/corpus.txt

tree-sitter init
tree-sitter generate
tree-sitter test

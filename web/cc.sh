#!/bin/sh
# Stands between Codi and clang for the web build. Codi 0.0.6 can't pass typed input to a web program, so this fills in
# that one function before compiling. It stops if Codi's code has changed, and can go when Codi supports input itself.
set -eu
for a in "$@"; do case "$a" in *.c) c=$a ;; esac; done
python3 - "$c" <<'PY'
import sys
p = sys.argv[1]; s = open(p).read()
old = 'r.e = ct_fail(CT_T("typed input is not available on the web target"));'
head = "static ty_FT rt_read_input(void) {"
if s.count(old) != 1 or s.count(head) != 1: sys.exit("web/cc.sh: Codi's input code has changed; check whether this file is still needed")
s = s.replace(old, "int n = usml_size(); r.v = ct_new_text(n, n < 16 ? 16 : n); usml_input(r.v.o->d);")
imp = '__attribute__((import_module("codi"), import_name("%s"))) extern %s;\n'
s = s.replace(head, imp % ("input_size", "int usml_size(void)") + imp % ("input", "void usml_input(char *)") + head)
open(p, "w").write(s)
PY
exec clang -Wl,--strip-all "$@"

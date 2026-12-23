#!/bin/sh
# Every check, in order. CODI is the path to the Codi compiler.
cd "$(dirname "$0")/.." || exit 2
C=${CODI:-../codi/target/release/codi}; bad=0; n=0; mkdir -p build
ok() { n=$((n+1)); if [ "$1" = 0 ]; then echo "ok    $2"; else echo "FAIL  $2"; bad=$((bad+1)); fi; }
$C test src/tests.codi --check-memory > build/out 2>&1 && grep -q "memory: all released" build/out; ok $? "language and engine tests, with all memory released"; grep -A1 FAIL build/out
$C format --check src/*.codi tools/*.codi > build/out; ok $? "all code is formatted"; cat build/out
$C build src/main.codi -o build/usml > build/out 2>&1; ok $? "the command builds"; cat build/out | grep -v built
CODI_CC="$PWD/web/cc.sh" $C build src/web.codi --target web -o build/usml.wasm > build/out 2>&1; ok $? "the web build builds"; rm -f build/usml.mjs
for f in hello home-server reader settings rebuilt/overview rebuilt/contacts rebuilt/memos screens/contacts screens/memos screens/tasks screens/vault; do build/usml check examples/$f.usml > build/out 2>&1 && grep -q "0 error(s), 0 warning(s)" build/out; ok $? "examples/$f.usml has no problems at three widths, in light and dark"; done
build/usml check examples/mistakes.usml > build/out 2>&1; r=$?; [ $r = 1 ]; ok $? "examples/mistakes.usml is refused"
for code in outline contrast property element alt overflow name target action; do grep -q "\[$code\]" build/out; ok $? "  and reports: $code"; done
build/usml render examples/mistakes.usml -o build/no.png > /dev/null 2>&1; r=$?; [ $r = 2 ] && [ ! -e build/no.png ]; ok $? "a file with errors is not drawn"
for f in hello home-server reader settings rebuilt/overview rebuilt/contacts rebuilt/memos screens/contacts screens/memos screens/tasks screens/vault; do build/usml widths examples/$f.usml > build/out 2>&1; ok $? "examples/$f.usml fits at all 1,281 widths from 320 to 1600 points"; cat build/out | grep -v "everything fits"; done
for f in examples/*.usml examples/screens/*.usml examples/rebuilt/*.usml; do build/usml format --check $f > build/out 2>&1; ok $? "$f is tidy"; done
build/usml outline examples/settings.usml --data examples/settings-data.json > build/out && grep -q '"Desk computer"' build/out && ! grep -q '"Old tablet"' build/out; ok $? "live data replaces the sample rows"
echo '{"devices": [{"name": 5}]}' > build/bad.json; build/usml check examples/settings.usml --data build/bad.json > build/out 2>&1; r=$?; [ $r = 1 ] && grep -q "that is not a text" build/out; ok $? "data of the wrong kind is refused"
build/usml outline examples/settings.usml | cmp -s - tests/settings.outline; ok $? "the settings outline is unchanged"
build/usml outline examples/home-server.usml | cmp -s - tests/home-server.outline; ok $? "the accessibility outline is unchanged"
for f in rebuilt/overview rebuilt/contacts rebuilt/memos screens/contacts screens/memos screens/tasks screens/vault; do build/usml outline examples/$f.usml | cmp -s - tests/$f.outline; ok $? "the $f outline is unchanged"; done
! grep -q "not-a-real-password" tests/screens/vault.outline; ok $? "the Vault outline does not give the sample password away"
build/usml render examples/reader.usml -o build/reader.svg > /dev/null && python3 -c "import xml.dom.minidom as m; m.parse('build/reader.svg')"; ok $? "SVG output is well formed"
node web/parity.mjs build/usml build/usml.wasm examples/*.usml examples/screens/*.usml examples/rebuilt/*.usml > build/out 2>&1; ok $? "native and web draw identical pixels ($(tail -1 build/out))"; grep DIFFERENT build/out
python3 tests/damage.py build/usml "${USML_DAMAGE:-150}" "${USML_SEED:-1}" > build/out; ok $? "$(tail -1 build/out)"; grep FAIL build/out
$C permissions src/main.codi > build/out; grep -q "It cannot use: .*net" build/out; ok $? "the command holds no permission to use the network"
$C permissions src/web.codi > build/out; grep -q "It cannot use: fs.read, fs.write" build/out; ok $? "the web build holds no permission to use files or the network"
echo "$n checks, $bad failed"; [ $bad = 0 ]

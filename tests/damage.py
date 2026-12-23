#!/usr/bin/env python3
"""Damages real files at random and checks that `usml` always answers: no crash, no hang, no traps.

    python3 tests/damage.py build/usml 400 [seed]
"""
import pathlib, random, subprocess, sys, tempfile
tool, rounds, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]) if len(sys.argv) > 3 else 1
root = pathlib.Path(__file__).resolve().parent.parent
files = [p.read_bytes() for p in sorted((root / "examples").rglob("*.usml"))]
words = b"when else slot page column row grid stack { } ( ) : ; , \" # 0 -1 1e9 99999999999999999999 50% 6u fill hug width height span columns fit < == not and \\ \xff \xc3 \xe2\x82 \n heading text button image each data table head line cell choice strong options select checkbox slider destination nav scroll secret range count current sort names-row mono picture group fold file rows open strike board \"M0,0H9V9Z\" in {x.y} .".split(b" ")
rng = random.Random(seed); bad = 0; seen = {}
with tempfile.TemporaryDirectory() as d:
    f = pathlib.Path(d) / "x.usml"
    for i in range(rounds):
        b = bytearray(rng.choice(files))
        for _ in range(rng.randint(1, 6)):
            at = rng.randrange(len(b) + 1); kind = rng.randrange(5)
            if kind == 0: del b[at:at + rng.randint(1, 40)]
            elif kind == 1: b[at:at] = b" " + rng.choice(words) + b" "
            elif kind == 2 and at < len(b): b[at] = rng.randrange(256)
            elif kind == 3: k = rng.randrange(len(b) + 1); b[at:at] = b[k:k + rng.randint(1, 200)]
            else: b = b[:at] if len(b[:at]) else b
        f.write_bytes(bytes(b))
        for cmd in (["check", str(f)], ["outline", str(f)], ["format", "--check", str(f)], ["render", str(f), "-o", str(f) + ".png", "--scale", "1", "--width", str(rng.choice([160, 390, 1200]))]):
            try: r = subprocess.run([tool, *cmd], capture_output=True, timeout=20).returncode
            except subprocess.TimeoutExpired: r = "timeout"
            seen[r] = seen.get(r, 0) + 1
            if r not in (0, 1, 2): bad += 1; keep = pathlib.Path(f"/tmp/usml-bad-{i}.usml"); keep.write_bytes(bytes(b)); print("FAIL", r, cmd[0], keep)
print(f"{rounds} damaged files, {bad} bad answers {seen}")
sys.exit(bad > 0)

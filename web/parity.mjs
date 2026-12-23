// Checks that the web build draws exactly the same pixels as the native one.
//   node web/parity.mjs build/usml build/usml.wasm examples/*.usml
import { execFileSync } from 'node:child_process';
import { readFileSync } from 'node:fs';
import { load } from './usml.mjs';
const [tool, wasm, ...files] = process.argv.slice(2);
const usml = await load(readFileSync(wasm)); let bad = 0, n = 0;
for (const f of files) for (const [width, theme] of [[390, 'dark'], [1200, 'light']]) {
  const r = usml.draw(readFileSync(f, 'utf8'), { width, theme, height: 800 });
  if (r.issues.some((i) => i.level === 'error')) continue;
  execFileSync(tool, ['render', f, '-o', '/tmp/usml-parity.png', '--width', width, '--theme', theme, '--scale', '1'], { stdio: 'ignore' });
  const same = Buffer.from(r.png, 'base64').equals(readFileSync('/tmp/usml-parity.png')); n++; if (!same) bad++;
  console.log(same ? 'same' : 'DIFFERENT', f, width, theme);
}
console.log(`${n} pictures compared, ${bad} different`); process.exit(bad || !n ? 1 : 0);

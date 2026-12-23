// Puts the engine and the examples next to the workspace page: node web/workspace/build.mjs <wasm> <out folder>
import { copyFileSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs';
const [wasm, out] = process.argv.slice(2), here = new URL('.', import.meta.url).pathname, root = here + '../../';
const files = Object.fromEntries([['Contacts', 'screens/contacts'], ['Memos', 'screens/memos'], ['Tasks', 'screens/tasks'], ['Vault', 'screens/vault'], ['Overview today', 'rebuilt/overview'], ['Contacts today', 'rebuilt/contacts'], ['Memos today', 'rebuilt/memos'], ['Settings', 'settings'], ['Home server', 'home-server'], ['Recipe', 'reader'], ['Mistakes', 'mistakes']].map(([n, f]) => [n, readFileSync(`${root}examples/${f}.usml`, 'utf8')]));
mkdirSync(out, { recursive: true });
copyFileSync(here + 'index.html', out + '/index.html'); copyFileSync(root + 'web/usml.mjs', out + '/usml.js');
writeFileSync(out + '/engine.js', `// Built from GoreeCloud/USML. The engine as WebAssembly, and the example files.\nexport const files = ${JSON.stringify(files, null, 1)};\nexport const wasm = ${JSON.stringify(readFileSync(wasm).toString('base64'))};\n`);

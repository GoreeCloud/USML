// Runs USML's engine in a browser or in Node. Nothing leaves the page: the engine can't reach a network or a file.
//
//   const usml = await load(bytesOrModule)
//   const { png, issues, spots, outline } = usml.draw(source, { width: 900, theme: 'dark' })
export async function load(wasm) {
  const module = wasm instanceof WebAssembly.Module ? wasm : await WebAssembly.compile(wasm);
  const dec = new TextDecoder(), enc = new TextEncoder();
  return {
    draw(source, { width = 1200, height = 800, scale = 1, theme = 'light', accent = 'file', page = 0 } = {}) {
      const input = enc.encode(`${width} ${height} ${scale} ${theme} ${accent} ${page}\n${source}`);
      let mem; const out = [], err = [];
      const codi = {
        write(fd, p, n) { (fd === 2 ? err : out).push(new Uint8Array(mem.buffer, p, n).slice()); },
        exit(code) { throw new Error(`the engine stopped (${code}): ${text(err)}`); },
        clock_ms: () => performance.now(),
        number: (p, n) => Number(dec.decode(new Uint8Array(mem.buffer, p, n))),
        seed: () => { const r = crypto.getRandomValues(new Uint32Array(2)); return r[0] * 2 ** 20 + (r[1] >>> 12); },
        ftoa(v, p) {
          let s = String(v); if (/^-?\d+$/.test(s)) s += '.0'; if (Object.is(v, -0)) s = '-0.0';
          const b = enc.encode(s); new Uint8Array(mem.buffer).set(b, p); return b.length;
        },
        input_size: () => input.length,
        input: (p) => new Uint8Array(mem.buffer).set(input, p),
      };
      const text = (parts) => parts.map((b) => dec.decode(b, { stream: true })).join('') + dec.decode();
      const { exports } = new WebAssembly.Instance(module, { codi });
      mem = exports.memory;
      const code = exports.codi_main() ?? 0;
      if (code) throw new Error(`the engine stopped (${code}): ${text(err)}`);
      return JSON.parse(text(out));
    },
  };
}

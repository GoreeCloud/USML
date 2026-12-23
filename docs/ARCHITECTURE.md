# Architecture

Internal document revision: rev.4. External document version: 0.4.0. Last edited: 2026-12-23T03:05:37+00:00.

```text
source ─ lexer ─ parser ─ build ─ layout ─ scene ─┬─ raster ─ png
                            │        │            ├─ svg
                         styles,   GC UI          ├─ outline (accessibility)
                       components  tokens         └─ JSON (editors)
```

| Module | Job |
| --- | --- |
| `syntax` | The tree, and the messages about it |
| `lexer`, `parser` | Text to tree. They go on after a mistake, so one run shows them all |
| `catalog` | Every element and property. The checker, `usml catalog` and the specification all use it |
| `rows` | Checks live JSON data against a file's columns, and puts it in place |
| `build` | Puts styles, components and rows in place, and settles `when` once the room is known |
| `gcui` | Colors, spacing, corners and breakpoints, generated from `gc.tokens.json` in GC UI |
| `color` | Mixing, contrast and matching inks |
| `fonts`, `fontdata` | Measures and breaks text with the built-in font |
| `layout` | Places every element |
| `scene` | A flat list of seven kinds of shape, the areas that parts which scroll are painted within, the accessibility tree, and the checks on what people will see |
| `raster`, `png`, `svg` | Pixels and files |
| `tidy` | The formatter. It compares every word before and after, and leaves the file alone if anything would change |
| `engine` | The whole path, shared by the command and the web build, and Every Width |
| `main`, `web` | The two ways in |

## Choices

**Written in Codi.** GoreeCloud's First-Party Priority Policy asks for it, and one source gives us a native program and a WebAssembly module that agree to the byte. Codi has no threads, GPU access or foreign calls yet, so 0.1 draws on one CPU core.

**The scene is the boundary.** Everything before it is independent of any platform. A GPU backend, an Android canvas or a printer only has to draw panels, rings, shadows, words and icons.

**The font is built in.** Line breaks have to be the same everywhere, and they depend on exact letter widths. Host fonts will be opt-in.

**Tokens are generated, never copied.** `tools/tokens.codi` reads GC UI's canonical file and records the commit. USML keeps no palette of its own.

**Two passes at most, with a limit.** Widths are settled first and heights second. Parts that fill a height are placed again once that height is known. A work limit stops files that nest this without end.

**Every Width reuses the plan.** A file is read and built once, and then only laid out again for each width. The command tries all 1,281 widths. The workspace tries every twelfth and then finds the exact ends of each range, so it can miss trouble that lasts fewer than twelve points.

## Where USML ends

| Project | Job | Relation |
| --- | --- | --- |
| [Codi](https://github.com/GoreeCloud/codi) | Programming language | USML is written in it. Later, USML actions call Codi code |
| [GC UI](https://github.com/GoreeCloud/gc-ui) | Design system | Decides how things look. USML follows its tokens |
| [InteractiveUI](https://github.com/GoreeCloud/interactive-ui) | Interfaces an AI or a service sends as data, drawn with the host's components | A narrow, safe protocol. It could later use USML as one of its renderers |
| [GoreeMark](https://github.com/GoreeCloud/goreemark) | Writing: notes and documents in Markdown style | A GoreeMark document could become USML to be laid out |

## Workarounds to remove

- `web/cc.sh` adds typed input to Codi's web build, which 0.0.7 still lacks.
- `fonts.codi` puts a throwaway key in each map, because Codi 0.0.6 and 0.0.7 can lose the first whole-number key.
- `tools/assets.py` is Python because Codi can't read font files yet. It only runs when the font or icons change.

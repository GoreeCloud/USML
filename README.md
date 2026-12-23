# USML

**Unified Style and Markup Language. One tree for meaning, words and look.**

USML is GoreeCloud's own language for interfaces and documents. It does the work that HTML and CSS share between them, in one file, with one set of rules. It has its own compiler, its own layout model and its own rendering engine, so nothing in it depends on a browser.

> **Status: 0.1.0-dev.1, a foundation.** It reads USML, checks it, and draws real pages. It can't respond to clicks or typing yet, and the language will change without notice. Don't build a product on it.

![A home server page with a dark banner, a list of services and storage meters, drawn by USML](docs/images/home-server.png)

*Drawn by `usml render` from [one file](examples/home-server.usml), with no browser involved. The same file [on a phone, in the dark theme](docs/images/home-server-phone-dark.png), and [a recipe](docs/images/recipe.png).*

```text
usml 0.1

theme { accent: lagoon }

style quiet { size: support; color: text-soft }

page "Backups" {
  lang: "en"
  pad: 8u
  gap: 4u
  when width < 600 { pad: 4u }

  heading "Everything is backed up" { level: 1 }
  text quiet "Last run finished at 3:12 this morning."
  button "Back up now" { icon: sync; action: start-backup }
}
```

## What is different

- **No cascade.** A property applies where it is written. If it is set twice, the last one wins. `usml why page.usml 12` shows where every value on line 12 came from.
- **`height: fill` always works.** It means the space that is left, at any depth, without naming a height on every parent.
- **`align` names places on the screen.** `align: center middle` means the same in a row, a column and a stack.
- **Colors bring their own ink.** `fill: accent` also picks the text color that belongs on it.
- **Conditions ask about the room an element has.** `when width < 600` is about the element's own space, not the window.
- **Unreadable pages don't compile.** Low contrast, an image without a description or a button without a name is an error. Pages are checked at three widths, in light and dark.
- **The same pixels everywhere.** The native and WebAssembly builds draw identical pictures, and the tests compare them byte for byte.
- **Nothing leaves the machine.** Codi's compiler confirms that the engine has no permission to use a network.

## Try it

You need [Codi](https://github.com/GoreeCloud/codi) and a C compiler. The web build also needs clang and Python 3.

```sh
codi build src/main.codi -o usml
./usml check examples/home-server.usml
./usml render examples/home-server.usml -o home.png --width 390 --theme dark
./usml outline examples/home-server.usml     # what a screen reader meets
./usml why examples/home-server.usml 49      # where each property came from
./usml check examples/mistakes.usml          # what the checker catches
./usml catalog                               # every element and property
CODI=../codi/target/release/codi tests/run.sh
```

## Contents

| Path | Purpose |
| --- | --- |
| `src` | The compiler and engine, in Codi |
| `examples` | Four files, one of them full of mistakes on purpose |
| `web` | The WebAssembly build and a live workspace page |
| `tests` | Test runner and random damage testing |
| `tools` | Generators for the font, icon and token data |

## Documents

- [Specification](docs/SPECIFICATION.md) and [architecture](docs/ARCHITECTURE.md)
- [Roadmap](docs/ROADMAP.md), [features](docs/FEATURES.md) and [objectives](docs/OBJECTIVES.md)
- [Competitive objectives](docs/COMPETITIVE-OBJECTIVES.md), [changes](docs/CHANGELOGS.md), [security](SECURITY.md) and [guidance for coding agents](AGENTS.md)

Tested on Linux x86-64, and as WebAssembly in Node.js 22 and Chrome. Everything else is planned.

## License

[Apache-2.0](LICENSE). The built-in font is Inter, under the [SIL Open Font License](third_party/inter/OFL.txt). See [third-party material](third_party/README.md).

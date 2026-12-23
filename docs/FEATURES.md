# Features

Internal document revision: rev.4. External document version: 0.4.0. Last edited: 2026-12-23T03:05:37+00:00.

Evidence for everything in the first table: `tests/run.sh`, 66 checks, run on Linux x86-64 on 2026-12-22 with Codi 0.0.7.

## Working now

| Feature | Evidence |
| --- | --- |
| One tree for meaning, words and look, with styles, components, slots and conditions | `src/tests.codi` |
| Columns, rows, stacks, grids, wrapping, and `height: fill` at any depth | "height fill always works", "grids and stacks" |
| Conditions on an element's own room | "conditions ask about the room an element has" |
| GC UI colors, spacing, corners, icons and elevation, in light and dark, with five accents or any color | `examples/`, `src/gcui.codi` |
| Matching ink for every fill | "a fill brings its own ink" |
| Repeating over typed rows, with conditions, numbering and an empty state | "repeating over data" |
| Live JSON data in place of sample rows, checked against the file's columns | "live data replaces the sample rows" |
| Tables that size their own columns, and turn into labelled lines when there is no room | "tables" |
| Choices that go under each other when they do not fit | "choices" |
| Important words and links inside a sentence | "text made of parts" |
| Headings with even lines, and no single words left over | "line endings" |
| **Every Width:** the exact widths at which something does not fit | `usml widths`, "Every Width finds the exact point" |
| Painted words never leave their element or touch each other, at 65 widths of each example | "no words leave their element or touch each other" |
| A formatter that keeps comments, lines up data, and never changes meaning | `usml format`, "the formatter" |
| Lists of choices, checkboxes and sliders | "lists of choices, checkboxes and sliders" |
| Navigation with icons, counts and the current place, at the side or along the bottom | "places to go" |
| Parts that scroll, with nothing painted outside them, also in SVG | "parts that scroll" |
| **Secrets stay secret:** the picture, the outline and SVG files never hold the value of a secret field, or its length | "a secret is never given away" |
| Tables that keep their sorting and name each row on a phone | "tables on a phone" |
| A second font for codes and commands | "words break where people expect" |
| Unknown icons are errors | "icons have to exist" |
| Logos and signs drawn in the file, sharp at any size, with colors for light and dark | "pictures" |
| Boards for cards of uneven height | "boards" |
| Titled groups, parts that fold, file pickers, and fields of several lines | "groups and folds", "files, long fields and buttons that stay pressed" |
| Frosted glass, with a true blur of what is behind it | "glass blurs what is behind it" |
| A dark part inside a light page | "a dark part of a light page" |
| 87 icons: GC UI's own 42, and 45 from the Keyline set it ships | `src/icondata.codi` |
| Three real screens, rebuilt from their source: Overview, Contacts and Memos | `examples/rebuilt` |
| New designs in GC UI for Contacts, Memos, Tasks and Vault | `examples/screens` |
| A complete settings screen in the shape GoreeCloud apps share | `examples/settings.usml` |
| 31 kinds of message, with suggestions for slips and for habits from CSS | `examples/mistakes.usml` |
| Checks at three widths and in both themes with one command | `usml check` |
| Where every value came from | `usml why` |
| The page as assistive technology meets it | `usml outline`, `tests/home-server.outline` |
| Anti-aliased text, icons, corners and shadows, as PNG or SVG | `usml render` |
| Native and web builds with identical pixels | `web/parity.mjs` |
| Damaged files are refused without a crash or a hang | `tests/damage.py` |
| No permission to use a network, confirmed by Codi's compiler | `codi permissions src/main.codi` |
| Live workspace: editor, page, inspector and one-tap fixes | `web/workspace` |

## Signature features, planned

| Feature | What it does | Phase |
| --- | --- | --- |
| Explain | Click anything and read, in a sentence, why it looks that way and what would change it | 2 |
| Honest previews | Shows a page as seen with low vision, color blindness, large text or slow motion, before it ships | 3 |
| Design contracts | A component states what must stay true, such as "the price is never cut off", and a change that breaks it fails | 3 |
| Time travel | Steps backward through state and layout to the moment something went wrong | 5 |
| Two-way editing | Dragging on the page rewrites the source the way a person would have | 5 |
| Signed pages | A packaged page carries its fonts, pictures, permissions and a signature | 6 |
| Import from HTML and CSS | Turns an existing page into a USML draft, and lists what it could not carry over | 6 |

## Planned

Charts, photos, translations, right-to-left layout, text shaping for every script, state, Codi actions, text entry, scrolling by hand, motion, language server, GPU drawing, and hosts for Android, Windows, macOS, iOS, TV and watch.

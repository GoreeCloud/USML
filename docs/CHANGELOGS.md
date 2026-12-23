# Changes

Internal document revision: rev.4. External document version: 0.4.0. Last edited: 2026-12-23T03:05:37+00:00.

## 0.4.0-dev.1, 2026-12-22

Not released. Older files still work. Everything here was needed to describe Contacts and Memos.

- Added `picture`, for logos and signs drawn in the file, and `image` now shows them
- Added `group`, `fold` and `file`, and `flow: board` for cards of uneven height
- Added `rows` for fields of several lines, and `strike`
- Buttons can stay pressed with `on`, and say whether what they open is showing with `open`
- A button with a set width puts a long label on more lines. Before, it was cut short
- A `text` can be `decorative`, and a `destination` or `item` can be `disabled`
- Fixed rows that came out too wide when one part had a least width and another a greatest width
- Fixed text that stayed at the start of a centered column
- Fixed large text that stayed semibold with `weight: regular`
- Added `material`, with GC UI's frosted glass, and `appearance` for a dark part of a light page
- Added `size: overline`, for small titles set wide, and dividers that stand between columns
- Added 45 icons from the Keyline set that GC UI ships
- Headings are bolder, as in GC UI. A chosen item has an edge as well as a color, and a pressed button has a filled icon
- Added new designs in GC UI for Contacts, Memos, Tasks and Vault. The copies of today's apps moved to `examples/rebuilt`
- Took the boxed cards out of the home server and settings samples, because GC UI does not allow them

## 0.3.0-dev.1, 2026-12-22

Not released. Files that say `usml 0.1` or `usml 0.2` still work. Everything here was needed to describe the Overview, Tasks and Vault screens.

- Added `select`, `checkbox`, `slider` and `destination`
- Added `scroll`, `secret`, `font: mono`, `current`, `count`, `range`, `announce`, and `names-row` and `sort` for tables
- Added icons on `text` and `field`, and `weight` on `button`
- On a narrow screen, tables can name each row and keep the headings that sort. They also change shape before most cells break over several lines
- A `select` can get as narrow as its longest word, and a `field` as narrow as 120 points
- A button that shows only an icon is now a circle of 44 points. Before, it was 68.5 points wide
- An icon that GC UI does not have is now an error. Before, nothing was drawn and nothing was said. `usml catalog` lists the icons
- A message about an unknown accent now points at its line
- Fixed badges that were hard to read on a chosen row
- Fixed text that could be broken inside a word to avoid a short last line
- Added three screens to the examples and the workspace, and a choice of page to the workspace

## 0.2.0-dev.1, 2026-12-22

Not released. Files that say `usml 0.1` still work.

- Added `data` and `each`, with conditions, numbering and `else` for empty lists
- Added live JSON data with `--data`, checked against the columns in the file
- Added `table`, `choice`, and `text` made of parts with `strong` and `link`
- Added Every Width, as `usml widths` and in the workspace
- Added `usml format`
- Headings of several lines are balanced, and other text no longer ends in a single word when that can be avoided
- An element in the wrong place is now an error. Before, elements inside a button or a text were ignored without a word
- Labels on switches go on to more lines, and a label that is cut short anywhere now counts as not fitting
- An `item` outside a list now gets a warning
- Fixed a false warning about icons smaller than 24 points
- Tested with Codi 0.0.7

## 0.1.0-dev.1, 2026-12-22

The first version. Not released.

- Language 0.1: pages, elements, styles, components with slots, themes, and conditions on an element's own room
- A checker for mistakes, contrast, names, headings, touch size and overflow, at three widths and in both themes
- A layout engine, rasterizer, and PNG and SVG output, written in Codi
- The commands `check`, `render`, `outline`, `why` and `catalog`
- A WebAssembly build that draws the same pixels, and a live workspace page

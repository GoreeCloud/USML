# Changes

Internal document revision: rev.2. External document version: 0.2.0. Last edited: 2026-12-23T01:21:54+00:00.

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

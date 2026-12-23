# Competitive objectives

Internal document revision: rev.4. External document version: 0.4.0. Last edited: 2026-12-23T03:05:37+00:00.

What people say is wrong with today's options, and what USML has to do about it. "Done" means the test suite covers it.

| Complaint | Source | USML's answer | State |
| --- | --- | --- | --- |
| Making things fill the available height is the hardest part of sizing in CSS | [State of CSS 2026, read by Patrick Brosset](https://patrickbrosset.com/articles/2026-08-07-state-of-css-2026/) | `height: fill` works at any depth | Done |
| Choosing between Grid and Flexbox is confusing, and alignment is hard to remember | Same | One `flow` property, and one `align` that names places on the screen | Done |
| Too many layout systems, properties and units | Same | One layout model, 54 properties, three units | Done |
| Contrast has to be checked by hand and breaks when colors change | Same | Contrast is a compile error, and fills choose their ink | Done |
| Light and dark themes are hard | Same | Every theme color has both values, and both are checked | Done |
| Browsers behave differently, the largest complaint overall | Same | One engine and one font, with identical pixels in the tests | Done for native and web |
| A value is overridden and nobody knows from where | Common experience, not sourced | No cascade, and `usml why` | Done |
| Nobody knows at which width a layout breaks until someone sees it | Common experience, not sourced | Every Width finds the exact range | Done |
| Wide tables break small screens | Common experience, not sourced | Tables turn into labelled lines by themselves | Done |
| Animating to an automatic height is hard | State of CSS 2026 | Motion between any two layouts | Phase 3 |

## Other projects worth learning from

| Project | What it does well | Why it is not the answer here |
| --- | --- | --- |
| [Slint](https://github.com/slint-ui/slint) | A typed UI language compiled ahead of time, with a language server and live preview | Its choices are a GPL, royalty-free or paid license, and its design system is its own |
| [QML](https://doc.qt.io/qt-6/qtqml-index.html) | Mature and fast on many devices | It is tied to Qt, and [its rivals point out](https://slint.dev/alternative-to-qt) that mistakes in bindings can surface only while running |
| [Blitz](https://github.com/DioxusLabs/blitz) | A small, modular engine outside the browser | It renders HTML and CSS, which USML sets out to replace. It calls itself pre-alpha |
| [Parley](https://github.com/linebender/parley), [Vello](https://github.com/linebender/vello) | Text layout and GPU drawing under open licenses | They are parts, not competitors. Worth evaluating for phases 2 and 4 |

No code from any of these projects is used.

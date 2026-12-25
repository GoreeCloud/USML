# Roadmap

Internal document revision: rev.5. External document version: 0.4.0. Last edited: 2026-12-25T09:41:36+00:00.

Phases end when a gate passes, not on a date. Phases 2 and 3 are the hard ones: input, text editing and accessibility are most of what a browser engine does well.

| Phase | What gets built | Gate |
| --- | --- | --- |
| 1. Foundation | Language 0.1, checker, layout, rasterizer, command, web build | All checks pass locally and in hosted CI, and native and web pixels are identical |
| 2. A language for real screens (current) | Built: repeating over data, live data, tables, choices, styled words inside text, balanced lines, Every Width, a formatter, and in 0.3 select, checkbox, slider, navigation, scrolling parts, secret fields and sortable tables, and in 0.4 pictures, boards, groups, folds and file pickers. Still to build: photos, translations, right-to-left layout | Three existing GoreeCloud screens are described in USML with no workaround, and their owner prefers them |
| 3. Interaction | State, bindings, Codi actions, focus, keyboard, text entry, scrolling, motion with reduced-motion support | A form is completed on Linux with only a keyboard, and again with only a screen reader |
| 4. Native window on Linux | Windowing, GPU drawing, system fonts, full text shaping, accessibility through the platform's own interface | One non-critical app runs beside the version it would replace and does the same work, every difference is explained, and the way back is tested. No fixed number of days |
| 5. Codi IDE | Language server, live page, visual editing, checks across widths and themes, Codi beside USML | USML and Codi are developed in it, and every task of that work can be done there. No fixed number of days |
| 6. Android and web hosts | Android view, browser host, tablets and foldables, offline packages | Accessibility and touch checks pass on real devices |
| 7. More platforms | Windows, macOS, iOS, TV, watch, print | One source passes the shared conformance tests on each |
| 8. 1.0 | Frozen language, public conformance suite, security review, compatibility promise | A second, independent reader of the specification passes the suite |

## Next actions

1. Finish phase 2's gate: I look at the new designs below and say what to change.
2. Remove both Codi workarounds once [issue 9](https://github.com/GoreeCloud/codi/issues/9) and [issue 10](https://github.com/GoreeCloud/codi/issues/10) are fixed.
3. Design translations, right-to-left layout and photos.
4. Decide text shaping. The recommendation is to use HarfBuzz, a proven library, through Codi's planned C interface, and not to write our own.
5. Measure layout and drawing on a low-end phone before adding a GPU backend.

Phase 1's gate passed on December 22, 2026: every check passed locally and in hosted CI.

## Phase 2's gate, screen by screen

| Screen | Rebuilt from | In USML | Do I prefer it? |
| --- | --- | --- | --- |
| Overview | `GoreeCloud/overview` `27754d0` | `examples/rebuilt/overview.usml` | Yes, December 22, 2026 |
| Contacts: directory, sign in, edit | `GoreeCloud/contacts` `c896866` | `examples/rebuilt/contacts.usml` | Not decided yet |
| Memos | `GoreeCloud/memos` `9369959` | `examples/rebuilt/memos.usml` | Not decided yet |

These three copy the apps as they look today, to show that USML can. They are not how the apps should look: I asked for interfaces that look much better and more like GoreeCloud UI. The new designs are below.

## New designs in GC UI

| App | What the screen is about | File |
| --- | --- | --- |
| Contacts | One person at a time, large, beside a list you can run a thumb down | `examples/screens/contacts.usml` |
| Memos | A board of colored sheets, with a bar of glass that is always ready for the next thought | `examples/screens/memos.usml` |
| Tasks | The day, running down the page: when on the left, what on the right | `examples/screens/tasks.usml` |
| Vault | Calm records on a light page, and a dark, guarded part where Vault itself speaks | `examples/screens/vault.usml` |

They follow GC UI's written rules: no boxed cards, floating navigation, glass only on what floats, flat lists with thin rules, 44-point targets, and a color of its own for each app. The sheets in Memos are the exception GC UI allows, because each one is a separate thing that people move, color and throw away. The apps don't look like this yet, and I have not accepted these designs. The mark in Contacts is the official one. Tasks, Vault and Memos have no official icon in these screens.

## How the copies compare

Each screen was compared with the running app, using the same invented data. The bundled React was 19.2.8, not the exact version each app pins, because packages could not be downloaded.

- **Texts:** every text on the real pages is there, with these exceptions. Overview has no "Skip to content" link, and choices inside closed lists were not compared. In Contacts, the character ★ became a picture described as "Favorite". In Memos, ▾ became an open or closed state.
- **Heights at 1200 and 390 points, real and USML:** Overview 1,949 and 1,907, 2,845 and 2,880. Contacts directory 1,232 and 1,192, 2,046 and 1,940. Contacts editor 2,686 and 2,887, 2,828 and 2,872. Memos 1,786 and 1,447, 2,438 and 2,624.
- **On purpose:** everything that can be pressed is at least 44 points, so small buttons and checklists are larger. File pickers show an icon in place of the browser's own button. A group's title sits inside its frame, not on it. Memos puts each card in the shortest column, which fills the page better.
- **Colors:** Contacts uses an older copy of GC UI with bluer grays. Memos does not use GC UI yet. USML uses the current GC UI for both.
- **Not carried over:** the wide letter spacing of small capital titles in Contacts, its side panel that stays in view while scrolling, and what a browser needs to offer saved user names. The last two belong to phase 3.

An earlier version of this page said GC UI has no icons for an inbox, a star, a heart, a key and copying. That was wrong. Its own 42 don't include them, but the Keyline set it ships does, and USML now uses that.

## What stays true along the way

- USML does not replace the UI frameworks approved in the GoreeCloud Directive until a gate above says it can. Existing products are not rewritten.
- An app drawn on a canvas in a browser gives up things the browser does for free: find in page, selecting text, translation, reader mode and search engines. Phase 6 has to give each of these back, or public websites should stay with HTML. An export to HTML is worth considering for exactly that case.
- Every phase keeps the engine free of network access.

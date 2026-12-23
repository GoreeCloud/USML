# Roadmap

Internal document revision: rev.3. External document version: 0.3.0. Last edited: 2026-12-23T01:48:13+00:00.

Phases end when a gate passes, not on a date. Phases 2 and 3 are the hard ones: input, text editing and accessibility are most of what a browser engine does well.

| Phase | What gets built | Gate |
| --- | --- | --- |
| 1. Foundation | Language 0.1, checker, layout, rasterizer, command, web build | All checks pass locally and in hosted CI, and native and web pixels are identical |
| 2. A language for real screens (current) | Built: repeating over data, live data, tables, choices, styled words inside text, balanced lines, Every Width, a formatter, and in 0.3 select, checkbox, slider, navigation, scrolling parts, secret fields and sortable tables. Still to build: packaged pictures, translations, right-to-left layout | Three existing GoreeCloud screens are described in USML with no workaround, and their owner prefers them |
| 3. Interaction | State, bindings, Codi actions, focus, keyboard, text entry, scrolling, motion with reduced-motion support | A form is completed on Linux with only a keyboard, and again with only a screen reader |
| 4. Native window on Linux | Windowing, GPU drawing, system fonts, full text shaping, accessibility through the platform's own interface | One non-critical app runs for 30 days beside the version it would replace |
| 5. Codi IDE | Language server, live page, visual editing, checks across widths and themes, Codi beside USML | USML and Codi are developed in it every day for a month |
| 6. Android and web hosts | Android view, browser host, tablets and foldables, offline packages | Accessibility and touch checks pass on real devices |
| 7. More platforms | Windows, macOS, iOS, TV, watch, print | One source passes the shared conformance tests on each |
| 8. 1.0 | Frozen language, public conformance suite, security review, compatibility promise | A second, independent reader of the specification passes the suite |

## Next actions

1. Open and merge the pull request, and require the `test` check on `main`. Phase 1's gate needs hosted checks, which have not run.
2. Remove both Codi workarounds once Codi supports what they stand in for.
3. Finish phase 2's gate. One of the three existing screens is done; see below. Contacts and Memos also have real interfaces, and I recommend them for the other two.
4. Design packaged pictures, translations and right-to-left layout.
5. Decide text shaping. The recommendation is to use HarfBuzz, a proven library, through Codi's planned C interface, and not to write our own.
6. Measure layout and drawing on a low-end phone before adding a GPU backend.

## Phase 2's gate, screen by screen

| Screen | Is there an interface today? | In USML | Counts toward the gate |
| --- | --- | --- | --- |
| Overview | Yes, at `GoreeCloud/overview` `27754d0` | `examples/screens/overview.usml` | Yes, once I have looked at it and prefer it |
| Tasks | No. The repository holds backend code and a written plan | A first design, `examples/screens/tasks.usml` | No |
| Vault | No, the same | First designs, `examples/screens/vault.usml` | No |

How Overview compares, with the same sample data: every text on the real page is there, except the "Skip to content" link and the four closed choices in its list. At 1200 points the page is 1,907 points tall and the real one 1,949. At 390 they are 2,880 and 2,845. USML uses GC UI icons where Overview uses the characters `!`, `?`, `×` and `✓`.

What the three screens showed that GC UI does not have yet: icons for an inbox, a star, a heart, a key and copying. The designs use the nearest icon.

## What stays true along the way

- USML does not replace the UI frameworks approved in the GoreeCloud Directive until a gate above says it can. Existing products are not rewritten.
- An app drawn on a canvas in a browser gives up things the browser does for free: find in page, selecting text, translation, reader mode and search engines. Phase 6 has to give each of these back, or public websites should stay with HTML. An export to HTML is worth considering for exactly that case.
- Every phase keeps the engine free of network access.

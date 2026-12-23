# Roadmap

Internal document revision: rev.1. External document version: 0.1.0. Last edited: 2026-12-23T00:58:00+00:00.

Phases end when a gate passes, not on a date. Phases 2 and 3 are the hard ones: input, text editing and accessibility are most of what a browser engine does well.

| Phase | What gets built | Gate |
| --- | --- | --- |
| 1. Foundation (current) | Language 0.1, checker, layout, rasterizer, command, web build | All checks pass locally and in hosted CI, and native and web pixels are identical |
| 2. A language for real screens | Repeating over data, tables, styled words inside text, packaged pictures, translations, right-to-left layout, a formatter | Three existing GoreeCloud screens are described in USML with no workaround, and their owner prefers them |
| 3. Interaction | State, bindings, Codi actions, focus, keyboard, text entry, scrolling, motion with reduced-motion support | A form is completed on Linux with only a keyboard, and again with only a screen reader |
| 4. Native window on Linux | Windowing, GPU drawing, system fonts, full text shaping, accessibility through the platform's own interface | One non-critical app runs for 30 days beside the version it would replace |
| 5. Codi IDE | Language server, live page, visual editing, checks across widths and themes, Codi beside USML | USML and Codi are developed in it every day for a month |
| 6. Android and web hosts | Android view, browser host, tablets and foldables, offline packages | Accessibility and touch checks pass on real devices |
| 7. More platforms | Windows, macOS, iOS, TV, watch, print | One source passes the shared conformance tests on each |
| 8. 1.0 | Frozen language, public conformance suite, security review, compatibility promise | A second, independent reader of the specification passes the suite |

## Next actions

1. Merge the foundation and require the `test` check on `main`.
2. Remove both Codi workarounds once Codi supports what they stand in for.
3. Design repeating over data and styled words, and try them on a GC UI settings screen.
4. Decide text shaping. The recommendation is to use HarfBuzz, a proven library, through Codi's planned C interface, and not to write our own.
5. Measure layout and drawing on a low-end phone before adding a GPU backend.

## What stays true along the way

- USML does not replace the UI frameworks approved in the GoreeCloud Directive until a gate above says it can. Existing products are not rewritten.
- An app drawn on a canvas in a browser gives up things the browser does for free: find in page, selecting text, translation, reader mode and search engines. Phase 6 has to give each of these back, or public websites should stay with HTML. An export to HTML is worth considering for exactly that case.
- Every phase keeps the engine free of network access.

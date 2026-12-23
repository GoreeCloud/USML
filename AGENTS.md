# Working on USML

- Run `tests/run.sh` before every commit. All checks must pass.
- The implementation language is Codi. If Codi lacks something, record the gap in GoreeCloud/codi and keep the workaround small and listed in `docs/ARCHITECTURE.md`.
- `src/fontdata.codi`, `src/icondata.codi` and `src/gcui.codi` are generated. Change the generators in `tools`, not the files.
- A new element or property goes in `src/catalog.codi`, `docs/SPECIFICATION.md` and `src/tests.codi`, in the same change.
- Never let one word mean two things depending on what is defined elsewhere. That is the mistake USML exists to avoid.
- An error message says what is wrong in plain words, and then what to do.
- GC UI decides how things look. Don't add a color, size or component style that GC UI does not have.
- The engine must stay free of network access, and the web build of file access.
- Look at the picture. A passing test does not show that a page looks right.
- Before drawing a screen, read `docs/DESIGN_LANGUAGE.md` and `docs/VISUAL_QUALITY.md` in GoreeCloud/gc-ui. No boxed cards, navigation floats, and glass is only for what floats. `examples/screens` shows how.
- Never describe a planned feature as working. Update `docs/` in the same change.

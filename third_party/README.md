# Third-party material

| Material | Where it is | License | Changes |
| --- | --- | --- | --- |
| [Inter 4.0](https://github.com/rsms/inter): outlines and widths of 338 characters from Inter Regular, Inter SemiBold and Inter Display SemiBold | `src/fontdata.codi` | [SIL Open Font License 1.1](inter/OFL.txt) | Converted to Codi text by `tools/assets.py` and rounded to 2000 units per em. Kerning is not included |
| [Liberation Mono 2](https://github.com/liberationfonts/liberation-fonts): outlines and widths of the same characters from the regular face | `src/fontdata.codi`, as `MONO` | [SIL Open Font License 1.1](liberation-mono/OFL.txt) | Converted in the same way. Its curves are written as cubic instead of quadratic |

The icons in `src/icondata.codi` and the colors and sizes in `src/gcui.codi` come from [GoreeCloud UI](https://github.com/GoreeCloud/gc-ui), which is our own work under the MIT license.

USML has no other dependencies. Building it needs [Codi](https://github.com/GoreeCloud/codi) and a C compiler.

# Security and privacy

Internal document revision: rev.1. External document version: 0.1.0. Last edited: 2026-12-23T00:58:00+00:00.

USML is in early development and has had no security review.

- A USML file is data. It can't run code, read files or reach a network.
- The command reads the file you name and writes only the file after `-o`. The web build can do neither. `codi permissions` shows this, and the test suite checks it.
- These are compile-time guarantees from the Codi compiler, not a sandbox.
- A field with `secret: yes` never gives its value or length to the picture, the outline or an SVG file. The value is still in the source and in `usml why`, so don't write real secrets in a USML file.
- Damaged and oversized files have to be refused without a crash or a hang. `tests/damage.py` checks this with random damage. Element, nesting, number and layout-work limits stop files built to waste time.
- Text from a file is escaped in SVG output. Programs that show USML's messages in a web page must escape them too.
- There is no telemetry, account or update check.

To report a problem privately, use "Report a vulnerability" under the Security tab of this repository. If that is not available, open an issue without details and ask for a private channel.

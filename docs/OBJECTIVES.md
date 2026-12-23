# Objectives

Internal document revision: rev.4. External document version: 0.4.0. Last edited: 2026-12-23T03:05:37+00:00.

## Purpose

I want one language for everything GoreeCloud shows on a screen or prints on a page, owned by us from the source text to the pixel. HTML and CSS have carried the web for thirty years, but they are two languages with two sets of rules, and the engines that run them are far too large for one person to own or understand. USML should stay small enough to understand completely.

## Decisions, December 22, 2026

1. USML is an independent, first-party language. It is not a dialect of HTML or CSS, and it does not compile to them.
2. GC UI is its official design system. USML has no look of its own.
3. Codi is its flagship development environment. The Codi programming language keeps its name and purpose; the editor is recorded as **Codi IDE**, so the two are never confused. Reviewed the same day without a change, so this name stays unless I say otherwise.
4. The compiler and engine are written in the Codi language.
5. Rendering is native from the first version. There is no HTML stage to remove later.
6. USML files are data. They can't run code or reach a network.

## What success looks like

| Outcome | Measure |
| --- | --- |
| It is easier to predict | People who know CSS say correctly what a USML layout will do, more often than for the same layout in CSS |
| It is more accessible by default | Pages by first-time authors have fewer WCAG failures than their HTML versions |
| It is the same everywhere | One conformance suite, with matching results on every platform |
| It is ours | It builds offline from source, and every dependency is recorded |
| It is fast | A settings screen is laid out and drawn within one frame on a low-end phone |

None of these has been measured yet.

## Not objectives

Replacing the public web, running JavaScript, supporting every CSS feature, or styling pages that exist today.

## The name

In the United States, USML is widely known as the [United States Munitions List](https://www.law.cornell.edu/wex/united_states_munitions_list). There is no technical conflict, but web searches for "USML" will mostly find export law, and some workplace filters may react to the word. The question was raised on December 22, 2026, and I continued without changing the name, so USML stays for now. It should be written "USML language" in titles, and looked at once more before the first release, while changing it is still cheap. No trademark search has been done.

---
title = "Pooka 0.7.0 checks its own examples"
date = "2026-12-21"
summary = "Pooka 0.7.0 runs the examples in your docs, follows Hex approvals to the end, remembers your Hex key, and makes editor checks several times faster."
listSummary = "Checked doc examples, Hex approvals, a saved key and a faster editor."
readingTime = "2 min read"
author = "Peregrine Finch"
authorRole = "Release notes"
download = { "url" = "https://github.com/pooka-lang/pooka/releases/tag/v0.7.0", "label" = "Download 0.7.0" }
news_kind = "release"
layout = "post"
permalink = "/news/pooka-0-7-0/"
---

Pooka 0.7.0 is out. This month I published a lot of small libraries, and most of this release came from the bits of that work that kept getting in the way.

## Examples that still run

Every library I write shows complete programs in its README and doc comments, and every one of them had a little script to check those programs still worked. Four of them had nearly the same script. Now the compiler does it:

```sh
pooka docs --check
```

It finds each fenced `pooka` block that declares a module and a `main()`, in the README, the extra documentation pages and your doc comments. It builds them together against your package, then runs each one. When one fails, it tells you the file and the line the reader would copy from. A snippet without a module and `main()` is left alone.

Some examples can't run on their own, like a server or a program that needs generated code first. Fence those `pooka no_run` to build them without running them, or `pooka ignore` to skip them. Anything still running after ten seconds is stopped and reported. On `pooka_otp`, all 69 examples run in about nine seconds. [Checking examples](/docs/cli/#checking-examples) has the details.

## Publishing, with less waiting around

Since November, Hex holds releases published with an API key until an owner approves them. New public packages have this on by default, so every release I published this month waited for me in the Hex dashboard. Pooka 0.7.0 tells you why a release was held and when the hold expires. `pooka publish --wait` keeps the command running until the release is approved, rejected or expired, the same way `mix hex.publish --wait` does.

If you type your Hex key at the prompt, Pooka now offers to keep it for next time, encrypted with a local password. After that, a publish asks only for the password. `HEX_API_KEY` still comes first, and `pooka publish --forget-key` removes the saved key. [Saving the key](/docs/publishing/#saving-the-key) explains where it lives.

## A faster editor

The language server used to check the whole project again after every keystroke pause, dependencies included. Now it keeps each module's types between checks and reuses them while the module's source and the interfaces it imports are unchanged. An edit only rechecks the modules it can affect.

| Jinks, one editor session | Pooka 0.6.0 | Pooka 0.7.0 |
| --- | ---: | ---: |
| Edit a function body | 2.9 s | 0.36 s |
| Check again, nothing changed | 3.2 s | 0.43 s |

These are three-run timings on the same machine, and the diagnostics matched exactly. A change to a public signature still rechecks every module that imports it.

## In the standard library

`pooka_stdlib` 0.7.0 adds `pooka/resource`. It reads bytes or UTF-8 text from your package's `priv/` folder, and works the same with `pooka run`, in a shipment, and in an escript you've copied somewhere else.

[Download Pooka 0.7.0](https://github.com/pooka-lang/pooka/releases/tag/v0.7.0)

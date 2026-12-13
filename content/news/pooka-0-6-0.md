---
title = "Pooka 0.6.0 builds faster"
date = "2026-12-13"
summary = "Pooka 0.6.0 cuts clean and one-file build times by about half on our independent-module benchmark."
listSummary = "Clean and one-file builds take about half as long."
readingTime = "1 min read"
author = "Peregrine Finch"
authorRole = "Release notes"
download = { "url" = "https://github.com/pooka-lang/pooka/releases/tag/v0.6.0", "label" = "Download 0.6.0" }
news_kind = "release"
layout = "post"
permalink = "/news/pooka-0-6-0/"
---

Pooka 0.6.0 is out. I spent this round making the compiler do less work. It reuses source bytes it has already read, shares built-in type information across a module, and overlaps cache writes and checks with other build work.

| Build | Pooka 0.5.0 | Pooka 0.6.0 |
| --- | ---: | ---: |
| Clean | 2.245 s | 1.076 s |
| Unchanged | 527 ms | 411 ms |
| One file edited | 1.634 s | 764 ms |

These are medians from 11 paired runs of the two published releases on the same machine, using 100 independent modules and an entry module. Clean builds and one-file rebuilds took about half as long. Every edit rebuilt one module. A separate run during development came in under one second, and this release comparison put the clean median just above it.

There are a couple of small fixes too. `pooka check` can report more than one problem in a file after a parse error, and the editor no longer marks a missing import as unused.

[Download Pooka 0.6.0](https://github.com/pooka-lang/pooka/releases/tag/v0.6.0)

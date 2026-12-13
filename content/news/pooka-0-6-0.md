---
title = "Pooka 0.6.0 under a second"
date = "2026-12-13"
summary = "A faster compiler, with clean builds under one second on our independent-module benchmark."
listSummary = "Clean builds under one second on the independent-module benchmark."
readingTime = "1 min read"
author = "Peregrine Finch"
authorRole = "Release notes"
download = { "url" = "https://github.com/pooka-lang/pooka/releases/tag/v0.6.0", "label" = "Download 0.6.0" }
news_kind = "release"
layout = "post"
permalink = "/news/pooka-0-6-0/"
---

Pooka 0.6.0 is out. I spent this round making the compiler do less work. It reuses source bytes it has already read, shares built-in type information across a module, and overlaps cache writes and checks with other build work.

| Build | Before | With the changes |
| --- | ---: | ---: |
| Clean | 977 ms | 845 ms |
| Unchanged | 307 ms | 308 ms |
| One file edited | 641 ms | 582 ms |

These are medians from 11 paired runs on the same machine, using 100 independent modules and an entry module. The baseline was the compiler before the last two optimization changes. In that run, all 11 clean builds with the changes stayed under one second. Every edit rebuilt one module.

There are a couple of small fixes too. `pooka check` can report more than one problem in a file after a parse error, and the editor no longer marks a missing import as unused.

[Download Pooka 0.6.0](https://github.com/pooka-lang/pooka/releases/tag/v0.6.0)

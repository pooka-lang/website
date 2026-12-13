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

Pooka 0.6.0 is out. I spent this release looking at the time between typing `pooka build` and getting my prompt back. A lot of it came down to small jobs the compiler was doing twice, or doing one at a time when they could run together.

## Less to do on a clean build

The compiler reads source files to fingerprint the build inputs. It now hands those same bytes to the source checker. Type inference shares built-in type schemes across the functions in a module, and the backend decodes the generated forms once for both the compiler and the saved artifact.

Some of the file work now overlaps with other build steps. The compiler stages independent module artifacts in parallel on a cold build, writes syntax caches in the background, and checks inputs and outputs concurrently before saving the final build stamp. It still checks that the inputs match before making the build reusable.

## What it saved

| Build | Pooka 0.5.0 | Pooka 0.6.0 |
| --- | ---: | ---: |
| Clean | 2.245 s | 1.076 s |
| Unchanged | 527 ms | 411 ms |
| One file edited | 1.634 s | 764 ms |

These are medians from 11 paired runs of the two published releases on the same machine, using 100 independent modules and an entry module. Clean builds and one-file rebuilds took about half as long. Every edit rebuilt one module. A separate run during development came in under one second, and this release comparison put the clean median just above it.

The one-file case changes a function body while keeping its public type the same. That's the sort of edit I make often. The compiler can reuse the other modules, so there’s less work between saving the file and trying it again.

## A clearer check

If a file has two unrelated parse errors, `pooka check` can now recover after the first one and report the second in the same run. The editor also drops the unused-import warning for a module it couldn't find. There's already an error on that import, and fixing that is the useful part.

Hex resolution is a little quieter on bad days too. When a registry request fails, Pooka reports that failure directly. It still tries older versions when the dependency constraints actually conflict.

[Download Pooka 0.6.0](https://github.com/pooka-lang/pooka/releases/tag/v0.6.0)

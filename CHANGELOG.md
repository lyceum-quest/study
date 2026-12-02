# Changelog

What's new in Lyceum Study (study.lyceum.quest). The app shows this under What's new, without the Internal sections.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions are release dates.

## [Unreleased]

<!-- release draft (Archeion's changelog.roc): what changed since release-2026.11.04. Describe it in the entries below, in reader language (Internal for the rest), then delete this comment.
Lyceum Editions:
- Gospel of Luke: 132 -> 1149 passages
Commits:
- 29109db data: pin Archeion preload-v2026.12.02.2
- 106e0f8 changelog: refresh the release draft
- a133d63 data: pin Archeion preload-v2026.12.02
- a4cdd5c feat: reading counts toward known words, Know it buttons, and 95% and 98% side by side
- 2bfe097 fix: say what was learned on the goal page only when there is some
- e45c1d9 feat: learned words, two weeks to known, and plans by learning time
- 48ed2ac docs: reading goals in the changelog
- 8ea4911 feat: dated reading goals on the Today panel
- 53dd4a7 feat: a word's status on its page, and marking a word you already know
- 11f7585 feat: count words known and learning by durable recall on the Progress page
- b83e514 feat: reading goal page, and each work's coverage and an easiest-first sort in the library
- b95849b feat: store and sync reading goals and words marked known
- 767a69b feat: reading coverage, known words and pace in packages/study/Reading.roc
- 9aad7fc feat: move to roc-signals 0.6.0
- b4b0d5c feat: move to roc-signals 0.5.0
- 6999ca7 fix: check the pinned runtime where build-signals now writes it
- 081812a fix: point workaround comments at the filed roc-signals and Roc issues
- 5b23a3a docs: staging is the one shared preview
- 60b1855 fix: point workaround comments at the reorganized roc-issues entries
- 58f7843 docs: describe the roc-signals app, its build, and its preview in place of the Elm app
- f0be74a feat: serve the roc-signals app and remove the Elm app
- 3b3f5b0 feat: show the last downloaded work from IndexedDB while it downloads again
- 69995a1 feat: sign in to the Lyceum account and sync progress in roc-signals
- 29e6ac9 feat: port the reader, Today, word, Progress, Settings and What's new pages to roc-signals
- 0d1bdec feat: port the study workspace and the app's routes to roc-signals
- 01a6ab0 feat: port the full corpus model and study drafts to Roc
- 0491bb1 feat: port account and sync logic to Roc
- 61256e4 feat: port word cards and today's plan to Roc
- a576f97 feat: port the changelog and morphology tags to Roc
- 58dced7 feat: port the URL routes to Roc
- 55bd68e feat: port the library page to roc-signals
- 2b6c7ca feat: port the review screen to roc-signals
- aa0e839 docs: allow Roc application code and the roc-signals runtime
- dc1f9dd test: check the Roc FSRS port against the reference fixtures
- 3c71cb3 feat: port the FSRS scheduler to Roc
- 62d206c feat: port the FSRS math helpers to Roc
- 9aa50d1 chore: add a Kai environment with the Roc nightly roc-signals tracks
-->

### Added

- Reading goals. Each work in the library shows how much of it you can read: the share of its running words you know
  and have learned, and how many words you still need to learn to reach your goal. The goal is 95% by default, which
  most readers need to follow a text with help; 98% means reading on your own. A work's Reading goal page explains these thresholds,
  lets you set your goal, and works out either when you'll have learned the words it needs from the number of new
  words you learn a day, or the words a day you need to learn them by a date you pick. It starts from your own pace
  after three days of study. It also lists the most frequent words to learn next.
- "Easiest first" sorts the library by how much of each work you can read already.
- Goals with a date appear on the Today panel.
- A word is learned once you've given its meaning right on two different days without missing it since, and known
  once two of those right answers are at least two weeks apart. Each word's page shows where you are with it, and you
  can mark a word you already know.
- Reading counts toward knowing a word: every word of a passage you grade, other than those you mark missed or
  reveal, counts as a right answer that day, so common words you never trip on stop showing as words to learn. The
  words to learn next each have a Know it button, and a work's goal page shows what both 95% and 98% would take at
  your pace.

### Changed

- Progress counts words known, learned and still being learned by these definitions.

## [2026-11-04]

### Added

- The Gospel of Luke continues through chapter 2 (2:1-52), with prose translations and word-by-word glosses. These
  new passages have no literal translation yet.

### Fixed

- Grading the last passage of a work no longer brings the same passage back; it says you have finished the work.

### Internal

- Builds with Kai 0.0.10.

## [2026-10-21]

### Added

- A Support link in the menu, to support Lyceum on lyceum.quest.
- When you finish today's study, "Learn more" goes on to the next passages you haven't seen, and the finish screen links to your progress.

### Fixed

- Going on past today's study no longer stops the passages you just rated from coming back when they're due.

## [2026-10-20]

### Added

- The complete Epistle to the Romans (all 16 chapters) and Plato's Crito (the whole dialogue), for reading and study.
- Sync your progress across devices through your Lyceum account (for supporters).
- Passage cards replay your earlier attempts at a passage.
- This What's new page.

### Changed

- Aristos is now called Lyceum Study.
- A new look, matching Lyceum: Crimson Pro type, parchment and ink, burgundy and gold, a navy header.

### Fixed

- A new device's default settings no longer overwrite the settings saved in your account.

### Internal

- The texts come from Archeion's data releases; Archeion's release-staging pins and stages each one.
- The published CHANGELOG.md leaves out release drafts and Internal sections, like the What's new page.

## [2026-10-13]

- The first release recorded here. Earlier changes are in the git history.

# AGENTS.md

Guidance for coding agents (Claude Code, Codex, Copilot, Cursor, and others)
working in this repository.
The human-facing guide is [README.md](README.md), written in Turkish.
When the two disagree, the README wins.

## What this repository is

The Turkish translation of the Python documentation.
Each `.po` file mirrors one `.rst` file under `Doc/` in
[python/cpython](https://github.com/python/cpython),
at the path and branch named in the `Makefile`
(`BRANCH` and `CPYTHON_CURRENT_COMMIT`).

- The default branch is `3.15`. Open pull requests against it.
- `msgid` is the English source. Only `msgstr` is translated.
- Never edit a `msgid`, the file header, or the `#:` location comments by hand.
  `scripts/merge.py` regenerates them from CPython once a month (`.github/workflows/update_doc.yml`).

## Contribution rules

- **At most 3 open pull requests per author at a time.**
  `.github/workflows/pr_limit.yml` labels and comments on PRs over the limit.
  Finish or close one before you open another.
- Work on one `.po` file per branch and pull request, as the README's steps do.
- Pull request titles follow Conventional Commits, because pull requests are squash merged with the title as the commit message.
  Translation pull requests use `docs(<path without .po>): translate`, e.g. `docs(library/glob): translate`.
  `.github/workflows/pr_title.yml` checks this.
- Reserve a file before translating it,
  with the "Rezervasyon" issue template (`.github/ISSUE_TEMPLATE/file_reservation.yml`).
  Do not translate a file someone else has reserved.
  `.github/workflows/reservation.yml` assigns a new reservation to its author,
  or closes it as a duplicate when the file is already reserved.
  `.github/workflows/reservation_stale.yml` marks reservations without an open pull request stale
  after 21 days without activity and closes them 10 days later.
- Link the reservation issue with `closes #<issue>` in the pull request description.
  For PRs that change a `.po` file, `.github/workflows/linked_issue.yml` fails the check and adds the `needs-reservation` label until one is linked.
- Entries flagged `#, fuzzy` are not used in the build.
  Remove the flag only after you have checked and updated the translation.

## Translation rules

[STYLE_GUIDE.md](STYLE_GUIDE.md) holds the full rules in Turkish. In short:

- Keep role and link targets in English, or the Sphinx build fails
  (`i18n.inconsistent_references`).
  - Roles: translate only the shown text,
    e.g. `` :term:`dosya nesnesi <file object>` ``.
    A bare `` :func:`len` `` stays as it is.
  - Named links: leave `` `Documentation bugs`_ `` untouched.
- Keep reST markup, code samples, literals (` ``...`` `), and placeholders
  (`%s`, `{name}`) exactly as in the `msgid`.
- Use the terms in [GLOSSARY.md](GLOSSARY.md).
  For example `string` is `dize`, not `metin`.
  For a term that is missing or still undecided there,
  use the term already used elsewhere in the repository:
  search existing `msgstr` entries with `rg` before choosing it.
- Address the reader as `siz`, not `sen`.
- Put suffixes on untranslated English words, roles, links and literals after an apostrophe:
  `token'lar`, `` :mod:`tkinter`'ın ``.
- If a `msgid` ends in `::`, the `msgstr` ends in `::` too.
- Write correct Turkish spelling, checked against the
  [TDK dictionary](https://sozluk.gov.tr/).

## Commands

Set up:

```sh
uv sync                     # dev tools from pyproject.toml and uv.lock
uv run prek install
```

Before committing a `.po` file:

```sh
uv run powrap path/to/file.po    # rewrap to the project's line width
uv run prek run --files path/to/file.po
```

Build the HTML docs locally (clones CPython into `venv/cpython`):

```sh
make
```

Other `Makefile` targets: `make todo` (progress), `make fuzzy`, `make verifs`.

## Layout

- `*.po`, `<section>/*.po`: translations, laid out like CPython's `Doc/`.
- `scripts/merge.py`: pulls new strings from CPython into the `.po` files. Run it from the repository root.
  It needs the gettext tools (`msgcat`, `msgmerge`); [wiki/gettext.md](wiki/gettext.md) shows how to install them.
- `.github/workflows/`: CI, monthly CPython sync, rewrap, and the PR limit check.
- `GLOSSARY.md`: agreed Turkish terms, and terms still waiting for a decision.
- `STYLE_GUIDE.md`: translation style rules (tone, spelling, markup, `.po` handling).
- `TRANSLATORS`: contributor credits.

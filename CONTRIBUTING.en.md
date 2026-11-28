# Contributing to Acme大全

[日本語](CONTRIBUTING.md) | English

Acme大全 is a book that introduces the Acme modules on CPAN. The Markdown under `docs/` is the master copy.
Corrections, new modules, cleanup of modules that have disappeared from CPAN: all are welcome as Issues or Pull Requests.

- The text is published under CC BY 4.0. Text sent in a Pull Request is published under the same terms (see [LICENSE](LICENSE)).
- Some images are not covered by CC BY 4.0. If you add an image, make clear the terms under which it may be used.
- The book is written in Japanese. Entries should also be written in Japanese. If you cannot write Japanese, an Issue that points out the module (or the error) is just as helpful.

## Repository layout

| Path | Contents |
|---|---|
| `docs/README.md` | Title page and table of contents |
| `docs/00-introduction.md` | Preface |
| `docs/01-chapter1.md` | Chapter 1 (glossary, etc.) |
| `docs/02-chapter2.md` | Chapter 2: notes and index |
| `docs/acme/*.md` | Chapter 2: the entries, one file per initial letter of the module name (`0-9.md`, `A.md` to `Z.md`, `others.md`) |
| `docs/03-chapter3.md` | Chapter 3 |
| `docs/04-appendix.md` | Appendix |
| `docs/05-colophon.md` | Colophon |
| `docs/media/` | Images |
| `scripts/` | Tools that help with updates |

## Writing a chapter 2 entry

### Form of an entry

An entry looks like this:

````markdown
## Acme::Foo::Bar

**0.01** ([PAUSEID](https://metacpan.org/author/PAUSEID))

> *一言で言うとどんなモジュールか*

　本文。段落の頭は全角の空白で字下げする。

```perl
use Acme::Foo::Bar;
say Acme::Foo::Bar->baz;
```

　コードのあとの説明。　☞[Acme::Foo](#acmefoo)
````

- **Heading**: `## distribution name`. `scripts/find_acme_updates.pl` matches this heading against the distribution names on CPAN, so spell it exactly.
- **Version line**: right after the heading, the version in bold and the author's PAUSE ID. The PAUSE ID links to the author's page on MetaCPAN. The version is the latest on CPAN at the time of writing.
- **One-liner**: `> *…*`, italics inside a block quote. A one-line summary of what the module is.
- **Body**: start each paragraph with a full-width space (`　`, U+3000), as is usual in Japanese text. You may write the introduction freely, including your own impressions.
- **Code**: enclose Perl code in ```` ```perl ```` (no space before `perl`; the parts converted from the original book still have ```` ``` perl ````, which renders the same). Enclose anything that is not Perl, such as output or shell commands, in ```` ``` ```` without a language name.

### Entries without a description

When there are many similar modules, the headings may be listed with no description, followed by a note saying so (e.g. the Acme::CPANModules family in `docs/acme/C.md`).
Such headings have no version line, so `find_acme_updates.pl` cannot compare their versions.

### Where to put an entry

- The file is determined by the name: the uppercase of the first character after `Acme::` (`Acme::foo` also goes in `F.md`). A digit means `0-9.md`, and `Acme` itself is also in `0-9.md`. Names that do not start with `Acme::` (`Alt::Acme::…`, `Plack::Middleware::Acme::…`, etc.) go in `others.md`.
- Within a file, entries are in roughly alphabetical order. The order in the original book is not consistent about upper and lower case, among other things. It does not have to be strict, but put the entry near similar names.

### Cross-references

- Write a reference to another entry as `☞[name](#anchor)`. In another file, `☞[name](X.md#anchor)`; for a term in chapter 1, `☞[name](../01-chapter1.md#anchor)`.
- Anchors are made from headings by GitHub's rules: lowercase, remove symbols other than `-` and `_`, and replace spaces with `-` (e.g. `## Acme::Foo::Bar` → `#acmefoobar`). If the same heading appears twice, the second gets `-1`.

### Footnotes

- Write `[^1]` in the text, and `[^1]: explanation` at the end of the file (after the navigation at the bottom).
- Numbers run from 1 in each file. When adding in the middle of a file, you may use the number after the last one in that file (it does not matter if the order of the numbers differs from the order of appearance).

### Images

- Put the image in `docs/media/` and refer to it as `<img src="../media/filename" alt="description" />`.
- Do not add images whose terms of use are unknown (other people's logos, illustrations, etc.).

### What you do not write by hand

The following parts are generated from the headings by `scripts/update_index.pl`. Do not edit them by hand; after adding or removing entries, run the script.

- The table of contents in `docs/README.md` (from `## 目次` on)
- The index at the top of `docs/01-chapter1.md`
- The index in `docs/02-chapter2.md` (from `## 索引` on)
- The title on the first line of each `docs/acme/*.md`, and the navigation at the top and bottom

## Reflecting changes on CPAN

### Requirements

- Perl 5 (core modules only)
- The CPAN indexes are fetched over HTTPS, so `IO::Socket::SSL` and `Net::SSLeay` are needed.

Run every script from the top of the repository. The scripts print their messages in Japanese.

### 1. Find the changes

```
perl scripts/find_acme_updates.pl
```

This downloads the latest CPAN indexes (`02packages.details.txt.gz` and `find-ls.gz`) into `data/YYYYMMDD/`, compares them with the headings and version lines in docs, and writes the result to `acme_updates_YYYYMMDD.csv` and the screen.

Main options:

| Option | Meaning |
|---|---|
| `--since=YYYY-MM-DD` | Report only what was released on CPAN on or after that date |
| `--refresh` | Download the indexes again even if they already exist |
| `--packages=FILE` | Use a local 02packages file instead of downloading |

The CSV columns are (in Japanese): ディスト名 (distribution), 最新バージョン (latest version), 更新日時(UTC) (release date, UTC), 著者ID (author ID), docs のバージョン (version in docs), 区分 (kind), 掲載ファイル (file in docs), MetaCPAN URL.

### 2. Fix docs for each kind

| 区分 (kind) | Meaning | What to do |
|---|---|---|
| 新規 (new) | On CPAN, but no heading in docs | Add an entry (see "Writing a chapter 2 entry" above) |
| 更新 (updated) | The version in docs differs from the latest on CPAN | Fix the version line, and the body if the module has changed |
| 更新(docs に版なし) (updated, no version in docs) | A heading without a version line, released on CPAN on or after `--since` | Add a description or a version line if needed |
| 削除 (removed) | A heading in docs, but not on CPAN | Remove the entry (see below) |

### 3. Modules removed from CPAN

- Entries for distributions that have disappeared from CPAN are removed from docs as well. The removed text remains in the tags of past releases.
- If other entries link to the removed entry, remove the link and add `（CPAN から削除）` ("removed from CPAN") after the name (e.g. `Acme::Foo（CPAN から削除）`).
- For a name that appears only in a list in the appendix (lines of the form `> module name`), remove that line.

### 4. Regenerate and check

```
perl scripts/update_index.pl
perl scripts/check_links.pl
perl scripts/update_index.pl --check
```

- `update_index.pl` regenerates the table of contents, the indexes, and the navigation from the headings in docs. It warns if an entry is in a file that does not match its name.
- `check_links.pl` checks that the relative links and anchors in docs exist. Links (☞) are not fixed automatically when a heading changes, so find them here and fix them by hand.
- Both exit with status 0 if there are no problems.

## Pull Requests

- Keep each Pull Request to a reasonably coherent unit (e.g. "add 5 new entries", "update version lines in C.md").
- Before sending one, run "4. Regenerate and check" above.
- For decisions about the content (whether to keep an entry, changes of wording, etc.), it helps if you discuss them in an Issue first.

## Releases

Once a year, the state at that time is tagged as a release. The tag name is just the year (e.g. `2026`). The first release is `2021` (the contents of 『Acme大全 2021』).

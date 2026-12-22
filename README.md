# PUBG Mobile WOW Editor Pro

An unofficial, searchable English snapshot of the [WOW Editor manual](https://www.pubgmobile.com/en/event/wowapiwiki/#/). Use it to look up Lua methods, check which side of the game can call them, and find the editor steps that make a script work.

**[Browse the complete index](INDEX.md)** for the release, API generation date, guides, wrappers and Lua examples. Agents can start with [llms.txt](llms.txt) for a short list of entry points and use [AGENTS.md](AGENTS.md) to check a call against a game project.

## Where to start

- **Working in the editor** — [install the editor](editor/268.md), [create a map](editor/306.md) or [attach a script to an Actor](editor/362.md). The [editor guides](INDEX.md#editor) cover actions a creator performs in the UI.
- **Writing Lua** — start with the [project layout](api/guides/317.md), [lifecycle callbacks](api/guides/323.md) and [API usage](api/guides/275.md). Look up a feature in [L1](INDEX.md#l1) or follow a class hierarchy in [L2](INDEX.md#l2).
- **Checking a contract** — see [events and listener filters](api/Events.md), [types](api/Types.md), [enum values](api/Enums.md) and [Lua examples](INDEX.md#examples).
- **Upgrading a project** — check the [release notes](INDEX.md#release-notes) and [API FAQ](api/guides/284.md) against the project's editor version.

For example, to spawn an asset, first check what the creator must configure in the [Actor Editor](editor/358.md). Then look up how Lua obtains the [preset reference](api/guides/319.md). A `Client` label on an API describes where Lua runs. It does not mean the creator must perform that step manually.

## Reading the snapshot

The Markdown and Lua files work directly after cloning. Some guides mix setup and code, so each original article stays intact under its main topic. Images are hosted by the publisher and require a connection. The project’s own Lua declarations can differ from this snapshot.

## Updating the snapshot

Maintainers need Python 3.10+ and, for downloads, curl. Run from the repository root.

```sh
python3 update.py             # Download the English manual and build the docs
python3 update.py --offline   # Rebuild from an existing local raw/ cache
python3 -B -m unittest        # Check llms.txt against the snapshot, even without raw/
```

The cache in `raw/` is ignored by Git. A fresh clone needs one online update before an offline rebuild. The updater prepares the snapshot in a temporary directory before publishing the generated files. It removes obsolete pages listed in the previous index. Review the release in [INDEX.md](INDEX.md) and the Git diff before committing. Keep hand-written guidance in README.md and AGENTS.md. Both update modes regenerate INDEX.md, llms.txt and the reference from [update.py](update.py).

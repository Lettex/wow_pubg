# Using the WOW Editor Pro manual

Read [README.md](README.md) for scope and [INDEX.md](INDEX.md) for the snapshot version and file list. Answer from the checked-in Markdown and Lua. A clean clone has no raw JSON. Images in the guides are remote.

## Separate setup from code

When a solution needs both, give the user two distinct parts.

1. **Editor setup** — list the objects, presets, identifiers and bindings the creator must configure manually. Use the [editor guides](INDEX.md#editor), for example [attach a script to an Actor](editor/362.md). Say which values the user must supply.
2. **Lua implementation** — name the script, runtime side, callback and API calls. Use the [project layout](api/guides/317.md) and [lifecycle guide](api/guides/323.md). A client-side script belongs here. Keep server state changes separate from local UI work.

Some original articles cover both parts. For example, the [preset guide](api/guides/319.md) shows where to find an asset in the editor and which Lua calls accept an ID or an AssetRef. Check the specific parameter before choosing one.

## Verify a call

- Search [L1](INDEX.md#l1) for a domain operation and [L2](INDEX.md#l2) for classes, fields and object methods. Follow every listed base class for inherited members. A page with zero local methods can inherit many.
- Read the member's runtime, access mode, deprecation status, parameter order, optional values and returns. If the member has no explicit runtime, flag the gap. Check [types](api/Types.md) and [enums](api/Enums.md) for exact values.
- For events, distinguish subscription filters from callback arguments. Match the event ID and parameter order in [Events](api/Events.md) and the [subscription guide](api/guides/318.md).
- Check dot versus colon syntax against [API usage](api/guides/275.md), [examples](INDEX.md#examples) and the target project. When available, verify against its `EnvLua/Core/LuaHint/` declarations and `EnvLua/Core/Define/RcEventIdDefine.lua`. Cite the relative path and symbol or guide section. Report version conflicts and missing details instead of guessing.

For example, to read a joining player's team, trace the event to the sample and then check the method on PlayerAPI.

```sh
rg -n 'PlayerEnterGame' api/Events.md api/guides/318.md
rg -n -w 'GetPlayerTeamID' api/L1 api/L2 api/Examples api/guides
```

For player persistence, read [§20 of the gameplay sample](api/guides/325.md), [CustomSaveAPI](api/L1/CustomSaveAPI.md) and [PlayerAPI](api/L1/PlayerAPI.md). Read and write on the server. Keep keys stable across releases, handle missing data, and check the boolean write result. Verify first join, save failure and rejoin behavior in the target project.

## Maintain the snapshot

Follow the [update instructions](README.md#updating-the-snapshot). Edit `update.py` for generated content. Rebuild, run the tests and compare the release and diff before committing. Keep `raw/` local.

"""Download the English WOW manual and build the checked-in documentation."""

import argparse
import json
import posixpath
import re
import subprocess
import textwrap
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parent
WIKI = "https://wow-editor.meemo.club/wiki/"
MANUAL = "https://www.pubgmobile.com/en/event/wowapiwiki/#/"
# Published chapter IDs stay stable when the display order changes.
CHAPTERS = {
    "api/guides": {"309", "316", "324", "273"},
    "editor": {"266", "303", "297", "299", "280", "354", "386", "394", "363"},
    "releases": {"352"},
}


def walk(nodes):
    for node in nodes:
        yield node
        yield from walk(node.get("children") or [])


def read(path):
    return json.loads(path.read_bytes())


def fetch(path, url, **params):
    cmd = ["curl", "-q", "-fsSL", "--proto", "=https", "--retry", "3", "--max-time", "90"]
    if params:
        payload = {"env_type": 2, "lang_code": "en", **params}
        cmd += ["-H", "Content-Type: application/json", "-d", json.dumps(payload)]
    data = subprocess.check_output([*cmd, "--", url])
    obj = json.loads(data)
    if params and obj["code"] != 0:
        raise ValueError(f"{path.name}: wiki error {obj['code']}")
    path.write_bytes(data)
    return obj


def page_id(node):
    value = str(node["id"])
    if not re.fullmatch(r"[0-9]+", value):
        raise ValueError(f"Invalid page ID {value!r}")
    return value


def download(raw):
    (raw / "wiki").mkdir(parents=True)
    tree = fetch(raw / "tree.json", WIKI + "get_published_tree", env_type=2)
    nodes = list(walk(tree["data"]["tree_data"]))
    meta = next(n["i18n"]["en"]["content"] for n in nodes if n["node_type"] == "3")
    url = json.loads(meta)["file_path"]
    if urlsplit(url).hostname != "sg-pubg.playerinfinite.com":
        raise ValueError("Unexpected API host. Verify the publisher's new URL first.")
    fetch(raw / "api.json", url)

    def fetch_page(key):
        fetch(raw / "wiki" / f"{key}.json", WIKI + "get_content_by_id", node_id=key)

    with ThreadPoolExecutor(max_workers=5) as pool:
        list(pool.map(fetch_page, [page_id(n) for n in nodes if n["node_type"] == "2"]))


def render_guides(raw, write):
    sections = {folder: [] for folder in CHAPTERS}
    for chapter in read(raw / "tree.json")["data"]["tree_data"]:
        if chapter["node_type"] == "3":
            continue
        folder = next((f for f, ids in CHAPTERS.items() if page_id(chapter) in ids), None)
        if folder is None:
            raise ValueError(f"Assign chapter {chapter['id']} to a folder in CHAPTERS")
        for node in walk([chapter]):
            if node["node_type"] == "1":
                sections[folder].append("\n### " + node["i18n"]["en"]["name"] + "\n")
                continue
            if node["node_type"] != "2":
                raise ValueError(f"Unknown wiki node {node['id']}")
            key = page_id(node)
            page = read(raw / "wiki" / f"{key}.json")["data"]
            if str(page["node_id"]) != key or page["lang_code"] != "en" or not page["content"].strip():
                raise ValueError(f"Missing or mismatched English page {key}")
            path = f"{folder}/{key}.md"
            sections[folder].append(f"- [{page['node_name']}]({path})")
            write(path, (page["content"] + f"\n\n[Source]({MANUAL}wiki/{key})").strip())
    if not all(sections.values()):
        raise ValueError("Incomplete English wiki tree")
    return sections


_WRAPPER_NAME = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")


def _wrapper_name(entry):
    name = entry["wrapper_name"]
    if not isinstance(name, str) or not _WRAPPER_NAME.fullmatch(name):
        raise ValueError(f"Invalid wrapper name: {name!r}")
    return name


def _code(value):
    text = str(value)
    delimiter = "`" * (1 + max(map(len, re.findall(r"`+", text)), default=0))
    if text.startswith(("`", " ")) or text.endswith(("`", " ")):
        text = f" {text} "
    return f"{delimiter}{text}{delimiter}"


def _lua_block(source):
    fence = "`" * max(3, 1 + max(map(len, re.findall(r"`+", source)), default=0))
    return f"{fence}lua\n{source.rstrip(chr(10))}\n{fence}"


def _description(entry):
    description = entry.get("description") or entry.get("desc") or ""
    # The publisher stores Lua string continuations as alternating '..' and text.
    continuation = "".join(part for part in entry.get("__array", ()) if part != "..")
    return (description + continuation).strip()


def _metadata(label, value):
    return f"**{label}** · {value}" if value else ""


def _coded_list(values):
    return ", ".join(map(_code, values))


def _notes(entry):
    notes = entry.get("notes") or entry.get("note")
    if isinstance(notes, list):
        notes = "\n".join(f"- {note}" for note in notes)
    return f"**Notes**\n\n{notes}" if notes else ""


def _render_fields(label, fields, unnamed):
    if not fields:
        return ""
    lines = [f"**{label}**", ""]
    for field in fields:
        name = field.get("name") or unnamed
        parts = [_code(name)]
        if "value" in field:
            value = field["value"]
            parts.append(_code(str(value).lower() if isinstance(value, bool) else value))
        if field.get("type"):
            parts.append(_code(field["type"]))
        line = " · ".join(parts)
        description = _description(field)
        if description:
            line += " " + description.replace("\n", "\n  ")
        lines.append("- " + line)
    return "\n".join(lines)


def _member_metadata(member):
    return [
        _metadata("Runtime", ", ".join(member.get("realms") or ()) or "Unspecified"),
        _metadata("Mode", member.get("mode")),
        "**Deprecated**" if member.get("deprecated") else "",
    ]


def _render_method(name, method):
    description_returns = method.get("description_returns")
    returns = method.get("return_fields")
    return_details = ""
    if isinstance(description_returns, str):
        return_details = description_returns
    elif isinstance(description_returns, list) and description_returns != returns:
        return_details = _render_fields(
            "Return details" if returns else "Returns", description_returns, "result"
        )

    export = method.get("static_export")
    return [
        f"## {name}",
        *_member_metadata(method),
        "**Implementable method**" if method.get("member_kind") == "implementable_method" else "",
        "**Static**" if method.get("__is_static") else "",
        "**Has override**" if method.get("has_override") else "",
        _metadata("Static export", _code(export) if export else ""),
        _metadata("Global callable names", _coded_list(method.get("global_callable_names") or ())),
        "**Hidden in the Lua environment**" if method.get("HideInEnv") else "",
        _description(method),
        _render_fields("Parameters", method.get("description_fields"), "unnamed"),
        _render_fields("Returns", returns, "result"),
        return_details,
        _notes(method),
    ]


def _render_property(name, field):
    heading = f"### {_code(name)}"
    if field.get("type"):
        heading += f" · {_code(field['type'])}"
    blocks = [heading, *_member_metadata(field), _description(field), _notes(field)]
    for key in ("getter", "setter"):
        value = field.get(key)
        if value:
            blocks.append(f"**{key.title()} implementation**")
            if "\n" in value:
                first, body = value.split("\n", 1)
                blocks.append(_lua_block(first + "\n" + textwrap.dedent(body)))
            else:
                blocks.append(_code(value))
    return blocks


def _api_globals(api, wrapper_paths):
    allowed = {}
    aliases = {}
    for module in api.get("modules", ()):
        overrides = module.get("global_wrapper_overrides") or {}
        for alias, target in overrides.items():
            aliases.setdefault(target, set()).add(alias)
        for name in module.get("allowed_globals") or ():
            targets = (overrides[name],) if name in overrides else (
                entry["wrapper_name"] for entry in module.get("wrappers", ())
            )
            for target in targets:
                if target in wrapper_paths:
                    allowed.setdefault(target, set()).add(name)
    return allowed, aliases


def _render_wrapper(wrapper, paths, examples, allowed, aliases):
    name = wrapper["wrapper_name"]
    path = paths[name]
    directory = posixpath.dirname(path)
    level = posixpath.basename(directory).lower()
    bases = wrapper.get("extends") or ()
    if isinstance(bases, str):
        bases = (bases,)
    base_links = [
        f"[{_code(base)}]({posixpath.relpath(paths[base], directory)})"
        if base in paths else _code(base)
        for base in bases
    ]
    env_class = wrapper.get("env_class")
    export_lib = wrapper.get("static_export_lib")
    blocks = [
        f"# {name}",
        _description(wrapper),
        f"[Source]({MANUAL}api/{level}/{name})",
        _metadata("Runtime", ", ".join(wrapper.get("realms") or ())),
        _metadata("Group", wrapper.get("tag")),
        _metadata("Extends", ", ".join(base_links)),
        _metadata("Environment class", _code(env_class) if env_class else ""),
        _metadata("Static export library", _code(export_lib) if export_lib else ""),
        _metadata("Allowed globals", _coded_list(sorted(allowed.get(name, ())))),
        _metadata("Global wrapper aliases", _coded_list(sorted(aliases.get(name, ())))),
        "**Passthrough wrapper**" if wrapper.get("passthrough") else "",
        _metadata("Blocked members", _coded_list(wrapper.get("blocked_members") or ())),
        _notes(wrapper),
    ]
    if wrapper["fields"]:
        blocks.append("## Fields")
    for field_name, field in wrapper["fields"].items():
        blocks.extend(_render_property(field_name, field))
    for method_name, method in wrapper["methods"].items():
        blocks.extend(_render_method(method_name, method))

    source = wrapper.get("example_source_code")
    if source or examples:
        blocks.append("## Example" if len(examples) <= 1 else "## Examples")
        for relative_path, example in examples:
            label = example.get("example") or posixpath.basename(relative_path)
            link = posixpath.relpath(relative_path, directory)
            blocks.append(f"[Lua example {_code(label)}]({link})")
            description = _description(example)
            if description and description != _description(wrapper):
                blocks.append(description)
        if source:
            blocks.append(_lua_block(source))
    return _markdown(blocks)


def _markdown(blocks):
    return "\n\n".join(block for block in blocks if block)


def _render_events(events):
    blocks = ["# Events"]
    for event in events:
        owner = event.get("event_type_name")
        example = event.get("example")
        blocks.extend([
            f"## {event['event_name']}",
            _description(event),
            _metadata("Event ID", _code(event["event_id"])),
            _metadata("Event API", _code(owner) if owner else ""),
            _metadata("Group", event.get("tag")),
            _render_fields("Listener parameters", event.get("listenparams"), "unnamed"),
            _render_fields("Callback parameters", event.get("params"), "unnamed"),
            _notes(event),
            _lua_block(example) if example else "",
        ])
    return _markdown(blocks)


def _render_types(api, unlisted_aliases):
    blocks = ["# Types", "## Primitive types"]
    for entry in api["primitive_types"]:
        example = entry.get("example")
        blocks.extend([
            f"### {entry['name']}",
            _description(entry),
            _notes(entry),
            _lua_block(example) if example else "",
        ])
    blocks.append("## Preset types")
    for entry in api["preset_types"]:
        blocks.extend([f"### {entry['preset_type']}", entry.get("title_en"), _description(entry)])
    if unlisted_aliases:
        blocks.append("## Global aliases for unlisted wrappers")
        blocks.append("\n".join(
            f"- {_coded_list(sorted(aliases))} · {_code(wrapper)}"
            for wrapper, aliases in sorted(unlisted_aliases.items())
        ))
    return _markdown(blocks)


def _render_enums(enums):
    blocks = ["# Enums"]
    for enum in enums:
        blocks.extend([
            f"## {enum['enum_name']}",
            _description(enum),
            _render_fields("Values", enum.get("items"), "unnamed"),
        ])
    return _markdown(blocks)


def render_api(api, write):
    """Pass relative API paths and their text to write(path, text)."""
    wrappers = api["wrappers"]
    paths = {}
    names = set()
    for wrapper in wrappers:
        name = _wrapper_name(wrapper)
        level = wrapper["category"].split("_", 1)[0]
        if level not in ("L1", "L2"):
            raise ValueError(f"Invalid API level for {name}: {level!r}")
        if name.casefold() in names:
            raise ValueError(f"Duplicate wrapper name: {name}")
        names.add(name.casefold())
        paths[name] = f"api/{level}/{name}.md"

    # Validate all filename components before handing anything to the writer.
    examples = {}
    example_files = []
    for number, entry in enumerate(api["example_catalog"], 1):
        name = _wrapper_name(entry)
        path = f"api/Examples/{number}-{name}.lua"
        examples.setdefault(name, []).append((path, entry))
        example_files.append((path, entry["example_source_code"]))

    allowed, aliases = _api_globals(api, paths)
    for wrapper in sorted(wrappers, key=lambda entry: paths[entry["wrapper_name"]]):
        name = wrapper["wrapper_name"]
        write(paths[name], _render_wrapper(wrapper, paths, examples.get(name, ()), allowed, aliases))
    for path, source in example_files:
        write(path, source)
    write("api/Events.md", _render_events(api["event_types"]))
    write("api/Types.md", _render_types(api, {name: value for name, value in aliases.items() if name not in paths}))
    write("api/Enums.md", _render_enums(api["enum_types"]))


def reference_gaps(wrappers):
    names = {w["wrapper_name"] for w in wrappers}
    gaps = []
    for wrapper in wrappers:
        name = wrapper["wrapper_name"]
        link = f"[{name}](api/{wrapper['category'][:2]}/{name}.md)"
        bases = wrapper.get("extends") or []
        for base in [bases] if isinstance(bases, str) else bases:
            if base not in names:
                gaps.append(f"- {link} extends `{base}`, which has no page in this snapshot.")
        for member, method in wrapper["methods"].items():
            if not method.get("realms"):
                gaps.append(f"- {link} · `{member}` has no explicit runtime in the source.")
    return ["", "## Check against the target project", "", *gaps] if gaps else []


def render_index(api, sections):
    wrappers = sorted(api["wrappers"], key=lambda w: w["wrapper_name"].casefold())
    methods = sum(len(w["methods"]) for w in wrappers)
    lines = [
        "# PUBG Mobile WOW Editor Pro manual", "",
        "<!-- Generated by update.py. Edit the generator to change this index. -->", "",
        f"{api['source_ref']} · English · API generated {api['generated_at']}", "",
        "[Lua guides](#lua-guides) · [L1](#l1) · [L2](#l2) · [Examples](#examples) · "
        "[Editor](#editor) · [Release notes](#release-notes)", "",
        f"{len(wrappers)} wrappers · {methods} methods · "
        f"[{len(api['event_types'])} events](api/Events.md) · "
        f"[{len(api['enum_types'])} enums](api/Enums.md) · "
        f"[{len(api['primitive_types'])} primitive and {len(api['preset_types'])} preset types](api/Types.md)",
        *reference_gaps(wrappers), "", "## Lua guides", *sections["api/guides"],
    ]
    for level, title in [("L1", "Domain APIs"), ("L2", "Classes and value types")]:
        lines += ["", f"## {level}", "", f"{title}. Check individual members for runtime restrictions.", "",
                  "| Wrapper | Runtime | Methods | Fields |", "| --- | --- | ---: | ---: |"]
        for wrapper in wrappers:
            if wrapper["category"][:2] == level:
                name = wrapper["wrapper_name"]
                lines.append(f"| [{name}](api/{level}/{name}.md) | {', '.join(wrapper['realms'])} "
                             f"| {len(wrapper['methods'])} | {len(wrapper['fields'])} |")
    lines += ["", "## Examples", ""]
    for i, example in enumerate(api["example_catalog"], 1):
        name = example["wrapper_name"]
        lines.append(f"- [{name}](api/Examples/{i}-{name}.lua)")
    lines += ["", "## Editor", *sections["editor"], "", "## Release notes", *sections["releases"]]
    return "\n".join(lines)


def render_llms(api):
    return f"""# PUBG Mobile WOW Editor Pro manual

> Unofficial English snapshot of the editor guides and Lua API for {api['source_ref']}. API generated {api['generated_at']}.

Separate manual editor setup from Lua implementation. Client-side scripts still belong in the Lua part of the answer.
Check the target project's Lua declarations when the snapshot omits a runtime or base class.

## Start here

- [Complete index](INDEX.md): All guides, wrappers, examples and known gaps in this snapshot.
- [Agent instructions](AGENTS.md): How to verify a call and cite the source.

## Editor setup

- [Editor guides](INDEX.md#editor): Find the objects, presets and bindings the creator must configure.
- [Attach a script to an Actor](editor/362.md): Connect an editor object to Lua.

## Lua implementation

- [Project layout](api/guides/317.md): Choose the script and runtime side.
- [Lifecycle callbacks](api/guides/323.md): Choose when server code runs.
- [Presets](api/guides/319.md): Check whether a call takes an ID or an AssetRef.
- [API usage](api/guides/275.md): Check dot and colon syntax.
- [L1 domain APIs](INDEX.md#l1): Find an operation and check its runtime.
- [L2 classes and value types](INDEX.md#l2): Follow base classes for inherited methods and fields.
- [Event subscriptions](api/guides/318.md): Distinguish listener filters from callback arguments.
- [Events](api/Events.md): Verify event IDs and callback parameter order.
- [Types](api/Types.md): Check primitive and preset types.
- [Enums](api/Enums.md): Look up exact enum values.

## Optional

- [Lua examples](INDEX.md#examples): Compare a call with the published sample code.
- [Release notes](INDEX.md#release-notes): Check changes across editor versions."""


def build(raw, stage):
    api = read(raw / "api.json")
    for group in ("wrapper", "event_type", "enum_type", "primitive_type", "preset_type"):
        if not api[group + "s"] or len(api[group + "s"]) != api[group + "_count"]:
            raise ValueError(f"Incomplete API list: {group}")
    for wrapper in api["wrappers"]:
        for kind in ("method", "field"):
            if len(wrapper[kind + "s"]) != wrapper[kind + "_count"]:
                raise ValueError(f"Incomplete {kind} list for {wrapper['wrapper_name']}")

    def write(name, content):
        path = stage / name
        if not path.resolve().is_relative_to(stage) or path.exists():
            raise ValueError(f"Invalid or duplicate output: {name}")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content.rstrip() + "\n", encoding="utf-8", newline="\n")

    sections = render_guides(raw, write)
    render_api(api, write)
    index = render_index(api, sections)
    outputs = {p.relative_to(stage).as_posix() for p in stage.rglob("*") if p.is_file()}
    linked = set(re.findall(r"\]\(((?:api|editor|releases)/[^)]+)\)", index))
    if linked != outputs:
        raise ValueError(f"Index mismatch: {linked ^ outputs}")
    write("INDEX.md", index)
    llms = render_llms(api)
    for target in re.findall(r"\]\(([^)]+)\)", llms):
        path = target.partition("#")[0]
        if path not in outputs and path not in {"INDEX.md", "AGENTS.md"}:
            raise ValueError(f"Unknown llms.txt target: {target}")
    write("llms.txt", llms)
    return api["source_ref"], len(outputs)


def publish(work, offline):
    """Replace staged files and retire only pages listed in the old generated index."""
    docs = work / "docs"
    previous = ROOT / "INDEX.md"
    obsolete = set()
    if previous.is_file():
        pattern = r"\]\((api/(?:L[12]/\w+\.md|Examples/\d+-\w+\.lua|guides/\d+\.md)|(?:editor|releases)/\d+\.md)\)"
        for name in re.findall(pattern, previous.read_text(encoding="utf-8")):
            if not (docs / name).exists():
                obsolete.add(ROOT / name)

    files = {ROOT / p.relative_to(docs): p for p in docs.rglob("*") if p.is_file()}
    if not offline:
        files.update({ROOT / p.relative_to(work): p for p in (work / "raw").rglob("*.json")})
    for dest in files.keys() | obsolete:
        if dest.parent.resolve() != dest.parent:
            raise ValueError(f"Refusing to write through a directory symlink: {dest}")
    for dest, source in files.items():
        dest.parent.mkdir(parents=True, exist_ok=True)
        source.replace(dest)
    for path in obsolete:
        path.unlink(missing_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--offline", action="store_true", help="rebuild from the local raw/ cache")
    args = parser.parse_args()
    with TemporaryDirectory(dir=ROOT, prefix=".wow-update-") as work:
        work = Path(work)
        raw = ROOT / "raw" if args.offline else work / "raw"
        if args.offline and not (raw / "tree.json").exists():
            parser.error("No local cache. Run python3 update.py first.")
        if not args.offline:
            download(raw)
        version, count = build(raw, work / "docs")
        publish(work, args.offline)
        print(f"{version}: wrote {count} documents, INDEX.md and llms.txt")


if __name__ == "__main__":
    main()

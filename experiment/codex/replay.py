#!/usr/bin/env python3
"""Explore events.jsonl without executing recorded commands or applying patches."""

import argparse
import json
import re
from collections import Counter
from pathlib import Path

SOURCE = Path(__file__).with_name("events.jsonl")
KINDS = ("command", "patch", "agent", "message", "image")


def clock(ms):
    return f"{ms // 60000:02}:{ms // 1000 % 60:02}.{ms % 1000:03}"


def failed(event):
    return event["kind"] == "command" and event["exit_code"] not in (None, 0)


def summary(event):
    kind = event["kind"]
    if kind == "command":
        text = f'exit {event["exit_code"]} · {event["command"]}'
    elif kind == "patch":
        paths = ", ".join(change["path"] for change in event["changes"])
        text = f'{event["status"]} · {paths}'
    elif kind == "agent":
        text = f'{event["action"]} {event["target"]}'
    elif kind == "message":
        text = f'{event["role"]} · {event["text"]}'
    else:
        text = event["name"]
    flat = " ".join(text.split())
    return flat if len(flat) <= 120 else flat[:119] + "…"


def safe(text):
    # Keep control sequences and bidirectional overrides inert in terminals.
    return re.sub(r"[\x00-\x1f\x7f-\x9f\u202a-\u202e\u2066-\u2069]",
                  lambda match: f"\\u{ord(match[0]):04x}", text)


def matches(event, args):
    # Encode both sides so a literal quote or backslash in a command is searchable.
    needle = json.dumps(args.search, ensure_ascii=False)[1:-1] if args.search else ""
    return ((args.agent is None or args.agent == event["agent"])
            and (args.kind is None or args.kind == event["kind"])
            and (not args.failed or failed(event))
            and (not needle or needle.lower() in json.dumps(event, ensure_ascii=False).lower()))


def main():
    parser = argparse.ArgumentParser(description=__doc__, epilog=(
        "With no options, show totals. Filters alone list matching events. "
        "Combine filters with --html to export only the matches."))
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--list", action="store_true", help="list events by start time")
    mode.add_argument("--event", type=int, metavar="N", help="print the full record as JSON by original ID")
    mode.add_argument("--html", type=Path, metavar="PATH", help="write a standalone offline viewer")
    parser.add_argument("--agent", metavar="NAME", help="match an agent exactly")
    parser.add_argument("--kind", choices=KINDS, help="match an event type")
    parser.add_argument("--failed", action="store_true", help="only shell commands with a nonzero exit")
    parser.add_argument("--search", metavar="TEXT", help="case-insensitive substring in the JSON record")
    args = parser.parse_args()
    try:
        with SOURCE.open(encoding="utf-8") as lines:
            events = [json.loads(line) for line in lines if line.strip()]
        selected = [event for event in events if matches(event, args)]
        if args.event is not None:
            for event in selected:
                if event["id"] == args.event:
                    # JSON already escapes C0 controls inside strings. Preserve layout.
                    print("\n".join(safe(line) for line in json.dumps(event, indent=2, ensure_ascii=False).split("\n")))
                    return
            parser.error(f"no matching event #{args.event}")
        elif args.html:
            if args.html.exists() and any(args.html.samefile(p) for p in (SOURCE, __file__)):
                parser.error("choose an output path distinct from the input and reader")
            rows = [[event, summary(event)] for event in selected]
            # The HTML parser recognizes </script> even inside a JSON string.
            data = json.dumps(rows, ensure_ascii=False).replace("<", "\\u003c")
            args.html.write_text(HTML.replace("__DATA__", data), encoding="utf-8")
            print(f"Exported {len(rows)} events. Open the HTML file in a browser.")
        elif args.list or args.agent is not None or args.kind or args.failed or args.search is not None:
            for event in selected:
                print(safe(f'#{event["id"]:<4} {clock(event["start_ms"])}  {event["agent"]:<12} '
                           f'{event["kind"]:<8}  {summary(event)}'))
        else:
            counts = Counter(e["kind"] for e in events)
            agents = dict.fromkeys(e["agent"] for e in events)
            end = max((e["end_ms"] for e in events), default=0)
            print(f"{len(events)} events · {clock(end)} elapsed · {sum(map(failed, events))} nonzero exits")
            print(" · ".join(f"{kind} {counts[kind]}" for kind in KINDS))
            print("Agents  " + safe(", ".join(agents)))
            print("Try --list, --failed, --event 1, --html replay.html or --help.")
    except BrokenPipeError:
        return
    except OSError as error:
        parser.error(error.strerror)
    except (ValueError, KeyError, TypeError) as error:
        parser.error("invalid event log (" + safe(str(error)) + ")")


HTML = r"""<!doctype html>
<html lang="en">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'">
<title>Lean run · Event log</title>
<style>
* {box-sizing:border-box}
body {margin:0 auto; max-width:1600px; padding:1.5rem; font:15px/1.45 system-ui,sans-serif; color:#1c3037}
h1 {font-size:1.5rem; margin:0}
h2 {font-size:1rem; margin:0}
header, form, nav {display:flex; align-items:center; flex-wrap:wrap; gap:.6rem 1rem}
header, form, #timeline {margin-bottom:1rem}
input, select, button {font:inherit; color:inherit; background:white; border:1px solid #bfcbd0; border-radius:4px; padding:.35rem .5rem}
input[type=number] {width:6rem}
input[type=search] {width:18rem; max-width:100%}
button {cursor:pointer}
button:disabled {opacity:.45; cursor:default}
button:hover:enabled {background:#eff5f6}
.scale {display:flex; justify-content:space-between; margin-left:9rem; font-size:.8rem; color:#536872}
.lane {display:grid; grid-template-columns:9rem 1fr; align-items:center; font-size:.85rem}
.track {position:relative; height:12px; background:#edf2f4}
.mark {position:absolute; top:0; height:100%; min-width:3px; background:#33827d; cursor:pointer}
.bad {color:#ac3f19}
.mark.bad {background:#c64c1f}
.mark:hover, .mark.active {z-index:1; outline:2px solid #152a37}
main {display:grid; grid-template-columns:42% 1fr; gap:1.3rem; border-top:1px solid #bfcbd0}
#list, article {height:66vh; overflow:auto; min-width:0}
#list {position:relative}
#list button {display:block; width:100%; text-align:left; border:none; border-bottom:1px solid #e4eaed; border-radius:0; padding:.6rem}
#list button[aria-current=true] {background:#dff0ef; box-shadow:inset 3px 0 #19736d}
small {display:block; font-variant-numeric:tabular-nums; color:#536872}
code {display:block; white-space:nowrap; overflow:hidden; text-overflow:ellipsis}
nav input[type=number] {width:5.5rem}
nav {position:sticky; top:0; background:white; padding:.6rem 0}
pre {font:14px/1.5 ui-monospace,monospace; white-space:pre-wrap; overflow-wrap:anywhere; background:#f4f7f8; padding:.8rem; margin:.3rem 0 1rem}
@media(max-width:850px) {main {display:block} #list {height:32vh} article {height:auto}}
</style>
<header><h1>Lean run</h1><span id="count" aria-live="polite"></span><small>Read-only event log · times relative to start · orange marks nonzero exits</small></header>
<form id="filters">
<input type="search" id="search" placeholder="Search full records" aria-label="Search full records">
<select id="agent" aria-label="Agent"><option value="">All agents</option></select>
<select id="kind" aria-label="Type"><option value="">All types</option></select>
<label>From (s) <input id="from" type="number" min="0" step="any"></label>
<label>To (s) <input id="to" type="number" min="0" step="any"></label>
<label><input id="failed" type="checkbox"> Nonzero exits</label>
<button type="button" id="clear">Reset</button>
</form>
<div id="timeline"></div>
<main>
<section id="list" aria-label="Events"></section>
<article>
<nav><button id="prev">Previous</button><button id="next">Next</button><h2 id="title"></h2>
<form id="jump" style="margin:0"><input type="number" id="number" required min="1" step="1" aria-label="Event number" placeholder="ID"><button>Go</button></form></nav>
<div id="detail"></div>
</article>
</main>
<script type="application/json" id="data">__DATA__</script>
<script>
"use strict";
const byId = id => document.getElementById(id);
const rows = JSON.parse(byId("data").textContent);
const end = rows.reduce((last, [e]) => Math.max(last, e.end_ms), 0);
const agents = new Set(rows.map(([e]) => e.agent));
const list = byId("list"), detail = byId("detail"), timeline = byId("timeline");
const time = ms => new Date(ms).toISOString().slice(14, 23);
const nonzero = e => e.kind === "command" && e.exit_code != null && e.exit_code !== 0;
function add(parent, tag, text = "", className = "") {
    const node = document.createElement(tag);
    node.textContent = text;
    node.className = className;
    parent.append(node);
    return node;
}
for (const field of ["agent", "kind"]) {
    for (const value of new Set(rows.map(([e]) => e[field]))) {
        byId(field).add(new Option(value, value));
    }
}
let visible = [], current;
function select(index) {
    current?.button.removeAttribute("aria-current");
    current?.mark.classList.remove("active");
    current = visible[index];
    byId("prev").disabled = index <= 0;
    byId("next").disabled = index >= visible.length - 1;
    byId("prev").onclick = () => select(index - 1);
    byId("next").onclick = () => select(index + 1);
    detail.replaceChildren();
    detail.parentElement.scrollTop = 0;
    byId("title").textContent = current ? "#" + current.event.id : "No matching events";
    if (!current) return;
    const {event, button, mark} = current;
    button.setAttribute("aria-current", "true");
    mark.classList.add("active");
    if (button.offsetTop < list.scrollTop || button.offsetTop + button.offsetHeight > list.scrollTop + list.clientHeight) {
        list.scrollTop = button.offsetTop - list.clientHeight / 2;
    }
    add(detail, "p", event.agent + " · " + event.kind + " · " + time(event.start_ms) + " – " +
        time(event.end_ms) + " · " + (event.end_ms - event.start_ms) + " ms");
    for (const [field, value] of Object.entries(event)) {
        if (["id", "agent", "kind", "start_ms", "end_ms"].includes(field)) continue;
        if (field === "changes") {
            for (const change of value) {
                add(detail, "strong", change.type + " · " + change.path);
                add(detail, "pre", change.unified_diff ?? change.content ?? "");
            }
        } else if (["command", "text", "diagnostics"].includes(field)) {
            add(detail, "strong", field);
            add(detail, "pre", value);
        } else {
            add(detail, "p", field + " · " + value, field === "exit_code" && nonzero(event) ? "bad" : "");
        }
    }
}
function render() {
    const query = JSON.stringify(byId("search").value).slice(1, -1).toLowerCase();
    const agent = byId("agent").value, kind = byId("kind").value;
    const from = Number(byId("from").value) * 1000, to = Number(byId("to").value || Infinity) * 1000;
    list.replaceChildren();
    timeline.replaceChildren();
    visible = [];
    if (end > 0) {
        const scale = add(timeline, "div", "", "scale");
        for (let step = 0; step <= 4; step++) add(scale, "span", time(end * step / 4).slice(0, 5));
    }
    const tracks = new Map();
    for (const name of agents) {
        if (agent && agent !== name) continue;
        const lane = add(timeline, "div", "", "lane");
        add(lane, "span", name);
        tracks.set(name, add(lane, "div", "", "track"));
    }
    for (const [e, summary] of rows) {
        if ((agent && agent !== e.agent) || (kind && kind !== e.kind) || from > to ||
            e.end_ms < from || e.start_ms > to || (byId("failed").checked && !nonzero(e)) ||
            (query && !JSON.stringify(e).toLowerCase().includes(query))) continue;
        const label = "#" + e.id + " · " + time(e.start_ms) + " · " + e.agent + " · " + e.kind;
        const button = add(list, "button");
        add(button, "small", label);
        add(button, "code", summary, nonzero(e) ? "bad" : "");
        const mark = add(tracks.get(e.agent), "span", "", nonzero(e) ? "mark bad" : "mark");
        mark.title = label + " · " + summary;
        mark.style.left = (100 * e.start_ms / (end || 1)) + "%";
        mark.style.width = (100 * (e.end_ms - e.start_ms) / (end || 1)) + "%";
        const index = visible.push({event:e, button, mark}) - 1;
        mark.onclick = button.onclick = () => select(index);
    }
    byId("count").textContent = visible.length + " of " + rows.length + " events · 00:00.000 – " + time(end);
    select(Math.max(0, visible.findIndex(row => row.event === current?.event)));
}
const jumpTo = id => {
    if (!rows.some(([e]) => e.id === id)) return false;
    if (!visible.some(row => row.event.id === id)) {
        byId("filters").reset();
        render();
    }
    select(visible.findIndex(row => row.event.id === id));
    return true;
};
const number = byId("number");
number.oninput = () => number.setCustomValidity("");
byId("jump").onsubmit = event => {
    event.preventDefault();
    if (jumpTo(number.valueAsNumber)) {
        number.value = "";
    } else {
        number.setCustomValidity("This event is absent from the export.");
        number.reportValidity();
    }
};
byId("filters").oninput = render;
byId("filters").onsubmit = event => event.preventDefault();
byId("clear").onclick = () => { byId("filters").reset(); render(); };
render();
const readHash = () => jumpTo(Number(location.hash.slice(1)));
window.addEventListener("hashchange", readHash);
readHash();
</script>
</html>"""


if __name__ == "__main__":
    main()

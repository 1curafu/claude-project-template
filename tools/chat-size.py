#!/usr/bin/env python3
"""Print baseline / now / growth (tokens) of the newest Claude Code chat for the current folder.

Baseline = context at the chat's first reply; growth = now - baseline (CLAUDE.md, session rule "Chat length").
Usage: python3 tools/chat-size.py [project folder]   (default: the current folder)
"""
import glob, json, os, re, sys

folder = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.getcwd())
slug = re.sub(r"[^A-Za-z0-9]", "-", folder)  # the way Claude Code names the folder
files = glob.glob(os.path.expanduser(f"~/.claude/projects/{slug}/*.jsonl"))
if not files:
    sys.exit(f"no Claude Code chats found for {folder}")
newest = max(files, key=os.path.getmtime)

def total(u):
    return u.get("input_tokens", 0) + u.get("cache_read_input_tokens", 0) + u.get("cache_creation_input_tokens", 0)

usages = []
with open(newest) as fh:
    for line in fh:
        if '"type":"assistant"' not in line or "usage" not in line:
            continue
        try:
            usages.append(json.loads(line)["message"]["usage"])
        except (KeyError, ValueError):
            pass
if not usages:
    sys.exit("the newest chat has no replies yet")
base, now = total(usages[0]), total(usages[-1])
print(f"baseline {base}  now {now}  growth {now - base}")

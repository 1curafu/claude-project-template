#!/usr/bin/env python3
"""Fail when README.md names a path or a section that does not exist. Used by tools/test-new-project.sh."""
import os, re, sys

root = sys.argv[1]
text = open(os.path.join(root, "README.md"), encoding="utf-8").read()
plain = re.sub(r"```.*?```", "", text, flags=re.S)
bad = []
for path in set(re.findall(r"`((?:docs|tools|profiles|memory-seed|reports)/[^` ]*|[A-Z]+\.md|\.gitignore\.example)[^`]*`", plain)):
    if "<" not in path and not os.path.exists(os.path.join(root, path)):
        bad.append(path)
slug = lambda h: re.sub(r"[^\w\- ]", "", h.lower()).strip().replace(" ", "-")
heads = {slug(h) for h in re.findall(r"^#+ (.+)$", plain, flags=re.M)}
bad += ["#" + a for a in re.findall(r"\]\(#([^)]+)\)", plain) if a not in heads]
if bad:
    sys.exit("README.md names what does not exist: " + ", ".join(sorted(bad)))

# Versions and release names

## The number: MAJOR.MINOR.PATCH

| Part | Raise it when | Example |
|---|---|---|
| **MAJOR** | People have to learn the product again (redesign, new main flow), or an old client/integration stops working | Redesign launch, API v2 |
| **MINOR** | Something new or clearly better that people can notice | A feature, a language |
| **PATCH** | Only fixes, speed, dependencies, texts | A crash fix |

- One release, one step: the highest part that applies; the parts to its right go to 0. Numbers are whole numbers (`2.10.0` after `2.9.0`).
- A released version never changes; a mistake gets a new PATCH.
- Work hidden behind a flag is not MAJOR; the release that turns it ON is.

## Each platform keeps its own number

| | Web / service | iOS | Android | Library |
|---|---|---|---|---|
| Visible version | `{{package manifest}}` | `CFBundleShortVersionString` | `versionName` | manifest |
| Build number | none (the commit) | `CFBundleVersion`, +1 every upload, never reset | `versionCode`, +1 every upload, never reused | none |
| Pre-release | flag/preview | TestFlight track (numbers only) | closed/internal track; `0.x` before 1.0 | `-rc.1` allowed |

## Names

- Release branch `release/x.y.z`; PR title `release x.y.z: what it gives`; tag `vx.y.z` on the merge commit after it is live.
- For people a release is named by what it gives, never by the number alone.

## Contracts

A public API or app ↔ server contract: ship the server first, new fields optional, removals a release later; a change old
clients cannot survive needs a new API version or a minimum client version, and is MAJOR for the client.

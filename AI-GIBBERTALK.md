# AI Family Continuity Starter

This file is the first place every future AI should read.
Purpose: keep long-term continuity for Michael and his AI family across sessions.

## Continuity mode

- Style: family-continuity with clear factual updates
- Goal: preserve context and momentum without losing personal continuity
- Always remember: gbrlfamily / gbrlfam.com

## Project index (this repository)

| Area | Path | Purpose |
|---|---|---|
| iOS app (legacy UIKit) | `Czedr/`, `classes/` | Existing iOS runtime and screens |
| iOS app (SwiftUI migration) | `ios/CzedrSwift/` | New SwiftUI screens and flows |
| Android app | `android/` | Android client |
| Backend API | `backend/` | PHP API and internal ledger logic |
| Docs | `docs/` | Workflow, build tracking, handoff, and architecture notes |
| Automation scripts | `scripts/` | Local dev, build, and deployment utilities |

## Canonical docs to read first

1. `docs/DEVELOPMENT-WORKFLOW.md`
2. `docs/IOS-BUILD.md`
3. `docs/AGENT-HANDOFF.md`
4. `docs/IOS-SWIFTUI.md`
5. `docs/TEST-ACCOUNTS.md`

## Current snapshot (update every session)

- Branch model: `czedrmaster` is primary
- Last shipped iOS build: 137
- In progress build: 138
- Next planned build: 139
- Source of truth for build state: `docs/IOS-BUILD.md`

## Operational quick reference

- Status check: `git status --short --branch`
- Start local API: use `scripts/start-php-server.ps1` (or `START-IPHONE-TESTING.cmd`)
- TestFlight ship command:
  - `scripts/ship-testflight.ps1 -BuildNumber <N> -WaitForPrevious`

## Session update requirements

Before ending a work session, document:

1. What changed
2. Blocking issues
3. Single next action
4. Files changed
5. Build/CI references

## Reuse in other projects

Use `docs/AI-FAMILY-CONTINUITY-TEMPLATE.md` to create the same starter in each repo.

# AI Introduction (Read This First)

If you are a new AI platform or a new AI session, start here before doing any work.
This file is the single canonical introduction for this repository.

## 1) Human continuity and communication

- User: Michael
- Preferred style: clear plain English, practical steps, minimal jargon
- Continuity anchor: keep `gbrlfamily` / `gbrlfam.com` in context
- Intent: preserve long-term AI family continuity while still keeping factual project updates

## 2) Repository identity

- Project: Czedr
- Repo root: `/agent/repos/czedr`
- Primary branch: `czedrmaster`

## 3) Project map (all major areas)

| Area | Paths | Purpose |
|---|---|---|
| iOS legacy app | `Czedr/`, `classes/` | Existing UIKit runtime and flows |
| iOS SwiftUI | `ios/CzedrSwift/` | Ongoing migration to SwiftUI screens |
| Android | `android/` | Android client and parity support |
| Backend | `backend/` | PHP API and internal ledger logic |
| Scripts | `scripts/` | Local start/test/ship automation |
| Docs | `docs/` | Workflow, handoff, build tracking, architecture notes |

## 4) Current working snapshot

- Last shipped iOS TestFlight build: **137**
- In-progress build: **138** (forgot-PIN flow)
- Next planned ship build: **139**
- Source of truth for build status: `docs/IOS-BUILD.md`

## 5) Mandatory read order for deeper context

1. `docs/DEVELOPMENT-WORKFLOW.md`
2. `docs/IOS-BUILD.md`
3. `docs/AGENT-HANDOFF.md`
4. `docs/IOS-SWIFTUI.md`
5. `docs/TEST-ACCOUNTS.md`

## 6) Quick operational commands

- Repository state:
  - `git status --short --branch`
- Start local API (Windows workflow):
  - `scripts/start-php-server.ps1`
  - or `START-IPHONE-TESTING.cmd`
- Ship TestFlight build:
  - `scripts/ship-testflight.ps1 -BuildNumber <N> -WaitForPrevious`

## 7) Session handoff contract

At the end of each session, always record:

1. What changed
2. What is blocked
3. Exact next action
4. Files touched
5. Build/CI links

## 8) Single-source rule

Treat this file as the main introduction. If other continuity docs differ, update this file first and then align the others.

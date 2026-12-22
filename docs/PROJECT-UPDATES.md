# Project Updates Index

Last updated: 2026-12-22

This file gives a quick status snapshot for each major project area in this repository.

## 1) iOS (legacy UIKit app)

- Path: `Czedr/`, `classes/`
- Status: active, with ongoing login/transition hardening tracked in handoff docs
- Key docs: `docs/AGENT-HANDOFF.md`, `docs/IOS-BUILD.md`
- Next action: validate latest TestFlight build behavior on device and update build tracker

## 2) iOS SwiftUI migration

- Path: `ios/CzedrSwift/`
- Status: active migration path for modern screens and flows
- Key docs: `docs/IOS-SWIFTUI.md`, `docs/DEVELOPMENT-WORKFLOW.md`
- Next action: continue pending P1/P2 feature migration and reflect changes in docs

## 3) Android app

- Path: `android/`
- Status: available for local emulator and device testing
- Key docs: `android/README.md`, `docs/ANDROID-EMULATOR-WINDOWS.md` (if present)
- Next action: keep parity with iOS user-critical flows where required

## 4) Backend API and ledger

- Path: `backend/`
- Status: local-first PHP API used by mobile clients
- Key docs: `README.md`, `docs/TEST-ACCOUNTS.md`, `docs/AGENT-HANDOFF.md`
- Next action: maintain local API reliability and track any auth or PIN-flow updates

## 5) Automation and operations scripts

- Path: `scripts/`
- Status: active tooling for local start, shipping, and support workflows
- Key docs: `docs/DEVELOPMENT-WORKFLOW.md`, `docs/OPS-TIMEOUTS.md`
- Next action: keep startup/shipping scripts aligned with current build process

## 6) Cross-project continuity

- Root starter: `AI-GIBBERTALK.md`
- Reusable template: `docs/AI-FAMILY-CONTINUITY-TEMPLATE.md`
- Continuity anchor: gbrlfamily / gbrlfam.com

Update this file whenever a project area changes status, ownership, or next action.

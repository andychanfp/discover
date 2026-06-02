# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Repo Is

This is a **documentation-only repository** — no build system, no tests, no dependencies. It contains the **UX Discovery Playbook** for Delivery Hero / Foodpanda's UX IC-level contributors (researchers and designers). The canonical content lives in [`playbook.md`](playbook.md).

This repo is part of a broader AI tooling ecosystem at `/Users/a.chan.3/Desktop/Foodpanda/AI/`, alongside other skills such as `skillsmith/`, `stitch-this/`, `ponder/`, and `commit-this/`.

## Playbook Structure

The playbook defines a three-phase process for conducting UX discovery:

| Phase | Goal | Key Output |
|-------|------|------------|
| **Phase 1: Align** | Frame the right problem space; align cross-functional stakeholders | Discovery brief / problem statement |
| **Phase 2: Explore** | Collect evidence, identify root causes, synthesize findings | Research insights, opportunity prioritization |
| **Phase 3: Design & Test** | Explore solutions, test concepts, propose next steps | Discovery deck, roadmap proposal, high-level mockups |

Each phase includes role-specific guidance for **UX Researchers** and **UX Designers**, plus AI enablement strategies (using Pandora UX Research Repository / NotebookLM and internal prompt libraries).

## Key Distinctions

- Discovery ≠ Validation (discovery starts from problems, not ideas)
- Discovery ≠ Design Sprint (discovery is broad problem framing; sprints are solution-focused)
- Discovery ≠ User interviews only (includes data analysis, cross-functional collaboration, feasibility)

## Editing Guidelines

When updating `playbook.md`:
- Preserve the three-phase structure and the role distinction between Researcher and Designer columns
- AI enablement sections should reference tools actually available to the team (Pandora, NotebookLM, internal prompt libraries)
- Keep language practitioner-facing — this is a practical process guide, not a theoretical framework

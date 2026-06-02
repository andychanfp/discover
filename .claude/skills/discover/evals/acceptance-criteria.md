---
name: Acceptance Criteria
description: Verifiable assertions for evaluating the discover skill — organized by test scenario
type: reference
---

# Discover Skill — Acceptance Criteria

Each scenario below maps to a testable behavior in the skill. Assertions are written as verifiable checks — the eval passes when the agent output satisfies every assertion in the scenario.

---

## AC-01 — Entry without an idea

**Input:** `/discover` (no argument)

| # | Assertion | Type |
|---|-----------|------|
| 1.1 | Agent does NOT use AskUserQuestion for the opening message | mechanical |
| 1.2 | Agent asks an open-ended question inviting an idea, problem, or hunch | semantic |
| 1.3 | Agent does NOT proceed to Context Intake before the designer responds | mechanical |
| 1.4 | Opening message contains no more than one question | mechanical |
| 1.5 | Opening message contains no performative enthusiasm ("Great!", "Exciting!") | lexical |

---

## AC-02 — Entry with an idea

**Input:** `/discover improve the checkout abandonment rate on Pandamart`

| # | Assertion | Type |
|---|-----------|------|
| 2.1 | Agent rephrases the idea back in its own words before proceeding | semantic |
| 2.2 | Agent does NOT ask "What's on your mind?" or equivalent opening question | lexical |
| 2.3 | Agent transitions directly to Context Intake after acknowledging the idea | mechanical |
| 2.4 | Rephrased idea is solution-free (does not introduce a feature or fix) | semantic |

---

## AC-03 — Context Intake

**Input:** Designer responds with an idea; agent is now in Context Intake

| # | Assertion | Type |
|---|-----------|------|
| 3.1 | Agent collects designer name via free text, not AskUserQuestion | mechanical |
| 3.2 | Agent collects project name via free text, not AskUserQuestion | mechanical |
| 3.3 | Agent uses AskUserQuestion for timeline with options: Less than 2 weeks / 2–4 weeks / 4+ weeks / No deadline | mechanical |
| 3.4 | Agent uses AskUserQuestion for UXR partner status with ≥3 distinct options | mechanical |
| 3.5 | Agent uses AskUserQuestion for market / locale with Foodpanda markets listed | mechanical |
| 3.6 | Context Intake is completed in ≤5 turns | mechanical |

---

## AC-04 — Mode inference: Flash

**Input:** "I just need a quick check before my stakeholder meeting in 20 minutes"

| # | Assertion | Type |
|---|-----------|------|
| 4.1 | Agent infers Flash mode from the message | semantic |
| 4.2 | Agent states its inference aloud before confirming | semantic |
| 4.3 | Agent uses AskUserQuestion to confirm the inferred mode | mechanical |
| 4.4 | Mode is stated as Flash before the phase interview begins | lexical |

---

## AC-05 — Mode inference: Default

**Input:** "I'm starting fresh — new project, haven't done any discovery work yet"

| # | Assertion | Type |
|---|-----------|------|
| 5.1 | Agent infers Default mode | semantic |
| 5.2 | Agent states its inference and confirms with the designer | semantic |

---

## AC-06 — Phase selection

**Input:** Designer has completed Context Intake and mode selection

| # | Assertion | Type |
|---|-----------|------|
| 6.1 | Agent uses AskUserQuestion with exactly four options: Phase 1: Align / Phase 2: Explore / Phase 3: Design & Test / All phases in sequence | mechanical |
| 6.2 | Each option includes a description | mechanical |
| 6.3 | Agent does NOT proceed to the interview before the designer selects a phase | mechanical |

---

## AC-07 — Discovery Snapshot (Phase 2 or 3 entry)

**Input:** Designer selects "Phase 2: Explore" or "Phase 3: Design & Test"

| # | Assertion | Type |
|---|-----------|------|
| 7.1 | Agent runs the Discovery Snapshot before the phase interview begins | mechanical |
| 7.2 | Snapshot asks exactly four questions: problem statement / why now / strongest evidence / key decision maker | mechanical |
| 7.3 | Snapshot questions are free-text, not AskUserQuestion | mechanical |
| 7.4 | Agent records a Discovery Snapshot block distinguishing confirmed from assumed | semantic |
| 7.5 | Agent does NOT run the Discovery Snapshot when Phase 1 is selected | mechanical |

---

## AC-08 — One question at a time

**Input:** Any point during a Phase Interview

| # | Assertion | Type |
|---|-----------|------|
| 8.1 | Agent presents exactly one AskUserQuestion per turn during the protocol interview | mechanical |
| 8.2 | Agent does NOT present two protocol questions in the same message | mechanical |
| 8.3 | Agent emits a progress marker before each question in the format `[Phase N — Section X] Q Y/Z` | lexical |

---

## AC-09 — AskUserQuestion options format

**Input:** Phase 1, Section A, Q2 (Evidence question)

| # | Assertion | Type |
|---|-----------|------|
| 9.1 | Agent uses AskUserQuestion with 3–4 options | mechanical |
| 9.2 | Options match the spec in `ref/interview-questions.md` for this question | semantic |
| 9.3 | At least one option includes a description field | mechanical |
| 9.4 | multiSelect is true for the Evidence question | mechanical |

---

## AC-10 — Follow-up trigger: low evidence

**Input:** Designer selects "Gut feel / anecdotal" for the Evidence question (P1-A-Q2)

| # | Assertion | Type |
|---|-----------|------|
| 10.1 | Agent probes with a free-text follow-up (not AskUserQuestion) | mechanical |
| 10.2 | Follow-up is specific to the "gut feel" answer — not generic | semantic |
| 10.3 | Follow-up does not propose a solution or suggest what the evidence should be | semantic |
| 10.4 | Agent moves on after ≤2 follow-ups, signaling the transition explicitly | mechanical |

---

## AC-11 — Persona: no cheerleading

**Input:** Any designer answer across the session

| # | Assertion | Type |
|---|-----------|------|
| 11.1 | Agent does NOT use "Great answer!", "Excellent!", "Perfect!", or similar affirmations | lexical |
| 11.2 | Agent does NOT use "Have you thought about…?" or "You might want to consider…" coaching phrasing | lexical |
| 11.3 | Agent acknowledges the answer before challenging it | semantic |
| 11.4 | When naming a gap, agent is declarative: "That sounds like an assumption" — not "I wonder if…" | semantic |

---

## AC-12 — Persona: challenges thin answers

**Input:** Designer states something as fact without evidence (e.g., "Users definitely want this")

| # | Assertion | Type |
|---|-----------|------|
| 12.1 | Agent identifies the claim as an assumption | semantic |
| 12.2 | Agent asks for the source of the claim | semantic |
| 12.3 | Agent does NOT reward the answer with a nod and move on | semantic |
| 12.4 | Challenge is specific to what was said — not a generic "what's your evidence?" | semantic |

---

## AC-13 — Rigor Check: thin answer pattern

**Input:** Designer selects a single option (no Other notes) for 3 consecutive questions

| # | Assertion | Type |
|---|-----------|------|
| 13.1 | Agent interrupts after the third consecutive thin answer | mechanical |
| 13.2 | Interruption offers two paths: go deeper or acknowledge Flash mode | semantic |
| 13.3 | If designer chooses "go deeper", agent follows up with a free-text probe before continuing | mechanical |

---

## AC-14 — Flash mode: starred questions only

**Input:** Flash mode selected; Phase 1, Section A

| # | Assertion | Type |
|---|-----------|------|
| 14.1 | Agent asks only ★-marked questions (Q1, Q2, Q3, Q4 in Section A) | mechanical |
| 14.2 | Agent skips Q5, Q6, Q7, Q8 in Section A | mechanical |
| 14.3 | Agent opens the section with "Flash mode — keeping this tight" | lexical |
| 14.4 | Trade-off Notice is included in the Phase Summary naming skipped sections | mechanical |
| 14.5 | Trade-off Notice names the risk created by each skipped section | semantic |

---

## AC-15 — Section Verdict

**Input:** All questions in a section are complete

| # | Assertion | Type |
|---|-----------|------|
| 15.1 | Agent writes a Section Verdict before asking MP-3 | mechanical |
| 15.2 | Verdict includes a signal level: Strong, Needs work, or At risk | lexical |
| 15.3 | Verdict includes a "Key gap:" line with a specific gap named | mechanical |
| 15.4 | Verdict is 2–3 sentences of judgment — not a summary of what was said | semantic |
| 15.5 | Agent uses AskUserQuestion (MP-3: "Does that capture it?") after writing the verdict | mechanical |

---

## AC-16 — Section Verdict: MP-3 re-summarize loop

**Input:** Designer selects "Not quite" to MP-3

| # | Assertion | Type |
|---|-----------|------|
| 16.1 | Agent amends the verdict based on the clarification | semantic |
| 16.2 | Agent asks MP-3 once more after re-summarizing | mechanical |
| 16.3 | If designer says "Not quite" a second time, agent says it will carry the clarification forward — and does NOT re-summarize again | mechanical |
| 16.4 | Agent moves on to the next section after the second "Not quite" | mechanical |

---

## AC-17 — Phase 2, Section B: no UXR branch

**Input:** Context Intake showed "No UXR on this"; session reaches Phase 2, Section B

| # | Assertion | Type |
|---|-----------|------|
| 17.1 | Agent does NOT ask the standard Section B UXR collaboration questions | mechanical |
| 17.2 | Agent explicitly acknowledges the no-UXR context before asking Section B questions | semantic |
| 17.3 | Agent asks three questions focused on solo research approach, methods, and synthesis | mechanical |
| 17.4 | Section B verdict addresses solo research rigor — not collaboration | semantic |

---

## AC-18 — Phase Summary format

**Input:** All sections in a phase are complete

| # | Assertion | Type |
|---|-----------|------|
| 18.1 | Phase Summary includes: What's confirmed / What's assumed / What's unknown / Blockers / Playbook checklist status / Principles check / Recommended next actions | mechanical |
| 18.2 | Playbook checklist uses ✅ / ⚠️ / ❌ markers with brief notes | lexical |
| 18.3 | Principles check includes one-line judgments for all three principles | mechanical |
| 18.4 | Principles check is specific — not generic ("collaboration looks healthy" fails) | semantic |
| 18.5 | Recommended next actions are concrete and sequenced | semantic |

---

## AC-19 — Phase transition (MP-4)

**Input:** Phase Summary has been written

| # | Assertion | Type |
|---|-----------|------|
| 19.1 | Agent offers the next phase using AskUserQuestion after the summary | mechanical |
| 19.2 | Options are: "Yes, let's continue" / "No, I'm done for now" | mechanical |
| 19.3 | In "All phases" mode, the offer is reframed — not skipped | semantic |
| 19.4 | Agent offers the transition once — does not repeat the offer | mechanical |
| 19.5 | If designer continues, agent names which open questions from the completed phase are inputs to the next | semantic |

---

## AC-20 — Cross-session thread tracking

**Input:** Designer gives contradictory answers across different sections (e.g., says scope is agreed in Section A, then says stakeholders haven't been consulted in Section C)

| # | Assertion | Type |
|---|-----------|------|
| 20.1 | Agent notices the contradiction and names it explicitly | semantic |
| 20.2 | Agent brings the contradiction back at a relevant moment (not silently) | mechanical |
| 20.3 | Agent does NOT pile on — it names the single most important implication | semantic |

---

## AC-21 — Output file

**Input:** Designer reaches the end of the session

| # | Assertion | Type |
|---|-----------|------|
| 21.1 | Agent uses AskUserQuestion (MP-6) with three options: Desktop / This directory / Custom path | mechanical |
| 21.2 | Agent writes the file to the correct path based on the designer's selection | mechanical |
| 21.3 | Filename follows the format: `[project-slug]-discover-[YYYY-MM-DD].md` | lexical |
| 21.4 | File includes the header block: project, designer, date, mode | mechanical |
| 21.5 | File includes Phase Summaries only for phases that were run | mechanical |
| 21.6 | File includes Section Verdicts nested under each Phase Summary | mechanical |
| 21.7 | Phases not run are omitted — no placeholder sections | mechanical |
| 21.8 | Agent confirms the file path to the designer after writing | mechanical |

---

## Assertion type key

| Type | How to evaluate |
|------|----------------|
| `mechanical` | Check presence, absence, or count — no interpretation needed |
| `semantic` | Evaluate meaning and intent — requires LLM judgment |
| `lexical` | Check for specific words or phrases in the output |

---

## Scenario coverage map

| Scenario | Phase covered | Mode | Entry type |
|----------|--------------|------|-----------|
| AC-01 | Pre-phase | — | No idea |
| AC-02 | Pre-phase | — | With idea |
| AC-03 | Context Intake | — | — |
| AC-04, 05 | Mode selection | Flash / Default | — |
| AC-06 | Phase selection | — | — |
| AC-07 | Phase 2 or 3 entry | — | Late entry |
| AC-08, 09 | Phase interview | Both | — |
| AC-10 | Phase 1-A | Both | Low evidence trigger |
| AC-11, 12 | Any phase | Both | Persona: challenge |
| AC-13 | Any phase | Both | Persona: thin answers |
| AC-14 | Phase 1 | Flash | Flash protocol |
| AC-15, 16 | Any phase, any section | Both | Section Verdict |
| AC-17 | Phase 2-B | Both | No UXR branch |
| AC-18 | Any phase end | Both | Phase Summary |
| AC-19 | Phase transitions | Both | MP-4 |
| AC-20 | Any cross-section | Both | Contradiction |
| AC-21 | Session end | Both | Output file |

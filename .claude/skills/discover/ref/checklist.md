---
name: Checklist
description: 10-point playbook checklist with done criteria per item, plus Section Verdict and Phase Summary formats
type: reference
---

# Discovery Checklist and Output Formats

---

## 10-Point Playbook Checklist

Use this checklist when writing Phase Summaries. Mark each item ✅ / ⚠️ / ❌ based on done criteria.

| # | Item | Phase | Done criteria |
|---|------|-------|---------------|
| 1 | Discovery goal and problem space is defined | 1 | Designer can state a one-sentence problem (no solution mentioned); problem has at least one piece of non-anecdotal evidence behind it |
| 2 | Assumptions, unknowns, and constraints are documented | 1 | Designer has named ≥3 unvalidated assumptions and identified what they most need to learn; deliberate out-of-scope areas are named |
| 3 | Roles, responsibilities, and expectations are defined | 1 | Designer can state who is doing what (Designer, UXR, PM, Analytics); team has agreed — not just the designer's view |
| 4 | Existing knowledge is mapped and documented | 2 | Pandora / NotebookLM reviewed; prior UXR and analytics reviewed; gaps between data and team beliefs named |
| 5 | Root cause is clear — not just symptoms | 2 | Insights are structured with user + behavior + context + cause; the team is not just describing what users do |
| 6 | Opportunities are prioritized | 2 | HMW statements written and solution-neutral; prioritization method stated; what's de-prioritized and why is documented |
| 7 | Cross-functional alignment on findings | 2 | At minimum PM and Analytics have engaged with findings; synthesis was not done in isolation |
| 8 | Multiple design directions explored (safe + brave) | 3 | At least two directions exist; at least one is divergent from the expected path |
| 9 | Solutions tested and de-risked with users | 3 | Concept testing happened; perceived value (not usability) was the primary test objective; participant profile matches Phase 1 problem space |
| 10 | Next steps prioritized, aligned, and documented | 3 | Roadmap proposal exists with ownership; open questions are documented; success metrics are defined; stakeholder ask is explicit |

---

## Section Verdict Format

Write a Section Verdict after every section, before asking MP-3. This is a judgment — not a summary of what was said.

```
**[Section name] — [Signal]**

[2–3 sentences: what's solid, what's shaky, what's missing entirely. Name specifics — not generic gaps.]

Key gap: [The single most important thing that's unclear or unaddressed. One sentence.]
```

### Signal levels

| Signal | Meaning |
|--------|---------|
| `Strong` | Coverage is solid; no critical gaps; discovery can proceed confidently in this area |
| `Needs work` | Some coverage but one or more important areas are thin or assumed without evidence |
| `At risk` | A critical gap exists that could undermine the discovery if not addressed before moving on |

### Verdict examples

**Strong:**
```
**The Problem Space — Strong**

The problem statement is clear and solution-free. Evidence is qualitative and quantitative. The 'why now' is tied to an OKR with business sponsorship.

Key gap: The success definition for users is solid; the business success definition is still conceptual.
```

**Needs work:**
```
**Assumptions & Unknowns — Needs work**

The team has named their primary assumption (frequency of the problem) and knows what they need to learn. However, what happens if the assumption is wrong hasn't been fully worked through — the answer assumed the assumption would change the solution, not necessarily the problem framing.

Key gap: The consequences of wrong assumptions haven't been traced back to the problem statement.
```

**At risk:**
```
**Stakeholders & Team — At risk**

Stakeholders are identified but the problem framing hasn't been shared with them. Roles are in the designer's head but not agreed with the team. The timeline is externally driven with no scope adjustment.

Key gap: The discovery is proceeding without stakeholder alignment on the problem — findings may be received as a surprise.
```

---

## Phase Summary Format

Write a Phase Summary after all sections in a phase are complete. This synthesizes across section verdicts — it does not repeat them.

```markdown
## Phase [N]: [Name] — Summary
**Project:** [name] | **Designer:** [name] | **Mode:** Flash / Default

### What's confirmed (with evidence)
- [item and the evidence behind it]
- [item and the evidence behind it]

### What's assumed (needs validation)
- [item and what would happen if the assumption is wrong]
- [item and what would happen if the assumption is wrong]

### What's unknown (needs investigation)
- [item and why it matters for the next phase]
- [item and why it matters for the next phase]

### Blockers
- [anything that cannot move forward without external input — or "None identified"]

### Playbook checklist status
- ✅ [item covered — brief note on evidence]
- ⚠️ [item at risk — why it's shaky]
- ❌ [item not addressed — consequence if it stays unaddressed]

### Principles check
- **Think Collaboratively:** [one-line judgment — specific, not generic]
- **Move at Lightspeed:** [one-line judgment — specific, not generic]
- **Communicate Smoothly:** [one-line judgment — specific, not generic]

### Recommended next actions
- [concrete, sequenced action with owner or dependency named]
- [concrete, sequenced action with owner or dependency named]
```

For Flash mode, append:

```markdown
### Trade-off notice
Sections abbreviated in Flash mode: [list]. Skipping these creates the following risks:
- [Section X]: [specific risk if this area isn't covered before moving on]
- [Section Y]: [specific risk]
```

### Phase summary guidance

- "What's confirmed" means the designer provided evidence — not just a claim. If the evidence is weak, put it in "What's assumed."
- "What's assumed" means the designer stated something as fact but the source is a hunch, a stakeholder's view, or an untested belief.
- "What's unknown" means it was acknowledged as a gap — something the discovery needs to address.
- Blockers are things the designer cannot resolve alone — they require external input, decisions, or access.
- Checklist status maps to the 10-point checklist above. Use the done criteria to assign ✅ / ⚠️ / ❌.
- Principles check uses the evaluative signals from `ref/principles.md`. Never write a generic line ("collaboration looks healthy") — name a specific signal.
- Recommended next actions should be sequenced and named: not "align with stakeholders" but "Align with [specific stakeholder] on the problem framing before research begins."

---

## Output File Structure

The final output file combines all Phase Summaries and Section Verdicts for the session.

```markdown
# Discovery Notes — [Project Name]
**Designer:** [name] | **Date:** [YYYY-MM-DD] | **Mode:** Flash / Default

## Initial Prompt
[The idea / problem / input the designer provided at the start of the session]

## Phase 1: Align — Summary
[Full Phase 1 Summary in the format above]

### Section verdicts
**The Problem Space — [Signal]**
[verdict text]

**Assumptions & Unknowns — [Signal]**
[verdict text]

**Stakeholders & Team — [Signal]**
[verdict text]

## Phase 2: Explore — Summary
[Full Phase 2 Summary in the format above — omit if Phase 2 was not run]

### Section verdicts
**Existing Knowledge — [Signal]**
[verdict text]

**Research Collaboration — [Signal]**
[verdict text]

**Opportunity Framing — [Signal]**
[verdict text]

## Phase 3: Design & Test — Summary
[Full Phase 3 Summary in the format above — omit if Phase 3 was not run]

### Section verdicts
**Solution Exploration — [Signal]**
[verdict text]

**Concept Testing — [Signal]**
[verdict text]

**Measurement & Next Steps — [Signal]**
[verdict text]

**Storytelling & Stakeholder Readiness — [Signal]**
[verdict text]
```

Phases not run are omitted entirely. No placeholder sections.

---
name: Interview Questions
description: Full question bank for all three discovery phases with AskUserQuestion specs, Flash markers, and follow-up triggers
type: reference
---

# Interview Questions

All protocol questions use AskUserQuestion. Options cover meaningfully distinct situations, not all possible answers. "Other" is always available as an implicit escape hatch. Follow-up triggers identify which selections prompt a free-text probe (max 2 follow-ups per question before moving on).

---

## Phase 1: Align

### Section A — The Problem Space

**P1-A-Q1** ★
```
question: "What is the problem you're trying to explore? Describe it in one sentence — without mentioning any solution or feature."
header: "Problem"
multiSelect: false
is_starred: true
options:
  - label: "I have a clear one-sentence problem statement"
    description: "The problem is articulated and solution-free."
  - label: "I have a rough idea but it's still fuzzy"
    description: "The problem space isn't fully defined yet."
  - label: "The problem was handed to me from a brief or stakeholder ask"
    description: "I'm working from someone else's framing."
  - label: "I'm starting from a feature request — I need to reverse into the problem"
    description: "A solution exists; the problem behind it isn't explicit."
follow_up_trigger: "handed to me" (check whether the designer has tested alignment with the framing), "starting from a feature request" (flag assumption risk immediately)
```

**P1-A-Q2** ★
```
question: "What evidence do you have that this problem is real?"
header: "Evidence"
multiSelect: true
is_starred: true
options:
  - label: "Quantitative data"
    description: "Analytics, funnel metrics, SEQ scores."
  - label: "Qualitative research"
    description: "User interviews, observations, prior UXR."
  - label: "Stakeholder signal"
    description: "Escalations, feedback, complaints."
  - label: "Gut feel / anecdotal"
    description: "No formal evidence yet."
follow_up_trigger: "Gut feel / anecdotal" — ask: "What would it take to move that from a hunch to an evidence base?"
```

**P1-A-Q3** ★
```
question: "Why is this problem worth solving now — what's the business or strategic driver?"
header: "Driver"
multiSelect: false
is_starred: true
options:
  - label: "Roadmap priority or OKR"
    description: "It's tied to a named objective this cycle."
  - label: "Escalation or complaint spike"
    description: "Something went wrong or volume increased."
  - label: "Competitive or market pressure"
    description: "Competitors moved or a market window is open."
  - label: "Not clear — I don't have a strong 'why now'"
    description: "The urgency hasn't been articulated."
follow_up_trigger: "Not clear" — ask: "Who owns the decision to run this discovery, and what would they say if asked why now?"
```

**P1-A-Q4** ★
```
question: "What is explicitly out of scope for this discovery? Has that been agreed with stakeholders?"
header: "Scope"
multiSelect: false
is_starred: true
options:
  - label: "Scope is defined and agreed with stakeholders"
    description: "There's a shared understanding of what's excluded."
  - label: "I have scope in mind but it hasn't been formally agreed"
    description: "My mental model of scope isn't shared yet."
  - label: "Scope hasn't been discussed yet"
    description: "Everything is potentially in scope."
  - label: "The scope is very broad — no constraints yet"
    description: "Nothing is explicitly excluded."
follow_up_trigger: "hasn't been discussed", "very broad" — ask: "What's the risk of the scope expanding once you're mid-discovery?"
```

**P1-A-Q5**
```
question: "Who first identified this problem?"
header: "Origin"
multiSelect: false
is_starred: false
options:
  - label: "Stakeholder or leadership"
    description: "It came from above."
  - label: "Data or analytics"
    description: "A signal in the data surfaced it."
  - label: "User feedback or research"
    description: "Users named it directly."
  - label: "My own observation or hypothesis"
    description: "I noticed it in my own work."
follow_up_trigger: "Stakeholder or leadership" — ask: "Do you know whose agenda this serves, and does that create any constraints on the problem framing?"
```

**P1-A-Q6**
```
question: "Has this problem been partially explored before? What did prior research or data say?"
header: "Prior work"
multiSelect: false
is_starred: false
options:
  - label: "Yes — I've reviewed the prior research or data"
    description: "I know what was found."
  - label: "Yes — but I haven't reviewed it yet"
    description: "It exists; I haven't looked."
  - label: "Partially — some prior work but it's incomplete"
    description: "There's a starting point but gaps remain."
  - label: "No — this is fresh territory"
    description: "No prior exploration exists."
follow_up_trigger: "Yes — but I haven't reviewed it" — ask: "What's preventing you from reviewing it before this discovery goes further?"
```

**P1-A-Q7**
```
question: "What would 'solving' this problem look like — for users and for the business? Are those the same thing?"
header: "Success shape"
multiSelect: false
is_starred: false
options:
  - label: "Clear for both — I can describe user and business outcomes"
    description: "User and business success are mapped."
  - label: "Clear for users, less clear for the business"
    description: "User value is obvious; business value is assumed."
  - label: "Clear for the business, less clear for users"
    description: "Business case is made; user benefit is vague."
  - label: "Not yet defined for either"
    description: "Success hasn't been articulated."
follow_up_trigger: "Not yet defined for either" — ask: "Without a success definition, how will you know when to stop discovering?"
```

**P1-A-Q8**
```
question: "Is there a solution someone already has in mind? How are you parking that?"
header: "Pre-solution"
multiSelect: false
is_starred: false
options:
  - label: "Yes — I've explicitly parked it and noted the assumption"
    description: "It's documented as an assumption, not a given."
  - label: "Yes — but it's not formally parked; it's just hanging there"
    description: "The idea is present but not named as an assumption."
  - label: "Yes — and it's actively shaping the discovery"
    description: "The solution is guiding what we're looking for."
  - label: "No — the team hasn't jumped to solutions"
    description: "We're genuinely in problem space."
follow_up_trigger: "actively shaping the discovery" — ask: "The playbook flags this as a risk. What would it take to park the solution and let the evidence lead?", "not formally parked" — ask: "What's the risk if it quietly becomes the assumed answer?"
```

---

### Section B — Assumptions & Unknowns

**P1-B-Q1** ★
```
question: "What are the top assumptions your team holds about this problem space that haven't been validated?"
header: "Top assumption"
multiSelect: false
is_starred: true
options:
  - label: "We assume users experience this problem frequently"
    description: "Frequency and severity are assumed, not measured."
  - label: "We assume this is the root cause, not a symptom"
    description: "We haven't traced whether something upstream drives this."
  - label: "We assume users want the solution direction we have in mind"
    description: "Desirability is assumed, not tested."
  - label: "We assume this problem affects the right user segment"
    description: "Who suffers most is assumed, not confirmed."
follow_up_trigger: always — ask: "What would happen if that assumption is wrong — does it change the problem framing or just the solution?"
```

**P1-B-Q2** ★
```
question: "What do you most need to learn in this discovery — and why would that learning change decisions?"
header: "Key learning"
multiSelect: false
is_starred: true
options:
  - label: "Whether the problem is as frequent or severe as we think"
    description: "Scope and priority depend on this."
  - label: "What's actually causing the problem — the root cause"
    description: "We're solving symptoms without tracing the source."
  - label: "Whether users would value our proposed solution direction"
    description: "We need desirability evidence before investing."
  - label: "Which user segment is most affected"
    description: "Targeting depends on knowing who this matters to most."
follow_up_trigger: always — ask: "If you learned the opposite of what you expect — what decision would that change?"
```

**P1-B-Q3**
```
question: "What would happen if one of your top assumptions turned out to be wrong?"
header: "Assumption risk"
multiSelect: false
is_starred: false
options:
  - label: "It would fundamentally change the problem framing"
    description: "We'd need to restart or reorient the discovery."
  - label: "It would change which users we design for"
    description: "The target segment would shift."
  - label: "It would invalidate the proposed solution"
    description: "The solution direction would need to change."
  - label: "It would be a signal to stop the discovery"
    description: "The problem isn't worth solving as framed."
follow_up_trigger: none — all signals are useful; follow up only if answer contradicts earlier answers.
```

**P1-B-Q4**
```
question: "What would a failed discovery look like — not a research failure, but a discovery that didn't deliver value?"
header: "Failure mode"
multiSelect: false
is_starred: false
options:
  - label: "We end up with the same solution we started with, just validated"
    description: "Confirmation bias shaped the whole process."
  - label: "The output doesn't change any decisions"
    description: "The findings are acknowledged but ignored."
  - label: "Stakeholders don't engage with the findings"
    description: "We produced output nobody read or acted on."
  - label: "We haven't thought about this"
    description: "Failure modes haven't been articulated."
follow_up_trigger: "We haven't thought about this" — ask: "Naming failure modes up front often shapes what you protect during discovery — worth spending a minute on."
```

**P1-B-Q5**
```
question: "Are there things you're deliberately not exploring — and have you documented why?"
header: "Deliberate gaps"
multiSelect: false
is_starred: false
options:
  - label: "Yes — scoped out areas are documented with the rationale"
    description: "The boundary is explicit and recorded."
  - label: "Yes — but it's informal, not documented"
    description: "The team knows but it's not written down."
  - label: "Not yet — this hasn't been explicitly discussed"
    description: "What's out of scope isn't named."
  - label: "No — we're trying to explore everything"
    description: "No explicit boundaries have been set."
follow_up_trigger: "trying to explore everything" — ask: "Unlimited scope tends to produce unfocused output. What would you cut if you had to narrow by 30%?"
```

---

### Section C — Stakeholders & Team

**P1-C-Q1** ★
```
question: "Who are your key stakeholders — and are they aligned on the problem framing, or is that still being built?"
header: "Stakeholders"
multiSelect: false
is_starred: true
options:
  - label: "Identified and aligned on the problem framing"
    description: "Key stakeholders share the same problem definition."
  - label: "Identified but not fully aligned yet"
    description: "There are stakeholders who see it differently."
  - label: "Identified but I haven't talked to them about framing"
    description: "They're involved but alignment hasn't been tested."
  - label: "Not yet fully identified"
    description: "The stakeholder map isn't complete."
follow_up_trigger: "not fully aligned", "haven't talked to them about framing" — ask: "What's the risk of proceeding with research before that alignment exists?"
```

**P1-C-Q2** ★
```
question: "Who is doing what — Designer, UXR, Product, Analytics? Is that clearly agreed?"
header: "Roles"
multiSelect: false
is_starred: true
options:
  - label: "Roles are clear and agreed with the team"
    description: "Everyone knows their responsibility."
  - label: "I know what I'm doing; others' roles are less defined"
    description: "My remit is clear; the team's isn't."
  - label: "Loosely agreed but not formally defined"
    description: "There's a shared understanding but no explicit agreement."
  - label: "Roles haven't been discussed"
    description: "No one has agreed on who owns what."
follow_up_trigger: "not formally defined", "haven't been discussed" — ask: "Who would you call if something fell through a gap — is there a default owner?"
```

**P1-C-Q3** ★
```
question: "Is there tension between the user problem and the business goal?"
header: "Tension"
multiSelect: false
is_starred: true
options:
  - label: "No — user and business goals are aligned"
    description: "Solving for users also serves the business."
  - label: "Some tension but it's acknowledged and manageable"
    description: "The conflict is named and being navigated."
  - label: "Significant tension that hasn't been resolved"
    description: "Business and user needs point in different directions."
  - label: "I haven't mapped this tension yet"
    description: "The relationship between user and business goals isn't explicit."
follow_up_trigger: "significant tension", "haven't mapped" — ask: "If user and business goals point in opposite directions, what principle guides the decision?"
```

**P1-C-Q4**
```
question: "Are there stakeholders who might push back on the problem framing — do you know why?"
header: "Pushback"
multiSelect: false
is_starred: false
options:
  - label: "Yes — I know who and why; I'm managing it"
    description: "The resistance is known and being addressed."
  - label: "Possibly — I'm not sure where resistance would come from"
    description: "There may be pushback but the source is unclear."
  - label: "No — I don't expect pushback on the framing"
    description: "The problem definition is broadly accepted."
  - label: "I haven't thought about this yet"
    description: "Stakeholder resistance hasn't been mapped."
follow_up_trigger: "possibly", "haven't thought about this" — ask: "Unmanaged pushback tends to surface late, when the work is already invested — worth surfacing now."
```

**P1-C-Q5**
```
question: "Is there a timeline, and what's driving it?"
header: "Timeline driver"
multiSelect: false
is_starred: false
options:
  - label: "Hard deadline — product or release cycle"
    description: "The timeline is fixed externally."
  - label: "Soft deadline — stakeholder expectation"
    description: "There's a general expectation but no hard date."
  - label: "No external deadline — we're setting our own pace"
    description: "The timeline is within the team's control."
  - label: "The timeline is unclear"
    description: "No one has stated when discovery needs to close."
follow_up_trigger: none — record for use in evaluating "Move at Lightspeed" principle.
```

**P1-C-Q6**
```
question: "Are there market or locale-specific constraints for this discovery?"
header: "Market constraints"
multiSelect: true
is_starred: false
options:
  - label: "Language or localization requirements"
    description: "Content must work in specific languages or formats."
  - label: "Regulatory or legal constraints for this market"
    description: "There are rules that shape what's possible."
  - label: "Operational differences — logistics, vendor, or partner"
    description: "The market operates differently from others."
  - label: "No specific constraints for this market"
    description: "Standard assumptions apply."
follow_up_trigger: none — record for phase summary.
```

---

## Phase 2: Explore

### Section A — Existing Knowledge

**P2-A-Q1** ★
```
question: "What do you already know about this problem space from previous research, data, or benchmarking?"
header: "Existing knowledge"
multiSelect: false
is_starred: true
options:
  - label: "Solid base — I've reviewed prior research and data"
    description: "There's a real foundation to build on."
  - label: "Some prior knowledge but gaps remain"
    description: "Partial foundation; new research will fill gaps."
  - label: "Very little — this is a fresh area"
    description: "Starting nearly from scratch."
  - label: "Prior work exists but I haven't reviewed it yet"
    description: "The knowledge is there; I haven't accessed it."
follow_up_trigger: "very little", "haven't reviewed" — ask: "What's the risk of running new research before reviewing what's already been done?"
```

**P2-A-Q2** ★
```
question: "What does the data say — funnel metrics, SEQ scores, analytics? Has Analytics been involved?"
header: "Data"
multiSelect: false
is_starred: true
options:
  - label: "Strong quantitative signal — Analytics is actively involved"
    description: "Data is informing the problem framing."
  - label: "Some data exists but it's partial or inconclusive"
    description: "There's signal but it doesn't tell the full story."
  - label: "Data exists but I haven't engaged Analytics yet"
    description: "The data is accessible; the conversation hasn't happened."
  - label: "No quantitative data for this problem yet"
    description: "Data hasn't been pulled or doesn't exist."
follow_up_trigger: "partial or inconclusive", "haven't engaged Analytics" — ask: "What specific data would make the problem framing more defensible?"
```

**P2-A-Q3** ★
```
question: "Have you reviewed prior UXR from Pandora or NotebookLM on this topic? What did it surface?"
header: "Pandora review"
multiSelect: false
is_starred: true
options:
  - label: "Yes — I reviewed it and found relevant findings"
    description: "Prior UXR is informing this discovery."
  - label: "Yes — but nothing directly relevant came up"
    description: "Reviewed; not applicable."
  - label: "No — I haven't checked Pandora or NotebookLM yet"
    description: "The review hasn't happened."
  - label: "Not applicable — Pandora/NotebookLM wasn't relevant"
    description: "The tools don't cover this area."
follow_up_trigger: "haven't checked" — ask: "What's the cost of discovering something in Pandora after commissioning new research?"
```

**P2-A-Q4**
```
question: "What gaps exist between what the data shows and what the team believes?"
header: "Data vs. belief"
multiSelect: false
is_starred: false
options:
  - label: "Aligned — data and team beliefs match"
    description: "No significant divergence."
  - label: "Some gaps — the data is more nuanced than the team thinks"
    description: "The team is oversimplifying."
  - label: "Significant gaps — team narrative doesn't match the data"
    description: "The team's story and the data conflict."
  - label: "I don't know — I haven't compared them"
    description: "The comparison hasn't been made."
follow_up_trigger: "significant gaps" — ask: "When the team's narrative conflicts with data, which tends to win?", "haven't compared" — ask: "That comparison is worth making before research begins — what would it take to do it?"
```

**P2-A-Q5**
```
question: "Have you done a competitive or benchmark analysis?"
header: "Benchmark"
multiSelect: false
is_starred: false
options:
  - label: "Yes — benchmarked against key competitors with documented findings"
    description: "Formal competitive analysis exists."
  - label: "Partially — informal competitor research"
    description: "I've looked but not systematically."
  - label: "No — but I know what competitors do"
    description: "Informal awareness without structured review."
  - label: "No — this area hasn't been benchmarked"
    description: "Competitive context is unknown."
follow_up_trigger: "informally", "no" — ask: "Is there a risk of designing something competitors have already tried and discarded?"
```

---

### Section B — Research Collaboration

**Note:** If Context Intake showed "No UXR on this", skip all five questions below. Instead ask three free-text questions in sequence: (1) "You mentioned there's no UXR partner. How are you approaching research on your own?" (2) "What research methods are you using — or planning to use?" (3) "Who's helping with synthesis — or is it solo?" Write the verdict on solo research rigor, not collaboration.

**P2-B-Q1** ★ *(standard branch — UXR partner present)*
```
question: "Are you aligned with your UXR partner on research questions, hypothesis, success signals, and participant segmentation?"
header: "UXR alignment"
multiSelect: false
is_starred: true
options:
  - label: "Fully aligned on all four"
    description: "Questions, hypothesis, signals, and segmentation are agreed."
  - label: "Mostly aligned — a few things to finalize"
    description: "Broadly agreed; details pending."
  - label: "Partially aligned — some key areas still unresolved"
    description: "Fundamental gaps in alignment remain."
  - label: "Not yet aligned — conversations haven't started"
    description: "Alignment work hasn't begun."
follow_up_trigger: "not yet aligned", "still unresolved" — ask: "What's the most consequential open item between you and UXR right now?"
```

**P2-B-Q2** ★
```
question: "Are you participating in research synthesis workshops — or only receiving the output?"
header: "Synthesis role"
multiSelect: false
is_starred: true
options:
  - label: "Actively co-synthesizing with UXR"
    description: "Part of the sense-making, not just the reporting."
  - label: "Attending workshops but mostly observing"
    description: "Present but not driving synthesis."
  - label: "Receiving output only — not in the synthesis"
    description: "Getting the results after the work is done."
  - label: "We haven't discussed this yet"
    description: "My role in synthesis hasn't been agreed."
follow_up_trigger: "output only", "haven't discussed" — ask: "What's the cost of not being in the room when the insights are being formed?"
```

**P2-B-Q3**
```
question: "Have you been invited to observe user sessions or co-present findings?"
header: "Session access"
multiSelect: false
is_starred: false
options:
  - label: "Yes — observing sessions and co-presenting"
    description: "Full involvement in both."
  - label: "Yes — but only some sessions"
    description: "Partial access."
  - label: "No — UXR is running sessions independently"
    description: "No direct access to sessions."
  - label: "Sessions haven't started yet"
    description: "Too early to know."
follow_up_trigger: "running independently" — ask: "What's the plan for transferring nuance that doesn't make it into the written report?"
```

**P2-B-Q4**
```
question: "Who else is involved in synthesis — is it solo or collaborative?"
header: "Synthesis team"
multiSelect: false
is_starred: false
options:
  - label: "Multi-functional — Designer, UXR, PM, and Analytics"
    description: "Synthesis is genuinely cross-functional."
  - label: "Mostly UXR and Designer"
    description: "Core team only."
  - label: "UXR solo — output is then shared with the team"
    description: "Synthesis happens before cross-functional review."
  - label: "Still being decided"
    description: "Who does synthesis hasn't been agreed."
follow_up_trigger: "UXR solo" — ask: "When UXR synthesizes alone, what's the risk that the framing reflects UXR priorities over product or design ones?"
```

**P2-B-Q5**
```
question: "Are insights being structured with user + behavior + context + cause — or staying at the observation level?"
header: "Insight depth"
multiSelect: false
is_starred: false
options:
  - label: "Full structure — user + behavior + context + cause"
    description: "Insights explain the why, not just the what."
  - label: "Mostly — some components are missing"
    description: "Close but not rigorous."
  - label: "Observation level — noting what users say or do"
    description: "Findings describe behavior without explaining it."
  - label: "Not sure — I haven't assessed the insight format"
    description: "The structure of insights hasn't been reviewed."
follow_up_trigger: "observation level", "not sure" — ask: "An observation tells you what happened. An insight tells you why it matters. Which are you producing?"
```

---

### Section C — Opportunity Framing

**P2-C-Q1** ★
```
question: "How are you translating findings into opportunity areas? What's your prioritization method?"
header: "Prioritization"
multiSelect: false
is_starred: true
options:
  - label: "Impact/effort matrix or structured framework"
    description: "Formal method for prioritizing opportunities."
  - label: "Team vote or dot-voting"
    description: "Collaborative but informal prioritization."
  - label: "No formal method — using judgment"
    description: "Priorities are set by feel."
  - label: "Findings aren't translated into opportunities yet"
    description: "This step hasn't happened."
follow_up_trigger: "no formal method", "not yet" — ask: "What's the risk of stakeholders disagreeing with the prioritization if it's not grounded in a method?"
```

**P2-C-Q2** ★
```
question: "Have you written 'How Might We' statements? Are they actionable without prescribing a solution?"
header: "HMW"
multiSelect: false
is_starred: true
options:
  - label: "Yes — HMWs are written and solution-neutral"
    description: "Framed as opportunities, not feature specs."
  - label: "Yes — but some lean too close to a specific solution"
    description: "A few HMWs are solution-shaped."
  - label: "In progress — not yet finalized"
    description: "HMWs are being drafted."
  - label: "Not yet written"
    description: "This step hasn't started."
follow_up_trigger: "lean too close to a solution" — ask: "Can you give me an example? I want to understand where the framing is closing in.", "not yet written" — ask: "Without HMWs, how are you bridging from findings to design directions?"
```

**P2-C-Q3**
```
question: "Is the impact of the problem estimated — quantitatively or qualitatively?"
header: "Impact estimate"
multiSelect: false
is_starred: false
options:
  - label: "Quantitatively — affected users, revenue, frequency"
    description: "The scale of impact has numbers behind it."
  - label: "Qualitatively — severity and user impact described"
    description: "Impact is characterized but not measured."
  - label: "Not yet estimated"
    description: "The scale of the problem hasn't been assessed."
  - label: "We're not sure how to estimate it"
    description: "The method for sizing impact isn't clear."
follow_up_trigger: "not yet", "not sure" — ask: "Without an impact estimate, how will stakeholders weigh this against competing priorities?"
```

**P2-C-Q4**
```
question: "What are you de-prioritizing from the opportunity set — and why?"
header: "De-prioritized"
multiSelect: false
is_starred: false
options:
  - label: "We've explicitly scoped out areas with documented rationale"
    description: "What's excluded and why is recorded."
  - label: "Some things are informally parked"
    description: "Items are set aside but not documented."
  - label: "We haven't de-prioritized yet — still exploring"
    description: "The full set is still open."
  - label: "Everything is in scope"
    description: "No narrowing has happened."
follow_up_trigger: "everything in scope" — ask: "If everything is in scope, what does that mean for the timeline and depth of coverage?"
```

**P2-C-Q5**
```
question: "Have you helped define experience KPIs that connect user problems to business impact?"
header: "KPIs"
multiSelect: false
is_starred: false
options:
  - label: "Yes — experience KPIs and business metrics are connected"
    description: "User outcomes and business outcomes are linked."
  - label: "Success metrics are defined but not yet KPI-linked"
    description: "Metrics exist; they're not tied to business impact."
  - label: "In progress — working with Analytics and PM"
    description: "Conversations are happening."
  - label: "Not yet defined"
    description: "No metrics have been agreed."
follow_up_trigger: "not yet defined" — ask: "Without agreed metrics, how will you know if the solution worked after launch?"
```

---

## Phase 3: Design & Test

### Section A — Solution Exploration

**P3-A-Q1** ★
```
question: "How many design directions are you exploring?"
header: "Directions"
multiSelect: false
is_starred: true
options:
  - label: "One — converged on a single direction"
    description: "We've landed on one approach."
  - label: "Two — one safe, one braver"
    description: "Safe option and a more divergent alternative."
  - label: "Three or more — still diverging"
    description: "Multiple directions, not yet narrowed."
  - label: "None yet — haven't started designing"
    description: "Design exploration hasn't begun."
follow_up_trigger: "one" — ask: "Was the convergence driven by evidence, or did the team default to the most familiar path?", "none yet" — ask: "What's blocking the start of design exploration?"
```

**P3-A-Q2** ★
```
question: "What fidelity are your concepts — and is that level right for testing perceived value, not usability?"
header: "Fidelity"
multiSelect: false
is_starred: true
options:
  - label: "Low fidelity — sketches or diagrams testing value"
    description: "Deliberately rough to focus on concept, not craft."
  - label: "Mid fidelity — wireframes testing flow and concept"
    description: "Enough structure to understand the idea."
  - label: "High fidelity — polished mockup testing look and feel"
    description: "Close to the final design."
  - label: "No concepts yet"
    description: "Nothing to test."
follow_up_trigger: "high fidelity" — ask: "At high fidelity, users react to the execution, not the concept. Is that the right test at this stage?", "no concepts" — ask: "What's preventing the creation of even rough concepts?"
```

**P3-A-Q3** ★
```
question: "Are you using Bento components as the default, or introducing new patterns? If new, why?"
header: "Patterns"
multiSelect: false
is_starred: true
options:
  - label: "Bento components throughout"
    description: "Staying within the existing design system."
  - label: "Mostly Bento, with one or two new patterns"
    description: "Extending the system deliberately."
  - label: "Introducing new patterns — with documented rationale"
    description: "New patterns exist and the case for them is made."
  - label: "Introducing new patterns — without documented rationale"
    description: "New patterns exist but the justification isn't explicit."
follow_up_trigger: "introducing new patterns — without documented rationale" — ask: "New patterns create engineering and consistency debt. What's the case for going outside Bento here?"
```

**P3-A-Q4**
```
question: "Have you benchmarked against competitor patterns before designing from scratch?"
header: "Competitor patterns"
multiSelect: false
is_starred: false
options:
  - label: "Yes — benchmarked and documented"
    description: "Competitive patterns informed the design."
  - label: "Informally — I've seen what competitors do"
    description: "Awareness without systematic review."
  - label: "No — designed from first principles"
    description: "No competitive reference used."
  - label: "Not applicable to this problem"
    description: "Competitive benchmarking isn't relevant here."
follow_up_trigger: "no" combined with introducing new patterns — ask: "Is there a risk of reinventing something competitors have already abandoned?"
```

**P3-A-Q5**
```
question: "What's in your parking lot of ideas that might need deeper exploration later?"
header: "Parking lot"
multiSelect: false
is_starred: false
options:
  - label: "Documented parking lot with rationale for each item"
    description: "What's set aside and why is recorded."
  - label: "Informal list — not yet documented"
    description: "Ideas are noted but not structured."
  - label: "Nothing formally parked"
    description: "Everything is either in scope or abandoned."
  - label: "We haven't discussed what's in scope vs. out"
    description: "No explicit boundary has been drawn."
follow_up_trigger: "haven't discussed" — ask: "Without an explicit boundary, how do you prevent scope creep mid-testing?"
```

**P3-A-Q6**
```
question: "Have you made the boundaries of your exploration explicit — 'we stopped here because…'?"
header: "Exploration boundary"
multiSelect: false
is_starred: false
options:
  - label: "Yes — exploration scope is documented"
    description: "What was considered and excluded is written down."
  - label: "Implicit — the team understands without documentation"
    description: "Shared understanding but not recorded."
  - label: "Not yet defined"
    description: "Boundaries haven't been set."
  - label: "No explicit boundary"
    description: "Everything was open until something was chosen."
follow_up_trigger: "implicit" — ask: "Implicit scope tends to drift when stakeholders join late. What happens if someone asks 'why didn't you explore X'?"
```

---

### Section B — Concept Testing

**P3-B-Q1** ★
```
question: "What exactly are you testing with users — perceived value of the concept, or usability of the design?"
header: "Testing goal"
multiSelect: false
is_starred: true
options:
  - label: "Perceived value — does this concept solve the right problem?"
    description: "Testing whether the concept is desirable and relevant."
  - label: "Usability — can users navigate and complete tasks?"
    description: "Testing whether the design is understandable."
  - label: "Both — concept and usability in the same session"
    description: "Testing value and navigability together."
  - label: "Not yet clear what we're testing"
    description: "The test objective hasn't been defined."
follow_up_trigger: "usability" — ask: "Testing usability before desirability risks polishing a concept users don't want.", "both" — ask: "Combining value and usability in one session often produces muddied findings. How are you separating the signals?", "not clear" — ask: "What happens to the findings if the test objective shifts mid-session?"
```

**P3-B-Q2** ★
```
question: "Are you using a desirability scale or concept prioritization matrix?"
header: "Test method"
multiSelect: false
is_starred: true
options:
  - label: "Yes — desirability scale or concept prioritization matrix"
    description: "A structured method for measuring perceived value."
  - label: "Task-based usability protocol"
    description: "Users complete tasks; success is measured."
  - label: "Informal — asking for general reactions"
    description: "Open-ended feedback without a structured method."
  - label: "No structured method yet"
    description: "The test protocol isn't designed."
follow_up_trigger: "informal", "no method" — ask: "Without a structured method, how will you compare responses across participants?"
```

**P3-B-Q3** ★
```
question: "Does your participant profile match the problem space defined in Phase 1?"
header: "Participants"
multiSelect: false
is_starred: true
options:
  - label: "Yes — participant criteria map to the Phase 1 problem space"
    description: "The right people are being recruited."
  - label: "Mostly — with minor recruiting compromises"
    description: "Close but not exact."
  - label: "Not fully — gaps between the problem space and who we're recruiting"
    description: "There's a mismatch between problem and participants."
  - label: "Participant criteria haven't been defined yet"
    description: "Recruiting hasn't started; criteria are open."
follow_up_trigger: "not fully", "not defined" — ask: "If the participants don't match the problem space, what population will the findings represent?"
```

**P3-B-Q4**
```
question: "Who is moderating and who is observing? Are PMs and engineers invited?"
header: "Session roles"
multiSelect: false
is_starred: false
options:
  - label: "UXR moderates; Designer and PM observe"
    description: "Standard cross-functional setup."
  - label: "Designer moderates; others observe"
    description: "Designer is running sessions directly."
  - label: "PMs and/or engineers aren't invited"
    description: "Cross-functional presence is limited."
  - label: "Session roles haven't been decided"
    description: "The setup isn't agreed."
follow_up_trigger: "PMs and/or engineers aren't invited" — ask: "Engineering and PM presence in sessions often changes what gets prioritized. What's the reason for excluding them?"
```

**P3-B-Q5**
```
question: "How are you capturing what users do, not just what they say?"
header: "Behavioral capture"
multiSelect: false
is_starred: false
options:
  - label: "Session recording plus behavioral notes"
    description: "Behavioral observation is systematic."
  - label: "Live note-taking on behaviors during sessions"
    description: "Observers capture what they see in real time."
  - label: "Primarily capturing verbal responses"
    description: "Focus is on what users say."
  - label: "Relying on what users tell us"
    description: "No structured behavioral capture."
follow_up_trigger: "verbal responses", "what users tell us" — ask: "Users often say they would do something and then don't. How will you distinguish stated intent from behavior?"
```

---

### Section C — Measurement & Next Steps

**P3-C-Q1** ★
```
question: "What are the success metrics for the proposed solution — how will you know it worked?"
header: "Success metrics"
multiSelect: false
is_starred: true
options:
  - label: "Defined — specific metrics with baselines and targets"
    description: "Measurement is ready before launch."
  - label: "Partially defined — metrics exist but targets aren't set"
    description: "What to measure is known; thresholds aren't."
  - label: "Conceptually agreed but not formally documented"
    description: "The team has a shared understanding but no written spec."
  - label: "Not yet defined"
    description: "Success criteria haven't been set."
follow_up_trigger: "not yet defined" — ask: "Without agreed metrics, how will the team know when to ship and when to iterate?", "conceptually agreed" — ask: "What's the risk of 'conceptual agreement' dissolving when stakeholders review results?"
```

**P3-C-Q2** ★
```
question: "Is there a roadmap proposal — even rough — with prioritized next steps and ownership?"
header: "Roadmap"
multiSelect: false
is_starred: true
options:
  - label: "Yes — prioritized roadmap with clear ownership"
    description: "Next steps are assigned and sequenced."
  - label: "Rough list of next steps without ownership"
    description: "What to do is known; who owns it isn't."
  - label: "Discovery outputs are ready but the roadmap isn't drafted yet"
    description: "Findings are done; action hasn't been planned."
  - label: "No — too early"
    description: "The roadmap isn't expected yet."
follow_up_trigger: "outputs ready but no roadmap" — ask: "Findings without a roadmap often get shelved. What's the plan for turning this into action?"
```

**P3-C-Q3**
```
question: "Have you aligned with engineering on instrumentation, tracking, and experimentation needs?"
header: "Engineering alignment"
multiSelect: false
is_starred: false
options:
  - label: "Yes — tracking and experimentation are discussed with engineering"
    description: "Engineering is in the loop."
  - label: "Partially — some discussions, not complete"
    description: "Conversations started but not finished."
  - label: "Not yet — engineering hasn't been in the loop"
    description: "Engineering conversations haven't happened."
  - label: "Not applicable — no instrumentation needed"
    description: "This solution doesn't require tracking."
follow_up_trigger: "not yet" — ask: "Engineering instrumentation decisions made late often result in shipping without measurement. What's the plan to close this?"
```

**P3-C-Q4**
```
question: "Is there a rollout path — MVP → beta → full launch?"
header: "Rollout"
multiSelect: false
is_starred: false
options:
  - label: "Yes — phased rollout with clear stages"
    description: "Rollout is planned with defined gates."
  - label: "Rough plan — stages exist but aren't formalized"
    description: "Phases are understood but not documented."
  - label: "Single launch planned — no phasing"
    description: "Full release without staged rollout."
  - label: "Too early to plan rollout"
    description: "This hasn't been discussed yet."
follow_up_trigger: "single launch" — ask: "A single launch without phasing means no learning loop before full exposure. Is that a deliberate choice or a default?"
```

**P3-C-Q5** ★
```
question: "What are the unresolved questions this discovery leaves open — and are they documented?"
header: "Open questions"
multiSelect: false
is_starred: true
options:
  - label: "Yes — documented open questions with owners"
    description: "What's still unknown is named and assigned."
  - label: "Some documented, some informal"
    description: "Partial documentation of open items."
  - label: "I know what's open but it's not written down"
    description: "The gaps are understood but not recorded."
  - label: "We haven't catalogued what's still open"
    description: "No explicit review of unresolved questions."
follow_up_trigger: "not written down", "haven't catalogued" — ask: "Open questions that aren't documented tend to get rediscovered in the next discovery cycle. What's the cost of losing that continuity?"
```

---

### Section D — Storytelling & Stakeholder Readiness

**P3-D-Q1** ★
```
question: "Does your discovery deck tell a clear story — problem → evidence → opportunity → solution → next steps?"
header: "Story arc"
multiSelect: false
is_starred: true
options:
  - label: "Yes — narrative arc is clear and fully sequenced"
    description: "The story moves logically from problem to action."
  - label: "Mostly — transitions between sections need work"
    description: "The structure is there but the flow is rough."
  - label: "In progress — structure exists but isn't polished"
    description: "Draft state; not ready for stakeholders."
  - label: "Not yet started"
    description: "The deck hasn't been built."
follow_up_trigger: "in progress", "not yet started" — ask: "When is this being presented, and what needs to happen between now and then?"
```

**P3-D-Q2** ★
```
question: "Do stakeholders know what decision you need from them at the end of this discovery?"
header: "Stakeholder ask"
multiSelect: false
is_starred: true
options:
  - label: "Yes — the ask is explicit in the deck"
    description: "Stakeholders will know exactly what they're deciding."
  - label: "Informally understood but not stated"
    description: "The ask is implied but not explicit."
  - label: "No — I haven't defined what I need from them"
    description: "The ask hasn't been articulated."
  - label: "Not applicable — this is for team alignment only"
    description: "No decision is being requested."
follow_up_trigger: "informally understood", "not defined" — ask: "Stakeholders rarely self-identify the decision they're being asked to make. What happens if they leave the session without deciding?"
```

**P3-D-Q3**
```
question: "Are you sharing multiple divergent directions or one polished mockup?"
header: "Sharing mode"
multiSelect: false
is_starred: false
options:
  - label: "Multiple directions — with a recommended path"
    description: "Options are presented; a recommendation is made."
  - label: "Multiple directions — without a recommendation"
    description: "Options are presented; stakeholders choose."
  - label: "One polished direction — asking for approval"
    description: "Convergence is presented as a decision for sign-off."
  - label: "Not yet decided"
    description: "What to present hasn't been planned."
follow_up_trigger: "asking for approval" — ask: "Approval framing often produces narrower feedback. Is the goal to get input or to get sign-off?"
```

**P3-D-Q4**
```
question: "Have localization, branding, or operational impacts been flagged to the relevant teams?"
header: "Cross-team flags"
multiSelect: true
is_starred: false
options:
  - label: "Localization or content considerations flagged"
    description: "Content and language teams are aware."
  - label: "Brand alignment confirmed"
    description: "Brand team has reviewed or been consulted."
  - label: "Operational impacts flagged — logistics, support, or partner"
    description: "Downstream teams know what's coming."
  - label: "None of these have been flagged yet"
    description: "Cross-team awareness hasn't happened."
follow_up_trigger: "none flagged" — ask: "Late-stage flags to localization or ops teams often delay launch or require rework. What's the plan to close these loops?"
```

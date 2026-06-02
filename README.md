<div align="center">

# 🔍 Discover
### __The problem you skip today is the redesign you do next quarter.__

Most discovery fails before the research starts — because the problem space was never properly interrogated. Bad framing, confident assumptions, a brief written backwards from a solution.

_What if you had a principal-level design lead in the room asking the hard questions before you committed to anything?_

`Discover` is a structured interview skill for IC-level UX Designers. It runs a critical, phase-by-phase discovery session — one sharp question at a time — and leaves you with discovery notes, not just a feeling that you've been through a process.

</div>


## 💭 When should I use this?

1. **You have an idea and aren't sure if it's the right problem to solve** — run Phase 1: Align to pressure-test the problem space before writing a brief
2. **You're mid-discovery and want a gut-check on your research plan** — jump into Phase 2: Explore and interrogate your methods and evidence
3. **You're moving into design and want to stress-test your directions** — Phase 3: Design & Test reviews your concept testing approach before you commit
4. **You want to run the full end-to-end** — Align → Explore → Design & Test in one session, with summaries at each transition


## 🚀 Installation

### Option 1 — Install script
```bash
curl -fsSL https://raw.githubusercontent.com/andychanfp/discover/main/install.sh | bash
```

Installs the skill into `~/.claude/skills/` — available globally in every Claude Code session, no repo clone needed. Run the same command to update.

### Option 2 — Clone the repo

```bash
git clone --branch main --single-branch https://github.com/andychanfp/discover.git
```

Skills under `.claude/skills/` register automatically — nothing to configure.


## 💪🏼 How it works

`/discover` runs a structured interview across three phases. You can run a single phase or all three in sequence — each one ends with a written verdict, not just a recap.

### Phases

| Phase | What it interrogates | Output |
|-------|---------------------|--------|
| **Phase 1: Align** | Is this the right problem? Who owns it? What does success look like? | Section verdicts + Phase Summary |
| **Phase 2: Explore** | Is your research plan rigorous? Are you reading the evidence or rationalising it? | Section verdicts + Phase Summary |
| **Phase 3: Design & Test** | Are your directions grounded? Is your concept test actually testing anything? | Section verdicts + Phase Summary |

### Modes

| Mode | When to use | Time |
|------|-------------|------|
| **Default** | Starting fresh, ambiguous problem space, full interview depth | ~25–40 min per phase |
| **Flash** | Tight timeline, mid-discovery check-in, ★-marked questions only | ~10–15 min per phase |

The skill infers mode from how you open — say "quick check" and it reads Flash. Say "starting fresh" and it runs Default. Or it just asks.

### The interview style

This isn't a checklist runner. The persona is a principal-level design lead who will:

- Name thin answers plainly: *"That's still an assumption — what's the evidence?"*
- Hold threads across the session: *"Earlier you said X — does that change what you just named?"*
- Notice patterns: *"We've had three questions where the answer is 'we're not sure yet' — I want to flag that as a theme."*
- Write a verdict, not a transcript — every Section Verdict assigns a signal level (`Strong` / `Needs work` / `At risk`) and names the key gap

It will not cheer you on. It will not paraphrase your answer back to you as if that's useful. What you say will be taken seriously, and challenged appropriately.


## 📄 Outputs

| Output | What it contains | Where it goes |
|--------|-----------------|---------------|
| **Section Verdict** | Signal level + key gap, per section | Shown inline + written to file |
| **Phase Summary** | Narrative debrief across all sections in the phase, principles check | Shown inline + written to file |
| **Discovery Notes file** | Full session record — header, all summaries, all verdicts | `~/Desktop/ideas/`, `./ideas/`, or custom path |

File naming: `[project-slug]-discover-[YYYY-MM-DD].md`. Appends `-2`, `-3` if the file already exists.


## ❓ FAQ

1. **Who is this for?** IC-level UX Designers and Researchers at Delivery Hero / Foodpanda. The playbook and interview questions are calibrated to how discovery works on those teams specifically.
2. **Can I run just one phase?** Yes. Jump straight to Phase 2 or 3 — the skill will run a quick Discovery Snapshot first to get context before interrogating your current state.
3. **Is Flash mode actually useful?** Yes, for check-ins. The ★-marked questions hit the highest-signal moments in each section. You'll miss depth, and the Phase Summary will tell you exactly what you skipped and what that costs.
4. **What if I don't have a UXR partner?** Phase 2 branches. If you're doing solo research, it interrogates that directly — methods, approach, synthesis plan — rather than pretending collaboration exists.
5. **Will it be harsh?** It will be direct. There's a difference. It won't pile on, and it won't name gaps it can't back up. But if something is thin, it will say so.
6. **Can I use this outside of Foodpanda?** The interview questions and playbook are calibrated for that context. The underlying structure would transfer, but the references won't.
7. **Why did you build this?** Running discovery well is hard — not because the process is complicated, but because it's easy to confuse motion with progress. This forces the conversation that most briefs skip.

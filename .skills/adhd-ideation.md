---
name: adhd-ideation
description: Implements Tree-of-Thought divergent ideation (ADHD framework) for architecture and design decisions to avoid premature convergence.
tags: [architecture, planning, ideation, adhd]
---

# ADHD: Parallel Divergent Ideation Workflow

When asked to design a system, name an entity, solve a tricky bug, or structure a feature, DO NOT anchor on your first thought (Linear Chain-of-Thought). Use the ADHD (Parallel Divergent Ideation) protocol.

## Protocol Steps

1. **FRAME SHIFTING (Divergence)**
   Generate 4-6 radically different "frames" or perspectives on the problem.
   *Example frames:* `pure-functional`, `extreme-oop`, `economic-incentives`, `gamification`, `zero-dependency`, `offline-first`, `reactive-streams`.
   
   *For each frame, brainstorm 2-3 approaches completely isolated from the other frames.*

2. **CRITIQUE & PRUNE (Convergence)**
   Review the generated ideas across all frames.
   - Flag "traps": Ideas that seem clever but violate TCA rules, Swift 6 concurrency, or Apple HIG.
   - Discard the traps with a 1-sentence reason.

3. **DEEPEN THE SURVIVORS**
   Select the top 2 non-obvious, high-leverage surviving ideas.
   Develop them further with concrete Swift/TCA code examples or architectural diagrams.

4. **FINAL RECOMMENDATION**
   Present the selected approach, explaining why it won the "race" against the other frames.

## Example Usage

**User:** "How should we handle offline syncing for the crypto wallet balance?"

**Agent Execution:**
1. **Frames generated:**
   - *Frame: Local-First (SwiftData)*
   - *Frame: Event-Sourced (TCA Actions as log)*
   - *Frame: Web3-Native (Blockchain is source of truth, cache is ephemeral)*
   - *Frame: Minimalist (UserDefaults + HTTP ETags)*
2. **Pruning:**
   - *Trap flagged:* Event-Sourced TCA log -> "Will bloat state memory infinitely. Discard."
   - *Trap flagged:* SwiftData for Wallet -> "Too heavy for just a balance number. Discard."
3. **Survivor:** Minimalist (UserDefaults cache + ETags)
4. **Recommendation:** Implement a lightweight `BalanceDependency` that caches to UserDefaults.

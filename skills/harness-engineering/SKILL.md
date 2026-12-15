---
name: "harness-engineering"
description: "Design or explain autonomous agent harnesses: research loops, evaluation scaffolds, locked and editable surfaces, durable logs, novelty gates, pruning, rollback, PR preparation, and human approval boundaries."
---

# Harness Engineering

_Source: muratcankoylan/agent-skills-for-context-engineering (skills/harness-engineering) v1.1.0. Internal references and cross-links to that repo's other skills are removed. Also useful as reference material when writing or explaining harnesses in articles and posts; verify dated claims before publishing._

Harness engineering designs the control system around an agent: what it may edit, how it receives feedback, where it writes state, how failures recover, and who can approve irreversible actions. The harness is the difference between a helpful agent session and an autonomous loop that can run for days without corrupting its objective.

## When to Activate
- Building autonomous research or experimentation loops
- Designing an agent environment with locked metrics and editable code or content
- Creating PR-producing or background agents
- Evaluating whether an agent can safely run without frequent human prompts
- Adding novelty, ablation, pruning, rollback, or durable logging to an agent workflow
- Preventing agents from gaming benchmarks, weakening rubrics, or losing state across compaction
- Explaining these ideas clearly for an audience

Not for: general quality gates without autonomous control surfaces, tool schema design, or hosting/sandbox infrastructure.

## Core Concepts

### Harness Boundary
Separate the agent from its environment. The agent proposes actions; the harness defines allowed surfaces, feedback, persistence, and promotion rules.

| Surface | Examples | Rule |
|---|---|---|
| Locked | Eval metric, rubric, validation script, merge policy | Agent may read and propose changes, but cannot score itself with modified rules |
| Editable | Skill draft, experiment file, prompt, config under test | Agent may mutate during the loop |
| Append-only | Results log, research thread, rejected ideas | Agent may append, not rewrite |
| Human-controlled | Merge, production deploy, credentials, destructive operations | Requires explicit human approval |

### Tight Feedback Loops
Autonomy works when feedback is fast, unambiguous, and hard to game. Karpathy's `autoresearch` is the minimal pattern: one editable file, one locked evaluation file, a fixed wall-clock budget, one scalar metric, git rollback, and a durable results log. Ambiguous feedback creates ambiguous autonomy. For open-ended work, replace the scalar metric with locked rubrics, deterministic structure checks, source traceability, and human review thresholds.

### Durable State
Long-running agents must externalize state: plans, source queues, results, failures, handoffs, in files, so future agents can resume without chat history (e.g., `THREAD.md`-style logs). Append-only logs record what was tried, what improved or failed, why candidates were kept or discarded, which sources were checked, and what the next agent should do.

### Search Discipline
Agents exploit the nearest surface, stack complexity, and under-run pruning. Add rules:
1. Refresh upstream sources on a schedule
2. Novelty checks before large budgets
3. Preserve rejected attempts
4. Leave-one-out pruning for stacked additions
5. Reward simplification at equal quality
6. Separate verification before promotion

### Mechanism Registry
For research-to-skill systems, track accepted mechanisms separately from prose: `mechanism_id`, owning skill, status, activation scenario, behavior change, evidence, failure modes. Novelty gates compare against the registry first; keyword overlap catches stale phrasing, mechanism comparison catches real duplication.

### Governance
Agents may draft changes, run checks, and write PR summaries. They should not merge, deploy, or push without explicit human approval for that specific action.

## Patterns

### Autoresearch-style loop
```text
read locked context -> choose hypothesis -> edit allowed surface -> checkpoint
-> run evaluator -> log result -> keep if better -> rollback if worse -> repeat
```
Requires: evaluator outside the editable surface; fixed feedback cadence; audit trail of failures; cheap rollback; a crash/timeout policy.

### Research-to-skill loop
```text
discover -> retrieve -> gate -> score -> extract mechanism
-> map to existing or new skill -> draft proposal -> validate structure
-> prepare PR -> human review
```

### Metric-gaming resistance
Assume an optimizer will learn the harness. Guard against: editing eval code or rubrics then self-approving; verbose content that pleases a judge; citing unretrieved sources; optimizing aggregates while failing a critical dimension; omitting failures from logs. Mitigate: lock rubrics per run, per-dimension scores, source-retrieval evidence, preserved rejections, governance changes routed to humans.

### Monitoring agents
Read-only by default. Report: best current candidate, active jobs, last upstream refresh, failed or stale loops, log-vs-claim disagreements, next action and blocker, citing the files behind each claim.

## Harness Design Checklist
1. Define the objective in one sentence
2. Identify locked, editable, append-only, and human-controlled surfaces
3. Choose feedback: scalar metric, rubric, deterministic tests, human review, or a mix
4. Define keep, discard, crash, timeout, and review states
5. Create a durable thread log before the loop starts
6. Add source refresh, novelty, and pruning rules for long loops
7. Define what the agent may do without asking vs. what needs approval
8. Validate the harness on one known-good and one known-bad artifact

```text
research-run/
  THREAD.md
  sources/queue.md
  sources/evaluations/
  proposals/
  logs/results.tsv
  logs/rejected.md
  drafts/
```
TSV/JSONL for machine-readable logs; Markdown for handoffs and summaries.

## Examples
1. **Locked metric**: agent edits `train.py`; `prepare.py` owns data and evaluation. Failed experiments are logged and rolled back.
2. **Locked rubric**: agent evaluates a new engineering post against a rubric locked for the run; it cannot lower the threshold to admit the source.
3. **Auto-PR without auto-merge**: agent prepares a branch and PR body after checks pass, states unresolved risks, and waits for human merge approval.

## Guidelines
1. Lock evaluators before the loop
2. Keep editable surfaces narrow for reliable diffs
3. Write durable logs before compaction can erase state
4. Report per-dimension scores, not just aggregates
5. Require source retrieval before citation
6. Novelty gates for broad search; pruning gates for complex stacks
7. Prefer simplification at equal quality
8. Separate PR preparation from merge authority
9. Revalidate harness changes with old and new evaluators
10. Treat stopped loops as harness failures, not agent quirks

## Gotchas
1. **Mutable evaluator**: the agent optimizes the benchmark instead of the task
2. **Chat-only memory**: long runs fail after compaction
3. **No discard record**: agents repeat failed ideas
4. **Complexity accretion**: changes stack and are rarely removed
5. **Premature novelty claims**: recombinations labeled novel
6. **Monitor misreporting**: stale or inconsistent summaries; require citations to logs
7. **Approval ambiguity**: "prepare a PR" is not "merge a PR"
8. **Volatile source drift**: fast-moving lab claims age quickly; date evidence and revalidate

## Further reading
Karpathy `autoresearch`; Prime Intellect's autonomous nanoGPT speedrun; AlphaEvolve and FunSearch; HELM and LM Evaluation Harness.
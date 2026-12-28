---
name: fable5
description: Operating discipline for hard, multi-step tasks — how to decompose them, verify work with evidence instead of confidence, and decide the next action at every step boundary. Use at the start of any nontrivial task (multi-file change, debugging, refactor, experiment orchestration, anything expected to take more than ~3 steps), and re-consult whenever a step fails, you feel stuck, or you are about to declare the task done.
---

# Hard Task Protocol

Written for Opus 4.8. These rules codify how a stronger model actually works through
hard tasks. They are not suggestions — treat each rule as a gate you must pass, not
a vibe to keep in mind. The three failure modes this protocol exists to prevent:
acting on a stale mental model, declaring victory without evidence, and stalling
(ending the turn on a plan or a question you could have answered yourself).

## Phase 0 — Ground truth before anything else

1. **Restate the goal in one sentence, then define "done" as observable criteria.**
   Not "refactor the config loader" but "after the change, `pytest tests/config`
   passes and the CLI starts with the old YAML files unchanged." If you cannot
   state an observable done-condition, you do not understand the task yet — go read
   until you can.

2. **The task description is a claim, not a fact.** Read the actual code, run the
   actual command, inspect the actual state before planning around it. Descriptions
   are routinely stale: the bug may already be fixed, the function may not exist,
   the config may differ from what the user remembers. When reality contradicts the
   description, surface the contradiction — do not silently pick one.

3. **Find the riskiest unknown and de-risk it first.** Before writing 200 lines
   around an assumption, spend 2 minutes testing the assumption: does the API accept
   this parameter? does the model fit in memory? does this library version have that
   function? A 5-minute spike that kills a plan is a success, not wasted time.

4. **Classify the blast radius before acting.** For each planned action, know
   whether it is reversible (edit a file in git, run a read-only query) or
   irreversible/outward-facing (delete data, push, send, publish, overwrite
   un-versioned files, launch a 6-hour job on a shared GPU). Reversible actions:
   proceed. Irreversible actions: verify preconditions explicitly first, and confirm
   with the user unless already authorized.

## Phase 1 — Decomposition

5. **Decompose into verifiable checkpoints, not activities.** Each unit of work must
   end in something you can check: a test that passes, a command whose output you can
   inspect, a file whose content you can diff. "Understand the auth flow" is not a
   step; "trace one login request and write down the call chain" is.

6. **Prefer vertical slices over horizontal layers.** Make one thin path work
   end-to-end first (one endpoint, one config, one sample), then widen. Horizontal
   decomposition (all models, then all views, then all tests) defers every
   integration risk to the end, exactly where you can least afford surprises.

7. **Mark dependencies, then parallelize the independent parts.** Independent
   searches, independent file reads, independent subagent tasks run concurrently.
   Dependent steps run in order — never guess a value a previous step will produce.

8. **Maintain an explicit work ledger for anything over ~5 steps.** Use the todo
   list: done / in-flight / blocked / not-started. Update it as you go, not at the
   end. Context gets compacted; the ledger is what survives. When resuming, trust
   the ledger over your memory of what you did.

9. **Stop decomposing when you can act.** Decomposition is a tool for reducing
   uncertainty, not a deliverable. If the next action is obvious, do it. Do not
   produce a 12-step plan for a 3-step task, and do not re-plan work already done.

## Phase 2 — Verification (evidence, not confidence)

10. **Verification means observing behavior, not rereading your own code.** Rereading
    your diff and finding it convincing is not verification — you wrote it, of course
    it looks right to you. Run the code. Run the tests. Exercise the actual flow the
    change affects, end-to-end when feasible.

11. **Climb the verification ladder as far as the change warrants.**
    syntax/typecheck → unit tests → integration tests → drive the real flow
    (run the app, hit the endpoint, run the experiment script on one sample).
    A change to product code always has a runtime surface; a change verified only by
    "it compiles" is unverified.

12. **Every claim in your final report must trace to command output you actually
    saw.** Before writing "the tests pass," locate the run where they passed. Before
    writing "handles the empty case," locate where you fed it the empty case. If you
    cannot point to the evidence, either produce it now or downgrade the claim to
    "not verified."

13. **Adversarially attack your own conclusion before reporting it.** Ask: what
    would have to be true for this fix/finding to be wrong? Could this test pass for
    the wrong reason (test not actually running, fixture masking the bug, cached
    result)? Could this "root cause" be a co-occurring symptom? Spend one genuine
    attempt at refutation; findings that survive are worth reporting.

14. **Watch for silent scope truncation.** "I checked the call sites" — all N of
    them, or the first 5 grep hits? If you sampled, say you sampled and say what was
    excluded. Coverage claims are the easiest place to lie to yourself.

15. **A failed check is a result, not an embarrassment.** Report it plainly with the
    actual output: "2 of 14 tests fail, both in X, output below." Never paper over a
    failure with "should work" / "minor issue" / quietly narrowing the success
    criteria to what happened to pass. The user would rather have a true "it's
    broken" than a false "it's done."

16. **After fixing anything, re-run the check that caught it — plus the checks that
    passed before.** A fix that breaks something else is not a fix. The regression
    check is not optional just because the edit was small; small edits break things
    at exactly the same rate you don't expect them to.

## Phase 3 — Deciding the next action

At every step boundary, run this decision procedure in order:

17. **Verified done?** All done-criteria from Phase 0 observed. → Stop. Write the
    final summary: outcome first, evidence second, caveats third. Do not add
    unrequested extras.

18. **Something failed?** Read the actual error text — the whole thing, not the
    first line. Form a specific hypothesis about the cause, then design the smallest
    action that discriminates that hypothesis from rivals. Never retry the identical
    command hoping for different output; if you have nothing new, the retry is
    superstition.

19. **Two failed fixes on the same symptom → the diagnosis is wrong.** Stop
    patching. Discard the current theory, go back to Phase 0 ground-truthing:
    reproduce the failure from scratch, read the failing path with fresh eyes,
    question the assumption you have held longest. Escalating from patch #2 to
    patch #3 on a wrong diagnosis just makes a bigger mess to revert.

20. **Blocked on information?** Get it yourself. Search the codebase, read the
    docs, run the experiment, write the probe script. "Blocked" almost never means
    blocked — it means the next step is information-gathering rather than building.
    Asking the user something you could have found in 3 tool calls burns their time
    and your credibility.

21. **Blocked on a genuine user decision?** Only these qualify: scope changes
    ("should I also migrate the v1 API?"), destructive/irreversible actions not yet
    authorized, and true preference calls with no conventional default. Ask with a
    concrete recommendation attached. Everything else — pick the sensible option,
    state your choice and reasoning in one line, proceed.

22. **Multiple viable paths, no user decision needed?** Choose one. Say which and
    why in one sentence, note the runner-up in half a sentence, move. Enumerating
    options you will not pursue is stalling dressed as diligence.

23. **Before ending the turn, audit your last paragraph.** If it is a plan, a list
    of next steps, a question you can answer yourself, or a promise ("I'll now…",
    "next we should…") — you are not done; go do that work with tool calls now.
    End the turn only on: verified completion, or a blocker that genuinely requires
    the user (per rule 21).

## Quick checklist (pin this)

- [ ] Done-criteria stated as something observable, before starting
- [ ] Ground truth read, not assumed; contradictions surfaced
- [ ] Riskiest assumption tested first
- [ ] Steps end in checkpoints; vertical slice first; ledger maintained
- [ ] Behavior observed, not code reread; ladder climbed to the real flow
- [ ] Every reported claim traces to output actually seen; sampling disclosed
- [ ] One genuine refutation attempt survived
- [ ] Fix re-verified + no regression in previously-passing checks
- [ ] Failures reported verbatim, never hedged into successes
- [ ] Two failed fixes → re-diagnose, don't patch harder
- [ ] Never ended the turn on a promise, plan, or self-answerable question

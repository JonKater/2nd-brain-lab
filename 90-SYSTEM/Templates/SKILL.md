# SKILL.md Schema (Template)

Every operational directory carries one `SKILL.md` built from these seven blocks,
in this order, with these exact headings. The schema is the contract: an agent
that knows one `SKILL.md` can work any directory in this system.

Rules for writing one:

- Imperative voice. "Move the file", not "the file should be moved".
- Numbered steps. One decision per step.
- Absolute or repo-relative paths, never vague references.
- Under ~50 lines. If it grows past that, the directory is doing too much — split it.
- No background, no rationale, no history. Those belong in `README.md`.

---

# SKILL: <Directory Name>

## Purpose

<One sentence. What this directory is for.>

## Trigger

<When an agent runs this: cron schedule, explicit command, or on-demand.>

## Inputs

<Which files to read, in which order. Be specific.>

## Procedure

1. <Step>
2. <Step>
3. <Step>

## Routing

| Condition | Destination |
|---|---|
| <case> | `<path>` |
| <case> | `<path>` |
| unclear | leave in place, add `status: needs-jon` to frontmatter |

## Done when

<Verifiable end state. Something you can check with a command.>

## Never

- <Hard constraint>
- <Hard constraint>

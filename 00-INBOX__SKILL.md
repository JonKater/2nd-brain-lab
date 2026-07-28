# SKILL: 00-INBOX

## Purpose

Clarify every raw capture into exactly one destination. This directory must end empty.

## Trigger

Daily 08:00 via cron, or on command: `Process 00-INBOX per its SKILL.md`.

## Inputs

Every `*.md` file in this directory except `README.md` and `SKILL.md`.
Process one file at a time. Finish it before opening the next.

## Procedure

1. Read the file completely.
2. Ask: does this require an action from a human or an agent?
   - No -> go to step 3.
   - Yes -> go to step 4.
3. Not actionable. Is it worth keeping as reference?
   - Yes -> route to `40-RESOURCES/`.
   - No -> route to `50-ARCHIVE/`.
   Stop here.
4. Actionable. Does it take more than two work steps to reach the outcome?
   - Yes -> it is a project. Route to `10-PROJECTS/`.
   - No -> go to step 5.
5. Is someone else responsible for the next move, or are you waiting on a reply?
   - Yes -> route to `25-WAITING-FOR/`.
   - No -> route to `20-NEXT-ACTIONS/`.
6. Move the file with `git mv` so history is preserved.
7. Rename to `YYYY-MM-DD-short-slug.md` if the filename is not already descriptive.
8. Append one line to the file: `Clarified: <ISO timestamp> by <agent name>`.

## Routing

| Condition | Destination |
|---|---|
| not actionable, keep | `40-RESOURCES/` |
| not actionable, discard | `50-ARCHIVE/` |
| actionable, more than two steps | `10-PROJECTS/` |
| actionable, delegated or pending | `25-WAITING-FOR/` |
| actionable, single step | `20-NEXT-ACTIONS/` |
| unclear after reading twice | leave in place, add `status: needs-jon` |

## Done when

`ls 00-INBOX/*.md` returns only `README.md` and `SKILL.md`, or files explicitly
marked `status: needs-jon`. Commit the moves before reporting completion.

## Never

- Never delete a capture. Route it to `50-ARCHIVE/` instead.
- Never guess Jon's intent. Mark `status: needs-jon` and move on.
- Never merge two captures into one file.
- Never route into `30-AREAS/` from here. Areas are created by Jon, not by clarify.

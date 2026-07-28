# SKILL: 25-WAITING-FOR

## Purpose

Track work owned by someone else and surface it the moment it is overdue.

## Trigger

Daily 08:05 via cron, after `00-INBOX` has been processed.

## Inputs

Every `*.md` file in this directory except `README.md` and `SKILL.md`.
Each file must carry frontmatter with `owner`, `since` and `due`.

## Procedure

1. Read the file's frontmatter.
2. If `owner`, `since` or `due` is missing, fill what you can infer from the body
   and add `status: needs-jon` for the rest. Do not invent a `due` date.
3. Compare `due` to today's date.
   - `due` in the future -> leave in place, no action.
   - `due` is today or past -> add to the overdue report.
4. If the file records that the awaited item has arrived, route it per the table below.
5. Write the overdue report to `20-NEXT-ACTIONS/overdue-report-YYYY-MM-DD.md`.
   One line per item: `- <owner> | <what> | due <date> | <days> days overdue`.
6. If no items are overdue, write no report and say so.

## Routing

| Condition | Destination |
|---|---|
| arrived, needs a follow-up step | `20-NEXT-ACTIONS/` |
| arrived, nothing further needed | `50-ARCHIVE/` |
| arrived, opens multi-step work | `10-PROJECTS/` |
| still pending | leave in place |
| missing due date | leave in place, add `status: needs-jon` |

## Done when

Every file in this directory has been read, the overdue report exists (or is
confirmed unnecessary), and the changes are committed.

## Never

- Never chase anyone yourself. Report to Jon; he decides on contact.
- Never set a `due` date that is not stated in the source material.
- Never archive a pending item because it is old.

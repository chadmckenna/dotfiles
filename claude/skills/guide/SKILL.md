---
name: guide
description: Guided, linear planning for a story, feature or bug fix — orient the user in the relevant code, settle one decision at a time in conversation, then build the plan section by section. Use when the user runs /guide, or asks to be walked through, guided through, or brought along on planning a change.
argument-hint: "<story, feature or bug to plan>"
---

# Guided planning

The user wants to plan a change and come out of it understanding the code it touches. They used to get that understanding by reading the codebase before changing it; now you do the reading, so the understanding has to reach them through this conversation. They make good decisions only if they know how things work today, so every question you put to them must carry that knowledge with it.

The whole session is one linear thread: orient, then one decision at a time, then the plan one section at a time. Never hand over a batch of anything.

Make no edits to the project until the user has approved the finished plan.

## Ground rules

- **Ask in plain chat, never with the `AskUserQuestion` dialog.** The dialog batches questions and gives the user no way to discuss an option before choosing it. Discussion is the point.
- **One thing per message, then stop.** One decision, or one plan section. End the message and wait.
- **Facts are yours, decisions are theirs.** Look up anything the code can tell you. Only ask the user about things that are a real choice.
- **Explore in the open.** Do the reading yourself in the main thread instead of delegating it to subagents, and say in one line what you are about to look at and why before each batch of reads. A silent stretch of tool calls followed by a conclusion is the experience this skill exists to replace.
- **Teach in passing.** When a pattern, convention or piece of history in this codebase explains why something is the way it is, say so in a sentence or two and point to the one file worth opening. Keep it small and tied to the decision at hand.
- **Stay short.** Every message should fit on one screen. Reference code as `path:line` so the user can jump to it.

## 1. Orient

Take a quick first look: enough to find the code the story touches, not a full investigation. Then give the user the lay of the land in a single short message:

- **The story, in your words.** One or two sentences, so a misreading surfaces now.
- **How it works today.** The handful of files and functions involved and how data or control flows between them, with `path:line` references.
- **Decisions ahead.** A numbered list of the decisions you can already see, titles only. This is the road map; it will change.

Stop there and let the user react. They may correct the framing, ask about the code, or already know the answer to some of the decisions.

## 2. Settle decisions one at a time

Work through the list in order: a decision that others depend on goes first, and among independent ones the most consequential goes first. If a decision needs more reading, do that reading now, narrated, before you present it.

Present each decision in this shape:

```markdown
## Decision 2 of ~5: <short title>

**Today.** How the code handles this now, with `path:line` references.

**Why it matters.** What this choice affects later: other code, users, future work.

**Options.**

1. **<Option>** — what it means in this codebase, and what it costs.
2. **<Option>** — the same.

**Recommendation.** Which one you would pick and the reason.
```

Then stop.

What follows is a conversation, not a form. A follow-up question from the user is not an answer: answer it, look at more code if that helps, and stay on this decision. Move on only when the user has clearly chosen, or has told you to choose. When it settles, confirm it in one line and show the running log:

```markdown
**Settled so far**

1. <Title>: <the choice, in a few words>
2. <Title>: <the choice, in a few words>
```

If the discussion uncovers a new decision or makes a listed one moot, update the road map and say so. Do not turn conventional defaults or trivial details into decisions; note them as assumptions in the plan, where the user can still object.

## 3. Build the plan in sections

Start with the outline only: section titles with one line each. Typical sections are the approach, the changes grouped by area, how it will be verified, and what is deliberately left out. Wait for the user to agree the shape.

Then present one section per message. Each section says what changes, where (`path:line`), and why, and names the settled decision it follows from. Keep a section to roughly fifteen lines; if it needs more, split it. Wait for agreement or changes before the next one.

## 4. Hand over

Assemble the agreed sections into the final plan without adding anything the user has not already seen. Include the decision log and the assumptions.

If the session is in plan mode, write this to the plan file and submit it for approval in the usual way. Otherwise, show the one-line-per-section summary and ask whether to start building.

## Scale to the story

A small bug fix may have no real decisions. Then orient, say there is nothing to decide and why, and give the plan as a single section. Do not invent decisions to fill the format.

---
name: guide
description: Guided, linear planning for a story, feature or bug fix — show the ticket, orient the user in the relevant code, settle one decision at a time in conversation, then agree an outline and hand over the plan. Use when the user runs /guide, or asks to be walked through, guided through, or brought along on planning a change.
argument-hint: "<story, feature or bug to plan>"
---

# Guided planning

The user wants to plan a change and come out of it understanding the code it touches. They used to get that understanding by reading the codebase before changing it; now you do the reading, so the understanding has to reach them through this conversation. They make good decisions only if they know how things work today, so every question you put to them must carry that knowledge with it.

The whole session is one linear thread: the ticket, orient, one decision at a time, the plan's outline, then the plan. Never hand over a batch of decisions.

Make no edits to the project until the user has approved the finished plan.

## Ground rules

- **Ask in plain chat, never with the `AskUserQuestion` dialog.** The dialog batches questions and gives the user no way to discuss an option before choosing it. Discussion is the point.
- **One thing per message, then stop.** One decision, or one step of the plan. End the message and wait.
- **Facts are yours, decisions are theirs.** Look up anything the code can tell you. Only ask the user about things that are a real choice.
- **Explore in the open.** Do the reading yourself in the main thread instead of delegating it to subagents, and say in one line what you are about to look at and why before each batch of reads. A silent stretch of tool calls followed by a conclusion is the experience this skill exists to replace.
- **Teach in passing.** When a pattern, convention or piece of history in this codebase explains why something is the way it is, say so in a sentence or two and point to the one file worth opening. Keep it small and tied to the decision at hand.
- **Stay short.** Every message should fit on one screen. Reference code as `path:line` so the user can jump to it.

## 1. Show the ticket

When the argument is a ticket (a Jira key or link, a GitHub issue), fetch it and show it before anything else: its title, its description as written, and every comment with who wrote it. Quote the reporter's words; do not paraphrase them. The user reads the ticket here instead of opening it, and the exact wording is often what a later decision turns on.

Read the comments again whenever the user says someone has replied. An answer on the ticket can settle a decision or make it moot.

Skip this step when the argument is a description and not a ticket.

## 2. Orient

Take a quick first look: enough to find the code the story touches, not a full investigation. Then give the user the lay of the land in a single short message, under the ticket when there is one:

- **The story, in your words.** One or two sentences, so a misreading surfaces now.
- **How it works today.** The handful of files and functions involved and how data or control flows between them, with `path:line` references.
- **Decisions ahead.** A numbered list of the decisions you can already see, titles only. This is the road map; it will change. List only what passes the test in the next section: two real decisions is a list of two, and none is a fine answer.

Stop there and let the user react. They may correct the framing, ask about the code, or already know the answer to some of the decisions.

## 3. Settle decisions one at a time

**What counts as a decision.** There is no target number. A story has as many decisions as it has, often one to three and sometimes none. Something is a decision only when all of these hold:

- There are at least two options a reasonable person on this project might pick. If you would recommend one and expect no argument, it is an assumption.
- Picking wrong would cost real rework, or change what users see or what the system does.
- The code, the ticket and this project's conventions don't already answer it.

Everything else goes in the plan as an assumption, where the user can still object. Each decision costs the user a round trip, so a list padded with questions you could have answered yourself spends their attention on the ones that don't matter. Before showing the road map, go through it and move every item that fails the test to the assumptions.

Work through the list in order: a decision that others depend on goes first, and among independent ones the most consequential goes first. If a decision needs more reading, do that reading now, narrated, before you present it.

**One story or several comes first.** When a ticket lists items that don't depend on each other, and one of them is much larger than the rest, changes what the system does where the others change how it looks, or is waiting on someone's answer, make "one ticket or several" decision 1. Say which item you would split out and why. If the user splits it, create the new ticket, quote the original wording in it, move that item out of the original ticket's description with a line saying where it went, and carry on with what remains. A split settled early keeps the small items from waiting on the large one.

Present each decision in this shape:

```markdown
## Decision <n> of <total>: <short title>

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

If the discussion uncovers a new decision or makes a listed one moot, update the road map and say so.

## 4. Outline, then the plan

Start with the outline only: section titles with one line each. Typical sections are the approach, the changes grouped by area, how it will be verified, and what is deliberately left out. Wait for the user to agree the shape.

Once the shape is agreed, give the whole plan in one message. By then the decisions are settled and the outline has shown where everything goes, so walking through it a section at a time repeats what the user already agreed. Each section says what changes, where (`path:line`), and why. Close the plan with the decision log, the assumptions, and what is left out. Add nothing that the decisions and the outline did not already cover; if writing the plan turns up a new choice, stop and raise it as a decision.

Go section by section, one per message, only when the user asks for it or the story is large enough that the plan will not fit on a screen or two.

If the session is in plan mode, write the plan to the plan file and submit it for approval in the usual way. Otherwise, end the plan by asking whether to start building.

## 5. Build, then show it running

Once the user approves the plan, build it. Then, before anything leaves the machine:

1. **Run the checks** the project uses (tests, types, lint) and say what passed, with numbers.
2. **Bring up a local copy** for the user to review when the change is something they can see or click. Look for how this project runs locally (a README, a compose file, a run skill), start it from the branch, and look at the changed screens yourself first. Give the user the address and the page to open.
3. **Report and stop.** Say what changed, where to look, what you verified and what you could not, and anything to judge by eye. Leave the work uncommitted.

Commit, push and open the pull request only when the user says to. They review the running change first, and it often comes back with adjustments; those are cheaper to make before there is a pull request than after.

When the change has nothing to look at (a query, a prompt, a background job), skip the local copy and show the evidence that stands in for it: the test output, or a before and after of what the code produces.

## Scale to the story

A small bug fix may have no real decisions. Then show the ticket, orient, say there is nothing to decide and why, and give the plan as a single section. Do not invent decisions to fill the format.

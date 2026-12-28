# Copyable templates

Use only the fields needed. Replace bracketed text. Keep times in UTC. Omit secrets and private recovery links.

## Batch issue

    [BATCH] [goal]
    Director / milestone / constraints
    Priority order / linked tasks / blocking decisions
    Acceptance checks / latest summary

## Task issue

    [TASK] [ID] [deliverable]
    Owner / reviewer / state / branch or workspace
    Inputs and dependencies / files or resources claimed
    Acceptance test / evidence / next action

## Status change

    [UTC] | [task ID] | [agent] | [state] | [revision or job ID]
    [what changed] | [waiting on] | [next action and check time]

## Asset issue

    [ASSETS] [asset ID and version]
    Intended use / dimensions / background
    Small preview / in-context proof / approved original link
    Settings and prompt record / reviewer / decision

## Decision

    [DECISION] [question and affected tasks]
    Alternatives / evidence / recommendation / cost of delay
    Decision maker / outcome and reason / affected owners notified

## Handoff and recovery

    [FROM] → [TO] / task / ownership acknowledged at
    Last verified revision and paths / remaining risks
    Active jobs and last observation / next check / permissions needed
    Next safe action / what must not be repeated

## Visual review

Copy [review.json](review.json) into the project and follow the [review guide](../guides/visual-review.md).

## Blood toolchain check

Copy [blood-smoke](blood-smoke) outside the kit and follow [Blood-first development](../guides/blood.md).

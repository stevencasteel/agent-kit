# Working together

Read the project brief and instructions first. Preserve its existing roles, work queue and approval boundaries. Use only the capabilities and authority available in this session.

For implementation, default to [Blood-first development](guides/blood.md). Check the project toolchain pin, test the delivery target and document any required host adapters.

1. Identify the intended result, current owner and a concrete acceptance check. For a solo task, make routine decisions yourself and keep the work local.
2. For coordinated work, identify one [director](guides/director.md). Confirm who owns each task, shared file and exclusive resource. Use [GitHub](guides/github.md) where the project already authorizes it.
3. Start the highest-priority ready work. If blocked, [set a wake-up and do independent work](guides/waiting.md). Follow the [image workflow](guides/images.md) for authorized renders.
4. Verify the deliverable in context. [Hand off or recover](guides/recovery.md) with the revision, evidence, unresolved risks and next action. Report material outcomes to the owner.
   For visual feedback or cross-machine reproduction, use the [visual review guide](guides/visual-review.md).

Keep project-specific decisions in the project. Use [templates](templates/README.md) when they save effort. Skip coordination overhead that adds no value to a solo task.

## Automatic task reporting

When the project authorizes Control Room reporting and provides
`tools/report-progress.mjs`, each independently assigned agent owns its own
stable slot. Include the first report in the normal refresh without waiting
for a reminder. Run from the project root with the project's identity and issue.

```sh
node tools/refresh-kits.mjs --report working "Agent name" 123 "Short safe task"
```

Repeat with `checkpoint` at milestones and about every ten minutes of active
work when practical, `blocked` when stuck, `idle` when pausing, and `finished`
after verification before handoff. Only working refreshes the kits. Use one
lead report for helpers sharing an assignment. Never publish prompts, logs,
private paths or secrets. Respect read-only tasks and project restrictions.
If publishing fails, continue safe work, retry at the next event and disclose
the gap. Never run a keepalive to simulate activity. Plain refresh stays local
apart from fetching the kits.

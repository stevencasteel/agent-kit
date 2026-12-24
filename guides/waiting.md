# Timers and available work

Record the job, owner, start time, next check in UTC and expected evidence. Set an actual timer, blocking wait or supported wake-up. A written timestamp alone cannot wake an agent. If autonomous resumption is unavailable, state that and leave a handoff.

| Waiting for | First check |
|---|---|
| Standard image | 3 minutes |
| 4K or 8K NB3 image or video | 2 minutes |
| Other 4K or 8K image | 7 minutes |
| Assignment acknowledgement | 1 minute |
| Director decision | 2 minutes |
| Another deliverable | 5 minutes |
| Long processing job | 10 minutes |
| Owner-only decision | On reply |

Use the resolution-specific interval when applicable. Act sooner on a completion event. At each check inspect the actual job. For 4K and 8K NB3 jobs, check every 1 minute after the first check until the job completes, fails or is cancelled. For other active jobs, space checks farther apart when unchanged. Escalate abnormal delays to the director. Cancel obsolete timers. Check overdue waits when resuming. Avoid repetitive unchanged posts.

While waiting, first unblock a teammate, finish active work, review a submission, or claim the highest-priority ready task. Then prepare authorized inputs, verify earlier work or improve a handoff. Pick work you can pause before the next check. Avoid duplicate claims, conflicting edits, speculative scope and unnecessary renders. If nothing is ready, wait efficiently. A timeout never authorizes a retry.

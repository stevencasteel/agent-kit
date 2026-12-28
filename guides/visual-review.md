# Visual direction and replay

Use this when a reviewer needs to point at a defect or another machine needs to reproduce a shot. A still and a short note often suffice. The [example record](../templates/review.json) works with ordinary files today. Replace its placeholders and omit irrelevant fields. The automation below is a roadmap.

## Review one change

1. Pin the project revision, asset revision, take, clock and camera. Give each view a stable ID. Keep the approved reference separate from the candidate. If a local source cannot travel, identify it and mark the replay incomplete.
2. Attach the selection to a named control, object or mesh and a crop. Use normalized x, y, width and height from the full image's top left before zoom. Include source location where known. Vertex indices only apply to the recorded mesh revision.
3. State what looks wrong and what would pass. Link the reference, candidate and registered overlay at the same framing. For geometry, compare silhouettes and landmarks. For lighting, compare shadows and highlights separately with matched exposure. Record alignment, masks and thresholds before comparing. Preserve the uncropped evidence.
4. Assign one owner through the [existing queue](github.md). On a new revision, recheck that the selection still targets the intended feature. Return the same view and adjacent times, the measured change and any remaining mismatch. Have the reviewer resolve the note.
5. Keep large media in approved storage. Share only authorized crops and replay data. Strip private paths, credentials and unrelated inputs. Leave project records in the consuming repo or its approved review space.

## Shared tooling roadmap

Implement per project through adapters. Advertise supported operations and report missing capabilities. Keep the existing workflow usable without a service.

### First milestone

- [ ] Route GUI and CLI actions through named, typed controls with units, bounds, defaults and JSON inspection. Show agent edits live, support undo and return actionable errors without partial changes.
- [ ] Record seed, ordered actions, snapshots, timebase and revision. Pause, seek, step, run until a condition, capture and replay in isolation. Preserve audio sample time for dialogue. Restore history for stateful effects. Start a new recording on incompatible reload.
- [ ] Compare state fingerprints and report the first divergence. Compare pixels separately with declared tolerances across devices. Check the exported asset in its delivery runtime, including between keys, then watch at speed.
- [ ] Generate a board from versioned files with side-by-side variants, pinned selections, annotations and before/after captures. Refresh changed cards. Link each card to its owner, revision and reproducible command.
- [ ] Give each machine a named session. Coordinate shared targets through one authority with renewable, expiring reservations and revision checks on save. Expiry never transfers task ownership. Keep durable decisions in the project queue.

Acceptance test — a second machine can open one note, reproduce the selected moment, identify the first changed state after an edit and return matching views. A stale edit leaves newer work intact.

### Next milestones

- [ ] Add live cursors, mentions, replies, event subscriptions and completion broadcasts over authenticated channels. Keep presence ephemeral. Provide CLI and MCP access to the same selections.
- [ ] Add a zoomable research canvas, timeline, curve controls, synchronized scrubbing and focused live previews. Cache thumbnail atlases in workers, refresh affected dependencies and load full detail on demand.
- [ ] Support hot reload, small task-specific editors and parameter sweeps. Run cheap checks before expensive renders. Measure simulation, scene preparation, rendering and audio separately, including slow frames and memory.
- [ ] Evaluate standalone Blood tools on identical fixtures against the existing stack. Check target hardware, cold and warm timings, output fidelity, licensing and maintenance before adoption.

## Design references

- [Systole](https://github.com/gensprite-org/systole/blob/main/DESIGN.md) covers commands and replay.
- [Napkin Canvas](https://github.com/rassul-red/napkin-canvas/blob/main/docs/MCP.md) covers selections and reservations.
- [Bloodshot](https://github.com/anomalyco/bloodshot/blob/main/ARCHITECTURE.md) covers frame evaluation and independent performance verification.

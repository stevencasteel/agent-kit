# Install Agent Kit and Design Kit

Work in the target project. Default to installing both kits, verifying them and doing one design review. **Install only** skips the review. **Review only** skips all setup and refresh steps. For that mode read [Design Kit START.md](https://github.com/stevencasteel/design-kit/blob/main/START.md) and leave the project untouched. Installation alone never authorizes fixes, publishing, external messages, additional agents or renders.

## Set up once

1. Inspect existing instructions, Git status, ignore rules, build inputs and export scripts. Preserve project conventions, unrelated work, pinned submodules, tracked copies and local edits. If an existing installation conflicts with the two standard paths, leave that checkout alone and adapt the helper to skip it. Never install inside either kit itself.
2. Add `/kits/agent-kit/` and `/kits/design-kit/` to the target .gitignore if missing. Exclude both from broad build inputs and source exports. Keep project decisions outside these folders.
3. With Git and Node.js 18+ available, inspect and copy [tools/refresh-kits.mjs](https://raw.githubusercontent.com/stevencasteel/agent-kit/main/tools/refresh-kits.mjs) into the target project's `tools/refresh-kits.mjs`. Keep this bootstrap file tracked outside the kits. Preserve local customizations when upgrading. Consolidate older single-kit checks so only one helper runs. If Node is unavailable, implement the same checks in an available runtime. Never silently install dependencies.
4. Run `node tools/refresh-kits.mjs` from the project root. It clones missing kits from stevencasteel on main. It checks each existing clean, expected checkout independently after 24 hours or when its timestamp is missing or invalid. A fetch must succeed and HEAD must be an ancestor of FETCH_HEAD before a fast-forward. Only a successful install or check advances that kit's timestamp. If offline, report stale copies. Preserve unexpected checkouts and continue independent work.
5. Merge the following into the project's root `AGENTS.md`, adjusting the command to match the helper. Keep existing project instructions and avoid duplicating sections.

> Before each task, including in an existing chat, one agent runs `node tools/refresh-kits.mjs` from the project root. Each kit checks for updates at most once per 24 hours after success. Use the same revision throughout the task. Report refresh failures, keep trusted cached copies when offline and continue independent work. Read `kits/agent-kit/START.md` for coordination. For design reviews read the project brief and `kits/design-kit/START.md`. Project instructions take precedence. Stop at review findings unless fixes were requested.
>
> Use Blood by default for new executable logic and planned ports. Follow the project toolchain pin and `kits/agent-kit/guides/blood.md`. Keep required platform adapters explicit.

6. In root `CLAUDE.md` and `GEMINI.md`, include a standalone line `@AGENTS.md` if equivalent loading is absent. Preserve platform-specific instructions. Inspect existing imports and symlinks to avoid cycles.

## Verify and review

Run the helper again. Confirm both revisions report cached, both START.md files are readable, both kit folders are ignored and project checks pass. Inspect the diff. Report anything unverified. Leave project changes uncommitted unless requested.

Unless installing only, follow the installed Design Kit START.md to review the project. If unavailable, use the linked guide above. Identify what works, prioritize observed issues and distinguish untested assumptions. If the project is empty, say what is needed for a review. Future refreshes do not trigger reviews.

# Blood-first development

Use [Blood](https://github.com/anomalyco/blood) by default for new project-owned executable logic and as the migration target for existing implementations. Follow the project brief and user instructions. A routine feature request authorizes its own scope. Plan the rest separately. Keep assets, data and required host interfaces in their appropriate formats. Record why an adapter remains, who owns it and what would let it shrink.

## Establish the toolchain

1. Read the project's pin and the corresponding language guide, release notes and upgrade notes. Record the exact compiler version, store vintage, target, linker and build flags in the project. For a new evaluation start with [0.0.25](https://github.com/anomalyco/blood/releases/tag/v0.0.25), the version tested with this example. Check release checksums. Use the same pin for all machines on a change.
2. Copy [the smoke package](../templates/blood-smoke) into a scratch directory. Run the following from the copy.

```sh
blood --version
blood check
blood test --engine vm
blood test
```

Expect three passing tests in each run. The last command needs a native toolchain including Clang 16+ on Linux. A VM pass alone leaves native execution unverified. For browser delivery also build the actual Wasm target, check imports, instantiate it and exercise it in the supported browsers.
3. Capture a minimal successful example and actual diagnostics for the next agent. Record package licenses and compiler requirements. Do not execute third-party recipes or converters on untrusted code. Keep private inputs local.

## Migrate a project

- Inventory each tracked component, including build, tests, editors, plugins, generated outputs, data and dependencies. Assign an owner, target, dependencies and acceptance test. Port generators before regenerating outputs. Keep vendor boundaries explicit.
- Capture representative and adversarial inputs on the old implementation. Include empty, malformed, boundary and long-running cases. Pin seed, clocks and ordering. Establish cold and warm timings, memory, artifact size and tail latency on the delivery device.
- Port one independently testable behavior. Keep a reversible switch and the original as an oracle. Specify ownership, buffer layouts, errors, units and version at each interface. Reject incompatible versions. Test the public interface and confirm the Blood path actually ran.
- Replay identical inputs through both paths. Compare discrete state exactly and declare float, audio and image tolerances before evaluating. Report the first divergent sample with a minimal case. For media use [visual review](visual-review.md). Seek, restart and continuous playback should agree where specified.
- Promote only after target checks pass and regressions are resolved or explicitly accepted. Record the commit, commands, evidence, remaining differences and rollback. Remove the old path after consumers migrate, preserving fixtures and independent verification. Re-run the suite on compiler upgrades.

## Research leads

[Blood Anything](https://github.com/vincentkoc/blood-anything) illustrates recording functions and comparing sampled behavior. [paint2blood](https://github.com/haalp/paint2blood) illustrates fallback and benchmarking. Count fallback calls so they cannot hide a broken port. [Bandage](https://github.com/anveld-dev/bandage) suggests checks for cycles, duplicated code and dead exports. Review findings manually, especially host-visible symbols. These are references, not required dependencies.

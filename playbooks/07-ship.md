# 07 · Ship — a checklist, not a feeling

> Shipping ends with an artifact an outsider can see, and every state reported by its real name.

**Trigger:** "release it" · "deploy" · "submit to the store" · a spec's final phase.

**Inputs:** a build that passed [05 · Polish](05-polish.md) and [06 · Fresh Eyes](06-fresh-eyes.md) for anything risky.

## Rules

1. **Clean build or it didn't happen.** The release build starts from a clean state and runs on the real target — simulator/device for mobile, a production-mode build for web. Your dev server's hot-reload happiness proves nothing about the artifact.
2. **The store checklist is part of the product.** For app stores: version and build number bumped · changelog written · screenshots current for the sizes the store demands · metadata complete in every locale you ship · in-app purchases attached to the new version (a submitted IAP that isn't linked to the version is a classic silent rejection) · release mode chosen deliberately (manual vs. phased vs. automatic).
3. **Web ships to production, and production gets smoke-tested.** Build → commit → push → deploy → then open the *production URL* and exercise the core flow. `localhost` passing while production 500s is the oldest deploy story there is.
4. **States are separate and named honestly.** *Committed ≠ pushed ≠ submitted ≠ approved ≠ released ≠ live.* A report that says "shipped!" when the truth is "uploaded, waiting for review" is lying with optimism. Name the exact state; the human plans around it.
5. **Push before you report.** Same rule as [03 · Build](03-build.md), sharper here: a release that exists only in a local working tree is a rollback waiting for a power outage.

## Steps

1. Freeze scope. Shipping is not the moment for one more small improvement.
2. Bump version/build, write the changelog, commit.
3. Clean build for the real target. Run it. Capture proof (screenshot, build number, URL).
4. Store path: upload → verify processing → attach IAPs → metadata/screenshots per locale → submit → record the submission state.
   Web path: deploy → smoke test production → record the URL and what you exercised.
5. Push everything. Tag if the repo uses tags.
6. Report: **ACTION → EVIDENCE → METRIC → NEXT ACTION**, with the exact release state in the EVIDENCE line.

## Gate — you did this right when

- An outsider could verify the ship: a TestFlight build number, a store submission state, a production URL that serves the new behavior.
- Every locale/size/IAP the store checks was checked by you first.
- The repo is pushed, and the report names the true state (not the hoped-for one).

## Anti-patterns

- "Shipped 🚀" for something sitting in a local branch.
- Submitting with last version's screenshots because "nothing visual changed" (something visual always changed).
- Smoke-testing localhost and calling production verified.
- Sneaking a refactor into the release commit.

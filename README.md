# Known Skills Broker

A quick reference for the skills your current character has actually learned, available from a LibDataBroker display.

- Lists learned skills with their current and maximum ranks.
- Keeps the information in a compact tooltip instead of a separate full-size window.
- Uses the character’s learned skill data.

## Setup

For WoW Forever. No parent addon is required; the broker libraries are included. Use a LibDataBroker display such as Bazooka and enable **Known Skills**.

[Source code](https://github.com/bhuddleston42/KnownSkillsBroker) · [Report an issue](https://github.com/bhuddleston42/KnownSkillsBroker/issues)

## Publishing

Push a stable annotated version tag matching the TOC, such as `v1.0.2`, to publish. GitHub Actions validates the source and packages a GitHub release; the connected CurseForge native packager handles the CurseForge Release file through its push webhook. No CurseForge publishing token belongs in this repository or its Actions secrets.

## Feedback

[Report an issue](https://github.com/bhuddleston42/KnownSkillsBroker/issues) with the addon version, expected behavior and Lua error if available.

## Testing

Release packaging and Lua syntax are checked automatically. Included regression tests use simulated game APIs. Real gameplay and combinations of third-party addons can expose additional issues; please report them.

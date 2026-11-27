# Known Skills Broker

See learned skills and actual ranks from your broker bar.

For **World of Warcraft: Forever** (interface 16001).

- Lists the character’s learned skills and current/max ranks.
- Quick reference without opening a separate full-size window.
- Designed for LibDataBroker displays.

## Requirements

No required addon dependencies.

Optional integrations: Bazooka, EllesmereUI.

A LibDataBroker display such as Bazooka is needed to show broker controls.

## Controls

Use the Known Skills broker object.

## Installation

Install through CurseForge or extract the ZIP into your Forever Interface/AddOns folder. Keep the packaged folder name `KnownSkills_LDB` unchanged; this also preserves existing saved settings. Enable the listed dependencies.

## Publishing

Push a stable annotated version tag matching the TOC, such as `v1.0.2`, to publish. GitHub Actions validates the source and packages a GitHub release; the connected CurseForge native packager handles the CurseForge Release file through its push webhook. No CurseForge publishing token belongs in this repository or its Actions secrets.

## Feedback

[Report an issue](https://github.com/bhuddleston42/KnownSkillsBroker/issues) with the addon version, expected behavior and Lua error if available.

## Testing

Release packaging and Lua syntax are checked automatically. Included regression tests use simulated game APIs. Real gameplay and combinations of third-party addons can expose additional issues; please report them.

# Known Skills Broker

A quick reference for the skills your current character has actually learned, available from a LibDataBroker display.

![Learned skills grouped by category](https://media.forgecdn.net/attachments/2315/998/known-skills-png.png)

- Lists learned skills with their current and maximum ranks.
- Keeps the information in a compact tooltip instead of a separate full-size window.
- Uses the character’s learned skill data.

## Setup

For WoW Forever. No parent addon is required; the broker libraries are included.

## What's a broker?

A broker is a small icon or live readout from an addon. Choose **Known Skills** to check the skills your character has learned.

- **Ellesmere UI** — In Data Bars, add a **Broker Plugin** block and choose the source.
- **Daylight** — Pick the broker for a **Data Texts** slot in the Info Panel.
- **Standalone bars** — Try the new [Broker Warden](https://github.com/bhuddleston42/BrokerWarden), Titan Panel or Bazooka. One display is enough.

[Source code](https://github.com/bhuddleston42/KnownSkillsBroker) · [Report an issue](https://github.com/bhuddleston42/KnownSkillsBroker/issues)

## Publishing

Push a stable annotated version tag matching the TOC, such as `v1.0.2`, to publish. GitHub Actions validates the source and packages a GitHub release; the connected CurseForge native packager handles the CurseForge Release file through its push webhook. No CurseForge publishing token belongs in this repository or its Actions secrets.

## Feedback

[Report an issue](https://github.com/bhuddleston42/KnownSkillsBroker/issues) with the addon version, expected behavior and Lua error if available.

## Testing

Release packaging and Lua syntax are checked automatically. Included regression tests use simulated game APIs. Real gameplay and combinations of third-party addons can expose additional issues; please report them.

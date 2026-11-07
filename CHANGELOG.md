# Changelog

Each section is a version of the mod, the `version` in `mod.json`. The release workflow copies the
section of a tagged version into the release notes.

## 1.0.0

First version.

- The Recovery Spring heals the party on the field and the reserves, and brings fallen members back
  as reserves at 30% HP.
- The heal rules live in Lua (`rq.orb.on_heal`).
- An error when the patch cannot be placed points at `logs/rqmod.log`.

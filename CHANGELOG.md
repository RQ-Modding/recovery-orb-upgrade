# Changelog

Each section is a version of the mod, the `version` in `mod.json`. The release workflow copies the
section of a tagged version into the release notes.

## 1.0.1

Needs loader 2.35.0.

- The spring's heal reads and writes the party with `rq.party` and `rq.chara` (`roster`,
  `set_state`, `heal`, `get` and `set`) instead of the `rq.orb` calls loader 2.70.0 deprecated, and
  no longer calls `rq.orb.install()`. `rq.orb.on_heal` stays. No change in the game.

## 1.0.0

First version.

- The Recovery Spring heals the party on the field and the reserves, and brings fallen members back
  as reserves at 30% HP.
- The heal rules live in Lua (`rq.orb.on_heal`).
- An error when the patch cannot be placed points at `logs/rqmod.log`.

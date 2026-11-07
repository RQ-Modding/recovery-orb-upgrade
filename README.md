# Recovery Orb Upgrade

The blue **Recovery Spring** in dungeons heals your whole team, not only the party on the field, and
brings back fallen members at 30% HP.

## What it changes

| In the game | With this mod |
| --- | --- |
| Full HP for the living members of the party on the field | Full HP for the party on the field **and** the reserves |
| Fallen members are left out | Fallen members come back as reserves, at **30%** of their HP (at least 1) |

Carolie's skill bonus, the flash and the spring's tile clearing work as in the game.

## Keys and settings

None.

## Saves

Nothing beyond the HP the spring restores.

## Install

Needs [RQ MOD](https://github.com/RQ-Modding/RQ-Mod) with loader **0.2.0** or newer. Extract the
release zip into the game's `mods` folder, so that you have `mods/recovery-orb-upgrade/mod.json`.

## How it works

The engine wraps the spring's heal call (`ＰＴＡ体力回復` in `回復の泉処理`, object 203) and asks Lua
who to heal:

```lua
rq.orb.install()
rq.orb.on_heal(function()
  for _, m in ipairs(rq.orb.roster()) do
    -- m = { iic, state, hp, max_hp }; state is 登録状態: 1 field, 2 reserve, 3 fallen
  end
end)
```

With no `on_heal`, the engine heals as the game does.

## License

MIT, see [LICENSE](LICENSE).

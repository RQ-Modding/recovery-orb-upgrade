# recovery-orb-upgrade

Blue dungeon **Recovery Spring** (`回復の泉`, object 203): Lua owns who/how much to heal. Engine only wraps the vanilla `ＰＴＡ体力回復` call site and exposes roster/HP APIs. Carolie +1 / flash / tile clear stay vanilla after `on_heal`.

| Vanilla | This mod (Lua) |
| --- | --- |
| Full HP for living PTA only | Full HP for `登録状態` **1** + **2** |
| Spent (`登録状態` 3) ignored | Revive → **控え** @ **30% HP** (min 1) |

## API

```lua
rq.orb.install()
rq.orb.on_heal(function()
  for _, m in ipairs(rq.orb.roster()) do
    -- m = { iic, state, hp, max_hp }
  end
end)
rq.orb.full_heal(iic)
rq.orb.set_state(iic, state)   -- 登録状態
rq.orb.set_status(iic, status) -- 状態変化
rq.orb.set_hp(iic, hp)
rq.orb.get_hp(iic) / rq.orb.get_max_hp(iic) / rq.orb.get_state(iic)
rq.orb.roster([state])         -- optional filter by 登録状態
```

No `on_heal` → engine falls back to vanilla PTA heal.

## Needs

1. Fork with `rq.orb.*` (install + on_heal + roster/HP)
2. `rqmod\apply.ps1` → Magnum Mods only

Local-only git. No remote.

## Test

Dungeon with bench + spent ally → spring → PTA+控え full; spent at 30% on bench; tile clears; Carolie +1 only if in living PTA. Log: `[recovery-orb-upgrade] spring heal: …`.

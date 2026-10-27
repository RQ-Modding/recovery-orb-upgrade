# recovery-orb-upgrade

Blue dungeon **Recovery Spring** (`回復の泉`, object 203) heals the whole quest roster and revives spent allies.

| Vanilla | This mod |
| --- | --- |
| Full HP for living PTA[1..5] only | Full HP for `登録状態` **1** (PTA) and **2** (控え) |
| Spent (`登録状態` 3) ignored | Revive to **控え** at **30% HP** (min 1) |
| Carolie +1 basic skill / flash / tile clear | Unchanged |

## Needs

1. Moru's fork (`RQ_modding_xsystem4`, `-Dmodloader=true`) — not stock xsystem4 1.0.0
2. `rqmod` apply into a work copy (`rqmod\apply.ps1`)

Local-only git. No remote.

## API

```lua
rq.orb.install()
```

## Test

Mods copy → dungeon with bench + a spent ally → step on a blue spring → active + bench full HP; spent at 30% on bench; tile clears once. Console: `[recovery-orb-upgrade]` and `[rqmod] orb: …`.

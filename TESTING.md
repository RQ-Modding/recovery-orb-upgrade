# Testing Recovery Orb Upgrade

For people and agents who test the mod in the game. Check `logs\rqmod.log` for
`Loading recovery-orb-upgrade` first.

## What it adds

No buttons and no `rq.agent.control` ids. Do not invent controls for it.

## How to check it

1. In a dungeon, have a hurt party, a hurt reserve and a fallen member, then step on a blue Recovery
   Spring.
2. The party on the field and the reserve are at full HP. The fallen member is a reserve again, at
   30% HP.
3. The spring's tile clears. Carolie gets her +1 only if she is in the living party.
4. The log says `spring heal: full=N revive30%=M`.

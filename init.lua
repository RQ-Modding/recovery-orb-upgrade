-- Recovery Spring upgrade: full roster heal + spent allies revive to 控え @ 30% HP.
-- Engine wraps 回復の泉処理 only; Carolie / flash / tile clear stay vanilla.

rq.log("Recovery Spring: heal 登録状態 1+2 full; revive 3→控え @ 30% HP")

if not rq.orb.install() then
  error("recovery-orb-upgrade: rq.orb.install failed (see mods/rqmod.log)")
end

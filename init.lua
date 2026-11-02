-- Recovery Spring upgrade. Engine wraps the PTA-heal site; policy is Lua.
-- Carolie skill+1 / flash / tile clear stay in vanilla 回復の泉処理 after on_heal.

rq.log("Recovery Spring: Lua heal policy (1+2 full; 3→控え @ 30% HP)")

if not rq.orb.install() then
  error("recovery-orb-upgrade: rq.orb.install failed (see logs/rqmod.log)")
end

rq.orb.on_heal(function()
  local full, revive = 0, 0
  for _, m in ipairs(rq.orb.roster()) do
    local state = m.state or 0
    if state == 1 or state == 2 then
      rq.orb.full_heal(m.iic)
      full = full + 1
    elseif state == 3 then
      local maxhp = m.max_hp or rq.orb.get_max_hp(m.iic)
      local hp = math.floor(maxhp * 3 / 10)
      if hp < 1 then
        hp = 1
      end
      rq.orb.set_state(m.iic, 2) -- 控え
      rq.orb.set_status(m.iic, 0)
      rq.orb.set_hp(m.iic, hp)
      revive = revive + 1
    end
  end
  rq.log(string.format("spring heal: full=%d revive30%%=%d", full, revive))
end)

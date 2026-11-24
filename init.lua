-- Recovery Spring upgrade. Engine wraps the PTA-heal site; policy is Lua.
-- Carolie skill+1 / flash / tile clear stay in vanilla 回復の泉処理 after on_heal.

rq.log("Recovery Spring: Lua heal policy (1+2 full; 3→控え @ 30% HP)")

rq.orb.on_heal(function()
  local full, revive = 0, 0
  for _, m in ipairs(rq.party.roster()) do
    local state = m.state or 0
    if state == 1 or state == 2 then
      -- rq.chara.heal leaves a downed character down; the spring raises it.
      if m.status == rq.ids.state.DOWNED then
        rq.chara.set(m.iic, { status = 0 })
      end
      rq.chara.heal(m.iic)
      full = full + 1
    elseif state == 3 then
      local maxhp = m.hp_max or rq.chara.get(m.iic).hp_max
      local hp = math.floor(maxhp * 3 / 10)
      if hp < 1 then
        hp = 1
      end
      rq.party.set_state(m.iic, 2) -- 控え
      rq.chara.set(m.iic, { status = 0, hp = hp })
      revive = revive + 1
    end
  end
  rq.log(string.format("spring heal: full=%d revive30%%=%d", full, revive))
end)

local tbxian = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdchengxiandan")

--进入modifier
function tbxian:Enter(modifier, npc)
end

--modifier step
function tbxian:Step(modifier, npc, dt)
	if npc.LuaHelper:GetGLevel() < 12 then
		npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice:GetCurPracticeNeed())
		npc.PropertyMgr.Practice:BrokenNeck()
	end
end

--离开modifier
function tbxian:Leave(modifier, npc)
	if npc.PropertyMgr.Practice.GoldLing < 100000 and npc.LuaHelper:GetGLevel() >= 6 then
		npc.PropertyMgr.Practice:MakeGold(npc.PropertyMgr:GetProperty("NpcLingMaxValue"))
	end
end

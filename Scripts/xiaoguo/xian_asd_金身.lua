local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdjinshen")

--进入modifier
function tbModifier:Enter(modifier, npc)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
	if npc.GongKind == CS.XiaWorld.g_emGongKind.God then
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Fun,1)
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Rest,1)
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Water,1)
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Food,1)
	else
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Fun,1)
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Rest,1)
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Water,1)
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Food,1)
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.MindState,1)
		if npc.LuaHelper:IsTouchNeck() then
		else
			npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice:GetCurPracticeNeed())
		end
		-- if npc.LuaHelper:GetGLevel() < 12 and npc.LuaHelper:GetGLevel() ~= 6 then
			-- npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice:GetCurPracticeNeed())
			-- npc.PropertyMgr.Practice:BrokenNeck()
		-- end
	end
end

--离开modifier
function tbModifier:Leave(modifier, npc)
end
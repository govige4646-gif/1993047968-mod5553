local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdhunlingxiaoguo")

--进入modifier
function tbModifier:Enter(modifier, npc)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
	if npc.LingV < npc.MaxLing then
		npc:AddLing(npc.PropertyMgr:GetProperty("xian_asd_shuxing_hunling")*1000)
	end
	--npc.PropertyMgr.BodyData:RemoveAllDamange()
	--npc.PropertyMgr.Practice
	-- if npc.Needs:GetNeedValue("Practice") < 9999 then
		-- npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Practice,9999)
	-- end
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Fun,1)
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Rest,1)
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Water,1)
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Food,1)
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.MindState,1)
	-- npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.GodPower,1)
	-- if npc.LuaHelper:GetFaith() < 100000000 then
		-- npc.LuaHelper:AddFaith(10000000)
	-- end
	-- if npc.Needs:GetNeed("MindState").Value < 100 then
		-- npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.MindState,100)
	-- end
	if npc.LuaHelper:IsTouchNeck() == false then
        if npc.LingV > npc.MaxLing*0.01 then
            npc.LuaHelper:AddPracticeResource("Stage", npc.PropertyMgr:GetProperty("xian_asd_shuxing_hunling"))
            npc:AddLing(-npc.PropertyMgr:GetProperty("xian_asd_shuxing_hunling"))
        end
	end
end

--离开modifier
function tbModifier:Leave(modifier, npc)
end
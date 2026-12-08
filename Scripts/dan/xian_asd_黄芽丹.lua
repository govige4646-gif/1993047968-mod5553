local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdhyd")

--进入modifier
function tbModifier:Enter(modifier, npc)
	-- local ling = npc.PropertyMgr.Practice.GoldLing
	-- npc.PropertyMgr.Practice.GoldLing =ling+ling*0.01
	npc.PropertyMgr:ModifierProperty("NpcLingMaxValue",1000,0,0,0)
	-- local value = npc.PropertyMgr.Practice.StageValue
	-- npc.PropertyMgr.Practice:AddResource(4,0)
	npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice.CurStage.Value*0.1)
	if npc.GongKind == g_emGongKind.God then
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.GodPower,-5)
	end
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
end

--离开modifier
function tbModifier:Leave(modifier, npc)
end
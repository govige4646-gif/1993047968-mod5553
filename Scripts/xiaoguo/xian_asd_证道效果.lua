local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdzhengdaoxiaoguo")

--进入modifier
function tbModifier:Enter(modifier, npc)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
	if npc.LingV < npc.MaxLing then
		npc:AddLing(npc.MaxLing)
	end
	if npc.Needs:GetNeedValue("Practice") < 9999 then
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Practice,9999)
	end
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Fun,1)
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Rest,1)
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Water,1)
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Food,1)
	npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.MindState,1)
	if npc.PropertyMgr:FindModifier("Zhen_CancelZhenRecover") ~= nil and npc:HasSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.CancelZhenRecover) then
		npc.PropertyMgr:RemoveModifier("Zhen_CancelZhenRecover")
		npc:RemoveSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.CancelZhenRecover)
	end
end

--离开modifier
function tbModifier:Leave(modifier, npc)
end
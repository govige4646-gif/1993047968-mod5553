local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdbiguanxiaoguo")

--进入modifier
function tbModifier:Enter(modifier, npc)
	if not npc:HasSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOFIGHT) then
		npc:AddSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOFIGHT,1)
		npc.LockMove = true
	end
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
	
end

--离开modifier
function tbModifier:Leave(modifier, npc)
	if npc:HasSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOFIGHT) then
		npc:RemoveSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOFIGHT)
		npc.LockMove = false
	end
end
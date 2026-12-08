local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdbodyjinshen")

--进入modifier
function tbModifier:Enter(modifier, npc)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
	if npc.Needs:GetNeedValue("Practice") < 9999 then
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Practice,9999)
	end
	if npc.Needs:GetNeedValue("Fun") < 100 then
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Fun,100)
	end
	if npc.Needs:GetNeedValue("Rest") < 100 then
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Rest,100)
	end
	if npc.Needs:GetNeedValue("Water") < 100 then
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Water,100)
	end
	if npc.Needs:GetNeedValue("Food") < 100 then
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.Food,100)
	end
	if npc.Needs:GetNeedValue("MindState") < 100 then
		npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.MindState,100)
	end
	if npc:HasSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOSOUL) then
		npc:RemoveSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOSOUL)
	end
	if npc.IsDeath then
		if npc.ThingType == CS.XiaWorld.g_emThingType.Npc and npc.LuaHelper:GetGongName() == "xian_asd_Body_Gong_55" then
			npc:Resurrection()
			WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Light/LightImpactNormal", npc.Pos, 5)
			npc.PropertyMgr.Age = 16
			npc.PropertyMgr:SetPropertyOverwrite("MaxAge",CS.XiaWorld.PropertyMgr.Instance:GetDef("MaxAge").BaseValueS)
			return
		end
	end
end

--离开modifier
function tbModifier:Leave(modifier, npc)
end
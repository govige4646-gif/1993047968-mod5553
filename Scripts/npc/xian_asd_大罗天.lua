local tbjudaluotian = GameMain:GetMod("xianasdjudaluotian")

function tbjudaluotian:hunjingchongsheng()
    local npc = world:GetSelectThing()
	if npc.ThingType == CS.XiaWorld.g_emThingType.Npc and npc.LuaHelper:GetGongName() == "xian_asd_hunjing" then
		if npc:HasSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOSOUL) then
			npc:RemoveSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOSOUL)
		end
		if npc.IsDeath and npc.PropertyMgr:GetProperty("xian_asd_shuxing_hunling") >= 1 then
			npc:Resurrection()
			WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Light/LightImpactNormal", npc.Pos, 5)
			npc.PropertyMgr.Age = 16
			npc.PropertyMgr:SetPropertyOverwrite("MaxAge",CS.XiaWorld.PropertyMgr.Instance:GetDef("MaxAge").BaseValueS)
			return
		end
		local item = CS.XiaWorld.ItemRandomMachine.RandomItem("xian_Item_LingWater")
		npc:EatItem(item)
	end
end
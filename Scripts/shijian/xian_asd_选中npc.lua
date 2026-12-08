local tbxian = GameMain:GetMod("xianasdxznpc")
local tbEvent = GameMain:GetMod("_Event")

function tbxian:OnEnter()
	tbEvent:RegisterEvent(CS.XiaWorld.g_emEvent.SelectNpc,tbxian.OnSelectNpc, "xianasdxznpc")
end

function tbxian:OnLeave()
	tbEvent:UnRegisterEvent(CS.XiaWorld.g_emEvent.SelectNpc, "xianasdxznpc")
end

function tbxian.OnSelectNpc(obj,t)
	if t.LuaHelper:GetGongName() == "xian_asd_hunjing" and t.LuaHelper:GetGLevel() >= 12 then
		t:RemoveBtnData("魂灵不死","res/Sprs/ui/icon_flag","GameMain:GetMod('xianasdjudaluotian'):hunjingchongsheng()","魂灵不死",nil)
		t:AddBtnData("魂灵不死","res/Sprs/ui/icon_flag","GameMain:GetMod('xianasdjudaluotian'):hunjingchongsheng()","魂灵不死",nil)
	end
    if t.LuaHelper:GetGongName() == "xian_asd_hunjing" and t.LuaHelper:GetGLevel() <= 11 then
        if t.PropertyMgr:FindModifier("xian_asd_hunling") == nil then
            t.PropertyMgr:AddModifier("xian_asd_hunling")
        end
    end
    if t.LuaHelper:GetGongName() == "xian_asd_hunjing" and t.LuaHelper:GetGLevel() >= 12 then
        if t.PropertyMgr:FindModifier("xian_asd_zhengdaoxg") == nil then
            t.PropertyMgr:AddModifier("xian_asd_zhengdaoxg")
        end
    end
	if t.LuaHelper:GetGongName() == "xian_asd_hunjing" and t.LuaHelper:IsTouchNeck() then
		if t.PropertyMgr:GetProperty("xian_asd_shuxing_hunling") >= 100 and t.LuaHelper:GetGLevel() == 3 then
			t.PropertyMgr.Practice:BrokenNeck()
		elseif t.PropertyMgr:GetProperty("xian_asd_shuxing_hunling") >= 1000 and t.LuaHelper:GetGLevel() == 6 then
			t.PropertyMgr.Practice:BrokenNeck()
		elseif t.PropertyMgr:GetProperty("xian_asd_shuxing_hunling") >= 10000 and t.LuaHelper:GetGLevel() == 9 then
			t.PropertyMgr.Practice:BrokenNeck()
		elseif t.PropertyMgr:GetProperty("xian_asd_shuxing_hunling") >= 100000 and t.LuaHelper:GetGLevel() < 12 then
			t.PropertyMgr.Practice:BrokenNeck()
		end
	end
	if t.LuaHelper:GetGongName() == "xian_asd_hunjing" then
		local hun = t.PropertyMgr:GetProperty("xian_asd_shuxing_hunling")
		t.PropertyMgr:SetPropertyOverwrite("NpcLingMaxValue",math.min(hun,1000000000000000001))
		t.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRate",math.min(hun,1000000000000000001))
		t.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",math.min(hun,1000000))
		t.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverAddP",math.min(hun,1000000))
		t.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellPowerAddP",math.min(hun,10000000))
		t.PropertyMgr:SetPropertyOverwrite("WorldMapFlySpeed",math.min(hun,1000000))
		t.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverK",math.min(hun,100))
		t.PropertyMgr:SetPropertyOverwrite("LingAbsorbSpeed",math.min(hun,1000000000000000001))
	end
end


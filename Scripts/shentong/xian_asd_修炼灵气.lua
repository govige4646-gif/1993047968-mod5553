local tbTable = GameMain:GetMod("MagicHelper")
local tbMagic = tbTable:GetMagic("xianasdxiulianfalixianqi")

function tbMagic:Init()
end

function tbMagic:EnableCheck(npc)
	if npc.LuaHelper:GetGongName() == "xian_asd_hunjing" then
		return true
	end
end

function tbMagic:TargetCheck(k, t)
	return true
end

function tbMagic:MagicEnter(IDs, IsThing)
end

function tbMagic:MagicStep(dt, duration)--返回值  0继续 1成功并结束 -1失败并结束
	self:SetProgress(duration/self.magic.Param1)
	if duration >= self.magic.Param1 then
		return 1
	end
	return 0
end

function tbMagic:MagicLeave(success)
	if success == true then
		local hun = self.bind.PropertyMgr:GetProperty("xian_asd_shuxing_hunling")
		self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",hun,0,0,0)
	end
end

function tbMagic:OnGetSaveData()
	return nil
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)

end
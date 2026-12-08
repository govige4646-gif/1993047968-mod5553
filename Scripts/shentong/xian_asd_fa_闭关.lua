local tbTable = GameMain:GetMod("MagicHelper")
local tbMagic = tbTable:GetMagic("xianasdfabiguan")
local jishu = jishu or 0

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
	if jishu >= 20 then
		-- if self.bind.PropertyMgr.Practice.GongStateLevel ~= CS.XiaWorld.g_emGongStageLevel.God2 then
			-- self.bind.PropertyMgr.Practice:AddPractice(self.bind.PropertyMgr.Practice:GetCurPracticeNeed())
			-- self.bind.PropertyMgr.Practice:BrokenNeck()
			-- self.bind.PropertyMgr.Age = self.bind.PropertyMgr.Age + self.bind.MaxAge*0.1
		-- end
		-- self.bind.PropertyMgr.Practice.GoldLing = self.bind.PropertyMgr.Practice.GoldLing + 100
		self.bind.PropertyMgr:AddAge(1)
		jishu = 0
	end
	if self.bind.PropertyMgr:FindModifier("xian_asd_fa_dunshi") == nil then
		self.bind.PropertyMgr:AddModifier("xian_asd_fa_dunshi")
	end
	jishu = jishu + 1
	self:SetProgress(duration/self.magic.Param1)
	if duration >= self.magic.Param1 then
		return 1
	end
	return 0
end

function tbMagic:MagicLeave(success)
	if success == true then
		if self.bind.PropertyMgr:FindModifier("xian_asd_fa_dunshi") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("xian_asd_fa_dunshi")
		end
	else
		if self.bind.PropertyMgr:FindModifier("xian_asd_fa_dunshi") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("xian_asd_fa_dunshi")
		end
	end
end

function tbMagic:OnGetSaveData()
	local save = jishu
	return save
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)
	jishu = tbData or 0
end
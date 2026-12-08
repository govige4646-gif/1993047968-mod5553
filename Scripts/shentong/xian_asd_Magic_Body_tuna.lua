local tbTable = GameMain:GetMod("MagicHelper")
local tbMagic = tbTable:GetMagic("xian_asd_Magic_Body_tuna")


function tbMagic:Init()
	self.save = {}
	self.save.TunaDT = 0
end
function tbMagic:TargetCheck(k, t)
	return true
end

function tbMagic:MagicEnter(IDs, IsThing)

end

function tbMagic:MagicStep(dt, duration)--返回值  0继续 1成功并结束 -1失败并结束 duration:已持续时间
	self:SetProgress(duration/self.magic.Param1)--UI上显示的进度
	
	if duration >= self.magic.Param1 then
		return 1
	end
	return 0
end


function tbMagic:MagicLeave(success)
	if self.magic.sParam1 ~= nil then
		self.bind.LuaHelper:AddModifier(self.magic.sParam1)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_TaiYang", 100)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_TaiYin", 100)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_Jin", 100)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_Mu", 100)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_Shui", 100)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_Huo", 100)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_Tu", 100)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_ShengMingLv1", 100)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_ShengMingLv2", 100)
		self.bind.PropertyMgr.Practice.BodyPracticeData:AddSpecialTunaItem("Item_BodyPractice_ShengMingLv3", 100)
	end
end

function tbMagic:OnGetSaveData()
	return self.save
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)
	self.save = tbData
end

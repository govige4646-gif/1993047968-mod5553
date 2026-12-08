local tbTable = GameMain:GetMod("MagicHelper")
local tbMagic = tbTable:GetMagic("xianasdyuanlijiashen")

function tbMagic:Init()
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
		if self.bind.PropertyMgr:FindModifier("xian_asd_yuanlijiashenxg") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("xian_asd_yuanlijiashenxg")
		else
			self.bind.PropertyMgr:AddModifier("xian_asd_yuanlijiashenxg")
		end
	end
end

function tbMagic:OnGetSaveData()
	return nil
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)

end
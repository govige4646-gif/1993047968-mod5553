--通灵之术
local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("xian_asd_Magic_TongLing");

function tbMagic:Init()
end

function tbMagic:TargetCheck(k, t)
    if t.def.NotDoTongLing == 1 then
		self:SetCheckMsg(XT("该对象无法被通灵"))
		return false
	end
    if t.JGBack == 1 then
		self:SetCheckMsg(XT("该对象曾经诞生过灵性，如今灵性紊乱，无法再次通灵"))
		return false
	end
	return true;
end

function tbMagic:MagicEnter(IDs, IsThing)
    self.TargetID = IDs[0]
	self.target = ThingMgr:FindThingByID(self.TargetID)
end

function tbMagic:MagicStep(dt, duration)--返回值  0继续 1成功并结束 -1失败并结束
	self:SetProgress(duration/self.magic.Param1);
	if duration >= self.magic.Param1 then
		return 1;
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	if success == true then
	   --local f = WorldLua:RandomFloat(3,10);
	   --local v = self.bind.PropertyMgr.Practice.DaoHang / 25 * (self.bind.TongLingCount + 1) / 100;
	   TongLingMgr:SetItemTongLing(self.TargetID, DAY_SECOND, 1, 100, 0, self.bind:GetName());
	   self.bind.TongLingCount = self.bind.TongLingCount + 1;
	end
end

function tbMagic:OnGetSaveData()
	return nil;
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)

end

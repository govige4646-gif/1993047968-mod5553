local tbMagic = GameMain:GetMod("_LogicMode"):CreateMode("xianasdctzhl")

function tbMagic:OnModeEnter(p)
	self.Item = p[1]

	self:SetKeyCondition("Item")
	self:OpenThingCheck()
	self:ShowLine(self.Item)
	self:SetHeadMsg("请选择")
end

function tbMagic:CheckThing(k)
	local map = self:GetMap()
	local Item = map.Things:GetThingAtGrid(k, CS.XiaWorld.g_emThingType.Item)
	
	if Item == nil or Item.ThingType ~= CS.XiaWorld.g_emThingType.Item then
		self:SetCheckMsg("无效")
	else
		return true
	end
	return false
end

function tbMagic:OnModeLeave()
end

function tbMagic:Apply(key)
	local map = self:GetMap()
	local Item = map.Things:GetThingAtGrid(key, CS.XiaWorld.g_emThingType.Item)
	Item.Rate = 12
	if Item.Beauty < 15 and Item.Beauty >= 0 then
		Item:ChangeBeauty(Item.Beauty+15)
	elseif Item.Beauty < 0 then
		Item:ChangeBeauty(15)
	end
	Item:SetQuality(1)
end


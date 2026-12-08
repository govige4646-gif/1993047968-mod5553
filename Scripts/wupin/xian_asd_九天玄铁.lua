local tbMagic = GameMain:GetMod("_LogicMode"):CreateMode("xianasdjiutianxuantie")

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
    local fParam1,fParam2,nParam1,nParam2,sParam1,sParam2,Desc
    local data = {Kind = "Sync_AddEquptDataModifier"}
    if Item ~= nil and Item.IsFaBao then
        sParam1 = "xian_asd_zhenfaasd"
        sParam2 = 1
		Item:AddEquiptData(nil, 0, 0, 0, 0, CS.XiaWorld.g_emNpcSpecailFlag.None, sParam1, true)
        -- Desc = "从根本上提高自身"..CS.XiaWorld.PropertyMgr.Instance:GetDef(sParam1).DisplayName..string.format("%.0f",fParam2*100).."%。\n"
		Desc = "阵法: 1000"
		if sParam1 ~= nil then
            data.sParam1 = sParam1
        end
		if sParam2 ~= nil then
			data.sParam2 = sParam2
		end
        if Desc ~= nil then
            data.Desc = Desc
        end
        if Item ~= nil then
            Item.Fabao:AddAbilityData(data)
        end
        if self.Item.Count < 2 then
            ThingMgr:RemoveThing(self.Item, false, false)
        else
            self.Item:ChangeCount(self.Item.Count-1)
        end
    end
end

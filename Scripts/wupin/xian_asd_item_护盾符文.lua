local tbMagic = GameMain:GetMod("_LogicMode"):CreateMode("xianasdhudunfuwencailiao")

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
    local data = {Kind = "Sync_AddEquptData"}
    if Item ~= nil and Item.IsFaBao then
        sParam1 = "NpcFight_ShieldConversionRate"
		fParam1 = 50
        Item:AddEquiptData(sParam1, fParam1, 0, 0, 0, CS.XiaWorld.g_emNpcSpecailFlag.None, nil, true)
        Desc = "护盾: 50"
        if sParam1 ~= nil then
            data.sParam1 = sParam1
        end
		if fParam1 ~= nil then
            data.fParam1 = fParam1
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

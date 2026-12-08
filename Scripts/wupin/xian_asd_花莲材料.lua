local tbMagic = GameMain:GetMod("_LogicMode"):CreateMode("xianasdhualiancailiao")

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
    local data = {Kind = "Sync_AddFlag"}
    if Item ~= nil and Item.IsFaBao then
        sParam1 = "FLAG_ITEM_RESURRECTION"
		nParam1 = 1
		if item ~= nil then
			Item:AddSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_ITEM_RESURRECTION,1)
		end
		Desc = "以破碎为代价，抵挡一次死亡并恢复所有伤害"
        if sParam1 ~= nil then
			data.sParam1 = sParam1
		end
		if nParam1 ~= nil then
			data.nParam1 = nParam1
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
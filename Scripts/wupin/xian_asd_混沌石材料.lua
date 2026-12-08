local tbMagic = GameMain:GetMod("_LogicMode"):CreateMode("xianasdhunduncailiao")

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
    local data = {Kind = "HitSameFabaoAndEffect"}
    if Item ~= nil and Item.IsFaBao then
        nParam1 = WorldLua:RandomInt(1,15)
        nParam2 = 1 --效果，0 无 1冻结
        Desc = "每攻击同一个法宝"..nParam1.."次，可使其失效，持续时间与其品阶有关"
        if nParam1 ~= nil then
            data.nParam1 = nParam1
        end
        if nParam2 ~= nil then
            data.nParam2 = nParam2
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
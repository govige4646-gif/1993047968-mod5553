local tbMagic = GameMain:GetMod("_LogicMode"):CreateMode("xianasddingshen")

function tbMagic:OnModeEnter(p)
	self.Npc = p[1]

	self:SetKeyCondition("Npc")
	self:OpenThingCheck()
	self:ShowLine(self.Npc)
	self:SetHeadMsg("请选择")
end

function tbMagic:CheckThing(k)
	local map = self:GetMap()
	local npc = map.Things:GetThingAtGrid(k, CS.XiaWorld.g_emThingType.Npc)
	
	if npc == nil or npc.ThingType ~= CS.XiaWorld.g_emThingType.Npc then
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
	local npc = map.Things:GetThingAtGrid(key, CS.XiaWorld.g_emThingType.Npc)
	if npc.LockMove then
		npc.LockMove = false
	else
		npc.LockMove = true
	end
end


local tbTable = GameMain:GetMod("MagicHelper")--获取神通模块 这里不要动
local tbMagic = tbTable:GetMagic("xianasdqianghua")
-- local target = ThingMgr:FindThingByID(self.targetId)
function tbMagic:Init()
	
end

function tbMagic:TargetCheck(k, t)	
	return true
end
function tbMagic:EnableCheck(npc)
	return true
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.bind:EnterFlying()
	self.curIndex = 0
	self.jump = 0
	self.grids = IDs
end

function tbMagic:MagicStep(dt, duration)--返回值  0继续 1成功并结束 -1失败并结束 duration:已持续时间
	self:SetProgress(self.curIndex/self.grids.Count)
	self.jump = self.jump + dt
	if self.jump >= 0.1 then
		local key = self.grids[self.curIndex]
		if Map.Things:GetThingAtGrid(key,CS.XiaWorld.g_emThingType.Item) ~= nil then
			local target = Map.Things:GetThingAtGrid(key,CS.XiaWorld.g_emThingType.Item)
			if (not target.IsFaBao) then
				-- target:AddLing(1000000)
				-- if target.rate < 12 then
					-- target.rate = 12
				-- end
				target.def.MaxStack = 9999
				if target.Count >= target.def.MaxStack then
					target:ChangeCount(target.def.MaxStack)
				else
					target:ChangeCount(target.def.MaxStack)
				end
				-- target.def.Ling.LingNum = 1000000
			end
			-- if target.IsFaBao == true then
				-- if target.Fabao.GodCount < 35 then
					-- target.Fabao:AddGodCount(35)
				-- end
				-- local AttackPower = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower)
				-- local KnockBackAddition = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackAddition)
				-- local TailLenght = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.TailLenght)
				-- local AttackRate = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackRate)
				-- local FlySpeed = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.FlySpeed)
				-- local RotSpeed = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.RotSpeed)
				-- local LingRecover = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover)
				-- local MaxLing = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing)
				-- local KnockBackResistance = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackResistance)
				-- local Scale = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale)
				
				-- if target.Rate < 55 then
					-- for i=1,15-target.Rate do
						-- target.Rate = target.Rate+1
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower,AttackPower*3.5)
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackAddition,KnockBackAddition*2)
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.TailLenght,TailLenght*1.5)
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackRate,AttackRate*1)
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackResistance,KnockBackResistance*1.5)
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale,Scale*1.5)
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover,LingRecover*3)
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing,MaxLing*1.5)
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.FlySpeed,FlySpeed*2)
						-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.RotSpeed,RotSpeed*1.5)
					-- end
				-- else
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower,AttackPower*1.01)
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackAddition,KnockBackAddition*1.01)
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.TailLenght,TailLenght*1.02)
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackRate,AttackRate*1)
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackResistance,KnockBackResistance*1.05)
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale,Scale*1.05)
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover,LingRecover*1.01)
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing,MaxLing*1.01)
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.FlySpeed,FlySpeed*1.05)
					-- target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.RotSpeed,RotSpeed*1.05)
				-- end
			-- end
		end
		self.jump = 0
		self.curIndex = self.curIndex + 1
		if self.curIndex >= self.grids.Count then
			return 1
		end		
	end
	return 0
end

function tbMagic:MagicLeave(success)
	self.grids = nil
	self.bind:LeaveFlying()
end

function tbMagic:OnGetSaveData()
	return {
	Index = self.curIndex,
	Jump = self.jump
	}
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.grids = IDs
	self.curIndex = tbData.Index or 0
	self.jump = tbData.Jump or 0
end
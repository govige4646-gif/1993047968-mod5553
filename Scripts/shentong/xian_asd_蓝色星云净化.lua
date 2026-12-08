local tbTable = GameMain:GetMod("MagicHelper")
local tbMagic = tbTable:GetMagic("xianasdlsxyjh")

function tbMagic:Init()
end

--神通是否可用
function tbMagic:EnableCheck(npc)
	return true
end


--目标合法检测 首先会通过magic的SelectTarget过滤，然后再通过这里过滤
--IDs是一个List<int> 如果目标是非对象，里面的值就是地点key，如果目标是物体，值就是对象ID，否则为nil
--IsThing 目标类型是否为物体
function tbMagic:TargetCheck(key, t)	
	return true
end

--开始施展神通
function tbMagic:MagicEnter(IDs, IsThing)
	self.curIndex = 0
	self.jump = 0
	self.grids = IDs
	self.bind:EnterFlying()
end

--神通施展过程中，需要返回值
--返回值  0继续 1成功并结束 -1失败并结束
function tbMagic:MagicStep(dt, duration)	
	self:SetProgress(self.curIndex/self.grids.Count);--设置施展进度 主要用于UI显示 这里使用了参数1作为施法时间
	self.jump = self.jump + dt
	if self.jump >= 0.2 then
		local key = self.grids[self.curIndex]
		local target = Map.Things:GetThingAtGrid(key, CS.XiaWorld.g_emThingType.Item)
		if target ~= nil then
			if target.Rate < 15 then
				target.Rate = 15
			elseif target.Rate > 15 then
				target.Rate = 15
			end
			if target.Beauty < 25 and target.Beauty >= 0 then
				target:ChangeBeauty(target.Beauty+15)
			elseif target.Beauty < 0 then
				target:ChangeBeauty(25)
			end
			target:SetQuality(1)
			if target.IsFaBao == true then
				if target.Fabao.GodCount < 35 then
					target.Fabao:AddGodCount(10)
				end
				local AttackPower = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower)
				local KnockBackAddition = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackAddition)
				local TailLenght = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.TailLenght)
				local AttackRate = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackRate)
				local FlySpeed = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.FlySpeed)
				local RotSpeed = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.RotSpeed)
				local LingRecover = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover)
				local MaxLing = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing)
				local KnockBackResistance = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackResistance)
				local Scale = target.Fabao:GetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale)
				local pingjiexishu = 1/target.Rate
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower,AttackPower+AttackPower*pingjiexishu)
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackAddition,KnockBackAddition+KnockBackAddition*pingjiexishu)
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.TailLenght,TailLenght+TailLenght*pingjiexishu)
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackRate,AttackRate)
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.KnockBackResistance,KnockBackResistance+KnockBackResistance*pingjiexishu)
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale,Scale)
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover,LingRecover+LingRecover*pingjiexishu)
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing,MaxLing+MaxLing*pingjiexishu)
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.FlySpeed,FlySpeed+FlySpeed*pingjiexishu)
				target.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.RotSpeed,RotSpeed+RotSpeed*pingjiexishu)
			end
		end
		self.jump = 0
		self.curIndex = self.curIndex + 1
		if self.curIndex >= self.grids.Count then
			return 1
		end	
	end
	return 0
end

--施展完成/失败 success是否成功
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

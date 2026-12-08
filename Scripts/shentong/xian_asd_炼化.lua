local tbTable = GameMain:GetMod("MagicHelper")--获取神通模块 这里不要动
local qusi = tbTable:GetMagic("xianasdqusi")

function qusi:Init()
end

--神通是否可用
function qusi:EnableCheck(npc)
	if npc.LuaHelper:GetGongName() == "xian_asd_hunjing" or npc.LuaHelper:GetGongName() == "xian_asd_Body_Gong_55" then
		return true
	end
end


--目标合法检测 首先会通过magic的SelectTarget过滤，然后再通过这里过滤
--IDs是一个List<int> 如果目标是非对象，里面的值就是地点key，如果目标是物体，值就是对象ID，否则为nil
--IsThing 目标类型是否为物体
function qusi:TargetCheck(key, t)
	return true
end

--开始施展神通
function qusi:MagicEnter(IDs, IsThing)
	self.curIndex = 0
	self.jump = 0
	self.grids = IDs
	self.bind:EnterFlying()
end

--神通施展过程中，需要返回值
--返回值  0继续 1成功并结束 -1失败并结束
function qusi:MagicStep(dt, duration)	
	self:SetProgress(self.curIndex/self.grids.Count);--设置施展进度 主要用于UI显示 这里使用了参数1作为施法时间
	self.jump = self.jump + dt
	if self.jump >= 0.1 then
		local key = self.grids[self.curIndex]
		local target = Map.Things:GetThingAtGrid(key, CS.XiaWorld.g_emThingType.Npc)
		local target1 = Map.Things:GetThingAtGrid(key, CS.XiaWorld.g_emThingType.Plant)
		local wuping = GameMain:GetMod("xianasdbhy"):wupingliebiao()
		--target.PropertyMgr.BodyData:Kill();
		--target.LuaHelper:AddDamage("xian_asd_ThunderDamage","Body",1,"魂灭")
		if target ~= nil and target.LuaHelper:GetGongName() ~= "xian_asd_hunjing" then
			target.LuaHelper:DropAwardItem(wuping[WorldLua:RandomInt(1,#wuping+1)], 1)
			ThingMgr:RemoveThing(target, false, false)
		end
		if target1 ~= nil then
			target1.LuaHelper:DropAwardItem(wuping[WorldLua:RandomInt(1,#wuping+1)], 1)
			ThingMgr:RemoveThing(target1, false, false)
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
function qusi:MagicLeave(success)
	self.grids = nil
	self.bind:LeaveFlying()
end

function qusi:OnGetSaveData()
	return {
	Index = self.curIndex,
	Jump = self.jump
	}
end


function qusi:OnLoadData(tbData,IDs, IsThing)	
	self.grids = IDs
	self.curIndex = tbData.Index or 0
	self.jump = tbData.Jump or 0
end

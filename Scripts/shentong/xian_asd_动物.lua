local tbTable = GameMain:GetMod("MagicHelper")
local tbMagic = tbTable:GetMagic("xianasddongwu")

local wsx1 = {"Rabbit","Chicken","Turtle","Boar","xian_asd_shanjun","Human"}

function tbMagic:Init()
	
end

function tbMagic:TargetCheck(k, t)
	return true
end

function tbMagic:EnableCheck(npc)
	if npc.LuaHelper:GetGongName() == "xian_asd_hunjing" or npc.LuaHelper:GetGongName() == "xian_asd_Body_Gong_55" then
		return true
	end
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
	if self.jump >= 1 then
		local key = self.grids[self.curIndex]
		ThingMgr:AddNpc(wsx1[WorldLua:RandomInt(1, 7)], key, map, g_emFightCamp.None)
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
	};
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)
	self.grids = IDs
	self.curIndex = tbData.Index or 0
	self.jump = tbData.Jump or 0
end

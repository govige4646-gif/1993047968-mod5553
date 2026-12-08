local tbTable = GameMain:GetMod("MagicHelper")
local tbMagic = tbTable:GetMagic("xianasdhunling")

function tbMagic:Init()
end

function tbMagic:EnableCheck(npc)
	if npc.LuaHelper:GetGongName() == "xian_asd_hunjing" then
		return true
	end
end

function tbMagic:TargetCheck(key, t)
	return true
end

function tbMagic:MagicEnter(IDs, IsThing)
	-- self.targetId = IDs[0]
	self.bind:EnterFlying()
	self.curIndex = 0
	self.jump = 0
	self.grids = IDs
end

function tbMagic:MagicStep(dt, duration)
	self:SetProgress(self.curIndex/self.grids.Count)
	self.jump = self.jump + dt
	if self.jump >= 0.1 then
		local key = self.grids[self.curIndex]
		local target = Map.Things:GetThingAtGrid(key, CS.XiaWorld.g_emThingType.Npc)
		if target ~= nil then
			if target.LuaHelper:GetGongName() == "xian_asd_hunjing" and self.bind.PropertyMgr:FindModifier("xian_asd_xiulianzhong") == nil then
				self.bind.PropertyMgr:AddModifier("xian_asd_xiulianzhong")
                self.bind.PropertyMgr:ModifierProperty("xian_asd_shuxing_hunling",100,0,0,0)
                self.bind.PropertyMgr:ModifierProperty("MaxAge",100,0,0,0)
                -- self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",100,0,0,0)
				-- self.bind.PropertyMgr:ModifierProperty("NpcFight_ShieldConversionRate",100,0,0,0)
				-- self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoPowerAddP",0,1,0,0)
				-- self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoLingRecoverAddP",0,1,0,0)
				-- self.bind.PropertyMgr:ModifierProperty("NpcFight_SpellPowerAddP",0,1,0,0)
				-- self.bind.PropertyMgr:ModifierProperty("WorldMapFlySpeed",1,0,0,0)
				-- self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoLingRecoverK",1,0,0,0)
				WorldLua:PlayEffect("Effect/System/GoGod", self.bind.ViewPos, 5)
			elseif target:HasSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOSOUL) == false and target.LuaHelper:GetGongName() ~= "xian_asd_hunjing" then
				WorldLua:PlayEffect("Effect/gsq/Prefab/long/fx_long002_fanshi_01", target.ViewPos, 1)
				target:AddSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_NOSOUL,1)
                self.bind.PropertyMgr:ModifierProperty("MaxAge",10,0,0,0)
                -- self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",10,0,0,0)
				target.LuaHelper:AddDamage("xian_asd_ThunderDamage","Brain",0.5,"魂灭")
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
	-- self.targetId = IDs[0]
	self.grids = IDs
	self.curIndex = tbData.Index or 0
	self.jump = tbData.Jump or 0
end
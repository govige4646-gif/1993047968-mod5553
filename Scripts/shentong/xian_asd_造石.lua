local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("xianasdzaoshi");

local wsx = {"SilverOre","RockCinnabar","IronOre","CopperOre","RockJade","Darksteel","LingStone","xian_asd_lingshikuang"}

function tbMagic:Init()
	
end

function tbMagic:TargetCheck(k, t)	
	return true;
end
function tbMagic:EnableCheck(npc)
	return true;
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.bind:EnterFlying();
	self.curIndex = 0;
	self.jump = 0;
	self.grids = IDs;
end

function tbMagic:MagicStep(dt, duration)--返回值  0继续 1成功并结束 -1失败并结束 duration:已持续时间
	self:SetProgress(self.curIndex/self.grids.Count)
	self.jump = self.jump + dt
	if self.jump >= 0.1 then
		local key = self.grids[self.curIndex];
		if Map.Things:GetThingAtGrid(key,CS.XiaWorld.g_emThingType.Item) ~= nil then
			ThingMgr:RemoveThing(Map.Things:GetThingAtGrid(key,CS.XiaWorld.g_emThingType.Item),false,false)
		end
		if Map.Things:GetThingAtGrid(key,CS.XiaWorld.g_emThingType.Plant) ~= nil then
			ThingMgr:RemoveThing(Map.Things:GetThingAtGrid(key,CS.XiaWorld.g_emThingType.Plant),false,false)
		end
		if Map.Things:GetThingAtGrid(key,CS.XiaWorld.g_emThingType.Building) ~= nil then
			ThingMgr:RemoveThing(Map.Things:GetThingAtGrid(key,CS.XiaWorld.g_emThingType.Building),false,false)
		end
		ThingMgr:AddPlantThing(key , wsx[WorldLua:RandomInt(1, 9)], nil)
		Map.Spread:SetSpread(key, "Fire", 0)
		self.jump = 0;
		self.curIndex = self.curIndex + 1;	
		if self.curIndex >= self.grids.Count then
			return 1;
		end		
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	WorldLua:PlayEffect("Effect/System/RainPrefab", self.grids[0], 600)
	self.grids = nil;
	self.bind:LeaveFlying();
end

function tbMagic:OnGetSaveData()
	return {
	Index = self.curIndex,
	Jump = self.jump
	};
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.grids = IDs;
	self.curIndex = tbData.Index or 0;
	self.jump = tbData.Jump or 0;	
end

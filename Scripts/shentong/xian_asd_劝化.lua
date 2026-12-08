local tbTable = GameMain:GetMod("MagicHelper")
local tbMagic = tbTable:GetMagic("xianasdquanhua")

function tbMagic:Init()
end

function tbMagic:TargetCheck(k, t)		
	local npc = t
	if not npc.Camp == g_emFightCamp.Enemy or npc.IsPuppet or npc.IsZombie or npc.IsDeath or npc.IsLingering or npc.GongKind == g_emGongKind.God then
		return false
	end
	return true
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.TargetID = IDs[0]
end

function tbMagic:MagicStep(dt, duration)--返回值  0继续 1成功并结束 -1失败并结束
	self:SetProgress(duration/self.magic.Param1)
	if duration >= self.magic.Param1 then	
		return 1
	end
	return 0
end

function tbMagic:MagicLeave(success)	
	if success == true then
		local target = ThingMgr:FindThingByID(self.TargetID)
		if target ~= nil then
			WorldLua:GodQuanhua(target, self.bind)
		end
	end	
end

function tbMagic:OnGetSaveData()
	return nil
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.TargetID = IDs[0]
end
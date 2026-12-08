local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("xianzhenaddstabilityasd");

function tbSkill:FightBodyApply(skilldef, fightbody, from)
	local z = ZhenMgr:GetZhen(fightbody.Npc)
	if (z == nil) then
		return
	end

	local v = skilldef.Value
	if (skilldef.Value2 > skilldef.Value) then
		ZhenMgr:AddStability(z, 3000)
	end
end
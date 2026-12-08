local tbTable = GameMain:GetMod("_SkillScript")
local tbSkill = tbTable:GetSkill("xianasdnashuishu")

--技能在key点生效
function tbSkill:Apply(skilldef, key, from)
end

--技能在fightbody身上生效
function tbSkill:FightBodyApply(skilldef, fightbody, from)
	if fightbody.Npc.Rank == CS.XiaWorld.g_emNpcRank.Disciple then
		local sh = nil
		sh = math.max(math.max(from.PropertyMgr:GetProperty("xian_asd_shuxing_hunling"), 1), 0)
		if sh >= 1 then
			fightbody.Npc.PropertyMgr:SetPropertyOverwrite("NpcLingMaxValue",fightbody.Npc.MaxLing-math.min(sh, fightbody.Npc.MaxLing))
		end
	end
	local did = false
	if fightbody.Npc ~= nil then
		local bip = from:GetBip("Bone201")
		if fightbody.Npc ~= nil then
			WorldLua:BeamRenderEffect(bip.position, fightbody.Npc.Pos, 5, nil, bip, fightbody.Npc:GetBip("Root"), nil, 
			"Effect/A/Prefabs/Beams/Start/FireBeamStart", 
			"Effect/A/Prefabs/Beams/Beam/Fire Beam",
			"Effect/A/Prefabs/Beams/Impact/FireBeamImpact")			
			did = true
		end
	end
	if did == false then
		key1 = Map:GetRandomGrid(from.Key, 5)
		local bip = from:GetBip("Bone201")
		WorldLua:BeamRenderEffect(bip.position,  GridMgr:Grid2Pos(key1), 5, nil, bip, nil, nil, 
		"Effect/A/Prefabs/Beams/Start/FireBeamStart", 
		"Effect/A/Prefabs/Beams/Beam/Fire Beam",
		"Effect/A/Prefabs/Beams/Impact/FireBeamImpact")
	end
end

--技能产生的子弹在pos点爆炸
function tbSkill:MissileBomb(skilldef, pos, from)
end

--数值加值
function tbSkill:GetValueAddv(skilldef, fightbody, from)
	if fightbody ~= nil and fightbody.Npc ~= nil then
		return math.max(math.max(from.PropertyMgr:GetProperty("xian_asd_shuxing_hunling"), 1), 0)
	end
	return 0
end

function tbSkill:FlyCheck(skilldef, keys, from)
	return 0
end
local tbTable = GameMain:GetMod("_SkillScript")
local shuibaoasd = tbTable:GetSkill("xianshuibaoasd")

--技能释放的时候
function shuibaoasd:Cast(skilldef, from)
	
end

--技能在key点生效
function shuibaoasd:Apply(skilldef, key, from)

end

--技能在fightbody身上生效 from 是self
function shuibaoasd:FightBodyApply(skilldef, fightbody, from)
	if fightbody ~= nil and fightbody.Npc ~= nil then
        -- local shanghai = nil
        -- if from.LuaHelper:GetGLevel() < 12 then
            -- shanghai = math.max(from.PropertyMgr:GetProperty("xian_asd_shuxing_fali"), 1)
            -- fightbody.Npc:AddLing(-shanghai)
        -- elseif from.LuaHelper:GetGLevel() >= 12 then
            -- shanghai = math.max(from.PropertyMgr:GetProperty("xian_asd_shuxing_xianqi"), 1)
            -- fightbody.Npc:AddLing(-shanghai)
        -- end
		fightbody.Npc.LuaHelper:AddDamage("xian_asd_shuileishang","TheWholeBody",0.2,"水雷")
	end
end

--技能产生的子弹在pos点爆炸
function shuibaoasd:MissileBomb(skilldef, pos, from)
	
end

--数值加值
function shuibaoasd:GetValueAddv(skilldef, fightbody, from)
	if fightbody ~= nil and fightbody.Npc ~= nil then
		return math.max(math.max(from.PropertyMgr:GetProperty("xian_asd_shuxing_hunling"), 1), 0)
	end
	return 0
end

--飞行检测
function shuibaoasd:FlyCheck(skilldef, keys, from)
	return 0
end
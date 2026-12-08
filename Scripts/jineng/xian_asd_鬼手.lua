local tbTable = GameMain:GetMod("_SkillScript"):GetSkill("xianasdfashuguishou")

--技能释放的时候
function tbTable:Cast(skilldef, from)
	WorldLua:PlayEffect("Effect/System/Shield/ChaosShield", from.ViewPos, 5)
end

--技能在key点生效
function tbTable:Apply(skilldef, key, from)

end

--技能在fightbody身上生效 from 是self
function tbTable:FightBodyApply(skilldef, fightbody, from)
	if fightbody ~= nil and fightbody.Npc ~= nil then
		fightbody.Npc.LuaHelper:AddDamage("xian_asd_shanghai_guishou","TheWholeBody",0.2,"鬼手")
		local shang = from.PropertyMgr:GetProperty("xian_asd_shuxing_hunling")
		fightbody.Npc:AddLing(-shang)
		WorldLua:PlayEffect("Effect/System/boltHit", fightbody.Npc.ViewPos, 5)
		if fightbody.Npc.LingV < 1 then
			from.PropertyMgr:ModifierProperty("MaxAge",fightbody.Npc.MaxAge - fightbody.Npc.Age,0,0,0)
			ThingMgr:RemoveThing(fightbody.Npc, false, false)
		end
	end
end

--技能产生的子弹在pos点爆炸
function tbTable:MissileBomb(skilldef, pos, from)
	
end

--数值加值
function tbTable:GetValueAddv(skilldef, fightbody, from)
	return math.max(math.max(from.PropertyMgr:GetProperty("xian_asd_shuxing_hunling"), 1), 0)
end

--飞行检测
function tbTable:FlyCheck(skilldef, keys, from)
	return 0
end
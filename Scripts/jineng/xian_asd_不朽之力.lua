local tbTable = GameMain:GetMod("_SkillScript")
local tbSkill = tbTable:GetSkill("xianasdbuxiuzhili")

--技能在key点生效
function tbSkill:Apply(skilldef, key, from)
end

--技能在fightbody身上生效
function tbSkill:FightBodyApply(skilldef, fightbody, from)
	local item = CS.XiaWorld.ItemRandomMachine.RandomItem("xian_Item_LingWater")
	from:EatItem(item)
end

--技能产生的子弹在pos点爆炸
function tbSkill:MissileBomb(skilldef, pos, from)	
end

--数值加值
function tbSkill:GetValueAddv(skilldef, fightbody, from)
	return 0
end

function tbSkill:FlyCheck(skilldef, keys, from)
	return 0
end
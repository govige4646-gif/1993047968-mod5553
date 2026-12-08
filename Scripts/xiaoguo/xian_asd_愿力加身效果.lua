local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdyuanlijiahsenxiaoguo");

--进入modifier
function tbModifier:Enter(modifier, npc)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
	if npc.PropertyMgr.Practice.GodPracticeData.Faith ~= 99999999 then
		npc.PropertyMgr.Practice.GodPracticeData.Faith = 99999999
	end
end

--离开modifier
function tbModifier:Leave(modifier, npc)
end
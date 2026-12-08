local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdhuluxiaoguo")
local num = 0
local biao = {"Item_Dan_JingYuan","Item_Dan_Ling","Item_Dan_CalmDown","Item_Dan_NoHunger","Item_Dan_NoHunger2","Item_Dan_ExtremeLofty","Item_Dan_IncreaseLife3","Item_BasePracticeDrug"}
--进入modifier
function tbModifier:Enter(modifier, npc)
	num = 0
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
	if num > 1200 then
		-- npc.LuaHelper:DropAwardItem("Item_Dan_JingYuan", 1)
		-- npc.LuaHelper:DropAwardItem("Item_Dan_Ling", 1)
		-- npc.LuaHelper:DropAwardItem("Item_Dan_CalmDown", 1)
		-- npc.LuaHelper:DropAwardItem("Item_Dan_NoHunger", 1)
		-- npc.LuaHelper:DropAwardItem("Item_Dan_NoHunger2", 1)
		-- npc.LuaHelper:DropAwardItem("Item_Dan_ExtremeLofty", 1)
		-- npc.LuaHelper:DropAwardItem("Item_Dan_IncreaseLife3", 1)
		-- if WorldLua:RandomInt(1,100) < 5 then
			-- npc.LuaHelper:DropAwardItem("Item_BasePracticeDrug", 1)
		-- end
		-- ThingMgr:AddItemThing(npc.Key,"Item_Dan_JingYuan",map,1)
		-- ThingMgr:AddItemThing(npc.Key,"Item_Dan_Ling",map,1)
		-- ThingMgr:AddItemThing(npc.Key,"Item_Dan_CalmDown",map,1)
		-- ThingMgr:AddItemThing(npc.Key,"Item_Dan_NoHunger",map,1)
		-- ThingMgr:AddItemThing(npc.Key,"Item_Dan_NoHunger2",map,1)
		-- ThingMgr:AddItemThing(npc.Key,"Item_Dan_ExtremeLofty",map,1)
		-- ThingMgr:AddItemThing(npc.Key,"Item_Dan_IncreaseLife3",map,1)
		-- ThingMgr:AddItemThing(npc.Key+1,biao[WorldLua:RandomInt(1,#biao+1)],map,1)
		npc.LuaHelper:DropAwardItem(biao[WorldLua:RandomInt(1,9)], 1)
		num = 0
	end
	num = num + 1
end

--离开modifier
function tbModifier:Leave(modifier, npc)
	num = 0
end

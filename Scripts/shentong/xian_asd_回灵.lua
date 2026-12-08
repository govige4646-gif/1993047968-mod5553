local tbTable = GameMain:GetMod("MagicHelper")
local tbMagic = tbTable:GetMagic("xianasdhuiling")

function tbMagic:Init()
end

--神通是否可用
function tbMagic:EnableCheck(npc)
	if npc.LuaHelper:GetGongName() == "xian_asd_hunjing" or npc.LuaHelper:GetGongName() == "xian_asd_Body_Gong_55" then
		return true
	end
end


--目标合法检测 首先会通过magic的SelectTarget过滤，然后再通过这里过滤
--IDs是一个List<int> 如果目标是非对象，里面的值就是地点key，如果目标是物体，值就是对象ID，否则为nil
--IsThing 目标类型是否为物体
function tbMagic:TargetCheck(key, t)	
	if (t ~= nil and t.Race.RaceType == CS.XiaWorld.g_emNpcRaceType.Wisdom or t.Race.RaceType == CS.XiaWorld.g_emNpcRaceType.Animal or t.Race.RaceType == CS.XiaWorld.g_emNpcRaceType.Monster) then
		return true
	end
end


--开始施展神通
function tbMagic:MagicEnter(IDs, IsThing)
	self.targetId = IDs[0]--获取目标信息
end

--神通施展过程中，需要返回值
--返回值  0继续 1成功并结束 -1失败并结束
function tbMagic:MagicStep(dt, duration)	
	self:SetProgress(duration/self.magic.Param1)--设置施展进度 主要用于UI显示 这里使用了参数1作为施法时间
	if duration >=self.magic.Param1  then
		return 1
	end
	return 0
end

--施展完成/失败 success是否成功
function tbMagic:MagicLeave(success)
	if success == true then
		--self.bind:AddLing(self.bind.MaxLing)
		local target = ThingMgr:FindThingByID(self.targetId)
		-- target:AddLing(target.MaxLing)
		-- local count = target.PropertyMgr.BodyData.m_DamageID.Count
		-- for i=1,count,1 do
		 	-- target.PropertyMgr.BodyData:RemoveDamage(i)
		-- end
		-- target.PropertyMgr.BodyData:BuildBody()
		-- local wuping = ThingMgr.Instance:AddItemThing(0, "Item_Dan_ExtremeLofty", nil, 1, false)
		-- target:EatItem(wuping)
			-- local item = ThingMgr:AddItemThing(target.Key, "xian_Item_LingWater", Map)
		local item = CS.XiaWorld.ItemRandomMachine.RandomItem("xian_Item_LingWater")--读取物品
		target:EatItem(item)
			-- ThingMgr:RemoveThing(item)
	end
end



--存档 如果没有返回空 有就返回Table(KV)
function tbMagic:OnGetSaveData()
	
end

--读档 tbData是存档数据 IDs和IsThing同进入
function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.targetId = IDs[0]--获取目标信息
end


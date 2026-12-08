local renwu = GameMain:GetMod("xianasdrenwu")

function renwu:xianasdwuxing()
	local npc = CS.XiaWorld.SpNpcMgr.Instance:CallSpNpc(CS.XiaWorld.SpNpcMgr.Instance:AddSpNpc(nil).Name)
	npc:SetName("无心法师")
	npc.PropertyMgr:AddModifier("Modifier_SpNpc_Shield")
	npc.PropertyMgr:AddModifier("Modifier_SpNpc_FabaoAtk")
	npc.PropertyMgr:AddModifier("Modifier_SpNpc_Ling")
	npc.PropertyMgr:AddModifier("Modifier_SpNpc_FabaoLing")
	npc.PropertyMgr:AddModifier("Modifier_SpNpc_FabaoSpeed")
	npc.PropertyMgr:AddModifier("Modifier_SpNpc_Comeback")
	npc.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Male)
	CS.XiaWorld.NpcMgr.Instance:AddNpc(npc,600,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy)
	CS.XiaWorld.ThingMgr.Instance:EquptNpc(npc,12,CS.XiaWorld.g_emNpcRichLable.Poorest)
	npc.PropertyMgr.Practice:RandomTree()
	npc.PropertyMgr.Practice.GodCount = 9
	while (npc.LuaHelper:GetGLevel() ~= 12) do
		npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice.CurStage.Value)
		npc.PropertyMgr.Practice:BrokenNeck()
		if npc.LuaHelper:GetGLevel() == 12 then
			while(npc.PropertyMgr.Practice.StageValue ~= npc.PropertyMgr.Practice.CurStage.Value) do
				npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice.CurStage.Value)
				npc.PropertyMgr.Practice:BrokenNeck()
			end
		end
	end
	npc.LuaHelper:AddTitle("无心法师","肉身不死",4)
	npc.PropertyMgr:AddFeature("xian_wuxing")
	npc:AddLing(1000000)
	npc.PropertyMgr.Practice:MakeGold(1000000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
	npc.Equip:UnEquipAll()
	local fabaoname = {"血","血","血","血","血","血"}
	for i=1,6,1 do
		local fabao = CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao, 1, 12,100,nil,nil,12)
		npc.map:DropItem(fabao,npc.Key,true,true,false,true,5)
		fabao:SetName(fabaoname[i])
		fabao.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower,10000)
		fabao.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing,400)
		fabao.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale,1)
		fabao.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackRate,0.6)
		fabao.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover,500)
		fabao:AddLing(99999999999);
		npc:EquipItem(fabao,CS.XiaWorld.g_emEquipType.None)
		fabao.Fabao:AddGodCount(35)
	end
	npc.FightBody.AutoNext = true
	npc.FightBody.IsAttacker = true
	npc.FightBody.AttackWait = 50
	npc.FightBody.AttackTime = 999999
	npc.TargetMode = 2
	npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker
	npc:AddLing(999999999)
end

function renwu:xianasdgoudan()
	local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human")
	npc:SetName("狗蛋")
	npc.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Male)
	NpcMgr:AddNpc(npc,600,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy)
	npc.PropertyMgr.Practice:Up2Disciple("Gong_11_Tu",0)
	npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice.CurStage.Value)
	npc.PropertyMgr.Practice:BrokenNeck()
	local fabao = CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao, 12, 12,100,"Item_Boss_Fenghuangneidan",nil,0,true)
	fabao:SetName("真焱丹")
	npc:EquipItem(fabao)
	fabao:AddLing(fabao.MaxLing)
	npc:AddLing(100000)
	npc.FightBody.AutoNext = true
	npc.FightBody.IsAttacker = true
	npc.FightBody.AttackWait = 50
	npc.FightBody.AttackTime = 999999
	npc.TargetMode = 2
	npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker
end

function renwu:xianasdmaodan()
	local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human")
	npc:SetName("猫蛋")
	npc.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Male)
	NpcMgr:AddNpc(npc,600,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy)
	npc.PropertyMgr.Practice:Up2Disciple("Gong_11_Tu",1)
	npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice.CurStage.Value)
	npc.PropertyMgr.Practice:BrokenNeck()
	local fabao = CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao, 12, 12,100,"Item_Boss_Fenghuangneidan",nil,0,true)
	fabao:SetName("真焱丹")
	npc:EquipItem(fabao)
	fabao:AddLing(fabao.MaxLing)
	npc:AddLing(100000)
	npc.FightBody.AutoNext = true
	npc.FightBody.IsAttacker = true
	npc.FightBody.AttackWait = 50
	npc.FightBody.AttackTime = 999999
	npc.TargetMode = 2
	npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker
end

function renwu:xianasdzudaozhe()
	local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human")
	npc:SetName("阻道者")
	npc.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Male)
	NpcMgr:AddNpc(npc,600,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy)
	npc.PropertyMgr.Practice:Up2Disciple("Gong_11_Tu",3)
	while (npc.LuaHelper:GetGLevel() ~= 12) do
		npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice.CurStage.Value)
		npc.PropertyMgr.Practice:BrokenNeck()
	end
	while(npc.LuaHelper:GetGLevel() == 12 and npc.PropertyMgr.Practice.StageValue ~= npc.PropertyMgr.Practice.CurStage.Value) do
		npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice.CurStage.Value)
		npc.PropertyMgr.Practice:BrokenNeck()
	end
	npc.PropertyMgr.Practice.GodCount = 9
	npc.PropertyMgr.Practice:MakeGold(1000000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
	npc.PropertyMgr:SetPropertyOverwrite("NpcLingMaxValue",5000000)
	npc.PropertyMgr.Age = 1000
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRate",10000)
	npc.PropertyMgr:SetPropertyOverwrite("MaxAge",9999)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",1000000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverK",50)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMax",9999)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMin",-9999)
	
	local fabao = CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao, 12, 12,100,"Item_Boss_Fenghuangneidan",nil,0,true)
	fabao:SetName("真焱丹")
	npc:EquipItem(fabao)
	fabao:AddLing(fabao.MaxLing)
	npc:AddLing(npc.MaxLing)
	npc.FightBody.AutoNext = true
	npc.FightBody.IsAttacker = true
	npc.FightBody.AttackWait = 10
	npc.FightBody.AttackTime = 999999
	npc.TargetMode = 2
	npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker
end

function renwu:xianasdsanxiu()
	local npc = CS.XiaWorld.NpcRandomMechine.MakeReincarnateNpc(555000006)
	CS.XiaWorld.NpcMgr.Instance:AddNpc(npc,CS.XiaWorld.World.Instance.map:RandomBronGrid(),Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy)
	npc.PropertyMgr.Practice:Up2Disciple("Gong_11_Tu",1)
	-- while (npc.PropertyMgr.Practice.GongStateLevel ~= CS.XiaWorld.g_emGongStageLevel.Qi) do
		-- npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice:GetCurPracticeNeed())
		-- npc.PropertyMgr.Practice:BrokenNeck()
	-- end
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
	npc.PropertyMgr:SetPropertyOverwrite("NpcLingMaxValue",100000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRate",3)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",100)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverK",5)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMax",999)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMin",-999)
	
	local fabao = CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao, 3, 9,100,"xian_Item_asd_hdsj",nil,0,true)
	fabao:SetName("法剑")
	fabao:AddLing(fabao.MaxLing)
	for i=1,6,1 do
		npc:EquipItem(fabao,CS.XiaWorld.g_emEquipType.None)
	end
	npc:AddLing(npc.MaxLing)
	npc.FightBody.AutoNext = true
	npc.FightBody.IsAttacker = true
	npc.FightBody.AttackWait = 10
	npc.FightBody.AttackTime = 999999
	npc.TargetMode = 2
	npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker
end

function renwu:xianasdmenpaizhongren()
	local npc = CS.XiaWorld.NpcRandomMechine.MakeReincarnateNpc(555000008)
	CS.XiaWorld.NpcMgr.Instance:AddNpc(npc,CS.XiaWorld.World.Instance.map:RandomBronGrid(),Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy)
	npc.PropertyMgr.Practice:Up2Disciple("Gong_1_Shui",2)
	-- while (npc.PropertyMgr.Practice.GongStateLevel ~= CS.XiaWorld.g_emGongStageLevel.Dan1) do
		-- npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice:GetCurPracticeNeed())
		-- npc.PropertyMgr.Practice:BrokenNeck()
	-- end
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
	npc.PropertyMgr:SetPropertyOverwrite("NpcLingMaxValue",500000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRate",7)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",1000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverK",7)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMax",9999)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMin",-9999)
	
	local fabao = CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao, 6, 10,100,"xian_Item_asd_hdsj",nil,0,true)
	fabao:SetName("法剑")
	fabao:AddLing(fabao.MaxLing)
	for i=1,6,1 do
		npc:EquipItem(fabao,CS.XiaWorld.g_emEquipType.None)
	end
	npc:AddLing(npc.MaxLing)
	npc.FightBody.AutoNext = true
	npc.FightBody.IsAttacker = true
	npc.FightBody.AttackWait = 10
	npc.FightBody.AttackTime = 999999
	npc.TargetMode = 2
	npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker
end

function renwu:xianasdmenpaizhanglao()
	local npc = CS.XiaWorld.NpcRandomMechine.MakeReincarnateNpc(555000009)
	CS.XiaWorld.NpcMgr.Instance:AddNpc(npc,CS.XiaWorld.World.Instance.map:RandomBronGrid(),Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy)
	npc.PropertyMgr.Practice:Up2Disciple("Gong_7_Huo",3)
	-- while (npc.PropertyMgr.Practice.GongStateLevel ~= CS.XiaWorld.g_emGongStageLevel.Dan1) do
		-- npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice:GetCurPracticeNeed())
		-- npc.PropertyMgr.Practice:BrokenNeck()
	-- end
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
	npc.PropertyMgr:SetPropertyOverwrite("NpcLingMaxValue",1000000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRate",70)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",100000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverK",70)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMax",99999)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMin",-99999)
	npc.PropertyMgr.Practice:MakeGold(1000000)
	local fabao = CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao, 9, 12,100,"xian_Item_asd_hdsj",nil,0,true)
	fabao:SetName("法剑")
	fabao:AddLing(fabao.MaxLing)
	for i=1,6,1 do
		npc:EquipItem(fabao,CS.XiaWorld.g_emEquipType.None)
	end
	npc:AddLing(npc.MaxLing)
	npc.FightBody.AutoNext = true
	npc.FightBody.IsAttacker = true
	npc.FightBody.AttackWait = 10
	npc.FightBody.AttackTime = 999999
	npc.TargetMode = 2
	npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker
end

function renwu:xianasdmenpaizhangmen()
	local npc = CS.XiaWorld.NpcRandomMechine.MakeReincarnateNpc(555000010)
	CS.XiaWorld.NpcMgr.Instance:AddNpc(npc,CS.XiaWorld.World.Instance.map:RandomBronGrid(),Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy)
	npc.PropertyMgr.Practice:Up2Disciple("Gong_7_Huo",4)
	-- while (npc.PropertyMgr.Practice.GongStateLevel ~= CS.XiaWorld.g_emGongStageLevel.Dan1) do
		-- npc.PropertyMgr.Practice:AddPractice(npc.PropertyMgr.Practice:GetCurPracticeNeed())
		-- npc.PropertyMgr.Practice:BrokenNeck()
	-- end
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
	npc.PropertyMgr:SetPropertyOverwrite("NpcLingMaxValue",10000000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRate",700)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",1000000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverK",70)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMax",999999)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMin",-999999)
	npc.PropertyMgr.Practice:MakeGold(10000000)
	local fabao = CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao, 12, 12,100,"xian_Item_asd_hdsj",nil,0,true)
	fabao:SetName("法剑")
	fabao:AddLing(fabao.MaxLing)
	for i=1,6,1 do
		npc:EquipItem(fabao,CS.XiaWorld.g_emEquipType.None)
	end
	npc:AddLing(npc.MaxLing)
	npc.FightBody.AutoNext = true
	npc.FightBody.IsAttacker = true
	npc.FightBody.AttackWait = 10
	npc.FightBody.AttackTime = 999999
	npc.TargetMode = 2
	npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker
end
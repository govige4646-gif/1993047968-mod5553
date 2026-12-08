local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdjdjiuz")

--进入modifier
function tbModifier:Enter(modifier, npc)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
end

--离开modifier
function tbModifier:Leave(modifier, npc)
	-- if npc.PropertyMgr.Practice.GoldLing < 100000000 then
		-- npc.PropertyMgr.Practice.GoldLing = 10000000
		-- npc.PropertyMgr.Practice:MakeGold(100000000)
	-- end
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcLingMaxValue",100000000000000)
	-- npc.PropertyMgr.Age = npc.PropertyMgr.Age + 10000000
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_BaseDodgeChance",10000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_BaseHitChance",10000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRate",100000000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToJin",0.9)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToMu",0.9)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToShui",0.9)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToHuo",0.9)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToTu",0.9)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellPowerAddP",1000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("TameSuccessChance",10000)
	-- npc.PropertyMgr:SetPropertyOverwrite("PotentialOfBasepracticeAddValue",1000)
	-- npc.PropertyMgr:SetPropertyOverwrite("WorldMapFlySpeedAddP",10)
	-- npc.PropertyMgr:SetPropertyOverwrite("WorldMapFlySpeed",10000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("ExperienceFindSpeedAddV",100000)
	npc.PropertyMgr:SetPropertyOverwrite("PracticeFoodConsumeConstant",0)
	if CS.XiaWorld.PropertyMgr.Instance:GetDef("NpcFight_SpellCoolDownAddP").MinValue ~= -1 then
		CS.XiaWorld.PropertyMgr.Instance:GetDef("NpcFight_SpellCoolDownAddP").MinValue = -1
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellCoolDownAddP",-1)
	else
		npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellCoolDownAddP",-1)
	end
	-- npc.PropertyMgr:SetPropertyOverwrite("MaxAge",1399680000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverK",5000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoFlySpeedAddP",100000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",1000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_LingInheritRateAddV",1000)
	-- npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_QualityAddV",1000)
	-- npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_TwelveRateChance",1000)
	
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverAddP",1000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoCoolDownAddP",-0.6)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoRepelDistanceAddV",2000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoTurnSpeedAddP",2000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ZhenKeyPointNum",100000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ZhenEnginePower",100000)
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SneakValue",1000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("GodCity_MaxResident",20000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("GodPractice_GodPowerAddV",70)
	-- npc.PropertyMgr:SetPropertyOverwrite("GodPenaltyAddV",-1000)
	-- npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_SpeedAddV",100000)
	-- npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_SuccessRateAddV",1000)
	-- npc.PropertyMgr:SetPropertyOverwrite("DanMake_Speed",100000)
	-- npc.PropertyMgr:SetPropertyOverwrite("DanMake_SuccessRate",1000)
	-- npc.PropertyMgr:SetPropertyOverwrite("DanMake_Yield",1000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NutritionWaterAutoRecover",50)
	npc.PropertyMgr:SetPropertyOverwrite("ComfyTMin",-999999)
	npc.PropertyMgr:SetPropertyOverwrite("ComfyTMax",999999)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMin",-999999)
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMax",999999)
	-- npc.PropertyMgr:SetPropertyOverwrite("RecoveryPower",10000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("FatigueConsumeConstant",-100)
	-- npc.PropertyMgr:SetPropertyOverwrite("WaterConsumeConstant",-100)
	-- npc.PropertyMgr:SetPropertyOverwrite("HappyConsumeConstant",-100)
	-- npc.PropertyMgr:SetPropertyOverwrite("PracticeFoodConsumeConstant",-100)
	-- npc.PropertyMgr:SetPropertyOverwrite("MagicDamageRecoveryPowerAddV",1000000000)
	-- npc.PropertyMgr:SetPropertyOverwrite("SocialContactBaseSuccess",100)
	-- npc.PropertyMgr:SetPropertyOverwrite("PainTolerance",1000)
	-- for i=1,55 do
		-- npc.PropertyMgr.Practice.GodPracticeData:AddCellWill()
	-- end
	-- npc.PropertyMgr.Practice.GodPracticeData.MindStateMaxLevel = 5
	-- npc.PropertyMgr.Practice.GodPracticeData:MindStateLevelLevelUp()
	-- npc.Needs:AddNeedValue(CS.XiaWorld.g_emNeedType.MindState,700)
	-- npc.LuaHelper:LearnEsoteric("")
	-- CS.XiaWorld.PropertyMgr.Instance:GetDef("LingAbsorbSpeed").BaseValue = 10000000
	-- CS.XiaWorld.PropertyMgr.Instance:GetDef("VisionRadius").BaseValue = 999
	-- CS.XiaWorld.PropertyMgr.Instance:GetDef("MoveSpeed").BaseValue = 100
    npc.PropertyMgr:SetPropertyOverwrite("AgeCostSpeed",0)
    npc.PropertyMgr:AddModifier("xian_asd_zhengdaoxg")
    npc.PropertyMgr:RemoveModifier("xian_asd_hunling")
	npc:RemoveBtnData("魂灵不死","res/Sprs/ui/icon_flag","GameMain:GetMod('xianasdjudaluotian'):hunjingchongsheng()","魂灵不死",nil)
	npc:AddBtnData("魂灵不死","res/Sprs/ui/icon_flag","GameMain:GetMod('xianasdjudaluotian'):hunjingchongsheng()","魂灵不死",nil)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_BaseDodgeChance",1000)
	-- npc.PropertyMgr:SetPropertyOverwrite("NpcFight_BaseHitChance",1000)
    npc.PropertyMgr.Practice:AddMagic("xian_asd_tianqi")
	npc.PropertyMgr.Practice:AddMagic("xian_asd_zaohuadongwu")
	-- GameMain:NewMod("xianasdrenwu"):xianasdzudaozhe()
	npc.PropertyMgr.Practice:DivideGodSoul(false,npc.PropertyMgr.Practice.MaxGodSoulCount)
end

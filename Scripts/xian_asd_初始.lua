local tbdituqing = GameMain:GetMod("xianasddituqing")

function tbdituqing:OnInit()
	--CS.GameMain.Instance.NoFog = true
	-- local Size = Map.Size-1
	-- for x=0,Size do
		-- for y=0,Size do
			-- CS.MapRender.Instance.Fog:Unfog(x, y)
		-- end
	-- end
	--CS.MapRender.Instance.Fog.enabled = false
	
	CS.XiaWorld.PropertyMgr.Instance:GetDef("NpcLingMaxValue").MaxValue = 1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("MaxAge").MaxValue = 1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("ComfyTMin").MinValue = -1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("ComfyTMin").MaxValue = 1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("ComfyTMax").MinValue = -1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("ComfyTMax").MaxValue = 1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("ToleranceTMin").MinValue = -1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("ToleranceTMin").MaxValue = 1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("ToleranceTMax").MinValue = -1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("ToleranceTMax").MaxValue = 1000000000000000000
	CS.XiaWorld.PropertyMgr.Instance:GetDef("GlobalEfficiency").BaseValue = 500
	CS.XiaWorld.PropertyMgr.Instance:GetDef("LingAbsorbSpeed").BaseValue = 100
	CS.XiaWorld.PropertyMgr.Instance:GetDef("NpcFight_SpellCoolDownAddP").MinValue = -1
	CS.XiaWorld.PropertyMgr.Instance:GetDef("NpcLingMaxValue").BaseValue = 500

	-- CS.XiaWorld.PropertyMgr.Instance:GetDef("YaoShou_BaseLing").MaxValue = 60060000000

	CS.XiaWorld.PropertyMgr.Instance:GetDef("NpcFight_FabaoNum").BaseValue = 6

	CS.XiaWorld.PropertyMgr.Instance:GetDef("RecoveryPower").MaxValue = 999999
	
	CS.XiaWorld.PropertyMgr.Instance:GetDef("AgeCostSpeed").MinValue = 0
	CS.XiaWorld.PropertyMgr.Instance:GetDef("AgeCostSpeed").MaxValue = 10000
	
	--CS.GameMain.Instance.NoNeed = true
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_BaBaoGongDe_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_WanDaoZunFaZuo_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_QiQingQingTongShu_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_ZhouTianXingDouPan_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_WuLongXuanJinTa_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_ShuShanJianChi_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_LingYuFeng_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_WanGuXieFaTan_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_XuanCiTianKeng_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_QiShaShenBei_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_XuanYinShengQuan_Our").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_SleeveSpace1").Building.BeMade.CostItems = nil
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Building_SleeveSpace").Building.BeMade.CostItems = nil
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"xian_asd_PenZai3").Building.BeMade.CostItems = nil
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"xian_asd_PenZai3").Building.BeMade.StuffCategories = nil
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Bonfire").Building.BeMade.CostItems = nil
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Building,"Bonfire").Building.BeMade.StuffCategories = nil
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(g_emThingType.Building,"Building_YiTui1").Building.Produces.ThingDef = "Item_XiangHuo6"
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(g_emThingType.Building,"Building_YiTui1").Building.Produces.Count = 100000
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(g_emThingType.Building,"Building_YiTui").Building.Produces.ThingDef = "Item_XiangHuo3"
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(g_emThingType.Building,"Building_YiTui").Building.Produces.Count = 100000
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(g_emThingType.Item,"Item_XiangHuo3").Item.BeMade.CostItems = nil
	-- CS.XiaWorld.ThingMgr.Instance:GetDef(g_emThingType.Item,"Item_XiangHuo3").Item.BeMade.WorkToMake = 1
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item,"Item_Dan_ExtremeLofty").MaxStack = 5000
	CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item,"Item_Dan_IncreaseLife3").MaxStack = 5000
end



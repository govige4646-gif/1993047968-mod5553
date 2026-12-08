local xianasdbhy = GameMain:GetMod("xianasdbhy")

local x = {
"Item_Boss_Fenghuangneidan","Item_Boss_Jiaowangci","Item_Boss_Fenghuanghuoyu","Item_BasePracticeDrug","Item_Dan_JingYuan",
"Item_Dan_Ling","Item_Dan_Ling2","Item_Dan_NoHunger2","Item_Dan_HundredRefine","Item_Fruit","Item_LingWater","Item_ZaoHuaYuLu",
"Item_SilverGrit","Item_CopperGrit","Item_Cinnabar","Item_JinEssence","Item_MuEssence","Item_ShuiEssence","Item_HuoEssence",
"Item_TuEssence","Item_EarthEssence","Item_LifeStream","Item_PurpleGanodermaLucidum","Item_SoulPearl","Item_MonsterBlood",
"Item_ThunderAir","Item_ZaoHuaYuZi","Item_SummerHerb","Item_Cake","Item_Yao_BoarMeat","Item_SoulCrystalYou","Item_SoulCrystalNing",
"Item_SoulCrystalLing","Item_SpellPaperLv2",
"Item_SpellPaperLv3","FengShuiItem_YinZhang1","FengShuiItem_YinZhang2","FengShuiItem_YinZhang3","FengShuiItem_HuLu1","FengShuiItem_BaoBei1",
"Item_Pear","Item_Wheat","Item_Mushroom","Item_Lotusroot","Item_BoarMeat","Item_TurtleMeat","Item_ChickenMeat","Item_FengEgg",
"Item_LongEgg","Item_TurtleEgg","Item_SnakeEgg","Item_IronBlock","Item_CopperBlock","Item_CopperBlock1","Item_SilverBlock1","Item_DarksteelBlock",
"Item_StarEssenceBlock","Item_JadeBlock","Item_SkyStoneBlock","Item_LingWoodBlock","Item_RedCloth","Item_YaoLeather1","Item_LuShuLeather",
"Item_FeiLeather","Item_Cotton","Item_StoneBox","Item_StoneBox1","Item_E_FaBaoBox",
"Item_E_DanBox","Item_E_MiJiBox","Item_E_FuBox","Item_StoneBox2","Item_ZuShiZhiCi","Item_SuoYingZhiJuan","Item_StrangeMush",
"xian_Item_hualian","xian_Item_LingWater","xian_FengShuiItem_Ping1",
"xian_FengShuiItem_chahu","xian_asd_hyd","xian_asd_hds","xian_asd_sks","xian_asd_jtxt","Item_Sys_RanSeYu","Item_SP_Clothes10",
"Item_SP_Clothes10","Item_SP_Clothes9","Item_SP_Clothes8","Item_SP_Clothes6","Item_SP_Clothes2","Item_SP_Clothes1","Item_SP_Trousers10",
"Item_SP_Trousers9","Item_SP_Trousers8","Item_SP_Trousers6","Item_SP_Trousers2","Item_Wood",
"Item_MiBao_WuDuZhuXianSword","Item_MiBao_BaiLingZhanXianSword","Item_MiBao_ShiErShaShenMoLingSha","Item_MiBao_TianMoHuaXueShenDao","Item_MiBao_YinHunZhu","Item_MiBao_JiuTianYuanYangChi",
"Item_MiBao_LongXinYinYangGui","Item_MiBao_DaiShenZhu","Item_MiBao_QiJueShenZhen","Item_MiBao_XiXingShenSuo",
"Item_MiBao_TaiYiFenGuangJian","Item_MiBao_WuqiLeiFu","Item_MiBao_JinFabao","Item_MiBao_MuFabao","Item_MiBao_ShuiFabao","Item_MiBao_HuoFabao","Item_MiBao_TuFabao","Item_MiBao_JinLianShenZuo",
"Item_MiBao_TunLingShenJian","Item_MiBao_ShenNongDing","Item_MiBao_QingNingFeiYu","Item_MiBao_YuanShenXinJian","Item_MiBao_ZhuXianJian","Item_MiBao_LuXianJian","Item_MiBao_XianXianJian",
"Item_MiBao_JueXianJian","Item_MiBao_TianLangDing","Item_MiBao_TianShu","Item_MiBao_TianQuan","Item_MiBao_TianJi","Item_MiBao_TianXuan","Item_MiBao_YuHeng",
"Item_MiBao_KaiYang","Item_MiBao_YaoGuang","Item_MiBao_KuiHuaShenJian","Item_MiBao_ZhuXianZhenTu","Item_MiBao_QiXingZhenTu","Item_MiBao_TianDiWuFangZhenTu","Item_MiBao_LiuYuZhenTu",
"Item_MiBao_LongXingZhenTu","Item_MiBao_FengHunZhenTu","Item_MiBao_YinYangZhenTu","Item_MiBao_SanYinZhenTu","Item_MiBao_BaMenZhenTu","Item_MiBao_ShenMuZhenTu","Item_MiBao_WuYueZhenTu",
"Item_Wonder_QianKunLingJing","Item_SoulCrystalYou","Item_SoulCrystalNing","Item_SoulCrystalLing",
"xian_asd_FengShuiItem_jinshen","xian_asd_dan_chengxiandan","xian_asd_lqwp_lanliangjing","xian_asd_lqwp_fuwen","xian_asd_item_ljs","xian_asd_item_hulu"
}

function xianasdbhy:wupingliebiao()
	return x
end

function table_leng(t)
	local leng=0
	for k, v in pairs(t) do
		leng=leng+1
	end
	return leng
end
local tbxian = GameMain:GetMod("xianasdxinyitian")
local tbEvent = GameMain:GetMod("_Event")

function tbxian:OnEnter()
	tbEvent:RegisterEvent(CS.XiaWorld.g_emEvent.DayChange,tbxian.OnDayChange, "xianasdxinyitian")
end

function tbxian:OnLeave()
	tbEvent:UnRegisterEvent(CS.XiaWorld.g_emEvent.DayChange, "xianasdxinyitian")
end

function tbxian.OnDayChange(obj,t)
	local suijishu = WorldLua:RandomInt(1, 1001)
	if suijishu < 101 then
		for i=1,10,1 do
			GameMain:GetMod("xianasdrenwu"):xianasdsanxiu()
		end
	elseif suijishu == 369 then
		for i=1,5,1 do
			GameMain:GetMod("xianasdrenwu"):xianasdmenpaizhongren()
		end
	elseif suijishu == 444 then
		for i=1,3,1 do
			GameMain:GetMod("xianasdrenwu"):xianasdmenpaizhanglao()
		end
	elseif suijishu == 652 then
		GameMain:GetMod("xianasdrenwu"):xianasdmenpaizhangmen()
	end
end
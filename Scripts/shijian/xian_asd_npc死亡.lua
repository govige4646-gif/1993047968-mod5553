local hunlingchongsheng = GameMain:GetMod("hunlingchongsheng")
local tbEvent = GameMain:GetMod("_Event")

function hunlingchongsheng:OnEnter()
	tbEvent:RegisterEvent(CS.XiaWorld.g_emEvent.NpcDeath,hunlingchongsheng.OnNpcDeath, "hunlingchongsheng")
end

function hunlingchongsheng:OnLeave()
	tbEvent:UnRegisterEvent(CS.XiaWorld.g_emEvent.NpcDeath, "hunlingchongsheng")
end

function hunlingchongsheng.OnNpcDeath(obj,t)
	
end


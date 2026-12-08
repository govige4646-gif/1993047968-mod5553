local tbTable = GameMain:GetMod("JianghuMgr")
local tbTalkAction = tbTable:GetTalkAction("xianasdhunjinglei")


--类会复用，如果有局部变量，记得在init里初始化
function tbTalkAction:Init()
	local gongfa = ""
end

function tbTalkAction:GetName(player,target)
	return "魂经类"
end

function tbTalkAction:GetDesc(player,target)
	return "魂经的交互部分"
end


--按钮什么时候可见
function tbTalkAction:CheckActive(player,target)
	gongfa = player.LuaHelper:GetGongName()
	if gongfa == "xian_asd_hunjing" then
		return true
	end
	return false
end

--按钮什么时候可用
function tbTalkAction:CheckEnable(player,target)
	local JHSeed = target.JiangHuSeed
	local knowdata = JianghuMgr:GetKnowNpcData(JHSeed)
	if knowdata == nil or knowdata.favour == 100 then
		return false
	end
	return true
end

function tbTalkAction:Action(player,target)
	self:SetTxt(player:GetName().."：?\n?。", self.xishouhunling)
end

function tbTalkAction.xishouhunling(player,target)
	tbTalkAction:AddTempActions({
		[1] = {"名字","我的名字"},
		[2] = {"返回","算了"},
	},
	function(p, t, index)
		print("开始"..index)
		tbTalkAction:SetTxt("开始"..index, 
		function()
			if index == 1 then
				target.LuaHelper:TriggerStory("xian_Story_asd_hunjinglei")
			end
			if index == 2 then
				
				tbTalkAction:ExitTempAction()
			end
		end)
	end)
end



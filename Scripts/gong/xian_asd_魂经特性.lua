local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("xianasdhunjingtexing")

--进入modifier
function tbModifier:Enter(modifier, npc)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
end

function tbModifier:Leave(modifier, npc)
    npc.PropertyMgr:SetPropertyOverwrite("DeepPracticeSpeedSpecialCoefficient",0)
end
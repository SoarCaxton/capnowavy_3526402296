local CapNoWavy = RegisterMod('CapNoWavy', 1)
CapNoWavy.Version = 1.0

function CapNoWavy:OnPostNewRoom()
    for i=0,Game():GetNumPlayers()-1 do
        local effects = Game():GetPlayer(i):GetEffects()
        effects:RemoveCollectibleEffect(CollectibleType.COLLECTIBLE_WAVY_CAP, effects:GetCollectibleEffectNum(CollectibleType.COLLECTIBLE_WAVY_CAP))    -- 新房间自动转换为Null_Wavy_Cap_1效果，该行代码无实际效果
        effects:RemoveNullEffect(NullItemID.ID_WAVY_CAP_1, effects:GetNullEffectNum(NullItemID.ID_WAVY_CAP_1))      -- 关键代码
        effects:RemoveNullEffect(NullItemID.ID_WAVY_CAP_2, effects:GetNullEffectNum(NullItemID.ID_WAVY_CAP_2))      -- 无实际效果
        effects:RemoveNullEffect(NullItemID.ID_WAVY_CAP_3, effects:GetNullEffectNum(NullItemID.ID_WAVY_CAP_3))      -- 无实际效果
    end
end

CapNoWavy:AddCallback(ModCallbacks.MC_POST_NEW_ROOM, CapNoWavy.OnPostNewRoom)

Isaac.ConsoleOutput('CapNoWavy v' .. CapNoWavy.Version .. ' - Keye3Tuido\n')
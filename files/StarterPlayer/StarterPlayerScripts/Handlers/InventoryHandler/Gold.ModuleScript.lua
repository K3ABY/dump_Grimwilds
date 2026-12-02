-- Decompiled with Potassium's decompiler.

local Item = require(game.Players.LocalPlayer.PlayerScripts.Handlers.InventoryHandler.Item);
local u1 = setmetatable({}, Item);
u1.__index = u1;

function u1.new(p2) -- Line: 8
    -- upvalues: Item (copy), u1 (copy)
    local v3 = Item.new(p2);
    local v4 = setmetatable(v3, u1);
    v4.Name = "Gold";
    v4.ClassName = "Gold";

    for _, v in { "Enter", "Leave", "Primary", "Secondary" } do
        if v4.Connects[v] then
            v4.Connects[v]:Disconnect();
            v4.Connects[v] = nil;
        end;
    end;

    v4.ItemFrame.Visible = false;

    return v4;
end;

function u1.IsHiddenFromList(p5) -- Line: 25
    return true;
end;

function u1.UpdateUI(p6) -- Line: 29
    -- upvalues: Item (copy)
    if p6.ItemFrame then
        p6.ItemFrame.Visible = false;
    end;

    if Item.InventoryHandler then
        Item.InventoryHandler:RefreshGoldDisplays();
    end;
end;

return u1;
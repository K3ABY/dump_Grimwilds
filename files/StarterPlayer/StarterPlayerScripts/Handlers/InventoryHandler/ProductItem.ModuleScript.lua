-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local AmbienceHandler = require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
local Item = require(LocalPlayer.PlayerScripts.Handlers.InventoryHandler.Item);
local u1 = setmetatable({}, Item);
u1.__index = u1;

function u1.new(p2) -- Line: 11
    -- upvalues: Item (copy), u1 (copy)
    local v3 = Item.new(p2);
    local v4 = setmetatable(v3, u1);
    v4.ClassName = "ProductItem";
    local v5 = v4.Instance.Parent and v4.Instance.Parent.Parent;
    local v6;

    if v5 and (v5.Parent and v5.Parent.Name == "Vendors") then
        v6 = v5.Name or nil;
    else
        v6 = nil;
    end;

    v4.VendorId = v6;
    v4:UpdateUI();

    return v4;
end;

function u1.IsSoldOut(p7) -- Line: 24
    return (p7.Quantity or 0) <= 0;
end;

function u1.Buy(p8) -- Line: 28
    -- upvalues: AmbienceHandler (copy), ReplicatedStorage (copy), Item (copy)
    if p8.Busy or not p8.VendorId then
        return false;
    end;

    if p8:IsSoldOut() then
        AmbienceHandler:PlaySound("FailError", true);

        return false;
    end;

    p8.Busy = true;
    local v9 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer(p8.VendorId, p8.Instance, "buy", nil, Item.InventoryHandler and Item.InventoryHandler:ForMerc() or nil);
    p8.Busy = nil;

    if v9 then
        AmbienceHandler:PlaySound("CurrencyRemoved", true);
        Item.InventoryHandler:ShowFloatingText(`-{p8.BuyPrice or 0}G`, Color3.fromRGB(255, 138, 128));
        Item.InventoryHandler:RefreshGold();
    else
        AmbienceHandler:PlaySound("FailError", true);
    end;

    if p8.ItemFrame then
        p8:UpdateUI();
    end;

    return v9;
end;

return u1;
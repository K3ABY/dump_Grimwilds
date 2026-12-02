-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local InvCraftRowTemplate = ReplicatedStorage.Storage.UI.InvCraftRowTemplate;
local ItemsData = require(ReplicatedStorage.Data.ItemsData);
require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
local Item = require(LocalPlayer.PlayerScripts.Handlers.InventoryHandler.Item);

local function parseIngredients(p1) -- Line: 12
    if type(p1) ~= "string" or p1 == "" then
        return {};
    end;

    local v2 = {};

    for i in p1:gmatch("([^,]+)") do
        local v3, v4 = i:match("^%s*(%d+)%s+(%d+)%s*$");

        if v3 and v4 then
            local v5 = {
                ItemId = tonumber(v3),
                Quantity = tonumber(v4)
            };
            table.insert(v2, v5);
        end;
    end;

    return v2;
end;

local u6 = setmetatable({}, Item);
u6.__index = u6;

function u6.new(p7) -- Line: 29
    -- upvalues: Item (copy), u6 (copy), InvCraftRowTemplate (copy)
    local v8 = Item.new(p7);
    local u9 = setmetatable(v8, u6);
    u9.ClassName = "Craft";
    u9.PreviewAtMouse = true;

    for _, v in { "Enter", "Leave", "Primary", "Secondary" } do
        if u9.Connects[v] then
            u9.Connects[v]:Disconnect();
            u9.Connects[v] = nil;
        end;
    end;

    u9.ItemFrame:Destroy();
    u9.ItemFrame = InvCraftRowTemplate:Clone();
    u9.Connects.Select = u9.ItemFrame.Activated:Connect(function() -- Line: 44
        -- upvalues: Item (ref), u9 (copy)
        Item.InventoryHandler:SelectRecipe(u9, true);
    end);
    u9.Connects.RowEnter = u9.ItemFrame.MouseEnter:Connect(function() -- Line: 47
        -- upvalues: Item (ref), u9 (copy)
        Item.InventoryHandler:HoverRecipe(u9, true);
    end);
    u9.Connects.RowLeave = u9.ItemFrame.MouseLeave:Connect(function() -- Line: 50
        -- upvalues: Item (ref), u9 (copy)
        Item.InventoryHandler:HoverRecipe(u9, false);
    end);
    local PinToggle = u9.ItemFrame:FindFirstChild("PinToggle");

    if PinToggle then
        u9.Connects.Pin = PinToggle.Activated:Connect(function() -- Line: 55
            -- upvalues: Item (ref), u9 (copy)
            Item.InventoryHandler:TogglePin(u9);
        end);
        u9.Connects.PinEnter = PinToggle.MouseEnter:Connect(function() -- Line: 58
            -- upvalues: u9 (copy), Item (ref)
            u9.PinHover = true;
            Item.InventoryHandler:PaintPinToggle(u9);
        end);
        u9.Connects.PinLeave = PinToggle.MouseLeave:Connect(function() -- Line: 62
            -- upvalues: u9 (copy), Item (ref)
            u9.PinHover = nil;
            Item.InventoryHandler:PaintPinToggle(u9);
        end);
    end;

    u9:UpdateUI();

    return u9;
end;

function u6.GetPreviewId(p10) -- Line: 73
    return p10.CraftItemId or p10.ItemId;
end;

function u6.GetResultData(p11) -- Line: 77
    -- upvalues: ItemsData (copy)
    return ItemsData[p11.CraftItemId];
end;

function u6.GetIngredients(p12) -- Line: 81
    -- upvalues: parseIngredients (copy)
    return parseIngredients(p12.Ingredients);
end;

function u6.IsHiddenFromList(p13) -- Line: 85
    return false;
end;

function u6.Craft(p14) -- Line: 89
    -- upvalues: ReplicatedStorage (copy)
    if p14.Busy then
        return false;
    end;

    p14.Busy = true;
    local v15, v16 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer("Crafting", p14.Instance, "craft");
    p14.Busy = nil;

    return v15, v16;
end;

function u6.UpdateUI(p17) -- Line: 97
    -- upvalues: Item (copy)
    if p17.ItemFrame and Item.InventoryHandler then
        Item.InventoryHandler:RenderRecipeRow(p17);
    end;
end;

return u6;
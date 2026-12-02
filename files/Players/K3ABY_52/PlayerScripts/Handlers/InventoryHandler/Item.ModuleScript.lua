-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local InvCellTemplate = ReplicatedStorage.Storage.UI.InvCellTemplate;
local ItemsData = require(ReplicatedStorage.Data.ItemsData);
local AmbienceHandler = require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
local u1 = {};
u1.__index = u1;
u1.InventoryHandler = nil;

function u1.new(p2) -- Line: 14
    -- upvalues: u1 (copy), InvCellTemplate (copy)
    local u3 = setmetatable({}, u1);
    u3.Name = p2.Name;
    u3.ClassName = p2:GetAttribute("Class") or "Item";
    u3.Connects = {};
    u3.Instance = p2;
    u3.Slot = nil;

    for i, v in pairs(u3.Instance:GetAttributes()) do
        u3[i] = v;
    end;

    u3.ItemFrame = InvCellTemplate:Clone();
    u3:BindFrame();
    u3.Connects.AttributeUpdate = u3.Instance.AttributeChanged:Connect(function(p4) -- Line: 30
        -- upvalues: u3 (copy), u1 (ref)
        u3[p4] = u3.Instance:GetAttribute(p4);
        u3:UpdateUI();

        if u1.InventoryHandler then
            u1.InventoryHandler:OnItemChanged(u3, p4);
        end;
    end);
    u3:UpdateUI();

    return u3;
end;

function u1.BindFrame(u5) -- Line: 43
    -- upvalues: u1 (copy)
    local ItemFrame = u5.ItemFrame;

    if not ItemFrame then
        return;
    end;

    u5.Connects.Enter = ItemFrame.MouseEnter:Connect(function() -- Line: 46
        -- upvalues: u1 (ref), u5 (copy)
        u1.InventoryHandler:HoverItem(u5);
    end);
    u5.Connects.Leave = ItemFrame.MouseLeave:Connect(function() -- Line: 49
        -- upvalues: u1 (ref), u5 (copy)
        u1.InventoryHandler:UnhoverItem(u5);
    end);
    u5.Connects.Primary = ItemFrame.Activated:Connect(function(p6) -- Line: 52
        -- upvalues: u5 (copy), u1 (ref)
        if u5.LongPressed then
            u5.LongPressed = nil;

            return;
        end;

        u1.InventoryHandler:PressItem(u5, p6);
    end);
    u5.Connects.Secondary = ItemFrame.MouseButton2Click:Connect(function() -- Line: 59
        -- upvalues: u1 (ref), u5 (copy)
        u1.InventoryHandler:OpenItemActions(u5);
    end);
    u5.Connects.TouchStart = ItemFrame.InputBegan:Connect(function(p7) -- Line: 62
        -- upvalues: u5 (copy)
        if p7.UserInputType == Enum.UserInputType.Touch then
            u5.LongPressed = nil;
        end;
    end);
    u5.Connects.Hold = ItemFrame.TouchLongPress:Connect(function(p8, p9) -- Line: 67
        -- upvalues: u5 (copy), u1 (ref)
        if p9 == Enum.UserInputState.Begin then
            u5.LongPressed = true;
            u1.InventoryHandler:HoverItem(u5, true);
        end;
    end);
end;

function u1.GetData(p10) -- Line: 75
    -- upvalues: ItemsData (copy)
    return ItemsData[p10.ItemId];
end;

function u1.Activate(p11) -- Line: 79
    -- upvalues: u1 (copy)
    return u1.InventoryHandler:PrimaryAction(p11);
end;

function u1.Learn(p12) -- Line: 83
    -- upvalues: ReplicatedStorage (copy), AmbienceHandler (copy), u1 (copy)
    local v13 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer("Crafting", p12.Instance, "learn");
    AmbienceHandler:PlaySound(v13 and "SkillCheckHit" or "FailError", true);

    if v13 then
        u1.InventoryHandler:HideCard();
        u1.InventoryHandler:ShowFloatingText("Recipe learned", Color3.fromRGB(246, 214, 144));
    end;

    return v13;
end;

function u1.Equip(p14) -- Line: 93
    -- upvalues: ReplicatedStorage (copy), AmbienceHandler (copy), u1 (copy)
    if p14.Busy then
        return false;
    end;

    p14.Busy = true;
    local v15 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer(nil, p14.Instance, "equip", nil, p14.ForMerc);
    task.wait();
    p14.Busy = nil;

    if v15 then
        AmbienceHandler:PlaySound(p14.Equipped and "EquipItem" or "UnequipItem", true);
        u1.InventoryHandler:HideCard();
        u1.InventoryHandler:OrganizeInventoryItems("Inventory");
        u1.InventoryHandler:RefreshEquipmentSlots();
        u1.InventoryHandler:RefreshGold();
    else
        AmbienceHandler:PlaySound("FailError", true);
    end;

    if p14.ItemFrame then
        p14:UpdateUI();
    end;

    return v15;
end;

function u1.OnEquipItem(p16) -- Line: 116
end;

function u1.OnUnequipItem(p17) -- Line: 120
end;

function u1.GetStats(p18) -- Line: 124
    -- upvalues: ItemsData (copy)
    if not p18.STATS_Stats then
        local v19 = ItemsData[p18.ItemId];

        if v19 then
            return v19.Stats_;
        end;

        return;
    end;

    local string_split_ret = string.split(p18.STATS_Stats, ",");
    local v20 = {};

    for i = 1, #string_split_ret, 2 do
        local v21 = string_split_ret[i]:match("^%s*(.-)%s*$");
        local v22 = string_split_ret[i + 1];

        if not (v21 and v22) then
            break;
        end;

        local v23 = v22:match("^%s*(.-)%s*$");
        local v24 = tonumber(v23);
        local v25;

        if v24 == nil then
            if v23 == "true" then
                v20[v21] = true;
                v25 = i;
            elseif v23 == "false" then
                v20[v21] = false;
                v25 = i;
            else
                v20[v21] = v23;
                v25 = i;
            end;
        else
            v20[v21] = v24;
            v25 = i;
        end;
    end;

    return v20;
end;

function u1.OnRemoteActivate(p26, p27, ...) -- Line: 153
end;

function u1.CheckTerms(p28, p29) -- Line: 157
    local u30 = 0;

    local function checkEm(p31, p32) -- Line: 159
        -- upvalues: u30 (ref)
        local _, v33 = p31:lower():gsub(p32, "");
        u30 = u30 + v33;
    end;

    if p28.Instance then
        for i in pairs(p29) do
            local _, v34 = p28.Name:lower():gsub(i, "");
            u30 = u30 + v34;
            local _, v35 = (p28.ToolTip or ""):lower():gsub(i, "");
            u30 = u30 + v35;
        end;
    end;

    return u30;
end;

function u1.UpdateUI(p36) -- Line: 172
    -- upvalues: u1 (copy)
    if p36.ItemFrame and u1.InventoryHandler then
        u1.InventoryHandler:RenderCell(p36.ItemFrame, p36);
    end;
end;

function u1.OnDestroy(p37) -- Line: 178
end;

function u1.Destroy(p38) -- Line: 182
    p38:OnDestroy();

    if p38.Connects then
        for i in pairs(p38.Connects) do
            p38.Connects[i]:Disconnect();
            p38.Connects[i] = nil;
        end;

        p38.Connects = nil;
    end;

    for i, v in pairs(p38) do
        if type(v) == "table" and v.Destroy or typeof(v) == "Instance" and v.Destroy then
            v:Destroy();
        end;

        p38[i] = nil;
    end;
end;

return u1;
-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local FunctionUtils = require(game.ReplicatedStorage.Classes.FunctionUtils);
local u1 = {};
local u2 = { { 2, 0 }, { -2, 1 }, { 1, -1 }, { -1, 0 }, { 0, 0 } };
local u3 = { { 3, -1 }, { -3, 1 }, { 2, 0 }, { -2, -1 }, { 1, 1 }, { 0, 0 } };

local function fillWidth(p4, p5) -- Line: 15
    local v6 = p5 > 0 and math.clamp(p4 / p5, 0, 1) or 0;

    if v6 <= 0 then
        return 0;
    end;

    local math_round_ret = math.round(69 * v6);

    return math.max(1, math_round_ret) + 6;
end;

local function shake(u7, u8) -- Line: 23
    local Attribute = u7:GetAttribute("Home");

    if not Attribute then
        return;
    end;

    local u9 = (u7:GetAttribute("ShakeToken") or 0) + 1;
    u7:SetAttribute("ShakeToken", u9);
    task.spawn(function() -- Line: 28
        -- upvalues: u8 (copy), u7 (copy), u9 (copy), Attribute (copy)
        for _, v in u8 do
            if u7:GetAttribute("ShakeToken") ~= u9 or not u7.Parent then
                return;
            end;

            u7.Position = Attribute + UDim2.fromOffset(v[1], v[2]);
            task.wait(0.035);
        end;
    end);
end;

function u1.Refresh(p10, p11, p12, p13) -- Line: 37
    -- upvalues: TweenService (copy)
    if p10:GetAttribute("Regrowing") then
        return;
    end;

    local v14 = p11:GetAttribute("PlateState" .. p12) or "Ore";
    local v15 = p11:GetAttribute("PlateArmor" .. p12) or 0;
    local v16 = p11:GetAttribute("PlateMax" .. p12) or 1;
    local v17 = v14 == "Broken";
    local v18 = v14 == "Crystal";
    p10.Slab.Visible = not v17;
    p10.Vein.Visible = not v17;
    p10.Socket.Visible = v17;
    p10.Regrow.Visible = false;
    p10.Vein.Ore.Visible = not v18;
    p10.Vein.Crystal.Visible = v18;
    local UDim2_fromOffset = UDim2.fromOffset;
    local v19;

    if v17 then
        v19 = 0;
    else
        local v20 = v16 > 0 and math.clamp(v15 / v16, 0, 1) or 0;

        if v20 <= 0 then
            v19 = 0;
        else
            local math_round_ret = math.round(69 * v20);
            v19 = math.max(1, math_round_ret) + 6;
        end;
    end;

    local v21 = UDim2_fromOffset(v19, p10.Vein.Size.Y.Offset);

    if p13 then
        TweenService:Create(p10.Vein, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = v21
        }):Play();

        return;
    end;

    p10.Vein.Size = v21;
end;

function u1.PlayRegrow(u22, u23, u24) -- Line: 58
    -- upvalues: TweenService (copy), u1 (copy), shake (copy), u2 (copy)
    u22:SetAttribute("Regrowing", true);
    u22.Slab.Visible = false;
    u22.Vein.Visible = false;
    u22.Socket.Visible = true;
    u22.Regrow.Visible = true;
    u22.Regrow.Size = UDim2.fromOffset(0, u22.Regrow.Size.Y.Offset);
    local v25 = TweenService:Create(u22.Regrow, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(82, u22.Regrow.Size.Y.Offset)
    });
    v25:Play();
    v25.Completed:Connect(function() -- Line: 67
        -- upvalues: u22 (copy), u1 (ref), u23 (copy), u24 (copy), shake (ref), u2 (ref)
        if not u22.Parent then
            return;
        end;

        u22:SetAttribute("Regrowing", nil);
        u22.Vein.Size = UDim2.fromOffset(0, u22.Vein.Size.Y.Offset);
        u1.Refresh(u22, u23, u24, true);
        shake(u22, u2);
    end);
end;

function u1.Bind(p26, p27, u28, p29) -- Line: 76
    -- upvalues: u1 (copy), FunctionUtils (copy), shake (copy), u3 (copy), u2 (copy)
    local Plates = p27:FindFirstChild("Plates");

    if not Plates then
        return;
    end;

    for i = 1, 3 do
        local u30 = Plates:FindFirstChild("Plate" .. i);
        local v31;

        if u30 then
            u30:SetAttribute("Home", u30.Position);
            local Attribute = u28:GetAttribute("PlateState" .. i);
            local u32 = u28:GetAttribute("PlateArmor" .. i) or 0;
            u1.Refresh(u30, u28, i, false);
            FunctionUtils:SetupConnect(p26, p29 .. "PlateState" .. i, u28:GetAttributeChangedSignal("PlateState" .. i):Connect(function() -- Line: 86
                -- upvalues: u28 (copy), i (copy), Attribute (ref), u1 (ref), u30 (copy), shake (ref), u3 (ref)
                local Attribute2 = u28:GetAttribute("PlateState" .. i);
                local v33 = Attribute;
                Attribute = Attribute2;

                if v33 == "Broken" and Attribute2 ~= "Broken" then
                    u1.PlayRegrow(u30, u28, i);

                    return;
                end;

                if Attribute2 ~= "Broken" then
                    u1.Refresh(u30, u28, i, true);

                    return;
                end;

                u1.Refresh(u30, u28, i, false);
                shake(u30, u3);
            end));
            FunctionUtils:SetupConnect(p26, p29 .. "PlateArmor" .. i, u28:GetAttributeChangedSignal("PlateArmor" .. i):Connect(function() -- Line: 99
                -- upvalues: u28 (copy), i (copy), u32 (ref), u1 (ref), u30 (copy), shake (ref), u2 (ref)
                local v34 = u28:GetAttribute("PlateArmor" .. i) or 0;
                local v35 = v34 < u32;
                u32 = v34;
                u1.Refresh(u30, u28, i, true);

                if v35 and v34 > 0 then
                    shake(u30, u2);
                end;
            end));
            FunctionUtils:SetupConnect(p26, p29 .. "PlateMax" .. i, u28:GetAttributeChangedSignal("PlateMax" .. i):Connect(function() -- Line: 108
                -- upvalues: u1 (ref), u30 (copy), u28 (copy), i (copy)
                u1.Refresh(u30, u28, i, false);
            end));
            v31 = i;
        else
            v31 = i;
        end;
    end;
end;

return u1;
-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local u1 = {
    Margin = 6
};

local function preferredInput() -- Line: 8
    -- upvalues: UserInputService (copy)
    local success, result = pcall(function() -- Line: 9
        -- upvalues: UserInputService (ref)
        return UserInputService.PreferredInput;
    end);

    if success then
        return result;
    end;

    return nil;
end;

function u1.IsTouch() -- Line: 18
    -- upvalues: UserInputService (copy)
    local success, result = pcall(function() -- Line: 9
        -- upvalues: UserInputService (ref)
        return UserInputService.PreferredInput;
    end);

    if not success then
        result = nil;
    end;

    if result ~= nil then
        return result == Enum.PreferredInput.Touch;
    end;

    return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
end;

function u1.OnInputChanged(p2) -- Line: 26
    -- upvalues: UserInputService (copy)
    local success, result = pcall(function() -- Line: 27
        -- upvalues: UserInputService (ref)
        return UserInputService:GetPropertyChangedSignal("PreferredInput");
    end);

    if success and result then
        return result:Connect(p2);
    end;

    return UserInputService.LastInputTypeChanged:Connect(p2);
end;

function u1.Base(p3, p4, p5) -- Line: 36
    local math_min_ret = math.min(p3.X / 1920, p3.Y / 1080);

    return math.clamp(math_min_ret, p4 or 0.6, p5 or 1.25);
end;

function u1.Area(p6) -- Line: 40
    local ViewportSize = workspace.CurrentCamera.ViewportSize;

    if p6 then
        p6 = p6:FindFirstAncestorWhichIsA("LayerCollector");
    end;

    if p6 and p6:IsA("ScreenGui") then
        local AbsoluteSize = p6.AbsoluteSize;

        if AbsoluteSize.X >= ViewportSize.X * 0.6 and (AbsoluteSize.Y >= ViewportSize.Y * 0.6 and (AbsoluteSize.X <= ViewportSize.X + 1 and AbsoluteSize.Y <= ViewportSize.Y + 1)) then
            return AbsoluteSize;
        end;
    end;

    return ViewportSize;
end;

function u1.Rect(p7) -- Line: 52
    local Attribute = p7:GetAttribute("FitRect");

    if typeof(Attribute) == "Rect" then
        return Attribute;
    end;

    return Rect.new(0, 0, p7.Size.X.Offset, p7.Size.Y.Offset);
end;

local function fitted(p8) -- Line: 60
    local v9 = p8:IsA("GuiObject") and typeof(p8:GetAttribute("FitRect")) == "Rect";

    return v9;
end;

local function own(p10, p11, p12) -- Line: 64
    -- upvalues: u1 (copy), GuiService (copy)
    if p12.X <= 0 or p12.Y <= 0 then
        return p11;
    end;

    local v13 = u1.Rect(p10);
    local Vector2_new_ret = Vector2.new(p10.Size.X.Scale * p12.X + p10.Size.X.Offset, p10.Size.Y.Scale * p12.Y + p10.Size.Y.Offset);
    local Attribute = p10:GetAttribute("FitHome");

    if typeof(Attribute) ~= "UDim2" then
        Attribute = p10.Position;
    end;

    local v14 = Attribute.X.Scale * p12.X + Attribute.X.Offset;
    local v15 = Attribute.Y.Scale * p12.Y + Attribute.Y.Offset;
    local v16 = v13.Min.X - p10.AnchorPoint.X * Vector2_new_ret.X;
    local v17 = v13.Max.X - p10.AnchorPoint.X * Vector2_new_ret.X;
    local v18 = v13.Min.Y - p10.AnchorPoint.Y * Vector2_new_ret.Y;
    local v19 = v13.Max.Y - p10.AnchorPoint.Y * Vector2_new_ret.Y;

    if p10:GetAttribute("FitAxis") == "Y" then
        v16 = 0;
        v17 = 0;
    end;

    local v20 = u1.IsTouch();
    local v21;

    if v14 + v16 * p11 >= -0.5 and (v14 + v17 * p11 <= p12.X + 0.5 and v15 + v18 * p11 >= -0.5) then
        v21 = v15 + v19 * p11 <= p12.Y + 0.5;
    else
        v21 = false;
    end;

    if v21 and not v20 then
        return p11;
    end;

    local Margin = u1.Margin;
    local v22;

    if v20 and p10:GetAttribute("FitTopbar") == true then
        local Y = GuiService:GetGuiInset().Y;
        v22 = math.max(Margin, Y);
    else
        v22 = Margin;
    end;

    if v16 < 0 and Margin < v14 then
        p11 = math.min(p11, (v14 - Margin) / -v16);
    end;

    if v17 > 0 and v14 < p12.X - Margin then
        p11 = math.min(p11, (p12.X - Margin - v14) / v17);
    end;

    if v18 < 0 and v22 < v15 then
        p11 = math.min(p11, (v15 - v22) / -v18);
    end;

    if v19 > 0 and v15 < p12.Y - Margin then
        p11 = math.min(p11, (p12.Y - Margin - v15) / v19);
    end;

    local Attribute2 = p10:GetAttribute("FitMin");

    if typeof(Attribute2) == "number" then
        p11 = math.max(p11, Attribute2);
    end;

    return math.max(p11, 0.05);
end;

function u1.Fit(p23, p24, p25) -- Line: 113
    -- upvalues: u1 (copy), own (copy)
    if p23 then
        local v26 = p23:IsA("GuiObject") and typeof(p23:GetAttribute("FitRect")) == "Rect";

        if v26 then
            local v27 = p25 or u1.Area(p23);
            local v28 = own(p23, p24, v27);
            local Parent = p23.Parent;

            if Parent and not p23:GetAttribute("FitSolo") then
                for _, child in Parent:GetChildren() do
                    if child ~= p23 then
                        local v29 = child:IsA("GuiObject") and typeof(child:GetAttribute("FitRect")) == "Rect";

                        if v29 and not child:GetAttribute("FitSolo") then
                            local v30 = own(child, p24, v27);
                            v28 = math.min(v28, v30);
                        end;
                    end;
                end;
            end;

            if p23:GetAttribute("FitOffset") then
                local Attribute = p23:GetAttribute("FitHome");

                if typeof(Attribute) ~= "UDim2" then
                    Attribute = p23.Position;
                    p23:SetAttribute("FitHome", Attribute);
                end;

                local v31 = v28 < p24 and v28 and v28 or 1;
                p23.Position = UDim2.new(Attribute.X.Scale, math.round(Attribute.X.Offset * v31), Attribute.Y.Scale, (math.round(Attribute.Y.Offset * v31)));
            end;

            return v28;
        end;
    end;

    return p24;
end;

function u1.Apply(p32, p33, p34) -- Line: 139
    -- upvalues: u1 (copy)
    local v35 = p32:FindFirstChild("HudScale") or p32:FindFirstChildOfClass("UIScale");
    local v36 = u1.Fit(p32, p33, p34);

    if v35 then
        v35.Scale = v36;
    end;

    return v36;
end;

local function topbarRight() -- Line: 148
    -- upvalues: GuiService (copy)
    local success, result = pcall(function() -- Line: 149
        -- upvalues: GuiService (ref)
        return GuiService.TopbarInset;
    end);

    if not (success and (typeof(result) == "Rect" and result.Width > 0)) then
        return 0;
    end;

    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local v37 = LocalPlayer and tonumber(LocalPlayer:GetAttribute("TopbarReserve")) or 0;

    return result.Min.X + v37;
end;

u1.TopbarRight = topbarRight;

local function clearTopbar(p38, p39) -- Line: 162
    -- upvalues: u1 (copy), topbarRight (copy)
    local TopbarClear = p38:FindFirstChild("TopbarClear");
    local Scale = p39.Scale;
    local v40;

    if u1.IsTouch() and Scale > 0 then
        local v41 = (u1.Area(p38).X - p38.Size.X.Offset * Scale) / 2;
        local v42 = p38:FindFirstAncestorWhichIsA("ScreenGui");
        local v43 = v42 and v42.AbsolutePosition.X or 0;
        local v44 = topbarRight() - v43 + u1.Margin - v41;
        local math_max_ret = math.max(v41 - u1.Margin, 0);
        v40 = math.clamp(v44, 0, math_max_ret);
    else
        v40 = 0;
    end;

    if v40 < 1 then
        if TopbarClear then
            TopbarClear:Destroy();
        end;

        return;
    end;

    if not TopbarClear then
        TopbarClear = Instance.new("UIPadding");
        TopbarClear.Name = "TopbarClear";
        TopbarClear.Parent = p38;
    end;

    local math_round_ret = math.round(v40 / Scale);
    TopbarClear.PaddingLeft = UDim.new(0, math_round_ret);
    TopbarClear.PaddingRight = UDim.new(0, -math_round_ret);
end;

function u1.ClearTopbar(u45) -- Line: 189
    -- upvalues: clearTopbar (copy), u1 (copy), GuiService (copy)
    local u46;

    if u45 then
        u46 = u45:FindFirstChild("HudScale") or u45:FindFirstChildOfClass("UIScale");
    else
        u46 = u45;
    end;

    if not u46 or u45:GetAttribute("TopbarClearOn") then
        return;
    end;

    u45:SetAttribute("TopbarClearOn", true);

    local function refresh() -- Line: 195
        -- upvalues: clearTopbar (ref), u45 (copy), u46 (copy)
        clearTopbar(u45, u46);
    end;

    u46:GetPropertyChangedSignal("Scale"):Connect(refresh);
    u1.OnInputChanged(refresh);
    pcall(function() -- Line: 200
        -- upvalues: GuiService (ref), refresh (copy)
        GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(refresh);
    end);
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if LocalPlayer then
        LocalPlayer:GetAttributeChangedSignal("TopbarReserve"):Connect(refresh);
    end;

    clearTopbar(u45, u46);
end;

return u1;
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local Color3_fromRGB_ret = Color3.fromRGB(205, 22, 18);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 246, 240);
local Color3_fromRGB_ret3 = Color3.fromRGB(235, 70, 60);
local Color3_fromRGB_ret4 = Color3.fromRGB(12, 7, 7);
local Color3_fromRGB_ret5 = Color3.fromRGB(226, 218, 198);
local Color3_fromRGB_ret6 = Color3.fromRGB(150, 138, 116);
local u1 = {
    [3] = 1.45,
    [7] = 1.45
};
local u2 = {
    { 0.72, 0.14, Enum.EasingDirection.In },
    { 0.6, 0.09, Enum.EasingDirection.Out },
    { 1, 0.1, Enum.EasingDirection.In }
};
local u3 = {
    Rake = { 0.15, 0.55 },
    Bite = { 0.05, 0.7 },
    Slam = { 0, 0.85 },
    Devour = { 0, 1.3 },
    Eaten = { 0, 1.3 }
};
local u4 = {
    Bite = { 0.3, 0.07, 0.12, 0.3 },
    Devour = { 0.52, 0.12, 0.5, 0.6 },
    Eaten = { 0.52, 0.12, 0.5, 0.6 }
};
local v5 = {};
local u6 = 0;
local u7 = 0;
local u8 = 0;

local function seq(p9) -- Line: 41
    local v10 = {};

    for _, v in ipairs(p9) do
        table.insert(v10, NumberSequenceKeypoint.new(v[1], v[2]));
    end;

    return NumberSequence.new(v10);
end;

local function edgeFrame(p11, p12, p13, p14, p15) -- Line: 49
    -- upvalues: Color3_fromRGB_ret (copy), seq (copy)
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.AnchorPoint = p12;
    Frame.Position = p13;
    Frame.Size = p14;
    Frame.BackgroundTransparency = 1;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = p15;
    UIGradient.Transparency = seq({ { 0, 0 }, { 0.45, 0.7 }, { 1, 1 } });
    UIGradient.Parent = Frame;
    Frame.Parent = p11;
end;

local function screen() -- Line: 64
    -- upvalues: LocalPlayer (copy), edgeFrame (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), seq (copy), Color3_fromRGB_ret4 (copy)
    local StarvedHurt = LocalPlayer.PlayerGui:FindFirstChild("StarvedHurt");

    if StarvedHurt then
        return StarvedHurt;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "StarvedHurt";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 40;
    local Frame = Instance.new("Frame");
    Frame.Name = "Edge";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    edgeFrame(Frame, Vector2.new(0, 0), UDim2.fromScale(0, 0), UDim2.fromScale(0.24, 1), 0);
    edgeFrame(Frame, Vector2.new(1, 0), UDim2.fromScale(1, 0), UDim2.fromScale(0.24, 1), 180);
    edgeFrame(Frame, Vector2.new(0, 0), UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.3), 90);
    edgeFrame(Frame, Vector2.new(0, 1), UDim2.fromScale(0, 1), UDim2.fromScale(1, 0.3), 270);
    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Claws";
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(0.95, 0.95);
    Frame2.SizeConstraint = Enum.SizeConstraint.RelativeYY;

    for i = 1, 3 do
        local v16 = (i - 2) * 0.11;
        local v17 = i;

        for _, v in ipairs({ { "Glow", 0.05, 0.55 }, { "Core", 0.016, 0 } }) do
            local Frame3 = Instance.new("Frame");
            Frame3.Name = v[1] .. v17;
            Frame3.BorderSizePixel = 0;
            Frame3.BackgroundColor3 = v[1] == "Core" and Color3_fromRGB_ret2 or Color3_fromRGB_ret3;
            Frame3.BackgroundTransparency = 1;
            Frame3:SetAttribute("Base", v[3]);
            Frame3.AnchorPoint = Vector2.new(0, 0.5);
            Frame3.Position = UDim2.fromScale(0.08, v16 + 0.5);
            Frame3.Size = UDim2.fromScale(0, v[2]);
            Frame3.Rotation = (v17 - 2) * -3;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(1, 0);
            UICorner.Parent = Frame3;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret3), ColorSequenceKeypoint.new(0.35, v[1] == "Core" and Color3_fromRGB_ret2 or Color3_fromRGB_ret3), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret2) });
            UIGradient.Transparency = seq({ { 0, 0.85 }, { 0.3, 0.1 }, { 0.85, 0 }, { 1, 0.4 } });
            UIGradient.Parent = Frame3;
            Frame3.Parent = Frame2;
        end;
    end;

    Frame2.Parent = ScreenGui;

    for _, v in ipairs({ "JawTop", "JawBottom" }) do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = v;
        Frame3.BorderSizePixel = 0;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret4;
        Frame3.AnchorPoint = v == "JawTop" and Vector2.new(0, 1) or Vector2.new(0, 0);
        Frame3.Position = v == "JawTop" and UDim2.fromScale(0, 0) or UDim2.fromScale(0, 1);
        Frame3.Size = UDim2.fromScale(1, 0.55);
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = v == "JawTop" and 90 or 270;
        UIGradient.Transparency = seq({ { 0, 0 }, { 0.8, 0.1 }, { 1, 1 } });
        UIGradient.Parent = Frame3;
        Frame3.Parent = ScreenGui;
    end;

    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");

    return ScreenGui;
end;

local function rake(p18, p19) -- Line: 139
    -- upvalues: u6 (ref), TweenService (copy)
    u6 = u6 + 1;
    local u20 = u6;
    local Claws = p18.Claws;
    local v21 = p19 or -12;
    local v22 = math.abs(v21) > 90;

    if v22 then
        v21 = v21 > 0 and 180 - v21 or (-180 - v21 or v21);
    end;

    Claws.Rotation = v21;

    for _, child in ipairs(Claws:GetChildren()) do
        local v23 = tonumber(child.Name:match("%d+")) or 2;
        local Scale = child.Size.Y.Scale;
        child.AnchorPoint = Vector2.new(v22 and 1 or 0, 0.5);
        child.Position = UDim2.fromScale(v22 and 0.92 or 0.08, 0.5 + (v23 - 2) * 0.11);
        child.Rotation = (v23 - 2) * (v22 and 3 or -3);
        local v24 = child:FindFirstChildOfClass("UIGradient");

        if v24 then
            v24.Rotation = v22 and 180 or 0;
        end;

        child.Size = UDim2.fromScale(0, Scale);
        child.BackgroundTransparency = child:GetAttribute("Base") or 0;
        TweenService:Create(child, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(0.84, Scale)
        }):Play();
    end;

    task.delay(0.13, function() -- Line: 161
        -- upvalues: u20 (copy), u6 (ref), Claws (copy), TweenService (ref)
        if u20 ~= u6 then
            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.17, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

        for _, child in ipairs(Claws:GetChildren()) do
            TweenService:Create(child, TweenInfo_new_ret, {
                BackgroundTransparency = 1
            }):Play();
        end;
    end);
end;

local function bite(p25, p26) -- Line: 170
    -- upvalues: u7 (ref), u4 (copy), TweenService (copy)
    u7 = u7 + 1;
    local u27 = u7;
    local u28 = u4[p26];
    local JawTop = p25.JawTop;
    local JawBottom = p25.JawBottom;
    local TweenInfo_new_ret = TweenInfo.new(u28[2], Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    TweenService:Create(JawTop, TweenInfo_new_ret, {
        Position = UDim2.fromScale(0, u28[1])
    }):Play();
    TweenService:Create(JawBottom, TweenInfo_new_ret, {
        Position = UDim2.fromScale(0, 1 - u28[1])
    }):Play();
    task.delay(u28[2] + u28[3], function() -- Line: 178
        -- upvalues: u27 (copy), u7 (ref), u28 (copy), TweenService (ref), JawTop (copy), JawBottom (copy)
        if u27 ~= u7 then
            return;
        end;

        local TweenInfo_new_ret2 = TweenInfo.new(u28[4], Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        TweenService:Create(JawTop, TweenInfo_new_ret2, {
            Position = UDim2.fromScale(0, 0)
        }):Play();
        TweenService:Create(JawBottom, TweenInfo_new_ret2, {
            Position = UDim2.fromScale(0, 1)
        }):Play();
    end);
end;

local function jawWithTeeth(p29, p30, p31) -- Line: 186
    -- upvalues: Color3_fromRGB_ret4 (copy), u1 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p30 and "BiteTop" or "BiteBottom";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0, p30 and 1 or 0);
    Frame.Position = UDim2.fromScale(0, p30 and 0 or 1);
    Frame.Size = UDim2.fromScale(1, 0.67);
    Frame.ZIndex = p30 and 3 or 2;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Gum";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame2.AnchorPoint = Vector2.new(0, p30 and 0 or 1);
    Frame2.Position = UDim2.fromScale(0, p30 and 0 or 1);
    Frame2.Size = UDim2.new(1, 0, 0.7462686567164178, 1);
    Frame2.ZIndex = Frame.ZIndex;
    Frame2.Parent = Frame;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Teeth";
    Frame3.BackgroundTransparency = 1;
    Frame3.ClipsDescendants = true;
    Frame3.AnchorPoint = Vector2.new(0, p30 and 1 or 0);
    Frame3.Position = UDim2.fromScale(0, p30 and 1 or 0);
    Frame3.Size = UDim2.fromScale(1, 0.2537313432835821);
    Frame3.ZIndex = Frame.ZIndex;
    Frame3.Parent = Frame;
    local v32 = p30 and 0 or 0.5;

    for i = 0, p31 do
        local v33 = 0.831890330807703 * (u1[i] and p30 and (u1[i] or 1) or 1);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Tooth" .. i;
        Frame4.BorderSizePixel = 0;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret5;
        Frame4.SizeConstraint = Enum.SizeConstraint.RelativeYY;
        Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame4.Position = UDim2.fromScale((i + v32) / p31, p30 and 0 or 1);
        Frame4.Size = UDim2.fromScale(v33, v33);
        Frame4.Rotation = 45;
        Frame4.ZIndex = Frame.ZIndex;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = p30 and 45 or 225;
        UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret6), ColorSequenceKeypoint.new(0.55, Color3_fromRGB_ret5), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret5) });
        UIGradient.Parent = Frame4;
        Frame4.Parent = Frame3;
        local _ = i;
    end;

    Frame.Parent = p29;

    return Frame;
end;

local function biteOut(p34, u35, u36) -- Line: 237
    -- upvalues: jawWithTeeth (copy), u2 (copy), TweenService (copy)
    local v37 = p34.AbsoluteSize.X > 0 and (p34.AbsoluteSize.X / math.max(p34.AbsoluteSize.Y, 1) or 1.7777777777777777) or 1.7777777777777777;
    local math_floor_ret = math.floor(v37 / 0.2 + 0.5);
    local math_max_ret = math.max(6, math_floor_ret);
    local u38 = jawWithTeeth(p34, true, math_max_ret);
    local u39 = jawWithTeeth(p34, false, math_max_ret);
    task.spawn(function() -- Line: 243
        -- upvalues: u2 (ref), TweenService (ref), u38 (copy), u39 (copy), u35 (copy), u36 (copy)
        for i, v in ipairs(u2) do
            local TweenInfo_new_ret = TweenInfo.new(v[2], Enum.EasingStyle.Quad, v[3]);
            TweenService:Create(u38, TweenInfo_new_ret, {
                Position = UDim2.fromScale(0, v[1] * 0.67)
            }):Play();
            TweenService:Create(u39, TweenInfo_new_ret, {
                Position = UDim2.fromScale(0, 1 - v[1] * 0.67)
            }):Play();
            task.wait(v[2]);

            if v[3] == Enum.EasingDirection.In then
                local v40 = (i % 2 == 0 and -1 or 1) * 0.012;
                local v41 = u38;
                v41.Position = v41.Position + UDim2.fromScale(v40, 0);
                local v42 = u39;
                v42.Position = v42.Position - UDim2.fromScale(v40, 0);
                task.wait(0.03);
                local v43 = u38;
                v43.Position = v43.Position - UDim2.fromScale(v40, 0);
                local v44 = u39;
                v44.Position = v44.Position + UDim2.fromScale(v40, 0);
            end;
        end;

        task.wait(0.08);
        u35.BackgroundTransparency = 0;
        u38:Destroy();
        u39:Destroy();

        if u36 then
            u36();
        end;
    end);
end;

local u45 = nil;

local function blackout(p46, p47, p48) -- Line: 271
    -- upvalues: LocalPlayer (copy), biteOut (copy), TweenService (copy), u45 (ref)
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

    if PlayerGui:FindFirstChild("StarvedBlackout") then
        return;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "StarvedBlackout";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 45;
    local Frame = Instance.new("Frame");
    Frame.Name = "Black";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 4;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = PlayerGui;

    if p47 then
        biteOut(ScreenGui, Frame);
    else
        TweenService:Create(Frame, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, p46), {
            BackgroundTransparency = 0
        }):Play();
    end;

    local u49 = false;
    local u50 = {};

    local function lift() -- Line: 295
        -- upvalues: u49 (ref), u50 (copy), u45 (ref), lift (copy), ScreenGui (copy), Frame (copy), TweenService (ref)
        if u49 then
            return;
        end;

        u49 = true;

        for _, v in ipairs(u50) do
            v:Disconnect();
        end;

        if u45 == lift then
            u45 = nil;
        end;

        for _, child in ipairs(ScreenGui:GetChildren()) do
            if child ~= Frame then
                child:Destroy();
            end;
        end;

        local v51 = TweenService:Create(Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        });
        v51.Completed:Once(function() -- Line: 310
            -- upvalues: ScreenGui (ref)
            ScreenGui:Destroy();
        end);
        v51:Play();
    end;

    local MainUI = PlayerGui:FindFirstChild("MainUI");
    local u52 = MainUI and MainUI:FindFirstChild("UI") and MainUI.UI:FindFirstChild("RunEnd");

    if u52 then
        local PropertyChangedSignal = u52:GetPropertyChangedSignal("Visible");
        table.insert(u50, PropertyChangedSignal:Connect(function() -- Line: 318
            -- upvalues: u52 (copy), lift (copy)
            if u52.Visible then
                lift();
            end;
        end));
    end;

    table.insert(u50, LocalPlayer.CharacterAdded:Connect(lift));
    u45 = lift;

    if p48 then
        task.delay(60, lift);
    else
        task.delay(3.4, lift);
    end;
end;

function v5.StarvedHit(p53, p54, p55, p56) -- Line: 333
    -- upvalues: LocalPlayer (copy), u45 (ref), screen (copy), u3 (copy), TweenService (copy), u8 (ref), rake (copy), blackout (copy), u4 (copy), bite (copy)
    if not p54 or p54 ~= LocalPlayer.Character then
        return;
    end;

    if p55 == "Spat" then
        if u45 then
            u45();
        end;

        return;
    end;

    local u57 = screen();
    local v58 = u3[p55] or u3.Rake;
    local TweenInfo_new_ret = TweenInfo.new(v58[2], Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

    for _, child in ipairs(u57.Edge:GetChildren()) do
        child.BackgroundTransparency = v58[1];
        TweenService:Create(child, TweenInfo_new_ret, {
            BackgroundTransparency = 1
        }):Play();
    end;

    u8 = u8 + 1;
    local u59 = u8;
    task.delay(math.max(1.5, v58[2] + 0.2), function() -- Line: 351
        -- upvalues: u59 (copy), u8 (ref), u57 (copy)
        if u59 ~= u8 or not u57.Parent then
            return;
        end;

        for _, child in ipairs(u57.Edge:GetChildren()) do
            child.BackgroundTransparency = 1;
        end;

        for _, child in ipairs(u57.Claws:GetChildren()) do
            child.BackgroundTransparency = 1;
        end;

        u57.JawTop.Position = UDim2.fromScale(0, 0);
        u57.JawBottom.Position = UDim2.fromScale(0, 1);
    end);

    if p55 == "Rake" then
        rake(u57, p56);

        return;
    end;

    if p55 == "Eaten" then
        blackout(0, true, p56 == true);

        return;
    end;

    if u4[p55] then
        bite(u57, p55);
    end;
end;

return v5;
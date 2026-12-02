-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
local LocalPlayer = Players.LocalPlayer;
local FX = ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(255, 176, 110);
local Color3_fromRGB_ret2 = Color3.fromRGB(196, 44, 36);
local Color3_fromRGB_ret3 = Color3.fromRGB(239, 230, 210);
local Color3_new_ret = Color3.new(0, 0, 0);
local v1 = {};
local u2 = false;

local function snapshot(p3, p4) -- Line: 26
    for _, descendant in p3:GetDescendants() do
        if not (p4 and descendant:IsDescendantOf(p4)) then
            if descendant:IsA("GuiObject") and descendant:GetAttribute("BaseBg") == nil then
                descendant:SetAttribute("BaseBg", descendant.BackgroundTransparency);

                if descendant:IsA("ImageLabel") then
                    descendant:SetAttribute("BaseImage", descendant.ImageTransparency);
                elseif descendant:IsA("TextLabel") then
                    descendant:SetAttribute("BaseText", descendant.TextTransparency);
                end;
            elseif descendant:IsA("UIStroke") and descendant:GetAttribute("BaseStroke") == nil then
                descendant:SetAttribute("BaseStroke", descendant.Transparency);
            end;
        end;
    end;
end;

local function fadeTo(p5, p6, p7, p8) -- Line: 42
    -- upvalues: TweenService (copy)
    for _, descendant in p5:GetDescendants() do
        if not (p8 and descendant:IsDescendantOf(p8)) then
            local v9 = {};

            if descendant:IsA("GuiObject") then
                local Attribute = descendant:GetAttribute("BaseBg");

                if Attribute then
                    v9.BackgroundTransparency = Attribute + (1 - Attribute) * p6;
                end;

                local Attribute2 = descendant:GetAttribute("BaseImage");

                if Attribute2 then
                    v9.ImageTransparency = Attribute2 + (1 - Attribute2) * p6;
                end;

                local Attribute3 = descendant:GetAttribute("BaseText");

                if Attribute3 then
                    v9.TextTransparency = Attribute3 + (1 - Attribute3) * p6;
                end;
            else
                local v10 = descendant:IsA("UIStroke") and descendant:GetAttribute("BaseStroke");

                if v10 then
                    v9.Transparency = v10 + (1 - v10) * p6;
                end;
            end;

            if next(v9) then
                if p7 then
                    TweenService:Create(descendant, p7, v9):Play();
                else
                    local v11 = descendant;

                    for i, v in v9 do
                        v11[i] = v;
                    end;
                end;
            end;
        end;
    end;
end;

local function textWidth(u12, u13, u14) -- Line: 67
    -- upvalues: TextService (copy)
    local success, result = pcall(function() -- Line: 68
        -- upvalues: u13 (copy), u12 (copy), u14 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u13;
        GetTextBoundsParams.Font = u12.FontFace;
        GetTextBoundsParams.Size = u12.TextSize;
        GetTextBoundsParams.Width = u14;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);

    return success and result.X or #u13 * 46;
end;

local function dress(p15, u16, u17) -- Line: 79
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), TextService (copy)
    local Body = p15.Body;
    Body.Band.Grain.ImageColor3 = Color3_fromRGB_ret2:Lerp(Color3_new_ret, 0.55);
    Body.Band.Glow.ImageColor3 = Color3_fromRGB_ret2;
    Body.BorderTop.Visible = false;
    Body.BorderBottom.Visible = false;
    Body.Seal.Visible = false;
    Body.Title.Position = UDim2.new(0.5, 0, Body.Title.Position.Y.Scale, Body.Title.Position.Y.Offset);
    Body.Shadow.Position = UDim2.new(0.5, 7, Body.Shadow.Position.Y.Scale, Body.Shadow.Position.Y.Offset);
    Body.Eyebrow.Position = UDim2.new(0.5, 0, Body.Eyebrow.Position.Y.Scale, Body.Eyebrow.Position.Y.Offset);
    Body.Title.Edge.Color = Color3_fromRGB_ret2:Lerp(Color3_new_ret, 0.35);
    Body.Title.Sheen.Color = ColorSequence.new(Color3_fromRGB_ret3, Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret3, 0.55));
    Body.Motes.WispTemplate.ImageColor3 = Color3_fromRGB_ret2;
    Body.Motes.MoteTemplate.ImageColor3 = Color3_fromRGB_ret;
    Body.Title.Text = u16;
    Body.Shadow.Text = u16;
    local Title = Body.Title;
    local u18 = 4000;
    local success, result = pcall(function() -- Line: 68
        -- upvalues: u16 (copy), Title (copy), u18 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u16;
        GetTextBoundsParams.Font = Title.FontFace;
        GetTextBoundsParams.Size = Title.TextSize;
        GetTextBoundsParams.Width = u18;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);
    Body.Motes.Size = UDim2.fromOffset((success and result.X or #u16 * 46) * 1.75 + 120, 170);
    Body.Motes.Position = UDim2.new(0.5, 0, 0.5, 0);
    local Eyebrow = Body.Eyebrow;
    Eyebrow.Text = u17;
    local u19 = 2000;
    local success2, result2 = pcall(function() -- Line: 68
        -- upvalues: u17 (copy), Eyebrow (copy), u19 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u17;
        GetTextBoundsParams.Font = Eyebrow.FontFace;
        GetTextBoundsParams.Size = Eyebrow.TextSize;
        GetTextBoundsParams.Width = u19;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);
    local v20 = (success2 and result2.X or #u17 * 46) / 2 + 22;
    Eyebrow.Size = UDim2.fromOffset(math.max(300, v20 * 2 + 28), Eyebrow.Size.Y.Offset);

    if Eyebrow:FindFirstChild("StudLeft") then
        Eyebrow.StudLeft.Position = UDim2.new(0.5, -v20, 0.5, 3);
    end;

    if Eyebrow:FindFirstChild("StudRight") then
        Eyebrow.StudRight.Position = UDim2.new(0.5, v20, 0.5, 3);
    end;
end;

local function spawnMotes(p21, p22, p23) -- Line: 106
    local Motes = p21.Body.Motes;
    local Random_new_ret = Random.new();
    local v24 = {};

    for i = 1, p22 do
        local v25 = Motes.WispTemplate:Clone();
        v25.Name = "Wisp";
        v25.Visible = true;
        v25.Parent = Motes;
        local v26 = {
            Wisp = true,
            Alpha = 0.7,
            Image = v25,
            X = (i - Random_new_ret:NextNumber(0.1, 0.9)) / p22,
            Y = Random_new_ret:NextNumber(0.45, 0.85),
            Size = Random_new_ret:NextNumber(0.7, 1.1),
            Drift = Random_new_ret:NextNumber(-0.05, 0.05),
            Rise = Random_new_ret:NextNumber(0.12, 0.25),
            Spin = Random_new_ret:NextNumber(-20, 20),
            Phase = Random_new_ret:NextNumber(),
            Speed = Random_new_ret:NextNumber(0.22, 0.32)
        };
        table.insert(v24, v26);
        local _ = i;
    end;

    for i = 1, p23 do
        local v27 = Motes.MoteTemplate:Clone();
        v27.Name = "Mote";
        v27.Visible = true;
        v27.Parent = Motes;
        local v28 = {
            Wisp = false,
            Spin = 0,
            Alpha = 0.15,
            Image = v27,
            X = Random_new_ret:NextNumber(0.02, 0.98),
            Y = Random_new_ret:NextNumber(0.55, 0.95),
            Size = Random_new_ret:NextNumber(0.6, 1.2),
            Drift = Random_new_ret:NextNumber(-0.02, 0.02),
            Rise = Random_new_ret:NextNumber(0.5, 0.9),
            Phase = Random_new_ret:NextNumber(),
            Speed = Random_new_ret:NextNumber(0.4, 0.7)
        };
        table.insert(v24, v28);
        local _ = i;
    end;

    return v24;
end;

local function stepMotes(p29, p30, p31) -- Line: 127
    for _, v in p29 do
        local v32 = (p30 * v.Speed + v.Phase) % 1;
        local v33 = math.min(v32 / 0.25, 1) * math.min((1 - v32) / 0.35, 1);

        if v.Wisp then
            local v34 = 120 * v.Size * (0.8 + v32 * 0.6);
            v.Image.Size = UDim2.fromOffset(v34 * 1.6, v34);
            v.Image.Rotation = v.Spin * v32;
        else
            local v35 = 11 * v.Size * (1 - v32 * 0.5);
            v.Image.Size = UDim2.fromOffset(v35, v35);
        end;

        v.Image.Position = UDim2.fromScale(v.X + v.Drift * v32, v.Y - v.Rise * v32);
        v.Image.ImageTransparency = 1 - (1 - v.Alpha) * v33 * p31;
    end;
end;

local function play(p36, p37) -- Line: 144
    -- upvalues: FX (copy)
    local v38 = FX;

    for _, v in string.split(p36, ".") do
        if v38 then
            v38 = v38:FindFirstChild(v);
        end;
    end;

    if not (v38 and v38:IsA("Sound")) then
        return;
    end;

    local v39 = v38:Clone();
    v39.Volume = v39.Volume * (p37 or 1);
    v39.Parent = workspace.CurrentCamera;
    v39:Play();
    game:GetService("Debris"):AddItem(v39, math.max(v39.TimeLength, 1) + 1);
end;

function v1.VaneFallenCard(p40) -- Line: 157
    -- upvalues: u2 (ref), ReplicatedStorage (copy), snapshot (copy), dress (copy), spawnMotes (copy), LocalPlayer (copy), fadeTo (copy), TweenService (copy), play (copy), Lighting (copy), RunService (copy), stepMotes (copy)
    if u2 then
        return;
    end;

    local BossCinematic = ReplicatedStorage.Storage.UI:FindFirstChild("BossCinematic");

    if not BossCinematic then
        return;
    end;

    u2 = true;
    local v41 = type(p40) == "table" and (p40.Title or "The Red Rags Fall") or "The Red Rags Fall";
    local v42 = type(p40) == "table" and (p40.Eyebrow or "Vane the Red") or "Vane the Red";
    local v43 = type(p40) == "table" and (tonumber(p40.Hold) or 3.4) or 3.4;
    local v44 = BossCinematic:Clone();
    v44.Name = "VaneFallenCard";
    v44.DisplayOrder = 60;

    for _, child in v44:GetChildren() do
        if child:IsA("GuiObject") and child.Name ~= "FallenCard" then
            child.Visible = false;
        end;
    end;

    local FallenCard = v44.FallenCard;
    snapshot(FallenCard, FallenCard.Body.Motes);
    dress(FallenCard, v41, v42);
    local u45 = spawnMotes(FallenCard, 5, 22);
    v44.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local Body = FallenCard.Body;
    FallenCard.Visible = true;
    FallenCard.Fit.Scale = workspace.CurrentCamera.ViewportSize.Y / 1080;
    fadeTo(FallenCard, 1, nil, Body.Motes);
    fadeTo(FallenCard, 0, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Body.Motes);
    Body.Slam.Scale = 2.3;
    TweenService:Create(Body.Slam, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    Body.Band.Size = UDim2.new(0, 0, 0, 132);
    TweenService:Create(Body.Band, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, 0, 0, 132)
    }):Play();
    play("Sounds.HexMawBraam", 0.9);
    play("Sounds.VictorySting", 0.8);
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "VaneFallenGrade";
    ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 214, 200);
    ColorCorrectionEffect.Saturation = -0.25;
    ColorCorrectionEffect.Contrast = 0.12;
    ColorCorrectionEffect.Parent = Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(v43 + 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Saturation = 0,
        Contrast = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play();
    local os_clock_ret = os.clock();
    local u46 = 0;
    local v47 = RunService.RenderStepped:Connect(function() -- Line: 198
        -- upvalues: u46 (ref), stepMotes (ref), u45 (copy), os_clock_ret (copy)
        u46 = math.min(u46 + 0.08, 1);
        stepMotes(u45, os.clock() - os_clock_ret, u46);
    end);
    task.wait(v43);
    local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    fadeTo(FallenCard, 1, TweenInfo_new_ret, Body.Motes);
    TweenService:Create(Body.Slam, TweenInfo_new_ret, {
        Scale = Body.Slam.Scale * 1.08
    }):Play();

    for i = 1, 10 do
        u46 = math.max(0, 1 - i / 10);
        task.wait(0.05);
        local _ = i;
    end;

    v47:Disconnect();
    v44:Destroy();
    ColorCorrectionEffect:Destroy();
    u2 = false;
end;

return v1;
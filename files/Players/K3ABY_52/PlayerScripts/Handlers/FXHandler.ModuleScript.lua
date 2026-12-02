-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local FX = game.ReplicatedStorage.Storage.FX;
local LocalPlayer = Players.LocalPlayer;
local MovementData = require(ReplicatedStorage.Data.MovementData);
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local SettingsData = require(ReplicatedStorage.Data.SettingsData);
local Random_new_ret = Random.new();
local u1 = {
    Columns = 8,
    Rows = 4,
    SpacingX = 2.2,
    SpacingY = 2.4,
    Distance = 8,
    Size = 2.4,
    Transparency = 0.98,
    Hold = 0.5,
    ImageSize = 96,
    RefreshAfter = 300,
    Order = { "Combat", "Skills", "Status" }
};
local u2 = {};
local u3 = {};
u3.__index = u3;

function u3.new() -- Line: 29
    -- upvalues: u3 (copy), ReplicatedStorage (copy), LocalPlayer (copy), u1 (copy)
    local u4 = setmetatable({}, u3);
    u4.Name = "FXService";
    u4.Storage = {};
    u4.Remote = game.ReplicatedStorage.Remotes:WaitForChild("RequestFX");
    local success, result = pcall(function() -- Line: 35
        -- upvalues: ReplicatedStorage (ref)
        require(ReplicatedStorage.Vendors.ForgeVFX).init();
    end);

    if not success then
        warn("[FXService] ForgeVFX init failed:", result);
    end;

    u4.LastWarm = (-1 / 0);
    u4.Remote.OnClientEvent:Connect(function(p5, ...) -- Line: 43
        -- upvalues: u4 (copy)
        if u4[p5] then
            u4[p5](u4, ...);
        end;
    end);
    task.spawn(function() -- Line: 48
        -- upvalues: u4 (copy)
        local RequestFXReliable = game.ReplicatedStorage.Remotes:WaitForChild("RequestFXReliable", 60);

        if RequestFXReliable then
            RequestFXReliable.OnClientEvent:Connect(function(p6, ...) -- Line: 51
                -- upvalues: u4 (ref)
                if u4[p6] then
                    u4[p6](u4, ...);
                end;
            end);
        end;
    end);
    task.spawn(function() -- Line: 59
        -- upvalues: u4 (copy), ReplicatedStorage (ref)
        u4:TextRatio("0", ReplicatedStorage.Storage.UI.DamageIndicator.Root.Content.Amount.FontFace);
    end);

    if LocalPlayer:GetAttribute("EffectsPreloaded") then
        task.spawn(u4.WarmTextures, u4);
    end;

    LocalPlayer:GetAttributeChangedSignal("EffectsPreloaded"):Connect(function() -- Line: 66
        -- upvalues: LocalPlayer (ref), u4 (copy)
        if LocalPlayer:GetAttribute("EffectsPreloaded") then
            u4:WarmTextures();
        end;
    end);
    task.spawn(function() -- Line: 72
        -- upvalues: u4 (copy)
        workspace:WaitForChild("IgnoreFolder").ChildAdded:Connect(function(p7) -- Line: 74
            -- upvalues: u4 (ref)
            u4:WatchSpirit(p7);
        end);
    end);
    task.spawn(function() -- Line: 78
        -- upvalues: u4 (copy)
        if u4.GroveWatch then
            u4:GroveWatch();
        end;
    end);
    task.spawn(function() -- Line: 83
        -- upvalues: u4 (copy)
        if u4.RootmawWatch then
            u4:RootmawWatch();
        end;
    end);
    task.spawn(function() -- Line: 88
        -- upvalues: u4 (copy)
        if u4.HellswornWatch then
            u4:HellswornWatch();
        end;
    end);
    task.spawn(function() -- Line: 93
        -- upvalues: u4 (copy)
        if u4.StarforgedWatch then
            u4:StarforgedWatch();
        end;
    end);
    task.spawn(function() -- Line: 98
        -- upvalues: u4 (copy)
        if u4.RevenantVengefulWatch then
            u4:RevenantVengefulWatch();
        end;
    end);
    task.spawn(function() -- Line: 103
        -- upvalues: u4 (copy)
        if u4.KitsuneWatch then
            u4:KitsuneWatch();
        end;
    end);
    task.spawn(function() -- Line: 108
        -- upvalues: u4 (copy)
        if u4.RuneWatch then
            u4:RuneWatch();
        end;
    end);
    task.spawn(function() -- Line: 113
        -- upvalues: u4 (copy)
        if u4.WickerWatch then
            u4:WickerWatch();
        end;
    end);
    task.spawn(function() -- Line: 119
        -- upvalues: u4 (copy)
        if u4.HolyHandWatch then
            u4:HolyHandWatch();
        end;
    end);
    task.spawn(function() -- Line: 125
        -- upvalues: u4 (copy)
        if u4.ChiefWatch then
            u4:ChiefWatch();
        end;
    end);
    task.spawn(function() -- Line: 131
        -- upvalues: u4 (copy)
        if u4.HollowWatch then
            u4:HollowWatch();
        end;
    end);
    task.spawn(function() -- Line: 137
        -- upvalues: u4 (copy)
        if u4.TendrilWatch then
            u4:TendrilWatch();
        end;
    end);
    task.spawn(function() -- Line: 143
        -- upvalues: u4 (copy)
        if u4.WickWhelkWatch then
            u4:WickWhelkWatch();
        end;
    end);
    task.spawn(function() -- Line: 149
        -- upvalues: u4 (copy)
        if u4.MireWatch then
            u4:MireWatch();
        end;
    end);
    task.spawn(function() -- Line: 155
        -- upvalues: u4 (copy)
        if u4.MurkWatch then
            u4:MurkWatch();
        end;
    end);
    task.spawn(function() -- Line: 161
        -- upvalues: u4 (copy)
        if u4.GloomWatch then
            u4:GloomWatch();
        end;
    end);
    task.spawn(function() -- Line: 167
        -- upvalues: u4 (copy)
        if u4.KnellWatch then
            u4:KnellWatch();
        end;
    end);
    task.spawn(function() -- Line: 173
        -- upvalues: u4 (copy)
        if u4.ChapelWatch then
            u4:ChapelWatch();
        end;
    end);
    task.spawn(function() -- Line: 179
        -- upvalues: u4 (copy)
        if u4.UnderWatch then
            u4:UnderWatch();
        end;
    end);
    task.spawn(function() -- Line: 185
        -- upvalues: u4 (copy)
        if u4.ThrallWatch then
            u4:ThrallWatch();
        end;
    end);
    task.spawn(function() -- Line: 191
        -- upvalues: u4 (copy)
        if u4.VariantWatch then
            u4:VariantWatch();
        end;
    end);
    task.spawn(function() -- Line: 197
        -- upvalues: u4 (copy)
        if u4.DomainWatch then
            u4:DomainWatch();
        end;
    end);
    task.spawn(function() -- Line: 203
        -- upvalues: u4 (copy)
        if u4.ChiefDreadWatch then
            u4:ChiefDreadWatch();
        end;
    end);
    task.spawn(function() -- Line: 209
        -- upvalues: u4 (copy)
        if u4.DreadForestWatch then
            u4:DreadForestWatch();
        end;
    end);
    task.spawn(function() -- Line: 215
        -- upvalues: u4 (copy)
        if u4.DreadHollowWatch then
            u4:DreadHollowWatch();
        end;
    end);
    task.spawn(function() -- Line: 221
        -- upvalues: u4 (copy)
        if u4.SoulWatch then
            u4:SoulWatch();
        end;
    end);
    task.spawn(function() -- Line: 227
        -- upvalues: u4 (copy)
        if u4.SoulKitWatch then
            u4:SoulKitWatch();
        end;
    end);
    task.spawn(function() -- Line: 233
        -- upvalues: u4 (copy)
        if u4.SoulWardenWatch then
            u4:SoulWardenWatch();
        end;
    end);
    task.spawn(function() -- Line: 238
        -- upvalues: u4 (copy)
        if u4.SlingerWatch then
            u4:SlingerWatch();
        end;
    end);
    task.spawn(function() -- Line: 244
        -- upvalues: u4 (copy)
        if u4.OssWatch then
            u4:OssWatch();
        end;
    end);
    task.spawn(function() -- Line: 250
        -- upvalues: u4 (copy)
        if u4.HrolfWatch then
            u4:HrolfWatch();
        end;
    end);
    task.spawn(function() -- Line: 256
        -- upvalues: u4 (copy)
        if u4.MawWatch then
            u4:MawWatch();
        end;
    end);
    task.spawn(function() -- Line: 262
        -- upvalues: u4 (copy)
        if u4.KeeperWatch then
            u4:KeeperWatch();
        end;
    end);
    task.spawn(function() -- Line: 268
        -- upvalues: u4 (copy)
        if u4.CrayVeinWatch then
            u4:CrayVeinWatch();
        end;
    end);
    task.spawn(function() -- Line: 274
        -- upvalues: u4 (copy)
        if u4.ForemanWatch then
            u4:ForemanWatch();
        end;
    end);
    task.spawn(function() -- Line: 280
        -- upvalues: LocalPlayer (ref), u4 (copy), u1 (ref)
        local Wilds = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainUI", (1 / 0)):WaitForChild("UI", (1 / 0)):WaitForChild("Wilds", (1 / 0));
        u4.WarmCover = Wilds;
        Wilds:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 284
            -- upvalues: Wilds (copy), u4 (ref), u1 (ref)
            if Wilds.Visible and (u4.WarmPending or os.clock() - u4.LastWarm > u1.RefreshAfter) then
                task.spawn(u4.WarmTextures, u4);
            end;
        end);
    end);

    return u4;
end;

function u3.WarmList(p8) -- Line: 294
    -- upvalues: u1 (copy), FX (copy), ReplicatedStorage (copy)
    if p8.WarmTextureList then
        return p8.WarmTextureList, p8.WarmImageList;
    end;

    local v9 = {};
    local v10 = {};
    local v11 = {};
    local v12 = {};

    for _, v in ipairs(u1.Order) do
        local v13 = FX:FindFirstChild(v);

        if v13 then
            table.insert(v9, v13);
        end;
    end;

    table.insert(v9, FX);

    for _, v in ipairs(v9) do
        for _, descendant in ipairs(v:GetDescendants()) do
            local v14 = descendant:IsA("ParticleEmitter");

            if v14 or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                local Texture = descendant.Texture;

                if Texture ~= "" and not v10[Texture] then
                    v10[Texture] = true;
                    table.insert(v11, {
                        Texture = Texture,
                        Strip = not v14,
                        Layout = v14 and descendant.FlipbookLayout or nil
                    });
                end;
            end;
        end;
    end;

    for _, descendant in ipairs(ReplicatedStorage.Storage.UI:GetDescendants()) do
        if descendant:IsA("ImageLabel") or descendant:IsA("ImageButton") then
            local Image = descendant.Image;

            if Image ~= "" and not v10[Image] then
                v10[Image] = true;
                table.insert(v12, Image);
            end;
        end;
    end;

    p8.WarmTextureList = v11;
    p8.WarmImageList = v12;

    return v11, v12;
end;

function u3.WarmCovered(p15) -- Line: 337
    -- upvalues: LocalPlayer (copy)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("LoadingScreen");
    end;

    local v16 = PlayerGui and PlayerGui.Enabled and PlayerGui:FindFirstChild("Wall");

    if v16 and math.abs(v16.Position.Y.Scale) < 0.02 then
        return true;
    end;

    local WarmCover = p15.WarmCover;
    local v17;

    if WarmCover then
        v17 = WarmCover:FindFirstAncestorOfClass("ScreenGui");
    else
        v17 = WarmCover;
    end;

    local v18;

    if v17 == nil then
        v18 = false;
    else
        v18 = v17.Enabled and WarmCover.Visible;
    end;

    return v18;
end;

function u3.WarmBatch(p19, p20, p21) -- Line: 349
    -- upvalues: u1 (copy), RunService (copy)
    local Part = Instance.new("Part");
    Part.Name = "EffectWarmup";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p21.CFrame;

    for i, v in ipairs(p20) do
        local v22 = (i - 1) % u1.Columns;
        local math_floor_ret = math.floor((i - 1) / u1.Columns);
        local CFrame_new_ret = CFrame.new((v22 - (u1.Columns - 1) / 2) * u1.SpacingX, (math_floor_ret - (u1.Rows - 1) / 2) * -u1.SpacingY, -u1.Distance);

        if v.Strip then
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame_new_ret * CFrame.new(-u1.Size, 0, 0);
            Attachment.Parent = Part;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.CFrame = CFrame_new_ret * CFrame.new(u1.Size, 0, 0);
            Attachment2.Parent = Part;
            local Beam = Instance.new("Beam");
            Beam.Texture = v.Texture;
            Beam.Attachment0 = Attachment;
            Beam.Attachment1 = Attachment2;
            Beam.Width0 = u1.Size * 2;
            Beam.Width1 = u1.Size * 2;
            Beam.FaceCamera = true;
            Beam.LightInfluence = 0;
            Beam.Transparency = NumberSequence.new(u1.Transparency);
            Beam.Color = ColorSequence.new(Color3.new(0, 0, 0));
            Beam.Parent = Part;
        else
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame_new_ret;
            Attachment.Parent = Part;
            local ParticleEmitter = Instance.new("ParticleEmitter");
            ParticleEmitter.Texture = v.Texture;
            ParticleEmitter.FlipbookLayout = v.Layout or Enum.ParticleFlipbookLayout.None;
            ParticleEmitter.Rate = 0;
            ParticleEmitter.Speed = NumberRange.new(0);
            ParticleEmitter.Lifetime = NumberRange.new(u1.Hold + 1);
            ParticleEmitter.Size = NumberSequence.new(u1.Size);
            ParticleEmitter.Transparency = NumberSequence.new(u1.Transparency);
            ParticleEmitter.Color = ColorSequence.new(Color3.new(0, 0, 0));
            ParticleEmitter.LightInfluence = 0;
            ParticleEmitter.TimeScale = 0;
            ParticleEmitter.Parent = Attachment;
        end;
    end;

    Part.Parent = p21;

    for _, descendant in ipairs(Part:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(1);
        end;
    end;

    local os_clock_ret = os.clock();
    local v23 = true;

    while os.clock() - os_clock_ret < u1.Hold do
        if not p19:WarmCovered() then
            v23 = false;
            break;
        end;

        Part.CFrame = p21.CFrame;
        RunService.RenderStepped:Wait();
    end;

    Part:Destroy();

    return v23;
end;

function u3.WarmTextures(p24) -- Line: 425
    -- upvalues: u1 (copy), LocalPlayer (copy)
    if p24.Warming then
        return;
    end;

    if not p24:WarmCovered() then
        p24.WarmPending = true;

        return;
    end;

    p24.Warming = true;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v25, v26 = p24:WarmList();
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ImageWarmup";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = -100;
    ScreenGui.IgnoreGuiInset = true;

    for i, v in ipairs(v26) do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Image = v;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.ImageTransparency = 0.99;
        ImageLabel.Size = UDim2.fromOffset(u1.ImageSize, u1.ImageSize);
        ImageLabel.Position = UDim2.fromOffset((i - 1) % 16 * u1.ImageSize, math.floor((i - 1) / 16) * u1.ImageSize);
        ImageLabel.Parent = ScreenGui;
    end;

    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local v27 = u1.Columns * u1.Rows;
    local v28 = p24.WarmCursor or 1;
    local v29 = true;

    while v28 <= #v25 do
        if not p24:WarmCovered() then
            v29 = false;
            break;
        end;

        local v30 = {};

        for i = v28, math.min(v28 + v27 - 1, #v25) do
            table.insert(v30, v25[i]);
            local _ = i;
        end;

        if not p24:WarmBatch(v30, workspace_CurrentCamera) then
            v29 = false;
            break;
        end;

        v28 = v28 + v27;
    end;

    ScreenGui:Destroy();
    p24.Warming = false;

    if not v29 then
        p24.WarmCursor = v28;
        p24.WarmPending = true;

        return;
    end;

    p24.WarmCursor = nil;
    p24.WarmPending = false;
    p24.LastWarm = os.clock();
    LocalPlayer:SetAttribute("EffectsWarmed", true);
end;

function u3.CameraPunch(u31, p32, p33) -- Line: 490
    -- upvalues: LocalPlayer (copy), GameSpeed (copy), RunService (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    local u34 = Character:FindFirstChildOfClass("Humanoid");

    if not u34 then
        return;
    end;

    local v35 = p32 or 0.25;
    local v36 = GameSpeed.Impact(p33 or 0.22);
    u31.PunchOffset = Vector3.new(0, -v35 * 0.3, v35);
    u31.PunchStartTime = tick();
    u31.PunchDuration = v36;

    if not u31.PunchBound then
        u31.PunchBound = true;
        RunService:BindToRenderStep("CameraPunch", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 506
            -- upvalues: u31 (copy), u34 (copy), RunService (ref)
            local v37 = (tick() - u31.PunchStartTime) / u31.PunchDuration;
            local math_min_ret = math.min(v37, 1);
            u34.CameraOffset = u31.PunchOffset * (1 - (1 - (1 - math_min_ret) ^ 3));

            if math_min_ret >= 1 then
                u34.CameraOffset = Vector3.new();
                u31.PunchBound = false;
                RunService:UnbindFromRenderStep("CameraPunch");
            end;
        end);
    end;
end;

function u3.OverheadAnchor(p38, p39) -- Line: 521
    local v40;

    if p39 then
        v40 = p39:FindFirstChild("OverheadUI");
    else
        v40 = p39;
    end;

    if v40 then
        v40 = v40.Adornee;
    end;

    if v40 and (v40:IsA("BasePart") and v40.Parent) then
        return v40;
    end;

    return p39;
end;

function u3.OverheadCenter(p41, p42) -- Line: 530
    local v43;

    if p42 then
        v43 = p42:FindFirstChild("OverheadUI");
    else
        v43 = p42;
    end;

    if not v43 then
        return Vector3.new(0, 3, 0), nil;
    end;

    local StudsOffsetWorldSpace = v43.StudsOffsetWorldSpace;
    local Y = v43.SizeOffset.Y;

    if Y == 0 then
        return StudsOffsetWorldSpace, v43;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v44 = p41:OverheadAnchor(p42).Position + StudsOffsetWorldSpace - workspace_CurrentCamera.CFrame.Position;
    local math_max_ret = math.max(1, v44:Dot(workspace_CurrentCamera.CFrame.LookVector));
    local Y2 = workspace_CurrentCamera.ViewportSize.Y;
    local v45 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    local v46 = Y2 / (math_max_ret * 2 * math.tan(v45));

    return StudsOffsetWorldSpace + Vector3.new(0, (v43.Size.Y.Offset / v46 + v43.Size.Y.Scale) * Y, 0), v43;
end;

function u3.ActionCallout(u47, u48, p49, p50) -- Line: 548
    -- upvalues: TweenService (copy)
    local v51;

    if u48 then
        v51 = u48:FindFirstChild("HumanoidRootPart");
    else
        v51 = u48;
    end;

    if not (v51 and p49) then
        return;
    end;

    u47:ProcCue(u48, p49);
    u47.Callouts = u47.Callouts or {};

    if u47.Callouts[u48] then
        u47.Callouts[u48]:Destroy();
    end;

    local v52, v53 = u47:OverheadCenter(v51);
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "ActionCallout";
    BillboardGui.Size = UDim2.new(8, 0, 1, 0);
    BillboardGui.StudsOffsetWorldSpace = v52 + Vector3.new(0, v53 and 1.6 or 0.6, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 150;
    BillboardGui.Adornee = u47:OverheadAnchor(v51);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Move";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = UDim2.fromScale(0.5, 0.5);
    TextLabel.Size = UDim2.fromScale(0.3, 0.3);
    TextLabel.FontFace = Font.new("rbxassetid://12187606624", Enum.FontWeight.Bold);
    TextLabel.TextScaled = true;
    TextLabel.Text = p49;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextTransparency = 1;
    TextLabel.Parent = BillboardGui;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;

    if p50 then
        UIGradient.Color = ColorSequence.new(Color3.fromRGB(240, 105, 80), Color3.fromRGB(150, 36, 30));
    else
        UIGradient.Color = ColorSequence.new(Color3.fromRGB(248, 232, 196), Color3.fromRGB(190, 158, 108));
    end;

    UIGradient.Parent = TextLabel;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3.fromRGB(20, 14, 10);
    UIStroke.Thickness = 1.6;
    UIStroke.Transparency = 1;
    UIStroke.Parent = TextLabel;
    BillboardGui.Parent = v51;
    u47.Callouts[u48] = BillboardGui;
    local TweenInfo_new_ret = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    TweenService:Create(TextLabel, TweenInfo_new_ret, {
        TextTransparency = 0,
        Size = UDim2.fromScale(1, 0.95)
    }):Play();
    TweenService:Create(UIStroke, TweenInfo_new_ret, {
        Transparency = 0
    }):Play();
    task.delay(1.8, function() -- Line: 604
        -- upvalues: u47 (copy), u48 (copy), BillboardGui (copy), TweenService (ref), TextLabel (copy), UIStroke (copy)
        if u47.Callouts[u48] ~= BillboardGui then
            return;
        end;

        local TweenInfo_new_ret2 = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        TweenService:Create(TextLabel, TweenInfo_new_ret2, {
            TextTransparency = 1
        }):Play();
        TweenService:Create(UIStroke, TweenInfo_new_ret2, {
            Transparency = 1
        }):Play();
        TweenService:Create(BillboardGui, TweenInfo_new_ret2, {
            StudsOffsetWorldSpace = BillboardGui.StudsOffsetWorldSpace + Vector3.new(0, 0.6, 0)
        }):Play();
        task.wait(0.5);

        if u47.Callouts[u48] == BillboardGui then
            u47.Callouts[u48] = nil;
        end;

        BillboardGui:Destroy();
    end);
end;

local function damageColors(p54) -- Line: 620
    local v55 = {};

    for _, v in ipairs(p54) do
        table.insert(v55, ColorSequenceKeypoint.new(v[1], Color3.fromRGB(v[2], v[3], v[4])));
    end;

    return ColorSequence.new(v55);
end;

local u56 = {
    Hit = {
        Height = 1.75,
        Line = 1.1,
        Stroke = Color3.fromRGB(20, 12, 8),
        Colors = damageColors({ { 0, 255, 248, 236 }, { 0.35, 255, 248, 236 }, { 1, 210, 196, 171 } })
    },
    Magic = {
        Height = 1.75,
        Line = 1.1,
        Stroke = Color3.fromRGB(10, 14, 38),
        Colors = damageColors({ { 0, 228, 237, 255 }, { 0.3, 228, 237, 255 }, { 1, 127, 156, 240 } })
    },
    Holy = {
        Height = 1.75,
        Line = 1.1,
        GlowOpacity = 0.35,
        Stroke = Color3.fromRGB(40, 28, 6),
        Colors = damageColors({ { 0, 255, 252, 236 }, { 0.3, 255, 246, 214 }, { 1, 232, 196, 110 } }),
        Glow = Color3.fromRGB(255, 228, 150)
    },
    Crit = {
        Height = 2.55,
        Line = 1.45,
        GlowOpacity = 0.6,
        Mark = true,
        Stroke = Color3.fromRGB(42, 0, 6),
        Colors = damageColors({ { 0, 255, 255, 255 }, { 0.32, 255, 255, 255 }, { 0.64, 255, 90, 104 }, { 1, 176, 0, 24 } }),
        Glow = Color3.fromRGB(255, 40, 64)
    },
    Block = {
        Height = 1.5,
        Line = 1,
        Icon = "rbxassetid://134393433615584",
        Stroke = Color3.fromRGB(42, 20, 4),
        Colors = damageColors({ { 0, 255, 240, 188 }, { 0.35, 255, 224, 138 }, { 1, 222, 142, 52 } })
    },
    Miss = {
        Height = 1.15,
        Line = 0.95,
        Stroke = Color3.fromRGB(14, 12, 24),
        Colors = damageColors({ { 0, 228, 224, 238 }, { 0.3, 214, 208, 230 }, { 1, 116, 108, 146 } })
    },
    Dodge = {
        Height = 1.15,
        Line = 0.95,
        Stroke = Color3.fromRGB(12, 15, 24),
        Colors = damageColors({ { 0, 238, 242, 250 }, { 0.3, 238, 242, 250 }, { 1, 140, 155, 190 } })
    },
    Slip = {
        Height = 1.25,
        Line = 0.95,
        Stroke = Color3.fromRGB(36, 14, 4),
        Colors = damageColors({ { 0, 255, 240, 214 }, { 0.3, 255, 208, 140 }, { 1, 230, 120, 50 } })
    },
    Parry = {
        Height = 1.3,
        Line = 0.95,
        Stroke = Color3.fromRGB(30, 18, 4),
        Colors = damageColors({ { 0, 255, 248, 226 }, { 0.35, 246, 214, 140 }, { 1, 196, 138, 58 } })
    },
    Heal = {
        Height = 1.7,
        Line = 1.1,
        GlowOpacity = 0.45,
        Stroke = Color3.fromRGB(6, 24, 10),
        Colors = damageColors({ { 0, 228, 255, 214 }, { 0.35, 184, 245, 160 }, { 1, 79, 191, 76 } }),
        Glow = Color3.fromRGB(120, 230, 110)
    },
    Bleed = {
        Height = 1.45,
        Line = 1.05,
        Icon = "rbxassetid://73534053977437",
        Stroke = Color3.fromRGB(30, 0, 4),
        Colors = damageColors({ { 0, 255, 154, 154 }, { 0.35, 255, 94, 106 }, { 1, 196, 10, 36 } })
    },
    Drain = {
        Height = 1.45,
        Line = 1.05,
        Stroke = Color3.fromRGB(4, 30, 24),
        Colors = damageColors({ { 0, 226, 255, 244 }, { 0.35, 150, 236, 206 }, { 1, 46, 140, 116 } })
    },
    Poison = {
        Height = 1.45,
        Line = 1.05,
        Icon = "rbxassetid://131870112773333",
        GlowOpacity = 0.45,
        Stroke = Color3.fromRGB(26, 4, 40),
        Colors = damageColors({ { 0, 240, 218, 255 }, { 0.35, 210, 162, 255 }, { 1, 154, 76, 232 } }),
        Glow = Color3.fromRGB(170, 90, 255)
    },
    Rot = {
        Height = 1.45,
        Line = 1.05,
        Icon = "rbxassetid://128918529067288",
        GlowOpacity = 0.4,
        Stroke = Color3.fromRGB(22, 26, 4),
        Colors = damageColors({ { 0, 246, 250, 210 }, { 0.35, 216, 228, 132 }, { 1, 138, 158, 40 } }),
        Glow = Color3.fromRGB(176, 200, 72)
    },
    Burn = {
        Height = 1.45,
        Line = 1.05,
        Icon = "rbxassetid://115067475026509",
        GlowOpacity = 0.45,
        Stroke = Color3.fromRGB(8, 28, 10),
        Colors = damageColors({ { 0, 236, 255, 214 }, { 0.35, 176, 236, 132 }, { 1, 70, 168, 60 } }),
        Glow = Color3.fromRGB(150, 230, 110)
    },
    Fire = {
        Height = 1.45,
        Line = 1.05,
        Icon = "rbxassetid://115067475026509",
        GlowOpacity = 0.45,
        Stroke = Color3.fromRGB(40, 12, 2),
        Colors = damageColors({ { 0, 255, 246, 214 }, { 0.35, 255, 186, 64 }, { 1, 226, 82, 18 } }),
        Glow = Color3.fromRGB(255, 150, 60)
    },
    Ore = {
        Height = 1.3,
        Line = 0.95,
        Stroke = Color3.fromRGB(34, 22, 12),
        Colors = damageColors({ { 0, 255, 238, 204 }, { 0.35, 232, 198, 142 }, { 1, 170, 116, 66 } })
    },
    Shielded = {
        Height = 1.3,
        Line = 0.95,
        Icon = "rbxassetid://134393433615584",
        GlowOpacity = 0.3,
        Stroke = Color3.fromRGB(6, 24, 20),
        Colors = damageColors({ { 0, 226, 242, 232 }, { 0.35, 164, 204, 188 }, { 1, 78, 130, 114 } }),
        Glow = Color3.fromRGB(96, 184, 158)
    },
    Warded = {
        Height = 1.35,
        Line = 1,
        GlowOpacity = 0.4,
        Stroke = Color3.fromRGB(10, 12, 40),
        Colors = damageColors({ { 0, 238, 242, 255 }, { 0.35, 200, 210, 255 }, { 1, 118, 136, 240 } }),
        Glow = Color3.fromRGB(130, 150, 255)
    },
    Ward = {
        Height = 1.5,
        Line = 1,
        Icon = "rbxassetid://134393433615584",
        GlowOpacity = 0.55,
        Stroke = Color3.fromRGB(4, 30, 26),
        Colors = damageColors({ { 0, 236, 255, 250 }, { 0.35, 160, 242, 222 }, { 1, 60, 178, 152 } }),
        Glow = Color3.fromRGB(110, 225, 200)
    },
    ManaGain = {
        Height = 1.6,
        Line = 1.1,
        GlowOpacity = 0.45,
        Stroke = Color3.fromRGB(8, 14, 40),
        Colors = damageColors({ { 0, 226, 236, 255 }, { 0.35, 150, 185, 255 }, { 1, 82, 110, 235 } }),
        Glow = Color3.fromRGB(110, 150, 255)
    },
    ManaLoss = {
        Height = 1.35,
        Line = 1,
        Stroke = Color3.fromRGB(10, 12, 30),
        Colors = damageColors({ { 0, 210, 220, 245 }, { 0.35, 150, 160, 210 }, { 1, 86, 92, 150 } })
    },
    Rainbow = {
        Height = 1.75,
        Line = 1.1,
        Stroke = Color3.fromRGB(12, 12, 12),
        Colors = damageColors({ { 0, 255, 0, 0 }, { 0.2, 255, 225, 0 }, { 0.4, 0, 255, 0 }, { 0.6, 0, 255, 255 }, { 0.8, 0, 0, 255 }, { 1, 255, 0, 255 } })
    }
};

local function lerpNumber(p57, p58, p59) -- Line: 654
    return p57 + (p58 - p57) * math.clamp(p59, 0, 1);
end;

local function easeOut(p60, p61) -- Line: 658
    return 1 - (1 - math.clamp(p60, 0, 1)) ^ (p61 or 3);
end;

local function easeIn(p62, p63) -- Line: 662
    return math.clamp(p62, 0, 1) ^ (p63 or 2);
end;

local function damageMotion(p64, p65, p66) -- Line: 666
    local v67 = {
        X = 0,
        Y = 0,
        Scale = 1,
        Alpha = 1,
        Rotation = 0,
        Flash = false,
        MarkAlpha = 0,
        MarkScale = 1,
        GlowAlpha = 0,
        Trail = 0,
        Done = false
    };

    if p64 == "Hit" or (p64 == "Magic" or (p64 == "Holy" or p64 == "Rainbow")) then
        v67.Done = p65 > 1.15;
        v67.Scale = p65 < 0.07 and 0.4 + 0.7999999999999999 * math.clamp(p65 / 0.07, 0, 1) or 1.2 + -0.19999999999999996 * math.clamp((p65 - 0.07) / 0.1, 0, 1);
        v67.Y = (1 - (1 - math.clamp(p65 / 1.15, 0, 1)) ^ 3) * 0.94;
        v67.X = p66 * (1 - (1 - math.clamp(p65 / 1.15, 0, 1)) ^ 3) * 0.28;

        if p65 > 0.8 then
            local math_clamp_ret = math.clamp((p65 - 0.8) / 0.35, 0, 1);
            v67.Alpha = 1 - math_clamp_ret;
            v67.Scale = v67.Scale * (1 - math_clamp_ret * 0.15);

            return v67;
        end;
    elseif p64 == "Crit" then
        v67.Done = p65 > 1.25;

        if p65 < 0.06 then
            v67.Scale = 2.3 + -1.4 * math.clamp(p65 / 0.06, 0, 1);
        elseif p65 < 0.16 then
            v67.Scale = 0.9 + 0.16000000000000003 * math.clamp((p65 - 0.06) / 0.1, 0, 1);
        else
            v67.Scale = 1.06 + -0.06000000000000005 * math.clamp((p65 - 0.16) / 0.1, 0, 1);
        end;

        local math_max_ret = math.max(0, 1 - p65 / 0.22);
        v67.Rotation = math.sin(p65 * 95) * 5 * math_max_ret;
        v67.X = math.sin(p65 * 70) * 0.09 * math_max_ret + p66 * (1 - (1 - math.clamp(p65 / 1.25, 0, 1)) ^ 3) * 0.19;
        v67.Y = (1 - (1 - math.clamp(p65 / 1.25, 0, 1)) ^ 3) * 0.61;
        v67.Flash = p65 < 0.08;
        v67.MarkAlpha = p65 < 0.04 and p65 / 0.04 or math.max(0, 1 - (p65 - 0.04) / 0.5);
        v67.MarkScale = 0.7 + 0.45 * (1 - (1 - math.clamp(p65 / 0.3, 0, 1)) ^ 3);
        v67.GlowAlpha = p65 < 0.35 and 1 or math.max(0, 1 - (p65 - 0.35) / 0.6);

        if p65 > 0.95 then
            local math_clamp_ret = math.clamp((p65 - 0.95) / 0.3, 0, 1);
            v67.Alpha = 1 - math_clamp_ret;
            v67.Scale = v67.Scale * (1 - math_clamp_ret * 0.12);

            return v67;
        end;
    elseif p64 == "Block" or (p64 == "Ore" or (p64 == "Parry" or (p64 == "Shielded" or (p64 == "Warded" or p64 == "Ward")))) then
        v67.Done = p65 > 1.05;
        v67.Scale = p65 < 0.06 and 0.5 + 0.55 * math.clamp(p65 / 0.06, 0, 1) or 1.05 + -0.10000000000000009 * math.clamp((p65 - 0.06) / 0.08, 0, 1);
        v67.X = p65 < 0.2 and (math.sin(p65 * 60) * 0.12 * (1 - p65 / 0.2) or 0) or 0;
        v67.Y = (1 - (1 - math.clamp(p65 / 1.05, 0, 1)) ^ 3) * 0.56;

        if p65 > 0.72 then
            v67.Alpha = 1 - math.clamp((p65 - 0.72) / 0.33, 0, 1);

            return v67;
        end;
    else
        if p64 == "Dodge" or p64 == "Slip" then
            v67.Done = p65 > 0.8;
            v67.X = p66 * ((1 - (1 - math.clamp(p65 / 0.8, 0, 1)) ^ 2) * 0.94 - 0.42);
            v67.Y = (1 - (1 - math.clamp(p65 / 0.8, 0, 1)) ^ 3) * 0.14;

            if p65 < 0.05 then
                v67.Alpha = p65 / 0.05;
            elseif p65 > 0.45 then
                v67.Alpha = 1 - math.clamp((p65 - 0.45) / 0.35, 0, 1);
            end;

            v67.Trail = math.max(0, 1 - p65 / 0.3);

            return v67;
        end;

        if p64 == "Miss" then
            v67.Done = p65 > 0.95;
            v67.Scale = p65 < 0.06 and 0.6 + 0.45000000000000007 * math.clamp(p65 / 0.06, 0, 1) or 1.05 + -0.050000000000000044 * math.clamp((p65 - 0.06) / 0.1, 0, 1);
            v67.Y = (1 - (1 - math.clamp(p65 / 0.2, 0, 1)) ^ 3) * 0.28 - math.clamp((p65 - 0.2) / 0.75, 0, 1) ^ 2 * 0.22;
            v67.X = p66 * (1 - (1 - math.clamp(p65 / 0.95, 0, 1)) ^ 3) * 0.18;
            v67.Rotation = -p66 * 9 * (1 - (1 - math.clamp(p65 / 0.95, 0, 1)) ^ 3);

            if p65 > 0.5 then
                v67.Alpha = 1 - math.clamp((p65 - 0.5) / 0.45, 0, 1);

                return v67;
            end;
        elseif p64 == "Heal" or p64 == "ManaGain" then
            v67.Done = p65 > 1.2;
            v67.Scale = p65 < 0.12 and 0.6 + 0.45000000000000007 * math.clamp(p65 / 0.12, 0, 1) or 1.05 + -0.050000000000000044 * math.clamp((p65 - 0.12) / 0.1, 0, 1);
            v67.Y = (1 - (1 - math.clamp(p65 / 1.2, 0, 1)) ^ 2) * 1.17;
            v67.GlowAlpha = math.max(0, 0.9 - p65);

            if p65 > 0.85 then
                v67.Alpha = 1 - math.clamp((p65 - 0.85) / 0.35, 0, 1);

                return v67;
            end;
        elseif p64 == "Bleed" or (p64 == "Drain" or p64 == "ManaLoss") then
            v67.Done = p65 > 1.1;
            v67.Scale = p65 < 0.08 and 0.5 + 0.6000000000000001 * math.clamp(p65 / 0.08, 0, 1) or 1.1 + -0.10000000000000009 * math.clamp((p65 - 0.08) / 0.08, 0, 1);
            v67.Y = (1 - (1 - math.clamp(p65 / 0.15, 0, 1)) ^ 3) * 0.23 - math.clamp((p65 - 0.15) / 0.95, 0, 1) ^ 2 * 0.61;

            if p65 > 0.75 then
                v67.Alpha = 1 - math.clamp((p65 - 0.75) / 0.35, 0, 1);

                return v67;
            end;
        elseif p64 == "Poison" or (p64 == "Fire" or p64 == "Burn") then
            v67.Done = p65 > 1.3;
            v67.Scale = p65 < 0.1 and 0.5 + 0.55 * math.clamp(p65 / 0.1, 0, 1) or 1.05 + -0.050000000000000044 * math.clamp((p65 - 0.1) / 0.1, 0, 1);
            v67.Y = (1 - (1 - math.clamp(p65 / 1.3, 0, 1)) ^ 2) * 0.94;
            v67.X = math.sin(p65 * 7) * 0.12;
            v67.GlowAlpha = math.max(0, 1 - p65) * 0.5;

            if p65 > 0.9 then
                v67.Alpha = 1 - math.clamp((p65 - 0.9) / 0.4, 0, 1);

                return v67;
            end;
        elseif p64 == "Rot" then
            v67.Done = p65 > 1.35;
            v67.Scale = p65 < 0.1 and 0.5 + 0.5800000000000001 * math.clamp(p65 / 0.1, 0, 1) or 1.08 + -0.08000000000000007 * math.clamp((p65 - 0.1) / 0.12, 0, 1);
            v67.Y = (1 - (1 - math.clamp(p65 / 0.3, 0, 1)) ^ 3) * 0.35 - math.clamp((p65 - 0.3) / 1.05, 0, 1) ^ 1.6 * 0.3;
            v67.X = math.sin(p65 * 5) * 0.08;
            v67.GlowAlpha = math.max(0, 1 - p65 / 1.1) * 0.45;

            if p65 > 0.95 then
                v67.Alpha = 1 - math.clamp((p65 - 0.95) / 0.4, 0, 1);

                return v67;
            end;
        else
            v67.Done = p65 > 1.15;
            v67.Y = (1 - (1 - math.clamp(p65 / 1.15, 0, 1)) ^ 3) * 0.94;

            if p65 > 0.8 then
                v67.Alpha = 1 - math.clamp((p65 - 0.8) / 0.35, 0, 1);
            end;
        end;
    end;

    return v67;
end;

function u3.DamageKind(p68, p69, p70) -- Line: 770
    -- upvalues: u56 (copy)
    return p69 == "Dodge" and "Dodge" or (p69 == "Slip" and "Slip" or (p69 == "Miss" and "Miss" or (p70 and "Block" or (p69 == "NOTREAL" and "Rainbow" or (not u56[p69] and "Hit" or p69)))));
end;

function u3.DamageText(p71, p72, p73) -- Line: 787
    if p72 == "Dodge" then
        return "DODGE";
    end;

    if p72 == "Slip" then
        return "SLIP";
    end;

    if p72 == "Parry" then
        return "PARRY";
    end;

    if p72 == "Ward" then
        return "WARDED";
    end;

    if p72 == "Miss" then
        return "MISS";
    end;

    local v74 = math.abs(p73 or 0) * 10;
    local v75 = math.round(v74) / 10;
    local v76;

    if v75 % 1 == 0 then
        local math_floor_ret = math.floor(v75);
        v76 = tostring(math_floor_ret) or string.format("%.1f", v75);
    else
        v76 = string.format("%.1f", v75);
    end;

    if p72 == "Heal" or p72 == "ManaGain" then
        return "+" .. v76;
    end;

    if p72 == "ManaLoss" then
        return "-" .. v76;
    end;

    return v76;
end;

function u3.TextRatio(p77, u78, u79) -- Line: 809
    -- upvalues: TextService (copy)
    p77.TextRatios = p77.TextRatios or {};

    if p77.TextRatios[u78] then
        return p77.TextRatios[u78];
    end;

    local v80 = #u78 * 0.55;
    local success, result = pcall(function() -- Line: 815
        -- upvalues: u78 (copy), u79 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u78;
        GetTextBoundsParams.Font = u79;
        GetTextBoundsParams.Size = 100;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);

    if success and result.Y > 0 then
        v80 = result.X / result.Y * 1.04;
    end;

    p77.TextRatios[u78] = v80;

    return v80;
end;

function u3.DamageIndicator(p81, p82, p83, p84, p85, p86, p87, p88) -- Line: 829
    -- upvalues: SettingsData (copy), LocalPlayer (copy), u56 (copy), ReplicatedStorage (copy)
    if p82 then
        p84 = p82:FindFirstChild("Head") or (p81:OverheadAnchor(p82:FindFirstChild("HumanoidRootPart")) or p84);
    end;

    if not (p84 and (p83 ~= nil or (p85 == "Dodge" or p85 == "Slip"))) then
        return;
    end;

    local v89 = p81:DamageKind(p85, p86);
    local v90 = p82 or p84;
    p81.LifestealNumbers = p81.LifestealNumbers or {};
    local v91;

    if p88 then
        v91 = p81.LifestealNumbers[v90];
    else
        v91 = p88;
    end;

    if v91 and (v91.Entry.Gui.Parent and (os.clock() - v91.Last < 0.25 and SettingsData.Get(LocalPlayer, "Numbers") ~= "Off")) then
        v91.Total = v91.Total + p83;
        v91.Last = os.clock();
        local Amount = v91.Entry.Gui.Root.Content.Amount;
        Amount.Text = p81:DamageText(v89, v91.Total);
        Amount.Fit.AspectRatio = p81:TextRatio(Amount.Text, Amount.FontFace);

        return;
    end;

    p81:DamageCue(p82, v89, p87);

    if SettingsData.Get(LocalPlayer, "Numbers") == "Off" then
        return;
    end;

    local v92 = u56[v89];
    local DamageIndicator = ReplicatedStorage.Storage.UI.DamageIndicator;
    local v93 = p81:DamageText(v89, p83);
    local v94 = p81:TextRatio(v93, DamageIndicator.Root.Content.Amount.FontFace);
    local os_clock_ret = os.clock();
    local v95 = p82 or p84;
    p81.DamageStacks = p81.DamageStacks or {};
    local v96 = p81.DamageStacks[v95];

    if not v96 then
        v96 = {};
        p81.DamageStacks[v95] = v96;
    end;

    local v97 = v96[#v96];
    local v98;

    if (v89 == "Hit" or v89 == "Magic") and v97 ~= nil then
        v98 = os_clock_ret - v97.Spawn < 0.2;
    else
        v98 = false;
    end;

    local v99 = p84.Name == "Head" and p84.Position or p84.Position + Vector3.new(0, 1.5, 0);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v100 = workspace_CurrentCamera:WorldToViewportPoint(v99).X >= workspace_CurrentCamera.ViewportSize.X / 2 and 1 or -1;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "DamageNumber";
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v99;
    local v101 = DamageIndicator:Clone();
    local Root = v101.Root;
    local Content = Root.Content;
    local Amount = Content.Amount;
    Amount.Text = v93;
    Amount.Fit.AspectRatio = v94;
    Amount.UIGradient.Color = v92.Colors;
    Amount.UIStroke.Color = v92.Stroke;
    Amount.TextTransparency = 1;
    Amount.UIStroke.Transparency = 1;
    Content.Icon.Visible = v92.Icon ~= nil;

    if v92.Icon then
        Content.Icon.Image = v92.Icon;
    end;

    Content.Icon.ImageTransparency = 1;
    Root.Glow.ImageColor3 = v92.Glow or Color3.new(1, 1, 1);
    Root.Ghost1.Visible = v89 == "Dodge" and true or v89 == "Slip";
    Root.Ghost2.Visible = v89 == "Dodge" and true or v89 == "Slip";
    local v102 = v92.Height * (v98 and 0.8 or 1);
    v101.Size = UDim2.new(v102 * 5.2, 0, v102 * 2.6, 0);
    v101.Adornee = Attachment;
    v101.Parent = Attachment;
    local v103 = {
        Gui = v101,
        Attach = Attachment,
        Kind = v89,
        Style = v92,
        Spawn = os_clock_ret,
        Dir = v100,
        Line = v98 and 0.76 or v92.Line,
        Offset = v98 and (#v96 % 2 == 0 and 0.4 or -0.4) or 0,
        Stack = v96,
        Key = v95
    };
    table.insert(v96, v103);

    if p88 then
        p81.LifestealNumbers[v90] = {
            Entry = v103,
            Total = p83,
            Last = os_clock_ret
        };
    end;

    p81.ActiveDamage = p81.ActiveDamage or {};
    table.insert(p81.ActiveDamage, v103);
    p81:UpdateDamage(v103, os_clock_ret);
    p81:StartDamageLoop();
end;

function u3.UpdateDamage(p104, p105, p106) -- Line: 921
    -- upvalues: damageMotion (copy)
    local Gui = p105.Gui;
    local v107 = damageMotion(p105.Kind, p106 - p105.Spawn, p105.Dir);

    if v107.Done or not Gui.Parent then
        return false;
    end;

    local Stack = p105.Stack;
    local v108 = 0;
    local v109 = 0;
    local v110 = 1;

    for i = (table.find(Stack, p105) or #Stack) + 1, #Stack do
        local v111 = Stack[i];
        v108 = v108 + v111.Line * (1 - (1 - math.clamp((p106 - v111.Spawn) / 0.12, 0, 1)) ^ 2);
        v109 = v109 + 1;
        local v112;

        if v109 == 3 then
            v110 = 1 - (1 - (1 - math.clamp((p106 - v111.Spawn) / 0.15, 0, 1)) ^ 2);
            v112 = i;
        else
            v112 = i;
        end;
    end;

    if v110 <= 0.01 then
        return false;
    end;

    local Root = Gui.Root;
    local Amount = Root.Content.Amount;
    local math_clamp_ret = math.clamp(v107.Alpha * v110, 0, 1);
    Gui.StudsOffset = Vector3.new(v107.X + p105.Offset, v107.Y + v108, 0);
    Root.Pop.Scale = v107.Scale;
    Root.Rotation = v107.Rotation;
    Amount.UIGradient.Enabled = not v107.Flash;
    Amount.TextTransparency = 1 - math_clamp_ret;
    Amount.UIStroke.Transparency = 1 - math_clamp_ret;
    Amount.UIStroke.Thickness = math.clamp(Gui.AbsoluteSize.Y * 0.022, 1, 6);
    Root.Content.Icon.ImageTransparency = 1 - math_clamp_ret;
    Root.Glow.ImageTransparency = 1 - v107.GlowAlpha * math_clamp_ret * (p105.Style.GlowOpacity or 0);
    Root.Mark.ImageTransparency = p105.Style.Mark and (1 - v107.MarkAlpha * math_clamp_ret or 1) or 1;
    Root.Mark.Size = UDim2.fromScale(1, 0.85 * v107.MarkScale);

    if p105.Kind == "Dodge" or p105.Kind == "Slip" then
        Root.Ghost1.Position = UDim2.fromScale(0.5 - p105.Dir * 0.09 * v107.Trail, 0.5);
        Root.Ghost2.Position = UDim2.fromScale(0.5 - p105.Dir * 0.17 * v107.Trail, 0.5);
        Root.Ghost1.TextTransparency = 1 - 0.35 * v107.Trail * math_clamp_ret;
        Root.Ghost2.TextTransparency = 1 - 0.15 * v107.Trail * math_clamp_ret;
    end;

    return true;
end;

function u3.StartDamageLoop(u113) -- Line: 966
    -- upvalues: RunService (copy)
    if u113.DamageLoop then
        return;
    end;

    u113.DamageLoop = RunService.RenderStepped:Connect(function() -- Line: 970
        -- upvalues: u113 (copy)
        local os_clock_ret = os.clock();

        for i = #u113.ActiveDamage, 1, -1 do
            local v114 = u113.ActiveDamage[i];
            local v115;

            if u113:UpdateDamage(v114, os_clock_ret) then
                v115 = i;
            else
                table.remove(u113.ActiveDamage, i);
                local table_find_ret = table.find(v114.Stack, v114);

                if table_find_ret then
                    table.remove(v114.Stack, table_find_ret);
                end;

                if #v114.Stack == 0 and u113.DamageStacks[v114.Key] == v114.Stack then
                    u113.DamageStacks[v114.Key] = nil;
                end;

                v114.Attach:Destroy();
                v115 = i;
            end;
        end;

        if #u113.ActiveDamage == 0 then
            u113.DamageLoop:Disconnect();
            u113.DamageLoop = nil;
        end;
    end);
end;

function u3.BodyPart(p116, p117) -- Line: 993
    if p117 then
        p117 = p117:FindFirstChild("Torso") or p117:FindFirstChild("UpperTorso") or (p117:FindFirstChild("MainBody") or p117:FindFirstChild("HumanoidRootPart"));
    end;

    return p117;
end;

function u3.AttackDirection(p118, p119, p120) -- Line: 997
    local v121 = p118:BodyPart(p119);
    local v122 = p118:BodyPart(p120);
    local v123;

    if v121 and v122 then
        v123 = (v121.Position - v122.Position) * Vector3.new(1, 0, 1);
    else
        v123 = nil;
    end;

    if not v123 or v123.Magnitude < 0.01 then
        v123 = workspace.CurrentCamera.CFrame.RightVector * Vector3.new(1, 0, 1);
    end;

    return v123.Unit;
end;

function u3.ScreenAngle(p124, p125, p126) -- Line: 1010
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v127 = workspace_CurrentCamera:WorldToViewportPoint(p125);
    local v128 = workspace_CurrentCamera:WorldToViewportPoint(p126);
    local math_atan2_ret = math.atan2(v128.Y - v127.Y, v128.X - v127.X);

    return math.deg(math_atan2_ret);
end;

function u3.PlaceEffect(p129, p130, p131, p132) -- Line: 1017
    local v133 = p130:Clone();

    if v133:IsA("BasePart") then
        v133.Anchored = true;
        v133.CFrame = p132;
        v133.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    else
        v133.Parent = p131;
        v133.WorldCFrame = p132;
    end;

    game.Debris:AddItem(v133, v133:GetAttribute("Lifetime") or 2);

    return v133;
end;

function u3.AimEffect(p134, p135, p136, p137) -- Line: 1031
    -- upvalues: Random_new_ret (copy)
    local v138 = p134:ScreenAngle(p136 - p137, p136);

    for _, child in ipairs(p135:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            local Attribute = child:GetAttribute("Aim");

            if Attribute == "Away" then
                child.Rotation = NumberRange.new(v138 + 20);
            elseif Attribute == "AwayWide" then
                child.Rotation = NumberRange.new(v138 + 20 + Random_new_ret:NextNumber(-45, 45));
            elseif Attribute == "Toward" or Attribute == "Through" then
                local v139 = child:GetAttribute("Lift") or 0;
                local math_rad_ret = math.rad(v138);
                local v140 = math.cos(math_rad_ret) >= 0;
                child.Rotation = NumberRange.new(v138 + (child:GetAttribute("AimOffset") or 0) + (v140 and v139 and v139 or -v139));
            end;
        end;
    end;
end;

function u3.LinkInk(p141, p142) -- Line: 1049
    -- upvalues: Random_new_ret (copy)
    for _, descendant in ipairs(p142:GetDescendants()) do
        local v143 = descendant:IsA("ParticleEmitter") and descendant:GetAttribute("InkOf");

        if v143 then
            v143 = descendant.Parent:FindFirstChild(v143);
        end;

        if v143 and v143:IsA("ParticleEmitter") then
            local Rotation = v143.Rotation;
            local v144 = Rotation.Min + Random_new_ret:NextNumber() * (Rotation.Max - Rotation.Min);
            v143.Rotation = NumberRange.new(v144);
            descendant.Rotation = NumberRange.new(v144);
        end;
    end;
end;

function u3.PrepareSound(p145, p146, p147) -- Line: 1062
    local v148 = p146:Clone();
    local Attribute = p146:GetAttribute("PitchVariance");

    if Attribute then
        v148.PlaybackSpeed = p146.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
    end;

    v148.TimePosition = p146:GetAttribute("StartAt") or 0;
    v148.Parent = p147;

    return v148;
end;

function u3.PlaySound(p149, p150, p151) -- Line: 1073
    -- upvalues: FX (copy)
    local v152 = FX.Sounds:FindFirstChild(p150);

    if not (v152 and p151) then
        return;
    end;

    local v153 = p149:PrepareSound(v152, p151);
    v153:Play();
    game.Debris:AddItem(v153, (math.max(3, v153.TimeLength / v153.PlaybackSpeed + 0.5)));
end;

function u3.PlaySkillSound(p154, p155, p156) -- Line: 1081
    if p155 and (p155:IsA("Sound") and (p156 and p156.Parent)) then
        local v157 = p154:PrepareSound(p155, p156);
        v157:Play();
        game.Debris:AddItem(v157, (math.max(3, v157.TimeLength / v157.PlaybackSpeed + 0.5)));

        return v157;
    end;
end;

function u3.PlaySoundSet(u158, p159, u160) -- Line: 1089
    -- upvalues: GameSpeed (copy)
    if not p159 then
        return;
    end;

    for _, child in ipairs(p159:GetChildren()) do
        if child:IsA("Sound") then
            GameSpeed.Delay(child:GetAttribute("Delay") or 0, function() -- Line: 1093
                -- upvalues: u158 (copy), child (copy), u160 (copy)
                u158:PlaySkillSound(child, u160);
            end);
        end;
    end;
end;

function u3.PlayOnBeat(u161, u162, u163, p164) -- Line: 1100
    -- upvalues: GameSpeed (copy)
    if not (u162 and u162:IsA("Sound")) then
        return;
    end;

    local Attribute = u162:GetAttribute("Lead");

    if not Attribute then
        GameSpeed.Delay(p164 or 0, function() -- Line: 1104
            -- upvalues: u161 (copy), u162 (copy), u163 (copy)
            u161:PlaySkillSound(u162, u163);
        end);

        return;
    end;

    local u165 = GameSpeed.Time(p164 or 0) - Attribute;
    task.delay(math.max(0, u165), function() -- Line: 1110
        -- upvalues: u163 (copy), u161 (copy), u162 (copy), u165 (copy)
        if not (u163 and u163.Parent) then
            return;
        end;

        local v166 = u161:PrepareSound(u162, u163);
        v166.TimePosition = v166.TimePosition + math.max(0, -u165);
        v166:Play();
        game.Debris:AddItem(v166, (math.max(3, v166.TimeLength / v166.PlaybackSpeed + 0.5)));
    end);
end;

function u3.PlaySoundOnBeat(p167, p168, p169, p170) -- Line: 1119
    -- upvalues: FX (copy)
    p167:PlayOnBeat(FX.Sounds:FindFirstChild(p168), p169, p170);
end;

local u171 = {
    Bleed = "ApplyBleed",
    Poison = "ApplyPoison",
    Rot = "ApplyRot",
    Blighted = "ApplyBlight",
    Sundered = "ApplySunder",
    Vulnerable = "ApplyVulnerable",
    Weakness = "ApplyWeakness",
    Chilled = "ApplyChill",
    Rooted = "ApplyRoot",
    Guard = "GuardBrace",
    Frenzy = "FrenzyEnrage",
    Scorched = "ApplyScorch",
    Soulburn = "ApplyScorch",
    Burning = "ApplyScorch",
    Witchflame = "ApplyScorch",
    HolyFlame = "ApplyScorch",
    Witchburn = "ApplyWitchburn",
    Brambled = "ApplyRoot",
    Honeyed = "ApplyPoison",
    Shocked = "ApplyShock"
};
local u172 = {
    Stealth = true,
    Frozen = true,
    ArcaneCharge = true,
    Dazed = true
};
local u173 = {
    Heal = "HealChime",
    ManaGain = "ManaChime",
    Miss = "Whiff"
};
local u174 = {
    ["War Cry"] = true,
    Peak = true,
    Riposte = true,
    ["Last Stand"] = true,
    Oathkeeper = true,
    Grudge = true,
    Adrenaline = true,
    ["Red Tide"] = true,
    Survivalist = true,
    Unseen = true,
    ["Shake It Off"] = true,
    Overtime = true,
    Fade = true,
    Ambush = true,
    Grit = true,
    ["Drake\'s Fury"] = true,
    ["Taste of Blood"] = true,
    ["Keen Eye"] = true,
    ["Rot Immune"] = true,
    ["Hair Trigger"] = true,
    Crescent = true
};

function u3.CueStamp(p175, p176, p177, p178) -- Line: 1171
    -- upvalues: GameSpeed (copy)
    if p176 == nil then
        return false;
    end;

    p175.CueTimes = p175.CueTimes or setmetatable({}, {
        __mode = "k"
    });
    local v179 = p175.CueTimes[p176];

    if not v179 then
        v179 = {};
        p175.CueTimes[p176] = v179;
    end;

    local v180 = GameSpeed.Clock();

    if p178 and (v179[p177] and v180 - v179[p177] < p178) then
        return false;
    end;

    v179[p177] = v180;

    return true;
end;

function u3.CueRecent(p181, p182, p183, p184) -- Line: 1187
    -- upvalues: GameSpeed (copy)
    local v185 = p181.CueTimes and p181.CueTimes[p182];
    local v186;

    if v185 == nil or v185[p183] == nil then
        v186 = false;
    else
        v186 = GameSpeed.Clock() - v185[p183] < p184;
    end;

    return v186;
end;

function u3.PlayCue(p187, p188, p189, p190, p191) -- Line: 1192
    -- upvalues: FX (copy)
    local v192 = FX.Sounds:FindFirstChild(p188);
    local v193 = p187:BodyPart(p189);

    if not (v192 and (v193 and not p187:CueRecent(p189, "Quiet" .. p188, 1))) then
        return false;
    end;

    if not (p187:CueStamp(p189, p188, p190 or 0.12) and (not p191 or p187:CueStamp(p187, p188, p191))) then
        return false;
    end;

    p187:PlayOnBeat(v192, v193, v192:GetAttribute("Delay") or 0);

    return true;
end;

function u3.PlaySting(p194, p195) -- Line: 1205
    -- upvalues: FX (copy)
    local v196 = FX.Sounds:FindFirstChild(p195);

    if not (v196 and p194:CueStamp(p194, p195, 1)) then
        return;
    end;

    local v197 = v196:Clone();
    v197.Parent = game:GetService("SoundService");
    v197:Play();
    game.Debris:AddItem(v197, (math.max(4, v197.TimeLength / v197.PlaybackSpeed + 0.5)));
end;

function u3.SoundCovers(p198, p199, p200) -- Line: 1214
    for _, v in ipairs({ p198:BodyPart(p199) or false, p199:FindFirstChild("HumanoidRootPart") or false }) do
        if v then
            for _, child in ipairs(v:GetChildren()) do
                if child:IsA("Sound") and (child.IsPlaying and child:GetAttribute("Covers") == p200) then
                    return true;
                end;
            end;
        end;
    end;

    return false;
end;

function u3.DamageCue(p201, p202, p203, p204) -- Line: 1227
    -- upvalues: u173 (copy)
    local v205 = u173[p203];

    if not (v205 and (p202 and not p204)) then
        return;
    end;

    if p203 == "Heal" and p202:GetAttribute("Enemy") or p203 == "ManaGain" and p201:SoundCovers(p202, v205) then
        return;
    end;

    local v206 = p203 == "Miss";

    if not v206 and p201:CueRecent(p202, "Chime", 0.15) then
        return;
    end;

    if p201:PlayCue(v205, p202, v206 and 0.1 or 0.4, not v206 and 0.15 or nil) and not v206 then
        p201:CueStamp(p202, "Chime");
        p201:CueStamp(p202, "Covered");
    end;
end;

function u3.StatusCue(p207, p208, p209, p210) -- Line: 1239
    -- upvalues: u172 (copy), u171 (copy), LocalPlayer (copy), ReplicatedStorage (copy)
    if u172[p209] then
        p207:CueStamp(p208, "Apply");
        p207:CueStamp(p208, "Covered");

        return;
    end;

    local v211 = u171[p209];

    if not v211 or (p210 or p207:CueRecent(p208, "Apply", 0.15)) then
        return;
    end;

    if p209 == "Guard" and p208 == LocalPlayer.Character then
        local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
        local v212;

        if GameFolder then
            v212 = GameFolder:GetAttribute("TimedOut");
        else
            v212 = GameFolder;
        end;

        if v212 and v212 == GameFolder:GetAttribute("Turn") then
            return;
        end;
    end;

    if p207:PlayCue(v211, p208, 0.35, 0.08) then
        p207:CueStamp(p208, "Apply");
    end;
end;

function u3.ProcCue(p213, p214, p215) -- Line: 1259
    -- upvalues: u174 (copy)
    if u174[p215] and not p213:CueRecent(p214, "Covered", 0.25) then
        p213:PlayCue(p215 == "Peak" and "FlowPeak" or "ProcAccent", p214, 0.3);
    end;
end;

function u3.Revived(p216, p217) -- Line: 1265
    p216:CueStamp(p217, "QuietHealChime");
    p216:PlayCue("ReviveSting", p217, 0.5);
end;

function u3.PlayRandomSound(p218, p219, p220) -- Line: 1270
    -- upvalues: Random_new_ret (copy)
    local v221 = p219 and p219:GetChildren() or {};

    if #v221 > 0 then
        p218:PlaySkillSound(v221[Random_new_ret:NextInteger(1, #v221)], p220);
    end;
end;

local function releaseHitStops() -- Line: 1277
    -- upvalues: u2 (copy)
    local os_clock_ret = os.clock();
    local v222 = nil;

    for i, v in pairs(u2) do
        if v.Until <= os_clock_ret or not i.IsPlaying then
            u2[i] = nil;

            if i.IsPlaying and i.Speed == 0 then
                i:AdjustSpeed(v.Speed);
            end;
        else
            v222 = math.min(v222 or (1 / 0), v.Until - os_clock_ret);
        end;
    end;

    return v222;
end;

function u3.HitStop(p223, p224, p225) -- Line: 1293
    -- upvalues: GameSpeed (copy), releaseHitStops (copy), u2 (copy)
    local v226 = tonumber(GameSpeed.Impact(p225)) or 0;

    if v226 <= 0 then
        return;
    end;

    local v227 = os.clock() + v226;
    task.delay(v226, function() -- Line: 1297
        -- upvalues: releaseHitStops (ref)
        local v228 = releaseHitStops();

        if v228 then
            task.delay(v228 + 0.01, releaseHitStops);
        end;
    end);

    for _, v in ipairs(p224) do
        local v229;

        if typeof(v) == "Instance" then
            v229 = v:FindFirstChildOfClass("Humanoid") or v:FindFirstChildOfClass("AnimationController");
        else
            v229 = false;
        end;

        if v229 then
            v229 = v229:FindFirstChildOfClass("Animator");
        end;

        if v229 then
            for _, v2 in ipairs(v229:GetPlayingAnimationTracks()) do
                local v230 = u2[v2];

                if v230 then
                    v230.Until = math.max(v230.Until, v227);
                elseif v2.Speed ~= 0 then
                    u2[v2] = {
                        Until = v227,
                        Speed = v2.Speed
                    };
                    v2:AdjustSpeed(0);
                end;
            end;
        end;
    end;
end;

function u3.SlashHit(p231, p232, p233, p234, p235, p236) -- Line: 1320
    -- upvalues: FX (copy)
    local v237 = p231:BodyPart(p232);

    if not v237 then
        return;
    end;

    local Combat = FX.Combat;
    local v238 = p231:AttackDirection(p232, p235);
    local Position = v237.Position;
    local v239;

    if p236 == "Punch" then
        v239 = Combat:FindFirstChild("BluntHit");
    else
        v239 = false;
    end;

    local v240;

    if p236 == "Blunt" or p236 == "BluntHeavy" then
        v240 = Combat:FindFirstChild(p236);
    else
        v240 = false;
    end;

    if p234 then
        p231:PlaySound("BlockClank", v237);
        local v241 = Position - v238 * (Combat.Block:GetAttribute("Offset") or 1);
        local v242 = p231:PlaceEffect(Combat.Block, workspace.Terrain, CFrame.lookAt(v241, v241 - v238));
        p231:AimEffect(v242, Position, v238);
        p231:TriggerEmitters(v242);

        return;
    end;

    if v240 or v239 then
        p231:PlaySound(p236 == "BluntHeavy" and "BluntSlam" or "BluntThud", v237);

        if p233 then
            p231:PlaySound("BluntCrack", v237);
        end;
    elseif p236 == "Holy" or p236 == "Arrow" then
        p231:PlaySound(p236 == "Holy" and "HolyStrike" or "ArrowThud", v237);

        if p236 == "Holy" and (p235 and p235:GetAttribute("Class") == "Priest") then
            p231:PlaySound("HolyThump", v237);
        end;

        if p233 then
            p231:PlaySound("CritHit", v237);
        end;
    elseif p236 ~= "Quiet" then
        if p236 == "Shot" or p236 == "Shock" then
            if p233 then
                p231:PlaySound("CritHit", v237);
            end;
        else
            p231:PlaySound(p233 and "CritHit" or "BaseHit", v237);
        end;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + v238);

    if p236 ~= "Shot" then
        local v243 = p231:PlaceEffect(v240 or (v239 or Combat.Hit), workspace.Terrain, CFrame_lookAt_ret);
        p231:AimEffect(v243, Position, v238);
        p231:TriggerEmitters(v243);
    end;

    local v244;

    if v240 then
        v244 = Combat:FindFirstChild(v240:GetAttribute("Ground") or "");
    else
        v244 = v240;
    end;

    if v244 then
        local v245 = p232:FindFirstChild("HumanoidRootPart") or v237;
        p231:TriggerEmitters(p231:PlaceEffect(v244, workspace.Terrain, p231:GroundCFrame(v245)));
    end;

    if v240 and not p233 then
        local Attribute = v240:GetAttribute("HitStop");

        if Attribute then
            p231:HitStop({ p232, p235 }, Attribute);
        end;

        local Attribute2 = v240:GetAttribute("ShakeMagnitude");

        if Attribute2 then
            p231:CameraShake(Attribute2, v240:GetAttribute("ShakeDuration") or 0.25);
        end;
    end;

    if p233 then
        local v246 = v240 and Combat:FindFirstChild("BluntCrit") or Combat.Crit;
        local v247 = p231:PlaceEffect(v246, workspace.Terrain, CFrame_lookAt_ret);
        p231:AimEffect(v247, Position, v238);
        p231:TriggerEmitters(v247);
        p231:HitStop({ p232, p235 }, v246:GetAttribute("HitStop") or 0.07);
        p231:CameraShake(v246:GetAttribute("ShakeMagnitude") or 0.6, v246:GetAttribute("ShakeDuration") or 0.3);
        p231:ImpactFrame(Combat.CritCorrection);
    end;
end;

function u3.Afterimage(p248, p249, p250) -- Line: 1396
    -- upvalues: FX (copy), TweenService (copy), GameSpeed (copy)
    local Dodge = FX.Combat.Dodge;
    local v251 = p250 or (Dodge:GetAttribute("GhostColor") or Color3.fromRGB(150, 165, 195));
    local v252 = Dodge:GetAttribute("GhostTransparency") or 0.55;
    local v253 = Dodge:GetAttribute("GhostFade") or 0.35;
    local Model = Instance.new("Model");
    Model.Name = "Afterimage";

    for _, descendant in ipairs(p249:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and descendant.Transparency < 0.95) then
            local v254 = descendant:Clone();

            if v254 then
                for _, child in ipairs(v254:GetChildren()) do
                    if not child:IsA("DataModelMesh") then
                        child:Destroy();
                    end;
                end;

                if v254:IsA("MeshPart") then
                    v254.TextureID = "";
                end;

                v254.Anchored = true;
                v254.CanCollide = false;
                v254.CanQuery = false;
                v254.CanTouch = false;
                v254.CastShadow = false;
                v254.Material = Enum.Material.SmoothPlastic;
                v254.Color = v251;
                v254.Transparency = v252;
                v254.CFrame = descendant.CFrame;
                v254.Parent = Model;
            end;
        end;
    end;

    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    for _, child in ipairs(Model:GetChildren()) do
        TweenService:Create(child, GameSpeed.TweenInfo(v253, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1
        }):Play();
    end;

    game.Debris:AddItem(Model, v253 + 0.1);
end;

function u3.DodgeEffect(u255, u256, p257) -- Line: 1437
    -- upvalues: FX (copy), GameSpeed (copy)
    local v258 = u255:BodyPart(u256);
    local v259;

    if u256 then
        v259 = u256:FindFirstChild("HumanoidRootPart");
    else
        v259 = u256;
    end;

    if not (v258 and v259) then
        return;
    end;

    if u256:GetAttribute("Race") == "Vespertil" and (u256:GetAttribute("RaceVariant") == "Royal" and (u255.BatDodge and u255:BatDodge(u256, p257))) then
        return;
    end;

    local Combat = FX.Combat;
    local v260 = u255:AttackDirection(u256, p257);
    u255:PlaySound("Dodge", v258);
    local v261 = u255:PlaceEffect(Combat.Dodge, workspace.Terrain, CFrame.new(v258.Position));
    u255:AimEffect(v261, v258.Position, v260);
    u255:TriggerEmitters(v261);
    u255:TriggerEmitters((u255:PlaceEffect(Combat.DodgeDust, workspace.Terrain, CFrame.new(v259.Position) * Combat.DodgeDust.CFrame)));
    u255:Afterimage(u256);
    GameSpeed.Delay(0.07, function() -- Line: 1456
        -- upvalues: u256 (copy), u255 (copy)
        if u256.Parent then
            u255:Afterimage(u256);
        end;
    end);
end;

function u3.Strike(u262, u263, p264) -- Line: 1463
    -- upvalues: FX (copy), GameSpeed (copy)
    local u265;

    if u263 then
        u265 = u263:FindFirstChild("HumanoidRootPart");
    else
        u265 = u263;
    end;

    local u266 = FX.Skills.Strike:FindFirstChild(p264 or "Slash");

    if not (u265 and u266) then
        return;
    end;

    GameSpeed.Delay(u266:GetAttribute("Delay") or 0, function() -- Line: 1468
        -- upvalues: u265 (copy), u262 (copy), u266 (copy), u263 (copy)
        if not u265.Parent then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v267 = workspace_CurrentCamera:WorldToViewportPoint(u265.Position);

        if workspace_CurrentCamera:WorldToViewportPoint(u265.Position + u265.CFrame.LookVector).X >= v267.X then
            u262:PlaySkillPart(u266, u263);

            return;
        end;

        local v268 = u266:Clone();

        for _, descendant in v268:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                local v269 = descendant:GetAttribute("FlipTurn") or 180;
                descendant.Rotation = NumberRange.new(descendant.Rotation.Min + v269, descendant.Rotation.Max + v269);
            end;
        end;

        u262:PlaySkillPart(v268, u263);
        v268:Destroy();
    end);
end;

function u3.GroundCFrame(p270, p271, p272) -- Line: 1489
    local table_clone_ret = table.clone(p272 or {});

    for _, v in { "Enemies", "Players" } do
        local v273 = workspace:FindFirstChild(v);

        if v273 then
            table.insert(table_clone_ret, v273);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
    local v274 = workspace:Raycast(p271.Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v275 = p271.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v276 = v275.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v275;
    local Vector3_new_ret = Vector3.new(p271.Position.X, (v274 and v274.Position.Y or p271.Position.Y - 3) + 0.08, p271.Position.Z);

    return CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v276.Unit);
end;

function u3.SkillEffect(u277, p278, u279, u280, p281) -- Line: 1510
    -- upvalues: FX (copy), GameSpeed (copy)
    local v282 = u277.SkillHooks and u277.SkillHooks[p278];

    if v282 and u279 then
        task.spawn(v282, u277, u279, u280, p281);
    end;

    local v283 = FX.Skills:FindFirstChild(p278);

    if v283 and p281 then
        v283 = v283:FindFirstChild(p281);
    end;

    local v284;

    if u279 then
        v284 = u279:FindFirstChild("HumanoidRootPart");
    else
        v284 = u279;
    end;

    if not (v283 and v284) then
        return;
    end;

    local u285 = { u279 };

    if u280 then
        table.insert(u285, u280);
    end;

    for _, child in ipairs(v283:GetChildren()) do
        if child:IsA("Attachment") or child:IsA("BasePart") then
            GameSpeed.Delay(child:GetAttribute("Delay") or 0, function() -- Line: 1528
                -- upvalues: u277 (copy), child (copy), u279 (copy), u280 (copy), u285 (copy)
                u277:PlaySkillPart(child, u279, u280, u285);
            end);
        elseif child:IsA("Sound") then
            u277:PlayOnBeat(child, v284, child:GetAttribute("Delay") or 0);
        end;
    end;
end;

function u3.PlaySkillPart(p286, p287, p288, p289, p290) -- Line: 1537
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local v291;

    if p288 then
        v291 = p288:FindFirstChild("HumanoidRootPart");
    else
        v291 = p288;
    end;

    if not (v291 and v291.Parent) then
        return;
    end;

    local v292 = p287:GetAttribute("Anchor") or "Root";
    local v293;

    if p289 then
        v293 = p289:FindFirstChild("HumanoidRootPart");
    else
        v293 = p289;
    end;

    local v294;

    if p289 then
        v294 = p286:BodyPart(p289);
    else
        v294 = p289;
    end;

    local v295 = v294 and p286:AttackDirection(p289, p288) or (v291.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit;
    local v296 = nil;

    if v292 == "Root" then
        v296 = p286:PlaceEffect(p287, v291, v291.CFrame * p287.CFrame);
    elseif v292 == "Ground" then
        v296 = p286:PlaceEffect(p287, workspace.Terrain, p286:GroundCFrame(v291, p290) * p287.CFrame);
    elseif v292 == "TargetFeet" and v293 then
        v296 = p286:PlaceEffect(p287, workspace.Terrain, p286:GroundCFrame(v293, p290) * p287.CFrame);
    elseif v292 == "TargetBody" and v294 then
        local Position = v294.Position;
        v296 = p286:PlaceEffect(p287, workspace.Terrain, CFrame.lookAt(Position, Position + v295) * p287.CFrame);
    elseif v292 == "Part" then
        local v297 = p288:FindFirstChild(p287:GetAttribute("Part") or "Body");

        if v297 and v297:IsA("BasePart") then
            v296 = p286:PlaceEffect(p287, workspace.Terrain, CFrame.new(v297.Position) * v291.CFrame.Rotation * p287.CFrame);
        end;
    elseif v292 == "Attach" then
        local v298 = p288:FindFirstChild(p287:GetAttribute("Attach") or "", true);

        if v298 and (v298:IsA("Attachment") and v298.Parent:IsA("BasePart")) then
            v296 = p286:PlaceEffect(p287, v298.Parent, CFrame.new(v298.WorldPosition) * v291.CFrame.Rotation * p287.CFrame);
        end;
    elseif v292 == "StaffHead" and p286.StaffHead then
        local v299, v300 = p286:StaffHead(p288);

        if v299 then
            v296 = p286:PlaceEffect(p287, v299, v300 * p287.CFrame);
        end;
    end;

    if v296 then
        p286:AimEffect(v296, v296:IsA("BasePart") and v296.Position or v296.WorldPosition, v295);
        p286:LinkInk(v296);
        p286:TriggerEmitters(v296);
        local Attribute = p287:GetAttribute("Shake");

        if Attribute then
            p286:CameraShake(Attribute, p287:GetAttribute("ShakeDuration") or 0.25);
        end;

        local Attribute2 = p287:GetAttribute("HitStop");

        if Attribute2 then
            p286:HitStop({ p288, p289 }, Attribute2);
        end;

        for _, descendant in ipairs(v296:GetDescendants()) do
            if descendant:IsA("Light") and descendant:GetAttribute("Fade") then
                TweenService:Create(descendant, GameSpeed.TweenInfo(descendant:GetAttribute("Fade"), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Brightness = 0
                }):Play();
            end;
        end;

        return v296;
    end;
end;

function u3.ThrowWeapons(u301, p302, u303, p304, p305, u306) -- Line: 1608
    -- upvalues: ReplicatedStorage (copy)
    local v307;

    if u303 then
        v307 = require(ReplicatedStorage.Data.WeaponData)[u303];
    else
        v307 = u303;
    end;

    if u303 then
        u303 = ReplicatedStorage.Storage.Weapons:FindFirstChild(u303) or v307 and v307.Model and ReplicatedStorage.Storage.Weapons:FindFirstChild(v307.Model);
    end;

    if not (p302 and (u303 and p304)) then
        return;
    end;

    local u308 = p305 or 0.3;
    local v309 = p302:FindFirstChild("RightGrip") or (p302:FindFirstChild("Right Arm") or p302:FindFirstChild("HumanoidRootPart"));

    if not v309 then
        return;
    end;

    local u310 = v309.Position + Vector3.new(0, 0, 0);

    for _, v in pairs(p304) do
        local u311;

        if v then
            u311 = v:FindFirstChild("Torso") or (v:FindFirstChild("MainBody") or v:FindFirstChild("HumanoidRootPart"));
        else
            u311 = v;
        end;

        if u311 then
            task.spawn(function() -- Line: 1628
                -- upvalues: u301 (copy), u303 (copy), u310 (copy), u311 (copy), u308 (ref), u306 (copy)
                u301:LaunchWeapon(u303, u310, u311, u308, u306);
            end);
        end;
    end;
end;

function u3.LaunchWeapon(p312, p313, u314, u315, u316, p317) -- Line: 1636
    -- upvalues: RunService (copy), GameSpeed (copy), TweenService (copy)
    local u318 = p313:Clone();

    for _, descendant in ipairs(u318:GetDescendants()) do
        if descendant:IsA("Weld") or (descendant:IsA("WeldConstraint") or descendant:IsA("Motor6D")) then
            descendant:Destroy();
        end;
    end;

    for _, descendant in ipairs(u318:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
        end;
    end;

    local v319 = u318:FindFirstChild("Main") or u318:FindFirstChildWhichIsA("BasePart");
    local Blade = u318:FindFirstChild("Blade");
    local v320 = Vector3.new(0, 0, -1);

    if v319 and Blade then
        local v321 = Blade.Position - v319.Position;

        if v321.Magnitude > 0.01 then
            v320 = u318:GetPivot():VectorToObjectSpace(v321.Unit);
        end;
    end;

    local v322 = math.abs(v320.Y) > 0.99 and Vector3.new(0, 0, -1) or v320;
    local u323 = CFrame.lookAt(Vector3.new(0, 0, 0), v322):Inverse();
    Blade = Blade;
    local u324;

    if Blade then
        u324 = Blade:FindFirstChildWhichIsA("Trail");
    else
        u324 = Blade;
    end;

    if not u324 and (p317 and Blade) then
        u324 = p312:AttachTrail(Blade, p317);
    end;

    u318.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    u318:PivotTo(CFrame.new(u314) * u323);

    if u324 then
        u324:Clear();
        u324.Enabled = true;
    end;

    local u325 = u314;
    local u326 = 0;
    local u327 = nil;
    u327 = RunService.Heartbeat:Connect(function(p328) -- Line: 1685
        -- upvalues: u315 (copy), u318 (copy), u327 (ref), u326 (ref), GameSpeed (ref), u316 (copy), u314 (copy), u325 (ref), u323 (copy), u324 (ref), TweenService (ref)
        if not (u315.Parent and u318.Parent) then
            u327:Disconnect();
            u318:Destroy();

            return;
        end;

        u326 = u326 + p328 * GameSpeed.Get();
        local math_clamp_ret = math.clamp(u326 / u316, 0, 1);
        local v329 = u315.Position + Vector3.new(0, 0, 0);
        local v330 = u314:Lerp(v329, math_clamp_ret);
        local v331 = math.sin(math_clamp_ret * 3.141592653589793) * 0;
        local v332 = v330 + Vector3.new(0, v331, 0);
        local v333 = v332 - u325;
        u318:PivotTo(CFrame.lookAt(v332, v332 + (v333.Magnitude > 0.001 and v333.Unit or (v329 - u314).Unit)) * CFrame.Angles(math_clamp_ret * 0 * 3.141592653589793 * 2, 0, 0) * u323);
        u325 = v332;

        if math_clamp_ret >= 1 then
            u327:Disconnect();

            if u324 then
                u324.Enabled = false;
            end;

            for _, descendant in ipairs(u318:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    TweenService:Create(descendant, GameSpeed.TweenInfo(0.12), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            game.Debris:AddItem(u318, 0.22);
        end;
    end);
end;

function u3.BleedEffect(p334, p335, p336) -- Line: 1724
    -- upvalues: FX (copy), ReplicatedStorage (copy), GameSpeed (copy), Random_new_ret (copy)
    local u337 = p334:BodyPart(p335);

    if not u337 then
        return;
    end;

    local Bleed = FX.Status.Bleed;
    local v338 = require(ReplicatedStorage.Data.EffectData).Get("Bleed").MaxStacks or 6;
    local math_clamp_ret = math.clamp(p336 or 1, 1, v338);
    p334:PlaySound("Bleed", u337);
    local u339 = p334:PlaceEffect(Bleed, u337, u337.CFrame);
    p334:TriggerEmitters(u339);
    u339.Drips:Emit(2 + math_clamp_ret * (Bleed:GetAttribute("DripsPerStack") or 2));

    for i = 1, (Bleed:GetAttribute("BaseGushes") or 1) + math.floor(math_clamp_ret / 2) do
        GameSpeed.Delay((i - 1) * 0.09, function() -- Line: 1740
            -- upvalues: u339 (copy), u337 (copy), Random_new_ret (ref)
            if not u339.Parent then
                return;
            end;

            u339.WorldCFrame = u337.CFrame * CFrame.new(Random_new_ret:NextNumber(-0.6, 0.6), Random_new_ret:NextNumber(-0.7, 0.8), 0);
            u339.Gush:Emit(1);
        end);
        local _ = i;
    end;
end;

function u3.PoisonEffect(p340, p341) -- Line: 1748
    -- upvalues: FX (copy)
    local v342 = p340:BodyPart(p341);

    if not v342 then
        return;
    end;

    p340:PlaySound("Poison", v342);
    p340:TriggerEmitters((p340:PlaceEffect(FX.Status.Poison, v342, v342.CFrame)));
end;

function u3.RotEffect(p343, p344, p345) -- Line: 1757
    -- upvalues: FX (copy), ReplicatedStorage (copy)
    local v346 = p343:BodyPart(p344);
    local Rot = FX.Status:FindFirstChild("Rot");

    if not (v346 and Rot) then
        return;
    end;

    local v347 = require(ReplicatedStorage.Data.EffectData).Get("Rot").MaxStacks or 5;
    local math_clamp_ret = math.clamp(p345 or 1, 1, v347);
    p343:PlaySound("RotTick", v346);
    local v348 = p343:PlaceEffect(Rot, v346, v346.CFrame);
    p343:TriggerEmitters(v348);
    v348.Spores:Emit(3 + math_clamp_ret * 3);
end;

function u3.StagBellow(p349, p350) -- Line: 1772
    -- upvalues: FX (copy)
    local Skills = FX:FindFirstChild("Skills");

    if Skills then
        Skills = Skills:FindFirstChild("StagBellow");
    end;

    local v351;

    if p350 then
        v351 = p350:FindFirstChild("HumanoidRootPart");
    else
        v351 = p350;
    end;

    if not (Skills and v351) then
        return;
    end;

    for _, child in ipairs(Skills:GetChildren()) do
        if child:IsA("Attachment") then
            local v352 = p350:FindFirstChild(child:GetAttribute("Anchor") or "Body") or v351;
            local v353;

            if child:GetAttribute("FaceForward") then
                v353 = p349:PlaceEffect(child, workspace.Terrain, CFrame.new(v352.Position) * v351.CFrame.Rotation * child.CFrame);
            else
                v353 = p349:PlaceEffect(child, v352, v352.CFrame * child.CFrame);
            end;

            p349:TriggerEmitters(v353);
        end;
    end;
end;

function u3.WatchSpirit(u354, u355) -- Line: 1794
    if not (u355:IsA("Model") and u355:GetAttribute("SpiritStage")) then
        return;
    end;

    local u356 = {};
    local u357 = {
        In = "Arrive",
        Call = "Call",
        Stomp = "Stomp",
        Out = "Depart"
    };

    local function apply() -- Line: 1800
        -- upvalues: u355 (copy), u356 (copy), u354 (copy), u357 (copy)
        local Attribute = u355:GetAttribute("SpiritStage");

        if Attribute and not u356[Attribute] then
            u356[Attribute] = true;

            if Attribute == "In" or Attribute == "Out" then
                u354:ElkSpirit(u355, Attribute, u355:GetAttribute("SpiritFadeTime"));
            end;

            if u357[Attribute] then
                u354:SkillEffect(u355:GetAttribute("SpiritEffect") or "ElkCall", u355, nil, u357[Attribute]);
            end;
        end;
    end;

    u355:GetAttributeChangedSignal("SpiritStage"):Connect(apply);
    u355.Destroying:Connect(function() -- Line: 1813
        -- upvalues: u354 (copy), u355 (copy)
        if u354.FramedSpirit == u355 then
            u354.FramedSpirit = nil;
            require(script.Parent.ClientHandler):RefreshStageCamera(1);
        end;
    end);
    apply();
end;

function u3.ElkSpirit(p358, p359, p360, p361) -- Line: 1822
    -- upvalues: GameSpeed (copy), TweenService (copy)
    local ClientHandler = require(script.Parent.ClientHandler);
    local u362 = p360 == "In" and 0 or 1;
    local u363 = GameSpeed.TweenInfo(p361 or 0.5, Enum.EasingStyle.Quad, p360 == "In" and Enum.EasingDirection.Out or Enum.EasingDirection.In);

    local function fade(p364) -- Line: 1826
        -- upvalues: TweenService (ref), u363 (copy), u362 (copy)
        if p364:IsA("BasePart") and p364:GetAttribute("SpiritFade") then
            TweenService:Create(p364, u363, {
                Transparency = u362
            }):Play();
        end;
    end;

    for _, descendant in ipairs(p359:GetDescendants()) do
        fade(descendant);
    end;

    local v365 = p359:FindFirstChildOfClass("Highlight");

    if v365 then
        local v366 = p360 == "In";
        TweenService:Create(v365, u363, {
            FillTransparency = v366 and (v365:GetAttribute("Fill") or 0.8) or 1,
            OutlineTransparency = v366 and (v365:GetAttribute("Outline") or 0.15) or 1
        }):Play();
    end;

    if p360 == "In" then
        local u367 = p359.DescendantAdded:Connect(fade);
        GameSpeed.Delay(p361 or 0.5, function() -- Line: 1845
            -- upvalues: u367 (ref)
            u367:Disconnect();
        end);
        p358.FramedSpirit = p359;
        ClientHandler:RefreshStageCamera(0.7, { p359 });
    end;
end;

function u3.GrizzleHive(u368, p369, u370) -- Line: 1853
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local GrizzleHiveHurl = FX.Skills:FindFirstChild("GrizzleHiveHurl");
    local u371;

    if GrizzleHiveHurl then
        u371 = GrizzleHiveHurl:FindFirstChild("HiveModel");
    else
        u371 = GrizzleHiveHurl;
    end;

    local u372;

    if u371 then
        if p369 then
            u372 = p369:FindFirstChild(GrizzleHiveHurl:GetAttribute("Paw") or "FrontRightPaw");
        else
            u372 = p369;
        end;
    else
        u372 = u371;
    end;

    if not (u371 and u372) then
        return;
    end;

    local u373 = GrizzleHiveHurl:GetAttribute("GrabTime") or 0.32;
    local u374 = GrizzleHiveHurl:GetAttribute("ReleaseTime") or 0.88;
    local u375 = GrizzleHiveHurl:GetAttribute("FlightTime") or 0.45;
    local u376 = GrizzleHiveHurl:GetAttribute("ArcHeight") or 5;
    local u377 = (GrizzleHiveHurl:GetAttribute("Spin") or 2) * 3.141592653589793 * 2;
    local u378 = u371:GetAttribute("PawReach") or 0.6;
    local u379 = u371:GetAttribute("PawLift") or 1.4;
    local HumanoidRootPart = p369:FindFirstChild("HumanoidRootPart");

    local function heldCFrame() -- Line: 1869
        -- upvalues: u372 (copy), u378 (copy), u379 (copy), HumanoidRootPart (copy), GameSpeed (ref)
        local v380 = u372.CFrame:PointToWorldSpace((Vector3.new(0, 0, -u378))) + Vector3.new(0, u379, 0);
        local v381 = HumanoidRootPart and HumanoidRootPart.CFrame.Rotation or CFrame.new();
        local v382 = CFrame.new(v380) * v381;
        local CFrame_Angles = CFrame.Angles;
        local v383 = GameSpeed.Clock() * 9;

        return v382 * CFrame_Angles(0, 0, math.sin(v383) * 0.1);
    end;

    GameSpeed.Delay(u373, function() -- Line: 1875
        -- upvalues: u372 (copy), u371 (copy), heldCFrame (copy), u374 (copy), u373 (copy), u375 (copy), RunService (ref), GameSpeed (ref), u368 (copy), u370 (copy), HumanoidRootPart (copy), u376 (copy), u377 (copy)
        if not u372.Parent then
            return;
        end;

        local u384 = u371:Clone();
        local PrimaryPart = u384.PrimaryPart;
        PrimaryPart.Anchored = true;
        u384:PivotTo((heldCFrame()));
        u384.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        game.Debris:AddItem(u384, u374 - u373 + u375 + 1);
        local u385 = RunService.RenderStepped:Connect(function() -- Line: 1885
            -- upvalues: u384 (copy), u372 (ref), heldCFrame (ref)
            if u384.Parent and u372.Parent then
                u384:PivotTo((heldCFrame()));
            end;
        end);
        GameSpeed.Delay(u374 - u373, function() -- Line: 1891
            -- upvalues: u385 (copy), u384 (copy), PrimaryPart (copy), u368 (ref), u370 (ref), HumanoidRootPart (ref), GameSpeed (ref), RunService (ref), u375 (ref), u376 (ref), u377 (ref)
            u385:Disconnect();

            if not (u384.Parent and PrimaryPart.Parent) then
                return;
            end;

            local u386 = u368:BodyPart(u370);
            local Position = PrimaryPart.Position;
            local u387 = u386 and u386.Position or Position + (HumanoidRootPart and HumanoidRootPart.CFrame.LookVector * 10 or Vector3.new(0, 0, 0));
            local u388 = GameSpeed.Clock();
            local u389 = nil;
            u389 = RunService.RenderStepped:Connect(function() -- Line: 1901
                -- upvalues: GameSpeed (ref), u388 (copy), u375 (ref), u386 (copy), u387 (ref), Position (copy), u376 (ref), u384 (ref), u377 (ref), u389 (ref)
                local v390 = (GameSpeed.Clock() - u388) / u375;
                local math_min_ret = math.min(v390, 1);

                if u386 and u386.Parent then
                    u387 = u386.Position;
                end;

                local v391 = Position:Lerp(u387, math_min_ret) + Vector3.new(0, u376 * 4 * math_min_ret * (1 - math_min_ret), 0);

                if u384.Parent then
                    u384:PivotTo(CFrame.new(v391) * CFrame.Angles(u377 * math_min_ret, u377 * 0.6 * math_min_ret, 0));
                end;

                if math_min_ret >= 1 or not u384.Parent then
                    u389:Disconnect();

                    if u384.Parent then
                        u384:Destroy();
                    end;
                end;
            end);
        end);
    end);
end;

function u3.GrizzleFuryAura(u392, u393, p394) -- Line: 1921
    -- upvalues: FX (copy), GameSpeed (copy)
    local GrizzleWoundedFury = FX.Skills:FindFirstChild("GrizzleWoundedFury");

    if GrizzleWoundedFury then
        GrizzleWoundedFury = GrizzleWoundedFury:FindFirstChild("Aura");
    end;

    if not (GrizzleWoundedFury and u393) then
        return;
    end;

    u392.FuryAuras = u392.FuryAuras or {};

    if u392.FuryAuras[u393] then
        return;
    end;

    u392.FuryAuras[u393] = true;

    local function setEmitters(p395, p396) -- Line: 1933
        local v397 = p395:IsA("ParticleEmitter") and { p395 } or p395:GetDescendants();

        for _, v in ipairs(v397) do
            if v:IsA("ParticleEmitter") then
                v.Enabled = p396;
            end;
        end;
    end;

    GameSpeed.Delay(p394 or 0, function() -- Line: 1942
        -- upvalues: u393 (copy), GrizzleWoundedFury (copy), u392 (copy), setEmitters (copy), GameSpeed (ref)
        local v398 = u393:FindFirstChild(GrizzleWoundedFury:GetAttribute("Part") or "Body") or u393:FindFirstChild("HumanoidRootPart");

        if not (v398 and (u393.Parent and not u393:GetAttribute("Dead"))) then
            u392.FuryAuras[u393] = nil;

            return;
        end;

        local v399 = {};

        for _, child in ipairs(GrizzleWoundedFury:GetChildren()) do
            local v400 = child:Clone();

            if v400:IsA("Highlight") then
                v400.Adornee = u393;
                v400.Parent = u393;
            else
                v400.Parent = v398;
                setEmitters(v400, true);
            end;

            table.insert(v399, v400);
        end;

        while u393.Parent and not u393:GetAttribute("Dead") do
            GameSpeed.Wait(0.2);
        end;

        for _, v in ipairs(v399) do
            if v:IsA("Highlight") then
                v:Destroy();
            else
                setEmitters(v, false);
                game.Debris:AddItem(v, 1.5);
            end;
        end;

        u392.FuryAuras[u393] = nil;
    end);
end;

function u3.StatusApplied(p401, p402, p403, p404) -- Line: 1977
    -- upvalues: FX (copy), Random_new_ret (copy)
    if p403 == "Stealth" then
        p401:StealthAura(p402);
    end;

    if p401.WizardStatus then
        p401:WizardStatus(p402, p403);
    end;

    if p401.BrawlerStatus then
        p401:BrawlerStatus(p402, p403);
    end;

    if p401.PriestStatus then
        p401:PriestStatus(p402, p403);
    end;

    if p401.RangerStatus then
        p401:RangerStatus(p402, p403);
    end;

    if p401.SnapperStatus then
        p401:SnapperStatus(p402, p403);
    end;

    if p401.DevourerStatus then
        p401:DevourerStatus(p402, p403);
    end;

    if p401.KitsuneStatus then
        p401:KitsuneStatus(p402, p403);
    end;

    p401:StatusCue(p402, p403, p404);
    local Applied = FX.Status:FindFirstChild("Applied");

    if Applied then
        Applied = Applied:FindFirstChild(p403);
    end;

    local v405 = p401:BodyPart(p402);

    if not (Applied and v405) then
        return;
    end;

    if Applied:GetAttribute("Anchor") == "Root" then
        v405 = p402:FindFirstChild("HumanoidRootPart") or v405;
    end;

    local v406 = Applied:GetAttribute("Centered") and CFrame.new() or CFrame.new(Random_new_ret:NextNumber(-0.4, 0.4), Random_new_ret:NextNumber(-0.5, 0.6), 0);
    p401:TriggerEmitters((p401:PlaceEffect(Applied, v405, v405.CFrame * v406 * Applied.CFrame)));
end;

function u3.StealthAura(u407, u408) -- Line: 2018
    -- upvalues: FX (copy), RunService (copy), GameSpeed (copy)
    local u409;

    if u408 then
        u409 = u408:FindFirstChild("HumanoidRootPart");
    else
        u409 = u408;
    end;

    local Stealth = FX.Skills:FindFirstChild("Stealth");
    local v410 = Stealth and Stealth:FindFirstChild("Forge") and Stealth.Forge:FindFirstChild("RogueStealth");

    if not (u409 and (Stealth and v410)) then
        return;
    end;

    u407.StealthAuras = u407.StealthAuras or {};

    if u407.StealthAuras[u408] then
        return;
    end;

    local u411 = {};
    local u412 = {};
    local u413 = {};

    for _, child in ipairs(v410:GetChildren()) do
        local v414 = u408:FindFirstChild(child.Name);

        if v414 and v414:IsA("BasePart") then
            for _, child2 in ipairs(child:GetChildren()) do
                if child2:IsA("ParticleEmitter") or child2:IsA("Attachment") then
                    local v415 = child2:Clone();
                    v415.Parent = v414;
                    table.insert(u411, v415);
                end;
            end;
        end;
    end;

    for _, v in ipairs(u411) do
        for _, v2 in ipairs(v:IsA("ParticleEmitter") and { v } or v:GetDescendants()) do
            if v2:IsA("ParticleEmitter") then
                v2.Enabled = false;
                table.insert(u412, v2);
                u413[v2] = 0;
            end;
        end;
    end;

    u407.StealthAuras[u408] = u411;
    u407:PlaySkillSound(Stealth:FindFirstChild("EnterWhoosh"), u409);
    local u416 = true;
    local u420 = RunService.Heartbeat:Connect(function(p417) -- Line: 2058
        -- upvalues: u416 (ref), u412 (copy), u413 (copy), GameSpeed (ref)
        if not u416 then
            return;
        end;

        for _, v in ipairs(u412) do
            local v418 = u413;
            v418[v] = v418[v] + v.Rate * p417 * GameSpeed.Get();
            local math_floor_ret = math.floor(u413[v]);

            if math_floor_ret > 0 and v.Parent then
                v:Emit(math_floor_ret);
                local v419 = u413;
                v419[v] = v419[v] - math_floor_ret;
            end;
        end;
    end);
    task.spawn(function() -- Line: 2070
        -- upvalues: GameSpeed (ref), u408 (copy), u416 (ref), u420 (copy), u412 (copy), u411 (copy), u407 (copy), u409 (copy), Stealth (copy)
        local v421 = GameSpeed.Clock();

        while u408.Parent and (not u408:GetAttribute("Stealthed") and GameSpeed.Clock() - v421 < 3) do
            GameSpeed.Wait(0.1);
        end;

        while u408.Parent and u408:GetAttribute("Stealthed") do
            GameSpeed.Wait(0.1);
        end;

        u416 = false;
        u420:Disconnect();
        local v422 = 0;

        for _, v in ipairs(u412) do
            local v423 = v.Lifetime.Max / math.max(v.TimeScale, 0.01);
            v422 = math.max(v422, v423);
        end;

        for _, v in ipairs(u411) do
            game.Debris:AddItem(v, v422 + 0.5);
        end;

        u407.StealthAuras[u408] = nil;

        if u408.Parent and u409.Parent then
            u407:TriggerEmitters((u407:PlaceEffect(Stealth.Break, workspace.Terrain, u409.CFrame * Stealth.Break.CFrame)));
            u407:PlaySkillSound(Stealth:FindFirstChild("BreakWhoosh"), u409);
        end;
    end);
end;

function u3.Shadowstep(u424, u425, u426, p427, p428, u429) -- Line: 2099
    -- upvalues: FX (copy), MovementData (copy), GameSpeed (copy)
    local Shadowstep = FX.Skills:FindFirstChild("Shadowstep");

    if u425 then
        u425 = u425:FindFirstChild("HumanoidRootPart");
    end;

    if not (Shadowstep and (u425 and (u426 and p428))) then
        return;
    end;

    local v430 = MovementData[p427] or (MovementData.Default or {});
    local v431 = GameSpeed.Time(u429 and (v430.ReturnFadeTime or 0.15) + (v430.ReturnVanishTime or 0.15) or (v430.DashTime or 0.18) + (v430.VanishTime or 0.25));
    local task_delay = task.delay;
    local v432 = p428 - workspace:GetServerTimeNow();
    task_delay(math.max(0, v432), function() -- Line: 2109
        -- upvalues: u425 (copy), u426 (copy), u424 (copy), Shadowstep (copy), u429 (copy)
        if not u425.Parent then
            return;
        end;

        local Position = u425.Position;
        local v433 = (u426.Position - Position) * Vector3.new(1, 0, 1);

        if v433.Magnitude < 0.01 then
            v433 = u425.CFrame.LookVector * Vector3.new(1, 0, 1);
        end;

        local Unit = v433.Unit;
        local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + Unit);
        u424:PlaySkillSound(Shadowstep:FindFirstChild("VanishWhoosh"), u425);

        for _, v in ipairs({ "Vanish", "Dash" }) do
            local v434 = Shadowstep:FindFirstChild(v);

            if v434 and (not u429 or v ~= "Dash") then
                local v435 = u424:PlaceEffect(v434, workspace.Terrain, CFrame_lookAt_ret * v434.CFrame);
                u424:AimEffect(v435, v435.WorldPosition, Unit);
                u424:TriggerEmitters(v435);
            end;
        end;
    end);
    local AppearPuff = Shadowstep:FindFirstChild("AppearPuff");
    local v436 = AppearPuff and (AppearPuff:GetAttribute("Lead") or 0) or 0;
    local task_delay2 = task.delay;
    local v437 = p428 + v431 - 0.04 - v436 - workspace:GetServerTimeNow();
    task_delay2(math.max(0, v437), function() -- Line: 2133
        -- upvalues: u424 (copy), AppearPuff (copy), u425 (copy)
        u424:PlaySkillSound(AppearPuff, u425);
    end);
    local task_delay3 = task.delay;
    local v438 = p428 + v431 - 0.04 - workspace:GetServerTimeNow();
    task_delay3(math.max(0, v438), function() -- Line: 2137
        -- upvalues: Shadowstep (copy), u424 (copy), u426 (copy)
        local Appear = Shadowstep:FindFirstChild("Appear");

        if Appear then
            u424:TriggerEmitters((u424:PlaceEffect(Appear, workspace.Terrain, u426 * Appear.CFrame)));
        end;
    end);
end;

function u3.AttachTrail(p439, p440, p441) -- Line: 2146
    -- upvalues: FX (copy)
    local FanOfBlades = FX.Skills:FindFirstChild("FanOfBlades");

    if FanOfBlades then
        FanOfBlades = FanOfBlades:FindFirstChild("Trails");
    end;

    if FanOfBlades then
        FanOfBlades = FanOfBlades:FindFirstChild(p441);
    end;

    if not FanOfBlades then
        return nil;
    end;

    local v442 = math.max(p440.Size.X, p440.Size.Y) * 0.5 + 0.15;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(-v442, 0, 0);
    Attachment.Parent = p440;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(v442, 0, 0);
    Attachment2.Parent = p440;
    local v443 = FanOfBlades:Clone();
    v443.Attachment0 = Attachment;
    v443.Attachment1 = Attachment2;
    v443.Enabled = false;
    v443.Parent = p440;

    return v443;
end;

function u3.TriggerEmitters(p444, p445) -- Line: 2170
    -- upvalues: GameSpeed (copy)
    for _, descendant in ipairs(p445:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitCount");
            local Attribute2 = descendant:GetAttribute("EmitDuration");
            local v446 = descendant:GetAttribute("EmitDelay") or 0;

            if Attribute or Attribute2 then
                local function fire() -- Line: 2177
                    -- upvalues: descendant (copy), Attribute (copy), Attribute2 (copy), GameSpeed (ref)
                    if not descendant.Parent then
                        return;
                    end;

                    if Attribute then
                        descendant:Emit(Attribute);
                    end;

                    if Attribute2 then
                        descendant.Enabled = true;
                        GameSpeed.Delay(Attribute2, function() -- Line: 2184
                            -- upvalues: descendant (ref)
                            descendant.Enabled = false;
                        end);
                    end;
                end;

                if v446 > 0 then
                    GameSpeed.Delay(v446, fire);
                elseif descendant.Parent then
                    if Attribute then
                        descendant:Emit(Attribute);
                    end;

                    if Attribute2 then
                        descendant.Enabled = true;
                        GameSpeed.Delay(Attribute2, function() -- Line: 2184
                            -- upvalues: descendant (copy)
                            descendant.Enabled = false;
                        end);
                    end;
                end;
            end;
        end;
    end;
end;

function u3.SpawnEffect(p447, p448, p449, p450) -- Line: 2199
    local v451 = p448:Clone();

    if v451:IsA("BasePart") then
        v451.CFrame = p449.CFrame * (p450 or CFrame.new());
        v451.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    else
        if p450 then
            v451.CFrame = p450;
        end;

        v451.Parent = p449;
    end;

    p447:TriggerEmitters(v451);
    game.Debris:AddItem(v451, v451:GetAttribute("Lifetime") or 2);

    return v451;
end;

function u3.CameraShake(u452, p453, p454) -- Line: 2215
    -- upvalues: SettingsData (copy), LocalPlayer (copy), GameSpeed (copy), RunService (copy), Random_new_ret (copy)
    local u455 = (p453 or 0) * (SettingsData.ShakeScale[SettingsData.Get(LocalPlayer, "Shake")] or 1);

    if u455 <= 0 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
        u452:CameraPunch(u455 * 0.6, p454);

        return;
    end;

    local u456 = GameSpeed.Impact(p454);

    if u452.ShakeBound then
        RunService:UnbindFromRenderStep("CameraShake");
    else
        u452.ShakeOffset = CFrame.new();
    end;

    local os_clock_ret = os.clock();
    local u457 = Random_new_ret:NextNumber(0, 100);
    u452.ShakeBound = true;
    RunService:BindToRenderStep("CameraShake", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 2234
        -- upvalues: os_clock_ret (copy), u456 (ref), u455 (ref), u457 (copy), workspace_CurrentCamera (copy), u452 (copy), RunService (ref)
        local v458 = (os.clock() - os_clock_ret) / u456;
        local math_min_ret = math.min(v458, 1);
        local v459 = u455 * (1 - math_min_ret) ^ 2;
        local v460 = os.clock() * 30;
        local v461 = CFrame.new(math.noise(v460, u457) * v459, math.noise(u457, v460) * v459, 0) * CFrame.Angles(0, 0, math.noise(v460, v460, u457) * v459 * 0.03);
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * u452.ShakeOffset:Inverse() * v461;
        u452.ShakeOffset = v461;

        if math_min_ret >= 1 then
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * u452.ShakeOffset:Inverse();
            u452.ShakeOffset = CFrame.new();
            u452.ShakeBound = false;
            RunService:UnbindFromRenderStep("CameraShake");
        end;
    end);
end;

function u3.ImpactFrame(p462, p463) -- Line: 2250
    -- upvalues: SettingsData (copy), LocalPlayer (copy), GameSpeed (copy), TweenService (copy)
    local v464 = p463:Clone();
    local v465 = SettingsData.FlashScale[SettingsData.Get(LocalPlayer, "Flashes")] or 1;

    if v465 < 1 and v464:IsA("ColorCorrectionEffect") then
        v464.Brightness = v464.Brightness * v465;
        v464.Contrast = v464.Contrast * v465;
        v464.Saturation = v464.Saturation * v465;
        v464.TintColor = Color3.new(1, 1, 1):Lerp(v464.TintColor, v465);
    end;

    local v466 = GameSpeed.Impact(p463:GetAttribute("Duration") or 0.3);
    v464.Parent = game:GetService("Lighting");
    TweenService:Create(v464, TweenInfo.new(v466, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0,
        Contrast = 0,
        Saturation = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play();
    game.Debris:AddItem(v464, v466 + 0.1);
end;

function u3.PlayDashBeam(p467, u468) -- Line: 2265
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u469 = u468:GetAttribute("Reveal") or 0.06;
    local u470 = u468:GetAttribute("Hold") or 0.08;
    local u471 = u468:GetAttribute("Fade") or 0.3;
    local Width0 = u468.Width0;
    local Width1 = u468.Width1;
    local u472 = GameSpeed.Clock();
    local u473 = nil;
    u473 = RunService.RenderStepped:Connect(function() -- Line: 2272
        -- upvalues: u468 (copy), u473 (ref), GameSpeed (ref), u472 (copy), u469 (copy), u470 (copy), u471 (copy), Width0 (copy), Width1 (copy)
        if not u468.Parent then
            u473:Disconnect();

            return;
        end;

        local v474 = GameSpeed.Clock() - u472;

        if v474 < u469 then
            local math_clamp_ret = math.clamp(v474 / u469, 0.02, 0.97);
            u468.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(math_clamp_ret, 0),
                NumberSequenceKeypoint.new(math.min(math_clamp_ret + 0.02, 0.99), 1),
                NumberSequenceKeypoint.new(1, 1)
            });

            return;
        end;

        if v474 < u469 + u470 then
            u468.Transparency = NumberSequence.new(0);

            return;
        end;

        if v474 >= u469 + u470 + u471 then
            u468.Transparency = NumberSequence.new(1);
            u473:Disconnect();

            return;
        end;

        local v475 = (v474 - u469 - u470) / u471;
        u468.Transparency = NumberSequence.new(v475 ^ 1.5);
        u468.Width0 = Width0 * (1 - 0.8 * v475);
        u468.Width1 = Width1 * (1 - 0.8 * v475);
    end);
end;

function u3.ThousandCutsVanish(u476, p477, u478) -- Line: 2300
    -- upvalues: FX (copy), GameSpeed (copy), MovementData (copy)
    local ThousandCuts = FX.Skills.ThousandCuts;

    if p477 then
        p477 = p477:FindFirstChild("HumanoidRootPart");
    end;

    if u478 then
        u478 = u478:FindFirstChild("HumanoidRootPart");
    end;

    if p477 then
        local v479;

        if u478 then
            v479 = (u478.Position - p477.Position) * Vector3.new(1, 0, 1);
        else
            v479 = u478;
        end;

        local CFrame_new_ret = CFrame.new(p477.Position + (v479 and (v479.Magnitude > 0 and v479.Unit) or p477.CFrame.LookVector) * 2.5);
        GameSpeed.Delay(0.12, function() -- Line: 2309
            -- upvalues: u476 (copy), ThousandCuts (copy), CFrame_new_ret (copy)
            u476:SpawnEffect(ThousandCuts.Vanish, workspace.Terrain, CFrame_new_ret);
        end);
    end;

    if u478 then
        local u480 = MovementData.Backstab.BehindOffset or 3.5;
        GameSpeed.Delay(0.44, function() -- Line: 2316
            -- upvalues: u478 (copy), u476 (copy), ThousandCuts (copy), u480 (copy)
            if u478.Parent then
                u476:SpawnEffect(ThousandCuts.Appear, workspace.Terrain, u478.CFrame * CFrame.new(0, 0, u480));
            end;
        end);
    end;
end;

function u3.ThousandCutsCut(p481, p482, p483, p484, p485) -- Line: 2324
    -- upvalues: FX (copy), Random_new_ret (copy)
    local ThousandCuts = FX.Skills.ThousandCuts;
    local v486;

    if p482 then
        v486 = p482:FindFirstChild("HumanoidRootPart");
    else
        v486 = p482;
    end;

    if p483 then
        p483 = p483:FindFirstChild("HumanoidRootPart");
    end;

    if p483 then
        local CFrame_new_ret = CFrame.new(Random_new_ret:NextNumber(-1, 1), Random_new_ret:NextNumber(-1.2, 1.6), Random_new_ret:NextNumber(-0.5, 0.5));
        local v487 = p481:SpawnEffect(ThousandCuts.Cut, p483, CFrame_new_ret);

        if p484 % 2 == 0 then
            v487.Glint:Emit(1);
        end;
    end;

    if v486 then
        p481.SpinSlashes = p481.SpinSlashes or {};
        local v488 = p481.SpinSlashes[p482];

        if not (v488 and v488.Part.Parent) then
            local v489 = ThousandCuts.Forge.SpinSlashes:Clone();
            local v490 = v489:FindFirstChildOfClass("Weld");
            local Model = Instance.new("Model");
            v489.Parent = Model;
            Model.PrimaryPart = v489;
            Model:ScaleTo(0.8);
            v489.Parent = nil;
            Model:Destroy();
            v489.Anchored = false;
            v489.CanCollide = false;
            v489.CanQuery = false;
            v489.CanTouch = false;
            v489.Massless = true;
            local v491 = v486.CFrame * v490.C0;
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v492 = workspace_CurrentCamera and ((workspace_CurrentCamera.CFrame.Position - v491.Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

            if v492.Magnitude > 0.01 then
                local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle((Vector3.new(0, 1, 0)):Cross(v492.Unit), 0.6108652381980153);
                v491 = CFrame.new(v491.Position) * CFrame_fromAxisAngle_ret * v491.Rotation;
                v490.C0 = v486.CFrame:ToObjectSpace(v491);
            end;

            v489.CFrame = v491;
            v490.Part0 = v486;
            v490.Part1 = v489;
            v489.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            game.Debris:AddItem(v489, 8);
            v488 = {
                Part = v489,
                Directions = {}
            };

            for _, descendant in ipairs(v489:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    v488.Directions[descendant] = descendant.EmissionDirection;
                end;
            end;

            p481.SpinSlashes[p482] = v488;
        end;

        if p484 == 0 then
            local v493 = {
                [Enum.NormalId.Top] = Enum.NormalId.Bottom,
                [Enum.NormalId.Bottom] = Enum.NormalId.Top,
                [Enum.NormalId.Front] = Enum.NormalId.Back,
                [Enum.NormalId.Back] = Enum.NormalId.Front,
                [Enum.NormalId.Left] = Enum.NormalId.Right,
                [Enum.NormalId.Right] = Enum.NormalId.Left
            };

            for i, v in v488.Directions do
                local v494;

                if p485 == 2 then
                    v494 = v493[v] or v;
                else
                    v494 = v;
                end;

                i.EmissionDirection = v494;
            end;
        end;

        for i in v488.Directions do
            local v495 = i:GetAttribute("EmitCount") or 1;
            local math_round_ret = math.round(v495);
            i:Emit((math.max(1, math_round_ret)));
        end;
    end;

    local Sounds = ThousandCuts:FindFirstChild("Sounds");

    if Sounds then
        if p484 == 0 and v486 then
            p481:PlaySoundSet(Sounds:FindFirstChild("Spin"), v486);
        end;

        if p483 then
            p481:PlayRandomSound(Sounds:FindFirstChild("Cut"), p483);
        end;
    end;
end;

function u3.ThousandCutsHalt(u496, u497) -- Line: 2409
    -- upvalues: FX (copy), GameSpeed (copy)
    local ThousandCuts = FX.Skills.ThousandCuts;
    local u498;

    if u497 then
        u498 = u497:FindFirstChild("HumanoidRootPart");
    else
        u498 = u497;
    end;

    local v499 = u496.SpinSlashes and u496.SpinSlashes[u497];

    if v499 then
        u496.SpinSlashes[u497] = nil;
        game.Debris:AddItem(v499.Part, 0.5);
    end;

    if not u498 then
        return;
    end;

    u496.DashFrom = u496.DashFrom or {};
    u496.DashFrom[u497] = u498.Position;
    u496:SpawnEffect(ThousandCuts.Gather, u498, CFrame.new(0, 0.3, 3));
    local Sounds = ThousandCuts:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("Halt");
    end;

    u496:PlaySoundSet(Sounds, u498);
    GameSpeed.Delay(0.57, function() -- Line: 2425
        -- upvalues: u497 (copy), u496 (copy), ThousandCuts (copy), u498 (copy)
        local RightGrip = u497:FindFirstChild("RightGrip");

        if RightGrip and RightGrip:IsA("BasePart") then
            u496:SpawnEffect(ThousandCuts.Glint, RightGrip);

            return;
        end;

        if u498.Parent then
            u496:SpawnEffect(ThousandCuts.Glint, u498, CFrame.new(0, 0.3, 3));
        end;
    end);
end;

function u3.ThousandCutsDash(u500, p501, u502) -- Line: 2435
    -- upvalues: FX (copy), GameSpeed (copy)
    local ThousandCuts = FX.Skills.ThousandCuts;
    local v503;

    if p501 then
        v503 = p501:FindFirstChild("HumanoidRootPart");
    else
        v503 = p501;
    end;

    local v504;

    if u502 then
        v504 = u502:FindFirstChild("HumanoidRootPart");
    else
        v504 = u502;
    end;

    if v503 then
        local v505 = u500.DashFrom and u500.DashFrom[p501] or v503.Position;

        if u500.DashFrom then
            u500.DashFrom[p501] = nil;
        end;

        local v506 = v504 and ((v504.Position - v505) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

        if v506.Magnitude < 0.01 then
            v506 = v503.CFrame.LookVector * Vector3.new(1, 0, 1);
        end;

        local v507 = math.abs(ThousandCuts.Forge.Dash.Cut.Position.Z) * 0.85;
        local v508 = v505 + v506.Unit * 2.5;
        u500:WarriorForgeEmit(ThousandCuts.Forge.Dash, CFrame.lookAt(v508 + v506.Unit * v507, v508), 3, 0.85);
    end;

    if u502 then
        GameSpeed.Delay(0.07, function() -- Line: 2462
            -- upvalues: u500 (copy), u502 (copy), ThousandCuts (copy)
            local v509 = u500:BodyPart(u502);
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if v509 and (v509.Parent and workspace_CurrentCamera) then
                u500:WarriorForgeEmit(ThousandCuts.Forge.CrossSlash, CFrame.lookAt(v509.Position, workspace_CurrentCamera.CFrame.Position), 3);
            end;
        end);
    end;

    local Sounds = ThousandCuts:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("Dash");
    end;

    u500:PlaySoundSet(Sounds, v503 or v504);
    local ImpactCorrection = ThousandCuts.ImpactCorrection;
    GameSpeed.Delay(ImpactCorrection:GetAttribute("Delay") or 0.07, function() -- Line: 2475
        -- upvalues: u500 (copy), ImpactCorrection (copy)
        u500:CameraShake(0.8, 0.35);
        u500:ImpactFrame(ImpactCorrection);
    end);
end;

function u3.ThousandCutsReturn(u510, u511, u512) -- Line: 2481
    -- upvalues: FX (copy), GameSpeed (copy)
    local ThousandCuts = FX.Skills.ThousandCuts;

    if u511 then
        u511 = u511:FindFirstChild("Torso") or (u511:FindFirstChild("UpperTorso") or u511:FindFirstChild("HumanoidRootPart"));
    end;

    GameSpeed.Delay(0.22, function() -- Line: 2485
        -- upvalues: u511 (copy), u510 (copy), ThousandCuts (copy)
        if u511 and u511.Parent then
            u510:SpawnEffect(ThousandCuts.Vanish, workspace.Terrain, u511.CFrame);
        end;
    end);

    if u512 then
        GameSpeed.Delay(0.5, function() -- Line: 2492
            -- upvalues: u510 (copy), ThousandCuts (copy), u512 (copy)
            u510:SpawnEffect(ThousandCuts.Vanish, workspace.Terrain, u512);
        end);
    end;
end;

function u3.PlaySFX(p513, p514, p515) -- Line: 2498
    -- upvalues: FX (copy)
    local v516 = FX.Sounds:FindFirstChild(p514);

    if v516 and p515 then
        local v517 = p513:PrepareSound(v516, p515);
        v517:Play();
        game.Debris:AddItem(v517, (math.max(3, v517.TimeLength / v517.PlaybackSpeed + 0.5)));
    end;
end;

for i, v in pairs(require(script.GroveFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.WizardFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.SpiderFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.WolfFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.TrollFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.BrawlerFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.FallenFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.HellswornFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.LichbornFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.StarforgedFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.RaceFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.PuffcapFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.KnurlingFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.SnapperFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.RootmawFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.VespFelariFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.RevenantFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.GraveUnionFX)) do
    u3[i] = v;
end;

local script_GraveUnionFX_Lich = require(script.GraveUnionFX_Lich);

for i, v in pairs(require(script.GraveUnionFX)) do
    local u518 = script_GraveUnionFX_Lich[i];

    if type(v) == "function" and type(u518) == "function" then
        u3[i] = function(p519, p520, ...) -- Line: 2588
            -- upvalues: u518 (copy), v (copy)
            if typeof(p520) == "Instance" and (p520:IsA("Model") and (p520:GetAttribute("Race") == "Lichborn" or p520:GetAttribute("LichSoul"))) then
                return u518(p519, p520, ...);
            end;

            return v(p519, p520, ...);
        end;
    end;
end;

for i, v in pairs(require(script.MasqueraderFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.LevelUpFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.PriestFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.DawnFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.RangerFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.QuiverFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.BerserkerFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.HrolfFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.RetributionFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.ChiefFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.HedgeFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.WickerFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.GoblinFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.ShamanFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.OssFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.KeeperFX)) do
    if i ~= "SkillHooks" then
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.MawFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.HollowFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.TendrilFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.WickWhelkFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.MireFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.MurkFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.GloomFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.ThornFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.HexFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.WyrmFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.KitsuneFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.VariantFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.DomainFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.ChiefDreadFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.DreadForestFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.SoulFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.SoulKitFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.SoulSummonFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.SoulWardenFX)) do
    u3[i] = v;
end;

local v521 = {
    SoulWardenWatch = true,
    SoulKitWatch = true,
    SoulStatusClear = true,
    SoulStatusRefresh = true,
    SoulStatusTrack = true,
    SoulStatusStep = true,
    SoulCue = true
};

local function isLich(...) -- Line: 2820
    for i = 1, select("#", ...) do
        local v522 = select(i, ...);

        if typeof(v522) == "Instance" and (v522:IsA("Model") and (v522:GetAttribute("Race") == "Lichborn" or (v522:GetAttribute("LichSoul") or v522:GetAttribute("SoulChainLich")))) then
            return true;
        end;

        local _ = i;
    end;

    return false;
end;

for _, v in { { "SoulWardenFX", "SoulWardenFX_Lich" }, { "SoulKitFX", "SoulKitFX_Lich" }, { "SoulSummonFX", "SoulSummonFX_Lich" } } do
    local v523 = require(script[v[1]]);
    local v524 = require(script[v[2]]);

    for i, v2 in pairs(v523) do
        local u525 = v524[i];

        if type(v2) == "function" and (type(u525) == "function" and not v521[i]) then
            u3[i] = function(p526, ...) -- Line: 2835
                -- upvalues: isLich (copy), u525 (copy), v2 (copy)
                if isLich(...) then
                    return u525(p526, ...);
                end;

                return v2(p526, ...);
            end;
        end;
    end;
end;

local script_SoulWardenFX = require(script.SoulWardenFX);
local script_SoulWardenFX_Lich = require(script.SoulWardenFX_Lich);

function script_SoulWardenFX.LichScapeCheck() -- Line: 2845
    local Players2 = workspace:FindFirstChild("Players");

    for _, v in ipairs(Players2 and Players2:GetChildren() or {}) do
        if v:GetAttribute("Race") == "Lichborn" then
            return true;
        end;
    end;

    return false;
end;

script_SoulWardenFX.LichScapeStart = script_SoulWardenFX_Lich.LichStartScape;
script_SoulWardenFX.LichScapeStop = script_SoulWardenFX_Lich.LichStopScape;

for i, v in pairs(require(script.UnderFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.CrayVeinFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.ForemanFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.DreadHollowFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.DevourerFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.PaladinFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.EelFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.ConductorFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.KnellFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.ChapelFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.ThrallFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.StormslingerFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.PursuerFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.SunFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.ForgeFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.MistwalkerFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.StarvedFX)) do
    u3[i] = v;
end;

for i, v in pairs(require(script.StarvedFightFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.BanditFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.VaneFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.WarriorFX)) do
    if i == "SkillHooks" then
        u3.SkillHooks = u3.SkillHooks or {};

        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

u3.SkillHooks = u3.SkillHooks or {};

for i, v in pairs(require(script.WizardFX).SkillHooks or {}) do
    u3.SkillHooks[i] = v;
end;

for i, v in pairs(require(script.RogueFX).SkillHooks or {}) do
    u3.SkillHooks[i] = v;
end;

for i, v in pairs(require(script.DartFX).SkillHooks or {}) do
    u3.SkillHooks[i] = v;
end;

for i, v in pairs(require(script.TwinsFX)) do
    if i == "SkillHooks" then
        for i2, v2 in pairs(v) do
            u3.SkillHooks[i2] = v2;
        end;
    else
        u3[i] = v;
    end;
end;

for i, v in pairs(require(script.GobFX).SkillHooks or {}) do
    u3.SkillHooks[i] = v;
end;

return u3.new();
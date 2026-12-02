-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local Debris = game:GetService("Debris");
local LocalPlayer = Players.LocalPlayer;
local GatherData = require(ReplicatedStorage.Data.GatherData);
local Color3_fromRGB_ret = Color3.fromRGB(186, 150, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(214, 206, 224);
local Color3_fromRGB_ret3 = Color3.fromRGB(236, 226, 200);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 214, 120);
local Color3_fromRGB_ret5 = Color3.fromRGB(232, 96, 82);
Color3.fromRGB(70, 64, 60);
local Color3_fromRGB_ret6 = Color3.fromRGB(110, 100, 92);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 220, 140);
local Color3_fromRGB_ret8 = Color3.fromRGB(120, 52, 52);
Color3.fromRGB(176, 220, 140);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 176, 104);
local Color3_fromRGB_ret10 = Color3.fromRGB(196, 210, 255);
local u1 = {
    Brightness = 0,
    ExposureCompensation = -0.6,
    Ambient = Color3.fromRGB(4, 4, 6),
    OutdoorAmbient = Color3.fromRGB(4, 4, 6)
};
local TweenInfo_new_ret = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u2 = {};
u2.__index = u2;

function u2.new(p3) -- Line: 38
    -- upvalues: u2 (copy), LocalPlayer (copy)
    local u4 = setmetatable({}, u2);
    u4.Gather = p3;
    u4.Root = p3.Stage:WaitForChild("Tithe");
    u4.Mask = u4.Root.Mask;
    u4.Chant = u4.Root.Chant;
    u4.Bells = u4.Root.Bells;
    u4.GameFolder = p3.GameFolder;
    u4.Connects = {};
    u4.Phase = "Verse";
    u4.Bound = false;
    u4.NextHum = 0;

    local function refresh() -- Line: 50
        -- upvalues: u4 (copy)
        u4:Refresh();
    end;

    for _, v in { "GatherKind", "TitheChant", "TitheChantEnd", "TitheCatches", "TitheLimit", "TitheBells", "TitheJobs", "TitheKeys", "TitheLedger", "TitheFight", "TitheSecrets" } do
        local Connects = u4.Connects;
        local AttributeChangedSignal = u4.GameFolder:GetAttributeChangedSignal(v);
        table.insert(Connects, AttributeChangedSignal:Connect(refresh));
    end;

    for _, v in { "TitheMask", "TitheMaskMeter" } do
        local Connects = u4.Connects;
        local AttributeChangedSignal = LocalPlayer:GetAttributeChangedSignal(v);
        table.insert(Connects, AttributeChangedSignal:Connect(refresh));
    end;

    LocalPlayer.CharacterAdded:Connect(function(p5) -- Line: 59, Name: watchCharacter
        -- upvalues: u4 (copy), refresh (copy)
        local Connects = u4.Connects;
        local AttributeChangedSignal = p5:GetAttributeChangedSignal("TitheMaskOn");
        table.insert(Connects, AttributeChangedSignal:Connect(refresh));
        u4:Refresh();
    end);

    if LocalPlayer.Character then
        local Connects = u4.Connects;
        local AttributeChangedSignal = LocalPlayer.Character:GetAttributeChangedSignal("TitheMaskOn");
        table.insert(Connects, AttributeChangedSignal:Connect(refresh));
        u4:Refresh();
    end;

    u4.Mask.Activated:Connect(function() -- Line: 67
        -- upvalues: u4 (copy)
        u4:Toggle();
    end);
    u4.ButtonFx = require(script.Parent.Parent.ButtonFX).new();
    u4.ButtonFx:Attach(u4.Mask, {
        Frames = { u4.Mask.Medal.Ring }
    });
    u4:Refresh();

    return u4;
end;

function u2.Active(p6) -- Line: 76
    local v7;

    if p6.GameFolder:GetAttribute("GatherKind") == "TitheHold" then
        v7 = p6.GameFolder:GetAttribute("TitheChant") ~= nil;
    else
        v7 = false;
    end;

    return v7;
end;

function u2.Rules(p8) -- Line: 80
    -- upvalues: GatherData (copy)
    local v9 = GatherData.For("TitheHold");

    return v9 and v9.Tithe or {
        Verse = 12,
        Silence = 6
    };
end;

function u2.Toggle(p10) -- Line: 85
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy)
    if not (p10:Active() and LocalPlayer:GetAttribute("TitheMask")) then
        return;
    end;

    local v11 = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("PlayerRequest");

    if v11 then
        v11:FireServer("ToggleMask");
    end;
end;

function u2.Bind(u12, p13) -- Line: 93
    -- upvalues: ContextActionService (copy)
    if u12.Bound == p13 then
        return;
    end;

    u12.Bound = p13;

    if p13 then
        ContextActionService:BindActionAtPriority("TitheMask", function(p14, p15) -- Line: 97
            -- upvalues: u12 (copy)
            if p15 == Enum.UserInputState.Begin then
                u12:Toggle();
            end;

            return Enum.ContextActionResult.Sink;
        end, false, Enum.ContextActionPriority.High.Value + 10, Enum.KeyCode.F, Enum.KeyCode.ButtonY);

        return;
    end;

    ContextActionService:UnbindAction("TitheMask");
end;

function u2.Refresh(p16) -- Line: 108
    -- upvalues: LocalPlayer (copy)
    local v17 = p16:Active() and not p16.GameFolder:GetAttribute("TitheFight");
    p16.Root.Visible = v17;
    p16:Bind(v17 and LocalPlayer:GetAttribute("TitheMask") ~= nil);

    if not v17 then
        p16:StopLoop();
        p16:Darken(false);

        return;
    end;

    p16:RefreshBells();
    p16:RefreshChant();
    p16:RefreshMask();
    p16:StartLoop();
end;

function u2.RefreshBells(p18) -- Line: 124
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret6 (copy), TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret4 (copy)
    local v19 = p18.GameFolder:GetAttribute("TitheLimit") or 1;
    local v20 = p18.GameFolder:GetAttribute("TitheCatches") or 0;
    local Row = p18.Bells.Row;

    for i = 1, 3 do
        local v21 = Row["Bell" .. i];
        v21.Visible = i <= v19 + 1;
        local v22 = i == v19 + 1;
        local v23 = i <= v20;
        local v24 = v21:GetAttribute("Rung") == true;
        v21.Icon.ImageColor3 = v23 and (v22 and Color3_fromRGB_ret5 or Color3_fromRGB_ret7) or (v22 and Color3_fromRGB_ret8 or Color3_fromRGB_ret6);
        v21.Glow.ImageColor3 = v22 and Color3_fromRGB_ret5 or Color3.fromRGB(255, 200, 110);
        v21.Glow.ImageTransparency = v23 and 0.45 or 1;

        if v23 and not v24 then
            v21.Icon.Scale.Scale = 1.5;
            TweenService:Create(v21.Icon.Scale, TweenInfo_new_ret2, {
                Scale = 1
            }):Play();
            v21.Glow.ImageTransparency = 0;
            TweenService:Create(v21.Glow, TweenInfo_new_ret4, {
                ImageTransparency = 0.45
            }):Play();
        end;

        v21:SetAttribute("Rung", v23);
        local _ = i;
    end;
end;

function u2.RefreshChant(p25) -- Line: 147
    -- upvalues: TweenService (copy), TweenInfo_new_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v26 = p25.GameFolder:GetAttribute("TitheChant") or "Verse";
    local Word = p25.Chant.Word;

    if v26 ~= p25.Phase then
        p25.Phase = v26;
        p25.Chant.Medal.Sigil.Scale.Scale = v26 == "Verse" and 1.35 or 0.8;
        TweenService:Create(p25.Chant.Medal.Sigil.Scale, TweenInfo_new_ret2, {
            Scale = 1
        }):Play();
    end;

    Word.Text = v26;
    Word.TextColor3 = v26 == "Verse" and Color3_fromRGB_ret or Color3_fromRGB_ret2;
    p25.Chant.Medal.Sigil.ImageColor3 = v26 == "Verse" and Color3_fromRGB_ret or Color3.fromRGB(120, 112, 132);
end;

function u2.RefreshMask(p27) -- Line: 160
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), UserInputService (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret5 (copy), TweenService (copy), TweenInfo_new_ret3 (copy)
    local Attribute = LocalPlayer:GetAttribute("TitheMask");
    local Mask = p27.Mask;
    Mask.Visible = Attribute ~= nil;

    if not Attribute then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("TitheMaskOn") == true;
    end;

    local v28 = Attribute == "Master";
    local v29 = LocalPlayer:GetAttribute("TitheMaskMeter") or 1;
    Mask.Medal.Icon.Image = v28 and "rbxassetid://110028909229259" or "rbxassetid://95967420863376";
    Mask.Title.Text = v28 and "Maskwright\'s Mask" or "Bone Mask";
    Mask.Title.TextColor3 = v28 and Color3_fromRGB_ret4 or Color3_fromRGB_ret3;
    Mask.Key.Visible = not (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled);
    local Fill = Mask.Bar.Fill;
    local math_clamp_ret = math.clamp(v29, 0, 1);
    Mask.State.Text = Character and "Worn" or (not Character and v29 < 0.15 and "Resting" or "Off");
    Mask.State.TextColor3 = Character and (v28 and Color3_fromRGB_ret4 or Color3_fromRGB_ret) or Color3_fromRGB_ret2;
    local v30;

    if Character then
        v30 = math_clamp_ret < 0.3;
    else
        v30 = Character;
    end;

    Fill.UIGradient.Color = v30 and ColorSequence.new(Color3.fromRGB(255, 170, 150), Color3_fromRGB_ret5) or (v28 and ColorSequence.new(Color3.fromRGB(255, 236, 170), Color3_fromRGB_ret4) or ColorSequence.new(Color3_fromRGB_ret3, Color3_fromRGB_ret));
    TweenService:Create(Fill, TweenInfo_new_ret3, {
        Size = UDim2.new(math_clamp_ret, -8, 1, -8)
    }):Play();
    Mask.Medal.Icon.ImageTransparency = Character and 0 or 0.45;
    p27.MaskOn = Character;
end;

function u2.StartLoop(u31) -- Line: 185
    -- upvalues: RunService (copy)
    if u31.Loop then
        return;
    end;

    u31.Loop = RunService.Heartbeat:Connect(function() -- Line: 187
        -- upvalues: u31 (copy)
        u31:Step();
    end);
end;

function u2.StopLoop(p32) -- Line: 192
    if p32.Loop then
        p32.Loop:Disconnect();
        p32.Loop = nil;
    end;
end;

function u2.Step(p33) -- Line: 199
    -- upvalues: Color3_fromRGB_ret (copy), LocalPlayer (copy)
    local os_clock_ret = os.clock();
    local ServerTimeNow = workspace:GetServerTimeNow();
    local Phase = p33.Phase;
    local v34 = p33:Rules();
    local v35;

    if Phase == "Verse" then
        v35 = v34.Verse or 12;
    else
        v35 = v34.Silence or 6;
    end;

    local v36 = ((p33.GameFolder:GetAttribute("TitheChantEnd") or ServerTimeNow) - ServerTimeNow) / v35;
    local math_clamp_ret = math.clamp(v36, 0, 1);
    p33.Chant.Bar.Fill.Size = UDim2.new(math_clamp_ret, -8, 1, -8);
    local v37 = Phase == "Verse";
    local v38 = v37 and (math.sin(os_clock_ret * 3.2) * 0.5 + 0.5 or 0) or 0;
    p33.Chant.Glow.ImageTransparency = v37 and (0.35 + 0.35 * (1 - v38) or 0.9) or 0.9;
    p33.Chant.Medal.Sigil.Rotation = v37 and (math.sin(os_clock_ret * 1.1) * 6 or 0) or 0;

    if v37 and p33.NextHum <= os_clock_ret then
        p33.NextHum = os_clock_ret + 2.8;
        p33.Gather:Play2D("Sounds.MawChantHum", 0.22, 0.92 + math.random() * 0.06);
    end;

    local Column = p33.Column;

    if not (Column and Column.Parent) and (p33.NextColumnLook or 0) <= os_clock_ret then
        p33.NextColumnLook = os_clock_ret + 2;
        Column = p33:MapPart("RiteColumn");
        p33.Column = Column;
    end;

    if Column and Column.Parent then
        Column.Transparency = 1;
        local v39 = Column:FindFirstChildWhichIsA("PointLight");

        if v39 then
            v39.Brightness = v37 and 1.6 + 1.8 * v38 or 0.8;
        end;
    end;

    local Glow = p33.Mask.Glow;

    if p33.MaskOn then
        Glow.ImageColor3 = Color3_fromRGB_ret;
        Glow.ImageTransparency = (math.sin(os_clock_ret * 2) * 0.5 + 0.5) * 0.2 + 0.45;
    else
        Glow.ImageTransparency = 1;
    end;

    if (p33.NextDrift or 0) <= os_clock_ret then
        p33.NextDrift = os_clock_ret + 0.25;
        local Zone = p33.Zone;

        if not (Zone and Zone.Parent) then
            Zone = p33:MapPart("DriftZone");
            p33.Zone = Zone;
        end;

        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart");
        end;

        local v40;

        if Zone and Character then
            local v41 = Zone.CFrame:PointToObjectSpace(Character.Position);
            local v42 = Zone.Size / 2;

            if math.abs(v41.X) <= v42.X and math.abs(v41.Y) <= v42.Y then
                v40 = math.abs(v41.Z) <= v42.Z;
            else
                v40 = false;
            end;

            local Attribute = Zone:GetAttribute("LitAt");

            if v40 and (typeof(Attribute) == "Vector3" and (Character.Position - Attribute).Magnitude <= 16) then
                v40 = false;
            end;
        else
            v40 = false;
        end;

        p33:Darken(v40);
    end;
end;

function u2.Darken(p43, p44) -- Line: 259
    -- upvalues: u1 (copy), TweenService (copy), TweenInfo_new_ret (copy)
    if p44 == (p43.Dark ~= nil) then
        return;
    end;

    local Lighting = game:GetService("Lighting");

    if p44 then
        p43.Dark = {};

        for i, _ in u1 do
            p43.Dark[i] = Lighting[i];
        end;

        TweenService:Create(Lighting, TweenInfo_new_ret, u1):Play();

        return;
    end;

    local Dark = p43.Dark;
    p43.Dark = nil;
    TweenService:Create(Lighting, TweenInfo_new_ret, Dark):Play();
end;

function u2.Near(p45, p46, p47) -- Line: 275
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    local v48;

    if Character == nil or p46 == nil then
        v48 = false;
    else
        v48 = (Character.Position - p46).Magnitude <= p47;
    end;

    return v48;
end;

function u2.OnTitheTake(p49, p50, p51) -- Line: 281
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret9 (copy)
    local v52 = p49:Head(p51);

    if not v52 then
        return;
    end;

    local v53 = ({
        Maul = "Sounds.HexHammerClap",
        Keg = "Sounds.CacheOpen",
        Clapper = "Sounds.ChainRattle",
        Lantern = "Sounds.LanternIgnite"
    })[p50];

    if v53 then
        p49.Gather:SoundAt(v53, v52, 0.6, 0.95);
    end;

    if p51 == LocalPlayer and p50 == "Keg" then
        p49.Gather:Banner("Harold\'s powder keg", Color3_fromRGB_ret9, 2.4);
    end;
end;

function u2.OnTitheDrop(p54, p55, p56) -- Line: 293
    p54.Gather:SoundAt("Sounds.HexBodyDrop", p56, 0.35, 1.3);
end;

function u2.OnTitheKnock(p57, p58, p59, p60, p61) -- Line: 297
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy)
    p57.Gather:SoundAt("Sounds.HexHammerSlam", p58, 0.9, 1.05);
    p57.Gather:SoundAt("Sounds.BlockClank", p58, 0.8, 0.85);
    p57.Gather:SoundAt("Sounds.ChainSnap", p58, 0.7, 0.9);
    p57.Gather:EmitAt("Combat.DodgeDust", p58, 1.2);

    if p59 then
        p57.Gather:SoundAt("Sounds.HexChainHoist", p59 + Vector3.new(0, 10, 0), 0.9, 0.8);
        p57.Gather:SoundAt("Sounds.CaveCreak", p59 + Vector3.new(0, 10, 0), 0.7, 0.9);
    end;

    if p57:Near(p58, 30) then
        p57.Gather:Kick(0.35, 0.5);
    end;

    if p61 <= p60 then
        p57.Gather:Banner("The Reliquary hangs by its last links", Color3_fromRGB_ret4, 3);

        return;
    end;

    p57.Gather:Banner(string.format("A pawl breaks. The Reliquary slips (%d/%d)", p60, p61), Color3_fromRGB_ret2, 2.6);
end;

function u2.OnTitheDoor(p62, p63) -- Line: 316
    p62.Gather:SoundAt("Sounds.CaveCreak", p63, 0.8, 1.1);
    p62.Gather:SoundAt("Sounds.ChainRattle", p63, 0.6, 0.8);
end;

function u2.OnTitheGrate(p64, p65) -- Line: 321
    p64.Gather:SoundAt("Sounds.WardenCreak", p65, 0.9, 0.8);
    p64.Gather:SoundAt("Sounds.BlockClank", p65, 0.6, 0.7);
    p64.Gather:EmitAt("Combat.DodgeDust", p65, 0.8);
end;

function u2.OnTitheClapper(p66, p67) -- Line: 327
    -- upvalues: Color3_fromRGB_ret4 (copy)
    p66.Gather:SoundAt("Sounds.HexBodyDrop", p67, 1, 0.8);
    p66.Gather:SoundAt("Sounds.BlockClank", p67, 0.9, 0.6);
    p66.Gather:EmitAt("Combat.DodgeDust", p67, 1.6);
    p66.Gather:Banner("The bell has no tongue now", Color3_fromRGB_ret4, 3);
end;

function u2.OnTitheStir(p68, p69) -- Line: 334
    p68.Gather:SoundAt("Sounds.WardenCreak", p69, 0.5, 1.3);
end;

function u2.OnTitheBlastSet(p70, p71) -- Line: 338
    -- upvalues: Color3_fromRGB_ret9 (copy)
    p70.Gather:SoundAt("Sounds.LanternSputter", p71, 0.8, 0.8);
    p70.Gather:Banner("Harold is set behind the altar", Color3_fromRGB_ret9, 3);
end;

function u2.OnTithePress(p72, p73) -- Line: 343
    p72.Gather:SoundAt("Sounds.CaveCreak", p73, 0.7, 1.2);
end;

function u2.OnTitheShade(p74, p75, p76) -- Line: 347
    -- upvalues: Color3_fromRGB_ret10 (copy)
    p74.Gather:SoundAt("Sounds.SoulwardenLanternFlare", p75, 0.8, 0.8);
    p74:Burst("Skills.MawRite.Light.Mark", p75, 1);
    p74.Gather:Banner("A shade rises from the cages", Color3_fromRGB_ret10, 3);
end;

function u2.OnTitheCache(p77, p78) -- Line: 353
    p77.Gather:SoundAt("Sounds.CoinSpill", p78, 0.9, 0.95);
    p77:Burst("Skills.Maw.Flare", p78 + Vector3.new(0, 1.5, 0), 0.7);
end;

function u2.OnTitheHamm(p79, p80, p81, p82) -- Line: 358
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy)
    local Gather = p79.Gather;

    if p80 == "Met" then
        Gather:Play2D("Sounds.LanternIgnite", 0.5, 0.8);

        return;
    end;

    if p80 == "Keg" then
        Gather:Play2D("Sounds.LanternSputter", 0.5, 0.9);

        return;
    end;

    if p80 == "Follow" then
        if p81 == LocalPlayer then
            Gather:Banner("Harold follows you. Keep him out of the light", Color3_fromRGB_ret9, 2.6);
        end;
    else
        if p80 == "Freed" then
            Gather:Banner("Harold is free again", Color3_fromRGB_ret9, 2.4);

            return;
        end;

        if p80 == "Caught" then
            Gather:Play2D("Sounds.WardenAlert", 0.8, 1);
            Gather:Banner("Harold is caught and dragged to the cages", Color3_fromRGB_ret5, 3);

            return;
        end;

        if p80 == "Out" then
            Gather:Play2D("Sounds.FallenGraceAbsorb", 0.6, 0.9);
            Gather:Banner("Harold slips out. He\'ll find you at camp", Color3_fromRGB_ret4, 3.4);
        end;
    end;
end;

function u2.Fx(p83, p84) -- Line: 379
    return p83.Gather:FindFX(p84);
end;

function u2.Burst(p85, p86, p87, p88) -- Line: 383
    -- upvalues: Debris (copy)
    local v89 = p85:Fx(p86);

    if not v89 then
        return;
    end;

    if v89:IsA("Attachment") then
        p85.Gather:EmitAt(p86, p87, p88);

        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p87;

    for _, descendant in v89:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local v90 = descendant:Clone();
            v90.Parent = Attachment;
            local v91 = (v90:GetAttribute("EmitCount") or 8) * (p88 or 1);
            local math_round_ret = math.round(v91);
            v90:Emit((math.max(1, math_round_ret)));
        end;
    end;

    Debris:AddItem(Attachment, 4);
end;

function u2.Ring(p92, p93, p94, p95, p96) -- Line: 403
    -- upvalues: TweenService (copy), Debris (copy)
    local Part = Instance.new("Part");
    Part.Name = "TitheRing";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p94;
    Part.Transparency = 0.2;
    Part.Size = Vector3.new(0.2, 2, 2);
    Part.CFrame = CFrame.new(p93) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p94;
    PointLight.Range = p95 * 0.6;
    PointLight.Brightness = 3;
    PointLight.Parent = Part;
    local TweenInfo_new_ret5 = TweenInfo.new(p96 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(Part, TweenInfo_new_ret5, {
        Transparency = 1,
        Size = Vector3.new(0.2, p95, p95)
    }):Play();
    TweenService:Create(PointLight, TweenInfo_new_ret5, {
        Brightness = 0
    }):Play();
    Debris:AddItem(Part, (p96 or 0.8) + 0.1);
end;

function u2.Vignette(p97, p98, p99) -- Line: 429
    -- upvalues: TweenService (copy)
    local Root = p97.Gather.Root;
    local TitheVignette = Root:FindFirstChild("TitheVignette");

    if not TitheVignette then
        TitheVignette = Instance.new("ImageLabel");
        TitheVignette.Name = "TitheVignette";
        TitheVignette.BackgroundTransparency = 1;
        TitheVignette.Image = "rbxassetid://116105461098625";
        TitheVignette.ScaleType = Enum.ScaleType.Stretch;
        TitheVignette.AnchorPoint = Vector2.new(0.5, 0.5);
        TitheVignette.Position = UDim2.fromScale(0.5, 0.5);
        TitheVignette.Size = UDim2.fromScale(1.1, 1.1);
        TitheVignette.ZIndex = 3;
        TitheVignette.ImageTransparency = 1;
        TitheVignette.Parent = Root;
    end;

    TitheVignette.ImageColor3 = p98;
    TitheVignette.ImageTransparency = p99 or 0.2;
    TweenService:Create(TitheVignette, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 1
    }):Play();
end;

function u2.Head(p100, p101) -- Line: 450
    if p101 then
        p101 = p101.Character;
    end;

    if p101 then
        p101 = p101:FindFirstChild("Head");
    end;

    if p101 then
        p101 = p101.Position;
    end;

    return p101;
end;

function u2.MapPart(p102, p103) -- Line: 456
    local Map = workspace:FindFirstChild("Map");

    for _, v in Map and Map:GetDescendants() or {} do
        if v.Name == p103 and v:IsA("BasePart") then
            return v;
        end;
    end;

    return nil;
end;

function u2.OnTitheChant(p104, p105) -- Line: 466
    if p105 ~= "Verse" then
        p104.Gather:Play2D("Sounds.MawChantBreak", 0.5, 0.85);

        return;
    end;

    p104.NextHum = 0;
    p104.Gather:Play2D("Sounds.OssRaiseChant", 0.35, 0.9);

    for _, descendant in workspace:GetDescendants() do
        if descendant:IsA("Model") and descendant:GetAttribute("TitheWatcher") == "Acolyte" then
            local Head = descendant:FindFirstChild("Head");

            if Head then
                p104:Burst("Skills.Maw.Chant", Head.Position + Vector3.new(0, 1, 0), 0.8);
            end;
        end;
    end;
end;

function u2.OnTitheMaskGot(p106, p107, p108) -- Line: 483
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy)
    if p107 == "Master" then
        p106.Gather:Banner(p108 == LocalPlayer and "The Maskwright\'s own mask. It wears twice as long" or (p108 and (p108.DisplayName or "Someone") or "Someone") .. " takes the Maskwright\'s mask", Color3_fromRGB_ret4, 3);
        p106.Gather:Play2D("Sounds.FallenGraceAbsorb", 0.7, 0.8);
        local v109 = p106:Head(p108);

        if v109 then
            p106:Burst("Skills.MawRite.Light.Mark", v109, 1.4);
            p106:Ring(v109, Color3_fromRGB_ret4, 14, 0.9);
        end;
    else
        p106.Gather:Banner("A bone mask. Wear it to walk unseen", Color3_fromRGB_ret3, 3);
        p106.Gather:Play2D("Sounds.MawBoneSnap", 0.6, 1.1);
    end;
end;

function u2.OnTitheMaskOn(p110, p111, p112) -- Line: 499
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret (copy), TweenService (copy), TweenInfo_new_ret4 (copy)
    local v113 = p110:Head(p111);

    if p111 == LocalPlayer then
        p110.Gather:Play2D(p112 and "Sounds.MawMarkLight" or "Sounds.Whiff", p112 and 0.5 or 0.35, p112 and 0.9 or 0.8);
        p110.Mask.Medal.Ring.ImageColor3 = p112 and Color3_fromRGB_ret or Color3.fromRGB(201, 192, 168);
        TweenService:Create(p110.Mask.Medal.Ring, TweenInfo_new_ret4, {
            ImageColor3 = Color3.fromRGB(201, 192, 168)
        }):Play();

        if p112 then
            p110:Vignette(Color3_fromRGB_ret, 0.55);
        end;
    elseif v113 then
        p110.Gather:SoundAt("Sounds.MawMarkLight", v113, 0.4, 0.9);
    end;

    if v113 and p112 then
        p110:Burst("Skills.MawRite.Light.Mark", v113, 0.6);
    end;
end;

function u2.OnTitheMaskCrack(p114, p115, p116) -- Line: 516
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret5 (copy), TweenService (copy)
    p114.Gather:SoundAt("Sounds.OssMaskCrack", p116, 0.9, 1);
    p114:Burst("Skills.OssMaskSplits.Split.Crack", p116 + Vector3.new(0, 1.5, 0), 1);

    if p115 == LocalPlayer then
        p114.Gather:Kick(0.5, 0.6);
        p114:Vignette(Color3_fromRGB_ret5, 0.15);
        p114.Mask.Medal.Icon.ImageColor3 = Color3_fromRGB_ret5;
        TweenService:Create(p114.Mask.Medal.Icon, TweenInfo.new(1.2), {
            ImageColor3 = Color3.new(1, 1, 1)
        }):Play();
    end;
end;

function u2.OnTitheKey(p117, p118, p119) -- Line: 527
    p117.Gather:Play2D("Sounds.ChainRattle", 0.6, 1.1);
    local v120 = p117:Head(p119);

    if v120 then
        p117:Burst("Skills.MawRite.Light.Mark", v120, 0.5);
    end;
end;

function u2.OnTitheSnap(p121, p122) -- Line: 535
    -- upvalues: Color3_fromRGB_ret5 (copy)
    p121.Gather:SoundAt("Sounds.ChainSnap", p122, 1, 0.9);
    p121.Gather:SoundAt("Sounds.MawBoneSnap", p122, 0.8, 0.8);
    p121:Burst("Skills.MawBoneOffering.Start.Snap", p122, 1.2);
    p121:Ring(p122, Color3_fromRGB_ret5, 30, 1);
end;

function u2.OnTitheSnuff(p123, p124) -- Line: 542
    p123.Gather:SoundAt("Sounds.LanternsSnuff", p124, 0.9, 0.9);
    p123:Burst("Skills.LurecrawlerSnuff.Gutter", p124 + Vector3.new(0, 3, 0), 1.3);
end;

function u2.OnTitheStew(p125, p126) -- Line: 547
    p125.Gather:SoundAt("Sounds.CauldronBubble", p126, 0.9, 0.8);
    p125.Gather:SoundAt("Sounds.Poison", p126, 0.7, 0.9);
    p125:Burst("Status.Poison", p126 + Vector3.new(0, 2, 0), 1.5);
end;

function u2.OnTitheVault(p127, p128) -- Line: 553
    if not p128 then
        return;
    end;

    p127.Gather:SoundAt("Sounds.WallCollapse", p128, 0.6, 0.75);
    p127.Gather:SoundAt("Sounds.CaveCreak", p128, 0.8, 0.8);
    p127.Gather:EmitAt("Combat.DodgeDust", p128, 1.6);
end;

function u2.OnTitheLift(p129, p130) -- Line: 560
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret4 (copy)
    local v131 = p129:Head(p130);

    if v131 then
        p129.Gather:SoundAt("Sounds.CacheOpen", v131, 0.6, 0.85);
    end;

    if p130 == LocalPlayer then
        p129.Gather:Banner("A tithe chest. Carry it to the cart by the gate", Color3_fromRGB_ret4, 3);
    end;
end;

function u2.OnTitheStashed(p132, p133) -- Line: 570
    p132.Gather:SoundAt("Sounds.CoinSpill", p133, 0.9, 1);
    p132:Burst("Skills.Maw.Flare", p133 + Vector3.new(0, 2, 0), 0.8);
end;

function u2.OnTitheBell(p134) -- Line: 575
    -- upvalues: Color3_fromRGB_ret4 (copy)
    local v135 = p134:MapPart("Bell");
    p134.Gather:Play2D("Sounds.KnellToll", 0.8, 0.95);
    p134.Gather:Play2D("Sounds.AlarmBell", 0.5, 0.9);

    if v135 then
        p134:Ring(v135.Position, Color3_fromRGB_ret4, 50, 1.6);
        p134:Burst("Knell.Toll", v135.Position, 1);
    end;

    p134.Gather:Kick(0.35, 0.8);
    p134.Gather:ShakeTablet(1.2);
    p134:Vignette(Color3.fromRGB(255, 190, 110), 0.4);
    p134:RefreshBells();
end;

function u2.OnTitheLockdown(p136, p137) -- Line: 589
    -- upvalues: Color3_fromRGB_ret5 (copy)
    p136.Gather:Play2D("Sounds.KnellGreatKnell", 0.9, 0.9);

    if p137 then
        p136:Ring(p137, Color3_fromRGB_ret5, 80, 1.8);
    end;

    p136:Vignette(Color3_fromRGB_ret5, 0);
end;

function u2.OnTitheCatch(p138, p139, p140, p141) -- Line: 597
    -- upvalues: Color3_fromRGB_ret5 (copy)
    p138.Gather:Play2D("Sounds.WardenAlert", 0.9, 0.9);
    p138:Vignette(Color3_fromRGB_ret5, 0.05);
    p138.Gather:Kick(0.6, 0.7);
    local math_max_ret = math.max((p141 or 1) - (p140 or 1), 0);
    p138.Gather:Banner(math_max_ret > 0 and "Caught! One more bell may ring" or "Caught! The next bell wakes the hold", Color3_fromRGB_ret5, 2.4);

    if p139 then
        p138:Ring(p139, Color3_fromRGB_ret5, 24, 0.9);
    end;
end;

function u2.OnTitheResume(p142) -- Line: 608
    -- upvalues: Color3_fromRGB_ret (copy)
    p142.Gather:Banner("Back into the shadows", Color3_fromRGB_ret, 2.4);
    p142.Gather:Play2D("Sounds.LamplessFade", 0.6, 1);
end;

function u2.OnTitheRiteDone(p143) -- Line: 613
    -- upvalues: Color3_fromRGB_ret (copy)
    p143.Gather:Play2D("Sounds.OssRaiseChant", 1, 0.75);
    p143:Vignette(Color3_fromRGB_ret, 0);
end;

function u2.OnTitheSeen(p144, p145, p146) -- Line: 618
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret5 (copy)
    if p146 then
        p146 = p146:FindFirstChild("HumanoidRootPart");
    end;

    if p146 then
        p144.Gather:SoundAt("Sounds.WardenAlert", p146.Position, 0.9, 1);
    end;

    if p145 == LocalPlayer then
        p144:Vignette(Color3_fromRGB_ret5, 0.25);
        p144.Gather:Kick(0.3, 0.4);
    end;
end;

function u2.OnTitheHook(p147, u148, p149, p150) -- Line: 629
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), RunService (copy), Debris (copy), LocalPlayer (copy), Color3_fromRGB_ret5 (copy)
    if u148 then
        u148 = u148:FindFirstChild("RightGrip") or u148:FindFirstChild("Right Arm");
    end;

    local v151;

    if p149 then
        v151 = p149.Character;
    else
        v151 = p149;
    end;

    local v152;

    if v151 then
        v152 = v151:FindFirstChild("Torso") or v151:FindFirstChild("HumanoidRootPart");
    else
        v152 = v151;
    end;

    if not (u148 and v152) then
        return;
    end;

    p147.Gather:SoundAt("Skills.MawHookHaul.Start.CoilGlaiveSwing", u148.Position, 1.4, 1);
    p147.Gather:SoundAt("Skills.MawHookHaul.Hook.CoilHookCatch", v152.Position, 2.4, 1);
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "TitheHookFrom";
    Attachment.Parent = u148;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "TitheHookTo";
    Attachment2.Parent = v152;
    local u153 = {};
    local u154 = p150 or 0.45;

    for i, v in {
        {
            Width = 0.34,
            Glow = 0.8,
            See = 0.25,
            Colour = Color3_fromRGB_ret
        },
        {
            Width = 0.12,
            Glow = 0.3,
            See = 0,
            Colour = Color3_fromRGB_ret3
        }
    } do
        local Beam = Instance.new("Beam");
        Beam.Name = "TitheHookLine" .. i;
        Beam.Attachment0 = Attachment;
        Beam.Attachment1 = Attachment2;
        Beam.Width0 = v.Width;
        Beam.Width1 = v.Width * 0.7;
        Beam.Color = ColorSequence.new(v.Colour);
        Beam.LightEmission = v.Glow;
        Beam.Transparency = NumberSequence.new(v.See);
        Beam.FaceCamera = true;
        Beam.Segments = 1;
        Beam.Parent = Attachment;
        table.insert(u153, Beam);
    end;

    p147:Ring(v152.Position, Color3_fromRGB_ret, 9, 0.45);
    local TweenInfo_new_ret5 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    task.delay(u154, function() -- Line: 661
        -- upvalues: u153 (copy), RunService (ref), TweenInfo_new_ret5 (copy)
        for _, v in u153 do
            local Value = v.Transparency.Keypoints[1].Value;
            local u155 = 0;
            local u156 = nil;
            u156 = RunService.RenderStepped:Connect(function(p157) -- Line: 666
                -- upvalues: u155 (ref), v (copy), Value (copy), TweenInfo_new_ret5 (ref), u156 (ref)
                u155 = u155 + p157;
                v.Transparency = NumberSequence.new(Value + (1 - Value) * math.clamp(u155 / TweenInfo_new_ret5.Time, 0, 1));

                if u155 >= TweenInfo_new_ret5.Time then
                    u156:Disconnect();
                end;
            end);
        end;
    end);
    Debris:AddItem(Attachment, u154 + 0.3);
    Debris:AddItem(Attachment2, u154 + 0.3);

    if p149 ~= LocalPlayer then
        return;
    end;

    p147:Vignette(Color3_fromRGB_ret5, 0.1);
    p147.Gather:Kick(0.5, 0.5);
    local HumanoidRootPart = v151:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return;
    end;

    local os_clock_ret = os.clock();
    local u158 = nil;
    u158 = RunService.Heartbeat:Connect(function() -- Line: 684
        -- upvalues: u154 (ref), os_clock_ret (copy), u148 (copy), HumanoidRootPart (copy), u158 (ref)
        local v159 = u154 - (os.clock() - os_clock_ret);
        local v160 = u148.Position - HumanoidRootPart.Position;
        local Vector3_new_ret = Vector3.new(v160.X, 0, v160.Z);

        if v159 <= 0 or (Vector3_new_ret.Magnitude <= 3.5 or not HumanoidRootPart.Parent) then
            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, HumanoidRootPart.AssemblyLinearVelocity.Y, 0);
            u158:Disconnect();

            return;
        end;

        local v161 = (Vector3_new_ret.Magnitude - 3.5) / math.max(v159, 0.05);
        local math_clamp_ret = math.clamp(v161, 10, 60);
        local v162 = Vector3_new_ret.Unit * math_clamp_ret;
        local math_max_ret = math.max(HumanoidRootPart.AssemblyLinearVelocity.Y, 4);
        HumanoidRootPart.AssemblyLinearVelocity = v162 + Vector3.new(0, math_max_ret, 0);
    end);
end;

function u2.RestColumn(p163) -- Line: 698
    local Column = p163.Column;

    if not (Column and Column.Parent) then
        Column = p163:MapPart("RiteColumn");
    end;

    if Column and Column.Parent then
        Column.Transparency = 1;
        local v164 = Column:FindFirstChildWhichIsA("PointLight");

        if v164 then
            v164.Brightness = 0;
        end;
    end;

    p163.Column = nil;
end;

function u2.OnState(p165, p166) -- Line: 713
    if p166 == "Gather" then
        p165:Refresh();

        return;
    end;

    p165:Bind(false);
    p165:StopLoop();
    p165:Darken(false);
    p165:RestColumn();
end;

return u2;
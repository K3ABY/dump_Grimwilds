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
local ItemsData = require(ReplicatedStorage.Data.ItemsData);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local InputMode = require(ReplicatedStorage:WaitForChild("InputMode"));
local AmbienceHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("AmbienceHandler"));
local FX = ReplicatedStorage.Storage.FX;
local Tithe = require(script:WaitForChild("Tithe"));
local Heart = require(script:WaitForChild("Heart"));
local ClimbGuard = require(script:WaitForChild("ClimbGuard"));
local Strike = GatherData.Strike;
local Color3_fromRGB_ret = Color3.fromRGB(239, 230, 210);
local Color3_fromRGB_ret2 = Color3.fromRGB(203, 191, 166);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 217, 160);
local Color3_fromRGB_ret4 = Color3.fromRGB(240, 178, 122);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 224, 138);
local Color3_fromRGB_ret6 = Color3.fromRGB(217, 138, 124);
local Color3_fromRGB_ret7 = Color3.fromRGB(76, 70, 62);
local Color3_fromRGB_ret8 = Color3.fromRGB(94, 88, 78);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 214, 120);
local TweenInfo_new_ret = TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local Color3_new_ret = Color3.new(1, 1, 1);
local u1 = {
    Hedgewood = {
        Slab = "rbxassetid://114561640436950",
        Stir = "rbxassetid://94108678123992",
        Wake = "rbxassetid://124546665224275",
        Fill = "rbxassetid://102309011967987",
        Eyes = { "rbxassetid://140112162836273", "rbxassetid://113060441302851", "rbxassetid://122950507237026" },
        Irises = {
            [2] = "rbxassetid://105236014708371",
            [3] = "rbxassetid://86103852962903"
        },
        Bark = Color3.fromRGB(168, 146, 120),
        Sounds = {
            Stage = "Sounds.CovenStir",
            Wake = "Sounds.CovenWake",
            Light = "Sounds.WitchLightFade",
            Gate = "Sounds.ThornGateOpen"
        }
    },
    Grotto = {
        Plain = true,
        Jar = true,
        Slab = "rbxassetid://107799578389716",
        Stir = "rbxassetid://93210207187679",
        Wake = "rbxassetid://116055522941323",
        Fill = "rbxassetid://121587984161686",
        Bark = Color3.fromRGB(204, 186, 152),
        Sounds = {
            Stage = "Sounds.GrottoStir",
            Wake = "Sounds.GrottoSwarm"
        }
    },
    GoblinFort = {
        Plain = true,
        Slab = "rbxassetid://89317970598831",
        Stir = "rbxassetid://96558668379074",
        Wake = "rbxassetid://125962710537192",
        Bark = Color3_new_ret,
        Sounds = {
            Stage = "Sounds.WaveHorn",
            Wake = "Sounds.AlarmBell",
            Gate = "Sounds.WaveHorn"
        }
    },
    GoblinCharge = {
        Plain = true,
        Slab = "rbxassetid://89317970598831",
        Stir = "rbxassetid://96558668379074",
        Wake = "rbxassetid://125962710537192",
        Bark = Color3_new_ret,
        Sounds = {
            Stage = "Sounds.WaveHorn",
            Stage2 = "Sounds.AlarmBell",
            Stage3 = "Sounds.WaveHorn",
            Wake = "Sounds.WaveHorn",
            Gate = "Sounds.ThornGateOpen"
        }
    },
    GoblinSiege = {
        Plain = true,
        Slab = "rbxassetid://89317970598831",
        Stir = "rbxassetid://96558668379074",
        Wake = "rbxassetid://125962710537192",
        Bark = Color3_new_ret,
        Sounds = {
            Stage = "Sounds.WaveHorn",
            Stage2 = "Sounds.WaveHorn",
            Stage3 = "Sounds.AlarmBell",
            Wake = "Sounds.WaveHorn"
        }
    },
    GoblinSack = {
        Plain = true,
        Slab = "rbxassetid://89317970598831",
        Stir = "rbxassetid://96558668379074",
        Wake = "rbxassetid://125962710537192",
        Bark = Color3_new_ret,
        Sounds = {
            Stage = "Sounds.WaveHorn",
            Stage2 = "Sounds.WaveHorn",
            Stage3 = "Sounds.AlarmBell",
            Wake = "Sounds.WaveHorn"
        }
    },
    PaleHedge = {
        Plain = true,
        Slab = "rbxassetid://89317970598831",
        Stir = "rbxassetid://96558668379074",
        Wake = "rbxassetid://125962710537192",
        Bark = Color3_new_ret,
        Sounds = {
            Stage = "Sounds.CovenStir",
            Wake = "Sounds.CovenWake"
        }
    },
    TitheHold = {
        Plain = true,
        Slab = "rbxassetid://89317970598831",
        Stir = "rbxassetid://96558668379074",
        Wake = "rbxassetid://125962710537192",
        Bark = Color3_new_ret,
        Sounds = {
            Stage = "Sounds.OssRaiseChant",
            Wake = "Sounds.KnellGreatKnell",
            Gate = "Sounds.MawCoilRise"
        }
    },
    TrollCrossing = {
        Plain = true,
        Slab = "rbxassetid://89317970598831",
        Stir = "rbxassetid://96558668379074",
        Wake = "rbxassetid://125962710537192",
        Bark = Color3_new_ret
    },
    HeartTree = {
        Plain = true,
        Slab = "rbxassetid://89317970598831",
        Stir = "rbxassetid://96558668379074",
        Wake = "rbxassetid://125962710537192",
        Bark = Color3_new_ret,
        Sounds = {
            Stage = "Sounds.CorvinCaw",
            Wake = "Sounds.CorvinCaw",
            Gate = "Sounds.CorvinCaw"
        }
    }
};
local u2 = {
    Enum.UserInputType.MouseButton1,
    Enum.KeyCode.Space,
    Enum.KeyCode.E,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonR2
};
local u3 = {};
local u4 = { "Lantern", "Flame", "Halo", "ChainA", "ChainB", "Bracket" };
local u5 = {
    Ambush = {
        Kicker = "THE CAVE COMES FOR YOU",
        Title = "The Rootmaw Wakes"
    },
    Sleeper = {
        Kicker = "YOU WOKE IT",
        Title = "The Old Snapper"
    }
};
local u6 = {
    [2] = "The cave stirs",
    [3] = "Something below is waking"
};

for _, v in ItemsData do
    if type(v) == "table" and v.Name then
        u3[v.Name] = v.ItemName or v.Name;
    end;
end;

local u7 = {};
u7.__index = u7;

function u7.new(p8) -- Line: 150
    -- upvalues: u7 (copy), ReplicatedStorage (copy), ClimbGuard (copy), UserInputService (copy), InputMode (copy), Tithe (copy), Heart (copy)
    local u9 = setmetatable({}, u7);
    u9.Ui = p8;
    u9.Root = p8.MainUI.UI:WaitForChild("Gather");
    u9.Stage = u9.Root.Stage;
    u9.Tablet = u9.Stage.Tablet;
    u9.StrikeFrame = u9.Stage.Strike;
    u9.Herald = u9.Stage.Herald;
    u9.GameFolder = ReplicatedStorage:WaitForChild("GameFolder");
    u9.Connects = {};
    u9.Pops = {};
    u9.Fill = 0;
    u9.StageIndex = 1;
    u9.ShakePower = 0;
    u9.ShakeEnd = 0;
    u9.ShakeLength = 1;
    u9.StrikeTaught = false;
    u9.TabletHome = u9.Tablet.Position;
    u9.StrikeHome = u9.StrikeFrame.Position;
    u9.RingHome = u9.StrikeFrame.Ring.Position;
    u9.BannerHome = u9.Tablet.Banner.Position;
    u9.MouthHome = u9.Tablet.Mouth.Position;
    u9.CaveArt = {
        Slab = u9.Tablet.Slab.Image,
        SlabColour = u9.Tablet.Slab.ImageColor3,
        Stir = u9.Tablet.CracksStir.Image,
        Wake = u9.Tablet.CracksWake.Image,
        Fill = u9.Tablet.Fill.Art.Image
    };
    u9.Herald.Visible = false;
    u9.Tablet.Banner.Visible = false;
    u9.StrikeFrame.Visible = false;

    for _, v in { "GatherDisturbance", "GatherStage", "GatherLantern", "GatherLeaving", "GatherParty", "GatherActive", "GatherKind", "GatherHeldAt", "GatherGlow" } do
        u9.Connects[v] = u9.GameFolder:GetAttributeChangedSignal(v):Connect(function() -- Line: 183
            -- upvalues: u9 (copy)
            u9:Refresh();
        end);
    end;

    u9.Connects.ClimbGuard = ClimbGuard.Start(u9.GameFolder);
    u9.Connects.Viewport = p8.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 188
        -- upvalues: u9 (copy)
        u9:Scale();
    end);
    u9.Connects.Visible = u9.Root:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 191
        -- upvalues: u9 (copy)
        if not u9.Root.Visible then
            u9:StopStrike();

            return;
        end;

        u9:Scale();
        u9:Refresh(true);
        u9:StartLoop();
    end);
    u9.StrikeFrame.Ring.Hit.Activated:Connect(function() -- Line: 200
        -- upvalues: u9 (copy)
        u9:OnStrikeInput();
    end);
    u9.StrikeFrame.Stop.Activated:Connect(function() -- Line: 203
        -- upvalues: u9 (copy)
        if u9.StrikeVein then
            u9.StrikeVein:Stop();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p10) -- Line: 208
        -- upvalues: u9 (copy)
        if p10.KeyCode == Enum.KeyCode.ButtonB and (u9.StrikeVein and (u9.Root.Visible and u9.StrikeFrame.Visible)) then
            u9.StrikeVein:Stop();
        end;
    end);
    InputMode.OnChanged(function() -- Line: 213, Name: stopLabel
        -- upvalues: u9 (copy), InputMode (ref)
        local Label = u9.StrikeFrame.Stop:FindFirstChild("Label");

        if Label then
            Label.Text = InputMode.IsGamepad() and `Stop ({InputMode.ButtonName(Enum.KeyCode.ButtonB)})` or "Stop";
        end;
    end);
    local Label = u9.StrikeFrame.Stop:FindFirstChild("Label");

    if Label then
        Label.Text = InputMode.IsGamepad() and `Stop ({InputMode.ButtonName(Enum.KeyCode.ButtonB)})` or "Stop";
    end;

    task.spawn(function() -- Line: 221
        -- upvalues: ReplicatedStorage (ref), u9 (copy)
        local GatherEvent = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("GatherEvent");
        u9.Connects.Remote = GatherEvent.OnClientEvent:Connect(function(p11, ...) -- Line: 223
            -- upvalues: u9 (ref)
            local v12 = u9["On" .. p11];

            if v12 then
                v12(u9, ...);

                return;
            end;

            if u9.Tithe and u9.Tithe["On" .. p11] then
                u9.Tithe["On" .. p11](u9.Tithe, ...);
            end;
        end);
    end);
    u9.Tithe = Tithe.new(u9);
    u9.Heart = Heart.new(u9);
    u9:Scale();
    u9:Refresh(true);

    return u9;
end;

function u7.Scale(p13) -- Line: 239
    -- upvalues: ScreenScale (copy)
    local AbsoluteSize = p13.Ui.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local HudScale = p13.Stage.HudScale;
    local Fit = ScreenScale.Fit;
    local Stage = p13.Stage;
    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    HudScale.Scale = Fit(Stage, (math.clamp(math_min_ret, 0.5, 1.25)));
end;

function u7.Play2D(p14, p15, p16, p17) -- Line: 245
    -- upvalues: FX (copy), Debris (copy)
    local v18 = FX;

    for _, v in string.split(p15, ".") do
        if v18 then
            v18 = v18:FindFirstChild(v);
        end;
    end;

    if not (v18 and v18:IsA("Sound")) then
        return;
    end;

    local v19 = v18:Clone();
    v19.Volume = p16 or v19.Volume;
    v19.PlaybackSpeed = p17 or v19.PlaybackSpeed;
    v19.Parent = p14.Root.Sounds;
    v19:Play();
    Debris:AddItem(v19, (v19.TimeLength > 0 and (v19.TimeLength or 6) or 6) / math.max(v19.PlaybackSpeed, 0.1) + 1);
end;

function u7.StartAmbience(u20) -- Line: 260
    -- upvalues: FX (copy), AmbienceHandler (copy), TweenService (copy)
    if u20.Ambience then
        return;
    end;

    local u21 = u20:Kind();
    local Sounds = FX:FindFirstChild("Sounds");
    local u22 = {};
    u20.Ambience = u22;

    if u21.Music == false then
        AmbienceHandler:StopAllMusic();
    elseif type(u21.Music) == "string" then
        u20.KindMusic = u21.Music;
        AmbienceHandler:SetMusic(u21.Music);
    elseif u20.KindMusic then
        u20.KindMusic = nil;
        local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");
        AmbienceHandler:SetMusic(GameFolder and GameFolder:GetAttribute("ZoneKey") == "HollowBelow" and "HollowCamp" or "ForestCamp");
    end;

    if u21.Eerie and Sounds then
        task.spawn(function() -- Line: 277
            -- upvalues: u20 (copy), u22 (copy), Sounds (copy), u21 (copy)
            u20:EerieLoop(u22, Sounds, u21.Eerie);
        end);
    end;

    local v23;

    if u21.Ambience == false then
        v23 = false;
    elseif Sounds then
        v23 = Sounds:FindFirstChild(u21.Ambience or "CaveAmbience");
    else
        v23 = Sounds;
    end;

    if not v23 then
        return;
    end;

    local function fadeIn(p24, p25, p26) -- Line: 283
        -- upvalues: TweenService (ref)
        local v27 = p24:Clone();
        local Volume = v27.Volume;
        v27.Volume = 0;
        v27.Looped = true;
        v27.Parent = p25;
        v27:Play();
        TweenService:Create(v27, TweenInfo.new(p26), {
            Volume = Volume
        }):Play();

        return v27;
    end;

    u22.Bed = fadeIn(v23, u20.Root.Sounds, 3);
    local u28;

    if u21.Wind == false then
        u28 = false;
    else
        u28 = Sounds:FindFirstChild("CaveMouthWind");
    end;

    if not u28 then
        return;
    end;

    task.spawn(function() -- Line: 296
        -- upvalues: u20 (copy), u22 (copy), fadeIn (copy), u28 (copy)
        local v29 = os.clock() + 15;

        while u20.Ambience == u22 and os.clock() < v29 do
            local Interactables = workspace:FindFirstChild("Interactables");

            if Interactables then
                Interactables = Interactables:FindFirstChild("CaveMouth");
            end;

            if Interactables then
                Interactables = Interactables:FindFirstChild("InteractionPart");
            end;

            if Interactables then
                u22.Wind = fadeIn(u28, Interactables, 3);

                return;
            end;

            task.wait(0.5);
        end;
    end);
end;

function u7.EerieLoop(p30, p31, p32, p33) -- Line: 311
    -- upvalues: LocalPlayer (copy), Debris (copy)
    local v34 = p33.Every or { 25, 55 };
    task.wait(math.random(v34[1], v34[2]) * 0.5);

    while p30.Ambience == p31 do
        local v35 = p33.Sounds[math.random(1, #p33.Sounds)];
        local v36 = p32:FindFirstChild(v35.Name);
        local v37 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

        if v36 and (v36:IsA("Sound") and v37) then
            local v38 = math.random() * 3.141592653589793 * 2;
            local math_random_ret = math.random(v35.Near or 30, v35.Far or 70);
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = workspace.Terrain;
            local Position = v37.Position;
            local v39 = math.cos(v38) * math_random_ret;
            local math_random_ret2 = math.random(2, 10);
            local v40 = math.sin(v38) * math_random_ret;
            Attachment.WorldPosition = Position + Vector3.new(v39, math_random_ret2, v40);
            local v41 = v36:Clone();
            v41.Looped = false;
            v41.Volume = v35.Volume or v41.Volume;
            v41.PlaybackSpeed = (v35.Speed or 1) * (0.92 + math.random() * 0.16);
            v41.RollOffMode = Enum.RollOffMode.InverseTapered;
            v41.RollOffMinDistance = 20;
            v41.RollOffMaxDistance = 220;
            v41.Parent = Attachment;
            v41:Play();
            Debris:AddItem(Attachment, (v41.TimeLength > 0 and (v41.TimeLength or 6) or 6) / math.max(v41.PlaybackSpeed, 0.1) + 1);
        end;

        task.wait(math.random(v34[1], v34[2]));
    end;
end;

function u7.StopAmbience(p42) -- Line: 340
    -- upvalues: TweenService (copy)
    local Ambience = p42.Ambience;

    if not Ambience then
        return;
    end;

    p42.Ambience = nil;

    for _, v in { Ambience.Bed, Ambience.Wind } do
        if v and v.Parent then
            local v43 = TweenService:Create(v, TweenInfo.new(1.2), {
                Volume = 0
            });
            v43.Completed:Connect(function() -- Line: 347
                -- upvalues: v (copy)
                v:Destroy();
            end);
            v43:Play();
        end;
    end;
end;

function u7.Kind(p44) -- Line: 355
    -- upvalues: GatherData (copy)
    return GatherData.For(p44.GameFolder:GetAttribute("GatherKind"));
end;

function u7.ApplyArt(p45) -- Line: 359
    -- upvalues: u1 (copy), u4 (copy)
    local v46 = p45.GameFolder:GetAttribute("GatherKind") or "";

    if p45.ArtName == v46 then
        return false;
    end;

    p45.ArtName = v46;
    local v47 = u1[v46];
    p45.Art = v47;
    local Tablet = p45.Tablet;
    local CaveArt = p45.CaveArt;
    Tablet.Slab.Image = v47 and v47.Slab or CaveArt.Slab;
    local Jar = Tablet:FindFirstChild("Jar");

    if Jar then
        local v48;

        if v47 == nil then
            v48 = false;
        else
            v48 = v47.Jar == true;
        end;

        Jar.Visible = v48;
        Tablet.JarFill.Visible = Jar.Visible;
        Tablet.JarHalo.Visible = Jar.Visible;
    end;

    Tablet.Slab.ImageColor3 = v47 and v47.Bark or CaveArt.SlabColour;
    Tablet.CracksStir.Image = v47 and v47.Stir or CaveArt.Stir;
    Tablet.CracksWake.Image = v47 and v47.Wake or CaveArt.Wake;
    Tablet.Fill.Art.Image = v47 and v47.Fill or CaveArt.Fill;

    for _, v in u4 do
        local v49 = Tablet:FindFirstChild(v);

        if v49 then
            v49.Visible = v47 == nil;
        end;
    end;

    local Coven = Tablet:FindFirstChild("Coven");

    if Coven then
        local v50;

        if v47 == nil then
            v50 = false;
        else
            v50 = not v47.Plain;
        end;

        Coven.Visible = v50;
    end;

    return true;
end;

function u7.ArtSound(p51, p52, p53) -- Line: 391
    local v54 = p51.Art and p51.Art.Sounds;

    if v54 then
        p53 = v54[p52] or p53;
    end;

    return p53;
end;

function u7.StageColour(p55, p56) -- Line: 396
    local Stages = p55:Kind().Stages;
    local v57 = Stages[p56] or Stages[1];

    return v57.Colour, v57.Name;
end;

function u7.Refresh(p58, p59) -- Line: 402
    -- upvalues: TweenService (copy)
    local GameFolder = p58.GameFolder;
    local v60 = GameFolder:GetAttribute("GatherDisturbance") or 0;
    local v61 = GameFolder:GetAttribute("GatherStage") or 1;
    local v62 = GameFolder:GetAttribute("GatherLantern") or 1;
    local v63, v64 = p58:StageColour(v61);
    local Tablet = p58.Tablet;
    local v65 = p58:Kind();
    local v66 = p58:ApplyArt();
    local v67 = v66 or p59;
    Tablet.Visible = v65.Tablet ~= false;

    if v66 and p58.Ambience then
        p58:StopAmbience();
        p58:StartAmbience();
    end;

    local v68 = math.clamp(v60 / v65.AmbushAt, 0, 1) * 516 + 0.5;
    local math_floor_ret = math.floor(v68);

    if math_floor_ret ~= p58.Fill or v67 then
        p58.Fill = math_floor_ret;
        local v69 = v67 and TweenInfo.new(0) or TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        TweenService:Create(Tablet.Fill, v69, {
            Size = UDim2.fromOffset(math_floor_ret, 24)
        }):Play();
        local v70 = math_floor_ret > 0 and math_floor_ret + 51 or 0;
        TweenService:Create(Tablet.Glow, v69, {
            Size = UDim2.fromOffset(v70, 66)
        }):Play();
        Tablet.Glow.Fade.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(math.clamp(v70 > 39 and 1 - 39 / v70 or 0.01, 0.01, 0.98), 0), NumberSequenceKeypoint.new(1, 1) });
    end;

    if v61 ~= p58.StageIndex or v67 then
        p58.StageIndex = v61;
        Tablet.Fill.Art.ImageColor3 = v63;
        Tablet.Glow.Art.ImageColor3 = v63;
        Tablet.StageName.Label.Text = v64;
        Tablet.StageName.Label.TextColor3 = v63;
        Tablet.CracksStir.Visible = v61 >= 2;
        Tablet.CracksWake.Visible = v61 >= 3;
        local Coven = Tablet:FindFirstChild("Coven");

        if p58.Art and (not p58.Art.Plain and Coven) then
            Coven.Eye.Image = p58.Art.Eyes[math.clamp(v61, 1, #p58.Art.Eyes)];
            local v71 = p58.Art.Irises[v61];
            Coven.Iris.Visible = v71 ~= nil;
            Coven.Iris.Image = v71 or "";
            Coven.Iris.ImageColor3 = v63;
            Coven.EyeGlow.ImageColor3 = v63;
            Coven.EyeGlow.ImageTransparency = v61 >= 3 and 0.45 or (v61 == 2 and 0.65 or 0.85);
        end;
    end;

    p58.LanternRatio = v62;
    local v72;

    if v62 > 0 then
        v72 = v62 <= v65.LanternLow / v65.Lantern;
    else
        v72 = false;
    end;

    p58.LanternLow = v72;
    p58:SetLantern(v62, 1);
    p58:SetJar(GameFolder:GetAttribute("GatherGlow") or 0, v67);
    p58:RefreshMouth();

    if GameFolder:GetAttribute("GatherActive") ~= true and p58.StrikeVein then
        p58:StopStrike();
    end;
end;

function u7.SetJar(p73, p74, p75) -- Line: 456
    -- upvalues: TweenService (copy)
    local Tablet = p73.Tablet;
    local JarFill = Tablet:FindFirstChild("JarFill");

    if not (JarFill and (p73.Art and p73.Art.Jar)) then
        return;
    end;

    local Glow = p73:Kind().Glow;
    local math_clamp_ret = math.clamp(p74 / (Glow and Glow.Max or 100), 0, 1);

    if math_clamp_ret == p73.JarRatio and not p75 then
        return;
    end;

    p73.JarRatio = math_clamp_ret;
    local v76 = p75 and TweenInfo.new(0) or TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(JarFill, v76, {
        Size = UDim2.fromOffset(66, (math.floor(math_clamp_ret * 66 + 0.5)))
    }):Play();
    TweenService:Create(Tablet.JarHalo, v76, {
        ImageTransparency = 1 - (math_clamp_ret * 0.55 + 0.15) * (math_clamp_ret > 0 and 1 or 0)
    }):Play();
end;

function u7.OnGlow(p77, p78, p79, p80) -- Line: 469
    -- upvalues: TweenService (copy)
    p77:SetJar(p78);

    if not p80 then
        return;
    end;

    p77:Banner("The jar brightens. Lamplit " .. (({ "I", "II", "III" })[p79] or p79), Color3.fromRGB(150, 236, 214));
    p77:Play2D("Sounds.GlowLevel", 0.7, 1);
    p77:ShakeTablet(0.6);
    local JarHalo = p77.Tablet:FindFirstChild("JarHalo");

    if JarHalo then
        JarHalo.ImageTransparency = 0;
        TweenService:Create(JarHalo, TweenInfo.new(0.9), {
            ImageTransparency = 1 - (0.15 + 0.55 * (p77.JarRatio or 0))
        }):Play();
    end;
end;

function u7.SetLantern(p81, p82, p83) -- Line: 483
    local Tablet = p81.Tablet;
    local Coven = Tablet:FindFirstChild("Coven");

    if p81.Art and p81.Art.Plain then
        return;
    end;

    if p81.Art and Coven then
        local v84 = p82 <= 0 and 0 or math.ceil(p82 * 3 - 0.001);

        for i = 1, 3 do
            local v85 = Coven:FindFirstChild("Wisp" .. i);
            local v86;

            if v85 then
                local v87 = i <= v84;
                local v88 = not (v87 and (i == v84 and (p81.LanternLow and p83))) and 1 or p83;
                v85.ImageTransparency = v87 and (math.clamp(1 - v88, 0, 0.6) or 0.8) or 0.8;
                v85.Glow.ImageTransparency = v87 and math.clamp(1 - 0.55 * v88, 0.4, 1) or 1;
                v86 = i;
            else
                v86 = i;
            end;
        end;

        return;
    end;

    if p82 <= 0 then
        Tablet.Flame.Scale.Scale = 0;
        Tablet.Flame.ImageTransparency = 1;
        Tablet.Halo.ImageTransparency = 1;

        return;
    end;

    Tablet.Flame.ImageTransparency = 0;
    Tablet.Flame.Scale.Scale = (0.55 + 0.45 * p82) * p83;
    Tablet.Halo.ImageTransparency = 1 - (0.25 + 0.55 * p82) * 0.6 * p83;
end;

function u7.RefreshMouth(p89) -- Line: 513
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret8 (copy)
    local Mouth = p89.Tablet.Mouth;
    local Seals = Mouth.Seals;
    local SealTemplate = Seals.SealTemplate;
    local v90;

    if (p89.GameFolder:GetAttribute("GatherLeaving") or 0) > 0 then
        v90 = p89.GameFolder:GetAttribute("GatherActive") == true;
    else
        v90 = false;
    end;

    if v90 and not Mouth.Visible then
        Mouth.Visible = true;
        Mouth.GroupTransparency = 1;
        Mouth.Position = p89.MouthHome + UDim2.fromOffset(0, 12);
        TweenService:Create(Mouth, TweenInfo_new_ret, {
            GroupTransparency = 0,
            Position = p89.MouthHome
        }):Play();
    elseif not v90 then
        Mouth.Visible = false;
    end;

    if not v90 then
        return;
    end;

    local v91 = p89.Ui:PartyMembers();
    local v92 = {};

    for _, child in Seals:GetChildren() do
        if child:IsA("Frame") and child ~= SealTemplate then
            v92[child.Name] = child;
        end;
    end;

    for i, v in v91 do
        local v93 = v92[v.Name];

        if not v93 then
            v93 = SealTemplate:Clone();
            v93.Name = v.Name;
            v93.Visible = true;
            v93.Headshot.Image = `rbxthumb://type=AvatarHeadShot&id={v.UserId}&w=100&h=100`;
            v93.Parent = Seals;
        end;

        v92[v.Name] = nil;
        v93.LayoutOrder = i;
        local Attribute = v:GetAttribute("GatherLeaving");
        local v94;

        if Attribute == nil then
            v94 = false;
        else
            v94 = (Attribute == true and "Exit" or Attribute) == (p89.GameFolder:GetAttribute("GatherHeldAt") or "Exit");
        end;

        v93.Ring.ImageColor3 = v94 and Color3_fromRGB_ret4 or Color3_fromRGB_ret8;
        v93.Headshot.ImageTransparency = v94 and 0 or 0.55;
    end;

    for _, v in v92 do
        v:Destroy();
    end;
end;

function u7.Banner(u95, u96, p97, p98) -- Line: 556
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy)
    local Banner = u95.Tablet.Banner;
    u95.BannerToken = (u95.BannerToken or 0) + 1;
    local BannerToken = u95.BannerToken;
    local Text = Banner.Text;
    local Offset = Banner.Size.X.Offset;
    local success, result = pcall(function() -- Line: 562
        -- upvalues: u96 (copy), Text (copy)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u96;
        GetTextBoundsParams.Font = Text.FontFace;
        GetTextBoundsParams.Size = 28;
        GetTextBoundsParams.Width = 4000;

        return game:GetService("TextService"):GetTextBoundsAsync(GetTextBoundsParams);
    end);
    local v99 = (success and result.X or #u96 * 13) > Offset - 2 * (Banner.RuleL.Size.X.Offset + 18);
    Banner.RuleL.Visible = not v99;
    Banner.RuleR.Visible = not v99;

    if v99 then
        Text.AutomaticSize = Enum.AutomaticSize.None;
        Text.TextWrapped = true;
        Text.TextSize = 24;
        Text.Size = UDim2.fromOffset(Offset - 24, 62);
        Banner.Size = UDim2.fromOffset(Offset, 64);
    else
        Text.AutomaticSize = Enum.AutomaticSize.X;
        Text.TextWrapped = false;
        Text.TextSize = 28;
        Text.Size = UDim2.fromOffset(0, 40);
        Banner.Size = UDim2.fromOffset(Offset, 42);
    end;

    Text.Text = u96;
    Text.TextColor3 = p97;
    Banner.RuleL.BackgroundColor3 = p97;
    Banner.RuleR.BackgroundColor3 = p97;
    Banner.Visible = true;
    Banner.GroupTransparency = 1;
    Banner.Position = u95.BannerHome + UDim2.fromOffset(0, 12);
    TweenService:Create(Banner, TweenInfo_new_ret, {
        GroupTransparency = 0,
        Position = u95.BannerHome
    }):Play();
    task.delay(p98 or 2.6, function() -- Line: 595
        -- upvalues: u95 (copy), BannerToken (copy), TweenService (ref), Banner (copy), TweenInfo_new_ret2 (ref)
        if u95.BannerToken ~= BannerToken then
            return;
        end;

        local v100 = TweenService:Create(Banner, TweenInfo_new_ret2, {
            GroupTransparency = 1
        });
        v100.Completed:Connect(function() -- Line: 598
            -- upvalues: u95 (ref), BannerToken (ref), Banner (ref)
            if u95.BannerToken == BannerToken then
                Banner.Visible = false;
            end;
        end);
        v100:Play();
    end);
end;

function u7.ShakeTablet(u101, u102) -- Line: 607
    local Tablet = u101.Tablet;
    task.spawn(function() -- Line: 609
        -- upvalues: Tablet (copy), u101 (copy), u102 (copy)
        for i = 1, 6 do
            local v103 = 1 - i / 7;
            Tablet.Position = u101.TabletHome + UDim2.fromOffset(math.random(-6, 6) * u102 * v103, math.random(-2, 2) * u102 * v103);
            task.wait(0.05);
            local _ = i;
        end;

        Tablet.Position = u101.TabletHome;
    end);
end;

function u7.Kick(p104, p105, p106) -- Line: 619
    local os_clock_ret = os.clock();

    if p104.ShakeEnd < os_clock_ret then
        p104.ShakePower = 0;
    end;

    p104.ShakePower = math.max(p104.ShakePower, p105);
    p104.ShakeLength = math.max(p106, 0.05);
    p104.ShakeEnd = math.max(p104.ShakeEnd, os_clock_ret + p106);
    p104:StartLoop();
end;

function u7.StartLoop(u107) -- Line: 630
    -- upvalues: RunService (copy)
    if u107.Connects.Loop then
        return;
    end;

    u107.Connects.Loop = RunService.RenderStepped:Connect(function() -- Line: 632
        -- upvalues: u107 (copy)
        u107:Step();
    end);
end;

function u7.Step(p108) -- Line: 637
    -- upvalues: LocalPlayer (copy)
    local os_clock_ret = os.clock();
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if os_clock_ret < p108.ShakeEnd and Character then
        local v109 = p108.ShakePower * math.clamp((p108.ShakeEnd - os_clock_ret) / p108.ShakeLength, 0, 1);
        local v110 = math.noise(os_clock_ret * 22, 1.3) * v109;
        local v111 = math.noise(os_clock_ret * 22, 7.1) * v109;
        local v112 = math.noise(os_clock_ret * 22, 4.4) * v109 * 0.5;
        Character.CameraOffset = Vector3.new(v110, v111, v112);
        p108.Shaking = true;
    elseif p108.Shaking then
        p108.Shaking = false;

        if Character then
            Character.CameraOffset = Vector3.new(0, 0, 0);
        end;
    end;

    if p108.Root.Visible then
        p108.Tablet.Glow.GroupTransparency = math.sin(os_clock_ret * 2.4) * 0.1 + 0.14;

        if p108.LanternLow then
            p108:SetLantern(p108.LanternRatio or 0, 0.7 + math.random() * 0.35);
        end;

        if p108.StrikeVein then
            p108:StepStrike(os_clock_ret);
        end;
    elseif not p108.Shaking then
        p108.Connects.Loop:Disconnect();
        p108.Connects.Loop = nil;
    end;
end;

function u7.BuildPips(p113, p114) -- Line: 667
    local Pips = p113.StrikeFrame.Pips;
    local PipTemplate = Pips.PipTemplate;

    for _, child in Pips:GetChildren() do
        if child:IsA("ImageLabel") and child ~= PipTemplate then
            child:Destroy();
        end;
    end;

    local v115 = p114.Model:GetAttribute("VeinMaxHP") or 6;
    local math_ceil_ret = math.ceil(v115 / 12);
    p113.PipPer = math.max(1, math_ceil_ret);

    for i = 1, math.ceil(v115 / p113.PipPer) do
        local v116 = PipTemplate:Clone();
        v116.Name = "Pip" .. i;
        v116.LayoutOrder = i;
        v116.Visible = true;
        v116.Parent = Pips;
        local _ = i;
    end;

    p113:RefreshStrikePips(p114);
end;

function u7.RefreshStrikePips(p117, p118) -- Line: 687
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret7 (copy)
    if p118 ~= p117.StrikeVein then
        return;
    end;

    local v119 = p118.Model:GetAttribute("VeinHP") or 0;
    local v120 = p117.PipPer or 1;

    for _, child in p117.StrikeFrame.Pips:GetChildren() do
        if child:IsA("ImageLabel") and child.Visible then
            child.ImageColor3 = (child.LayoutOrder - 1) * v120 < v119 and Color3_fromRGB_ret2 or Color3_fromRGB_ret7;
        end;
    end;
end;

function u7.RefreshStreak(p121) -- Line: 698
    -- upvalues: Strike (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret7 (copy)
    local v122 = p121.Streak or 0;

    for i = 1, 3 do
        local v123 = p121.StrikeFrame.Streak:FindFirstChild("Pip" .. i);
        local v124;

        if v123 then
            v123.ImageColor3 = (Strike.Streak < v122 and true or i <= v122) and (Strike.Streak < v122 and Color3_fromRGB_ret5 or Color3_fromRGB_ret4) or Color3_fromRGB_ret7;
            v124 = i;
        else
            v124 = i;
        end;
    end;
end;

function u7.StartStrike(u125, p126) -- Line: 709
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), ContextActionService (copy), u2 (copy)
    if u125.StrikeVein == p126 then
        return;
    end;

    u125:StopStrike();
    u125.StrikeVein = p126;
    u125.Streak = 0;
    u125.Strikes = 0;
    local StrikeFrame = u125.StrikeFrame;
    local v127 = p126:Info();
    StrikeFrame.Title.Text = v127.Name;
    StrikeFrame.Hint.Visible = not u125.StrikeTaught;
    StrikeFrame.Hint.Text = "Strike as the ring closes";
    StrikeFrame.Word.Visible = false;
    StrikeFrame.Ring.Approach.Visible = false;
    StrikeFrame.Ring.Burst.ImageTransparency = 1;
    u125:BuildPips(p126);
    u125:RefreshStreak();
    u125.Cycle = os.clock() + 0.45;
    u125.LockUntil = 0;
    StrikeFrame.Visible = true;
    StrikeFrame.Pop.Scale = 0.85;
    TweenService:Create(StrikeFrame.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    ContextActionService:BindActionAtPriority("GatherStrike", function(p128, p129) -- Line: 731
        -- upvalues: u125 (copy)
        if p129 == Enum.UserInputState.Begin then
            u125:OnStrikeInput();
        end;

        return Enum.ContextActionResult.Sink;
    end, false, Enum.ContextActionPriority.High.Value + 50, table.unpack(u2));
    u125:StartLoop();
end;

function u7.StopStrike(u130, p131) -- Line: 740
    -- upvalues: ContextActionService (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    if p131 and p131 ~= u130.StrikeVein then
        return;
    end;

    if not u130.StrikeVein then
        return;
    end;

    u130.StrikeVein = nil;
    ContextActionService:UnbindAction("GatherStrike");
    local StrikeFrame = u130.StrikeFrame;
    local v132 = TweenService:Create(StrikeFrame.Pop, TweenInfo_new_ret2, {
        Scale = 0.85
    });
    v132.Completed:Connect(function() -- Line: 747
        -- upvalues: u130 (copy), StrikeFrame (copy)
        if not u130.StrikeVein then
            StrikeFrame.Visible = false;
        end;
    end);
    v132:Play();
end;

function u7.StepStrike(p133, p134) -- Line: 755
    -- upvalues: Strike (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
    local Ring = p133.StrikeFrame.Ring;
    local v135 = p134 - p133.Cycle;
    local v136 = p134 < p133.LockUntil;

    if not v136 and Strike.Approach + Strike.Linger < v135 then
        p133.Cycle = p134 + Strike.Gap;
        v135 = p134 - p133.Cycle;
    end;

    local v137 = not v136;

    if v137 then
        if v135 >= 0 then
            v137 = v135 <= Strike.Approach + Strike.Linger;
        else
            v137 = false;
        end;
    end;

    local Approach = Ring.Approach;
    Approach.Visible = v137;
    local v138 = math.abs(v135 - Strike.Approach) <= Strike.Window;

    if v137 then
        local math_clamp_ret = math.clamp(v135 / Strike.Approach, 0, 1);
        local math_floor_ret = math.floor((2.4 - math_clamp_ret * 1.4) * 135 + 0.5);
        Approach.Size = UDim2.fromOffset(math_floor_ret, math_floor_ret);
        Approach.ImageColor3 = v138 and Color3_fromRGB_ret5 or Color3_fromRGB_ret4;
        Approach.ImageTransparency = Strike.Approach + Strike.Window < v135 and math.clamp((v135 - Strike.Approach - Strike.Window) / 0.11, 0, 1) or 1 - (math_clamp_ret * 0.65 + 0.35);
    end;

    Ring.Art.ImageColor3 = v137 and (v138 and Color3_fromRGB_ret3) or Color3_fromRGB_ret2;
end;

function u7.StrikeWord(u139, p140, p141) -- Line: 779
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local Word = u139.StrikeFrame.Word;
    u139.WordToken = (u139.WordToken or 0) + 1;
    local WordToken = u139.WordToken;
    Word.Text = p140;
    Word.TextColor3 = p141 == "Flawless" and Color3_fromRGB_ret5 or (p141 == "Glancing" and Color3_fromRGB_ret6 or Color3_fromRGB_ret);
    Word.Visible = true;
    Word.TextTransparency = 0;
    Word.UIStroke.Transparency = 0;
    Word.Position = UDim2.fromOffset(210, 132);
    Word.Pop.Scale = 0.6;
    TweenService:Create(Word.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    TweenService:Create(Word, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.fromOffset(210, 96)
    }):Play();
    task.delay(0.55, function() -- Line: 792
        -- upvalues: u139 (copy), WordToken (copy), TweenService (ref), Word (copy)
        if u139.WordToken ~= WordToken then
            return;
        end;

        TweenService:Create(Word, TweenInfo.new(0.35), {
            TextTransparency = 1
        }):Play();
        TweenService:Create(Word.UIStroke, TweenInfo.new(0.35), {
            Transparency = 1
        }):Play();
    end);
end;

function u7.BurstRing(p142, p143) -- Line: 799
    -- upvalues: TweenService (copy)
    local Burst = p142.StrikeFrame.Ring.Burst;
    Burst.ImageColor3 = p143;
    Burst.ImageTransparency = 0;
    Burst.Scale.Scale = 0.6;
    TweenService:Create(Burst.Scale, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1.25
    }):Play();
    TweenService:Create(Burst, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 1
    }):Play();
end;

function u7.ShakeRing(u144) -- Line: 808
    local Ring = u144.StrikeFrame.Ring;
    task.spawn(function() -- Line: 810
        -- upvalues: Ring (copy), u144 (copy)
        for i = 1, 5 do
            local v145 = 1 - i / 6;
            Ring.Position = u144.RingHome + UDim2.fromOffset(math.random(-9, 9) * v145, math.random(-3, 3) * v145);
            task.wait(0.05);
            local _ = i;
        end;

        Ring.Position = u144.RingHome;
    end);
end;

function u7.OnStrikeInput(p146) -- Line: 820
    -- upvalues: Strike (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), AmbienceHandler (copy)
    local StrikeVein = p146.StrikeVein;

    if not StrikeVein then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret < p146.LockUntil then
        return;
    end;

    local v147 = os_clock_ret - p146.Cycle;

    if v147 < 0 then
        return;
    end;

    local u148 = math.abs(v147 - Strike.Approach) <= Strike.Window;
    p146.Streak = u148 and ((p146.Streak or 0) + 1 or 0) or 0;
    local v149;

    if u148 then
        v149 = p146.Streak > Strike.Streak;
    else
        v149 = u148;
    end;

    p146.Strikes = (p146.Strikes or 0) + 1;
    p146.LockUntil = os_clock_ret + Strike.Cooldown + 0.05;
    p146.Cycle = p146.LockUntil + Strike.Gap;
    p146.StrikeFrame.Ring.Approach.Visible = false;
    p146:StrikeWord(v149 and "Flawless" or (u148 and "Clean" or "Glancing"), v149 and "Flawless" or (u148 and "Clean" or "Glancing"));

    if u148 then
        p146:BurstRing(v149 and Color3_fromRGB_ret5 or Color3_fromRGB_ret4);
        AmbienceHandler:PlaySound("SkillCheckHit", true);
    else
        p146:ShakeRing();
        AmbienceHandler:PlaySound("SkillCheckMissed", true);
    end;

    p146:RefreshStreak();
    local Hint = p146.StrikeFrame.Hint;

    if Hint.Visible then
        if p146.Streak >= Strike.Streak then
            Hint.Text = "Flawless strikes knock chunks loose";
        elseif u148 then
            Hint.Text = "Keep the rhythm";
        end;

        if p146.Strikes >= 5 then
            p146.StrikeTaught = true;
            Hint.Visible = false;
        end;
    end;

    task.spawn(function() -- Line: 855
        -- upvalues: StrikeVein (copy), u148 (copy)
        StrikeVein:Strike(u148 and "Clean" or "Glancing");
    end);
end;

function u7.WorldPoint(p150, p151) -- Line: 860
    local v152, v153 = workspace.CurrentCamera:WorldToViewportPoint(p151);

    if not v153 then
        return nil;
    end;

    local v154 = p150.Ui.MainUI.IgnoreGuiInset and Vector2.zero or game:GetService("GuiService"):GetGuiInset();

    return Vector2.new(v152.X, v152.Y) - v154;
end;

function u7.FloatText(p155, p156, p157, p158, p159) -- Line: 868
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), Debris (copy)
    local v160 = p155:WorldPoint(p156);

    if not v160 then
        return;
    end;

    local u161 = p155.Root.LootTemplate:Clone();
    u161.Name = "Pop";
    u161.Visible = true;
    u161.Text.Text = p157;
    u161.Text.TextColor3 = p158;
    local Scale = p155.Stage.HudScale.Scale;
    u161.Pop.Scale = 0.5 * Scale;
    local UDim2_fromOffset_ret = UDim2.fromOffset(v160.X, v160.Y - (p159 - 1) * 40 * Scale);
    u161.Position = UDim2_fromOffset_ret;
    u161.Parent = p155.Root;
    TweenService:Create(u161.Pop, TweenInfo_new_ret, {
        Scale = Scale
    }):Play();
    TweenService:Create(u161, TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2_fromOffset_ret + UDim2.fromOffset(46 * Scale, -90 * Scale)
    }):Play();
    task.delay(0.75, function() -- Line: 884
        -- upvalues: u161 (copy), TweenService (ref)
        if u161.Parent then
            TweenService:Create(u161.Text, TweenInfo.new(0.5), {
                TextTransparency = 1
            }):Play();
            TweenService:Create(u161.Text.UIStroke, TweenInfo.new(0.5), {
                Transparency = 1
            }):Play();
        end;
    end);
    Debris:AddItem(u161, 1.4);
end;

function u7.Callout(p162, p163, p164, p165) -- Line: 893
    p162:FloatText(p163, p164, p165, 1);
end;

function u7.OnLoot(u166, u167, p168) -- Line: 897
    -- upvalues: u3 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret (copy)
    for i, v in p168 or {} do
        local u169 = v.Item == "Gold" and "Gold" or (u3[v.Item] or v.Item);
        task.delay((i - 1) * 0.12, function() -- Line: 900
            -- upvalues: u166 (copy), u167 (copy), v (copy), u169 (copy), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret (ref), i (copy)
            u166:FloatText(u167, "+" .. v.Quantity .. " " .. u169, v.Item == "Gold" and Color3_fromRGB_ret9 or Color3_fromRGB_ret, i);
        end);
    end;
end;

function u7.OnStage(p170, p171) -- Line: 906
    -- upvalues: u6 (copy)
    local v172 = p170:StageColour(p171);
    local StageBanners = p170:Kind().StageBanners;
    local v173 = StageBanners and StageBanners[p171] or u6[p171];

    if v173 then
        p170:Banner(v173, v172);
    end;

    p170:ShakeTablet(p171 >= 3 and 1.4 or 1);
    p170:Kick(p171 >= 3 and 0.55 or 0.35, p171 >= 3 and 1.2 or 0.9);
    p170:Play2D(p170:ArtSound("Stage" .. p171) or p170:ArtSound("Stage", "Sounds.CaveRumble"), p171 >= 3 and 0.9 or 0.6, p171 >= 3 and 0.9 or 1);

    if p171 >= 3 then
        p170:Play2D("Sounds.AwakeningSting", 0.5, 0.85);
    end;

    p170:DustFall(p171 >= 3 and 2 or 1);
end;

function u7.DustFall(p174, p175) -- Line: 922
    -- upvalues: LocalPlayer (copy), FX (copy), Debris (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    local v176 = FX:FindFirstChild("Gather") and FX.Gather:FindFirstChild("CeilingDust");

    if not (Character and (v176 and p174:Kind().Dust ~= false)) then
        return;
    end;

    local v177 = v176:Clone();
    v177.CFrame = CFrame.new(Character.Position + Vector3.new(0, 14, 0));
    v177.Parent = workspace.IgnoreFolder;
    p174:Play2D("Sounds.DustTrickle", math.clamp(0.3 + 0.15 * p175, 0.3, 0.8), 0.95 + math.random() * 0.1);

    for _, descendant in v177:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local v178 = (descendant:GetAttribute("EmitCount") or 10) * p175;
            descendant:Emit((math.floor(v178)));
        end;
    end;

    Debris:AddItem(v177, 6);
end;

function u7.OnSpike(p179, p180) -- Line: 939
    p179:Kick(math.clamp((p180 or 8) / 40, 0.15, 0.6), 0.45);
    p179:ShakeTablet((math.clamp((p180 or 8) / 12, 0.6, 1.6)));
end;

function u7.OnWake(p181, p182) -- Line: 945
    -- upvalues: u5 (copy), TweenService (copy)
    local Heralds = p181:Kind().Heralds;
    local v183 = Heralds and Heralds[p182] or u5[p182];

    if not v183 then
        return;
    end;

    if p181.StrikeVein then
        p181.StrikeVein:Stop();
    end;

    local Herald = p181.Herald;
    Herald.Kicker.Text = v183.Kicker;
    Herald.Title.Text = v183.Title;
    Herald.Visible = true;
    Herald.GroupTransparency = 1;
    Herald.Title.Stamp.Scale = 1.7;
    TweenService:Create(Herald, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        GroupTransparency = 0
    }):Play();
    TweenService:Create(Herald.Title.Stamp, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    p181:Kick(0.9, 1.6);
    p181:ShakeTablet(2);
    p181:Play2D("Sounds.EncounterStart", 0.9, 0.9);
    p181:Play2D(p181:ArtSound("Wake", "Sounds.CaveWakes"), 0.9, 1);
    local WakeSound = p181:Kind().WakeSound;

    if WakeSound then
        p181:Play2D("Sounds." .. WakeSound);
    end;

    p181:DustFall(3);
    task.delay(2.4, function() -- Line: 969
        -- upvalues: TweenService (ref), Herald (copy)
        local v184 = TweenService:Create(Herald, TweenInfo.new(0.5), {
            GroupTransparency = 1
        });
        v184.Completed:Connect(function() -- Line: 971
            -- upvalues: Herald (ref)
            Herald.Visible = false;
        end);
        v184:Play();
    end);
end;

function u7.OnLanternLow(p185) -- Line: 978
    -- upvalues: Color3_fromRGB_ret4 (copy)
    local LightText = p185:Kind().LightText;
    p185:Banner(LightText and LightText.Low or "Your lantern gutters", Color3_fromRGB_ret4);
    p185:Play2D(p185:ArtSound("Light", "Sounds.LanternSputter"), 0.6, 1);
end;

function u7.OnLanternOut(p186) -- Line: 984
    local LightText = p186:Kind().LightText;
    p186:Banner(LightText and LightText.Out or "Your lantern is out", Color3.fromRGB(232, 96, 82), 3.2);
    p186:Play2D(p186:ArtSound("Light", "Sounds.LanternsSnuff"), 0.7, 0.85);
end;

function u7.OnPocket(p187, p188) -- Line: 990
    -- upvalues: Color3_fromRGB_ret5 (copy)
    if p187:Kind().Secrets and (p188 and not string.find(p188, "Patch")) then
        return;
    end;

    p187:Banner(p187:Kind().PocketText or "A hidden pocket opens", Color3_fromRGB_ret5);
    p187:Kick(0.4, 0.6);
end;

function u7.FindFX(p189, p190) -- Line: 996
    -- upvalues: FX (copy)
    local v191 = FX;

    for _, v in string.split(p190, ".") do
        if v191 then
            v191 = v191:FindFirstChild(v);
        end;
    end;

    return v191;
end;

function u7.SoundAt(p192, p193, p194, p195, p196) -- Line: 1004
    -- upvalues: Debris (copy)
    local v197 = p192:FindFX(p193);

    if not (v197 and v197:IsA("Sound")) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p194;
    local v198 = v197:Clone();
    v198.Volume = p195 or v198.Volume;
    v198.PlaybackSpeed = p196 or v198.PlaybackSpeed;
    v198.Parent = Attachment;
    v198:Play();
    Debris:AddItem(Attachment, (v198.TimeLength > 0 and (v198.TimeLength or 6) or 6) / math.max(v198.PlaybackSpeed, 0.1) + 1);
end;

function u7.EmitAt(p199, p200, p201, p202) -- Line: 1018
    -- upvalues: Debris (copy)
    local v203 = p199:FindFX(p200);

    if not (v203 and v203:IsA("Attachment")) then
        return;
    end;

    local v204 = v203:Clone();
    v204.Parent = workspace.Terrain;
    v204.WorldPosition = p201;

    for _, descendant in v204:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local v205 = (descendant:GetAttribute("EmitCount") or 8) * (p202 or 1);
            local math_round_ret = math.round(v205);
            descendant:Emit((math.max(1, math_round_ret)));
        end;
    end;

    Debris:AddItem(v204, 4);
end;

function u7.Heave(p206, p207, p208) -- Line: 1032
    -- upvalues: TweenService (copy), Debris (copy)
    local v209 = workspace:FindFirstChild("IgnoreFolder") or workspace;

    for i = 1, 3 do
        local u210 = 1 + math.random() * 1.3;
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Slate;
        Part.Color = Color3.fromRGB(86 + math.random(-8, 8), 72 + math.random(-6, 6), 58);
        local v211 = u210 * (0.7 + math.random() * 0.5);
        local v212 = u210 * (0.8 + math.random() * 0.4);
        Part.Size = Vector3.new(u210, v211, v212);
        local v213 = p208 * (math.random() * 2.4 - 1.2);
        local u214 = CFrame.new(p207 + v213 + Vector3.new(0, u210 * 0.25, 0)) * CFrame.Angles(math.random() * 0.9, math.random() * 6.28, math.random() * 0.9);
        Part.CFrame = u214 - Vector3.new(0, u210 + 0.6, 0);
        Part.Parent = v209;
        TweenService:Create(Part, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            CFrame = u214
        }):Play();
        task.delay(1.3 + math.random() * 0.5, function() -- Line: 1050
            -- upvalues: TweenService (ref), Part (copy), u214 (copy), u210 (copy), Debris (ref)
            TweenService:Create(Part, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                CFrame = u214 - Vector3.new(0, u210 + 0.8, 0)
            }):Play();
            Debris:AddItem(Part, 0.8);
        end);
        local _ = i;
    end;

    p206:EmitAt("Combat.DodgeDust", p207, 0.6);
end;

function u7.OnPasses(u215, u216, p217, u218) -- Line: 1058
    -- upvalues: LocalPlayer (copy)
    if type(u216) ~= "table" or #u216 < 2 then
        return;
    end;

    local v219 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

    if v219 then
        v219 = (v219.Position - u216[1]).Magnitude < 40;
    end;

    u215:SoundAt("Sounds.CaveRumble", u216[1], 0.9, 0.75);
    u215:EmitAt("Combat.DodgeDust", u216[1], 1.2);

    if v219 then
        u215:Kick(0.18, p217 or 1.5);
    end;

    task.delay(p217 or 1.5, function() -- Line: 1067
        -- upvalues: u216 (copy), u215 (copy), LocalPlayer (ref), u218 (copy)
        local v220 = 0;

        for i = 2, #u216 do
            local v221 = u216[i - 1];
            local v222 = u216[i];
            local Magnitude = (v222 - v221).Magnitude;
            local v223 = Magnitude > 0 and ((v222 - v221) / Magnitude or Vector3.new(0, 0, 1)) or Vector3.new(0, 0, 1);
            local Vector3_new_ret = Vector3.new(-v223.Z, 0, v223.X);

            while v220 < Magnitude do
                local v224 = v221 + v223 * v220;
                u215:Heave(v224, Vector3_new_ret);
                local v225 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

                if v225 and (v225.Position - v224).Magnitude < 16 then
                    u215:Kick(0.22, 0.25);
                end;

                task.wait(1.7 / (u218 or 16));
                v220 = v220 + 1.7;
            end;

            v220 = v220 - Magnitude;

            if i % 3 == 0 then
                u215:SoundAt("Sounds.PickImpact2", v222, 0.45, 0.6);
            end;
        end;

        u215:SoundAt("Sounds.WallCollapse", u216[#u216], 0.7, 1.1);
        u215:EmitAt("Combat.DodgeDust", u216[#u216], 2);
    end);
end;

function u7.OnKnocked(p226, p227, p228) -- Line: 1096
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local u229;

    if Character then
        u229 = Character:FindFirstChildOfClass("Humanoid");
    else
        u229 = Character;
    end;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if not (u229 and Character) then
        return;
    end;

    local v230 = typeof(p227) == "Vector3" and p227 and p227 or Vector3.new(0, 0, 1);
    u229.PlatformStand = true;
    Character.AssemblyLinearVelocity = v230 * 16 + Vector3.new(0, 20, 0);
    Character.AssemblyAngularVelocity = Vector3.new(v230.Z, 0, -v230.X) * 7;
    p226:Kick(0.6, 0.5);
    p226:ShakeTablet(1.2);
    p226:Play2D("Sounds.PickImpact2", 0.8, 0.7);
    task.delay(p228 or 1.5, function() -- Line: 1108
        -- upvalues: u229 (copy)
        if u229.Parent then
            u229.PlatformStand = false;
            u229:ChangeState(Enum.HumanoidStateType.GettingUp);
        end;
    end);
end;

function u7.OnWellPreload(p231, u232) -- Line: 1116
    if type(u232) ~= "table" then
        return;
    end;

    task.spawn(function() -- Line: 1118
        -- upvalues: u232 (copy)
        local u233 = {};

        for _, v in u232 do
            if type(v) == "string" then
                local Animation = Instance.new("Animation");
                Animation.AnimationId = v;
                table.insert(u233, Animation);
            end;
        end;

        for _, child in game:GetService("ReplicatedStorage").Storage.FX.Sounds:GetChildren() do
            if child:IsA("Sound") and child.Name:sub(1, 6) == "HexMaw" then
                table.insert(u233, child);
            end;
        end;

        pcall(function() -- Line: 1133
            -- upvalues: u233 (copy)
            game:GetService("ContentProvider"):PreloadAsync(u233);
        end);
    end);
end;

function u7.OnWaystationPreload(p234, u235) -- Line: 1139
    -- upvalues: ReplicatedStorage (copy)
    task.spawn(function() -- Line: 1140
        -- upvalues: u235 (copy), ReplicatedStorage (ref)
        local v236 = {};

        for _, v in u235 or {} do
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. v;
            table.insert(v236, Animation);
        end;

        local BossCinematic = ReplicatedStorage.Storage.UI:FindFirstChild("BossCinematic");

        if BossCinematic then
            table.insert(v236, BossCinematic);
        end;

        local PreloadAsync = game:GetService("ContentProvider").PreloadAsync;
        local ContentProvider = game:GetService("ContentProvider");
        pcall(PreloadAsync, ContentProvider, v236);
    end);
end;

function u7.OnWaystationIntro(p237, p238) -- Line: 1155
    task.spawn(require(script:WaitForChild("WaystationIntro")).Play, p238);
end;

function u7.OnWellCutscene(p239, p240) -- Line: 1159
    task.spawn(require(script:WaitForChild("WellCutscene")).Play, p240);
end;

function u7.OnEmberCutscene(p241, p242) -- Line: 1163
    task.spawn(require(script:WaitForChild("EmberCutscene")).Play, p242);
end;

function u7.OnSecret(p243, p244) -- Line: 1167
    -- upvalues: Color3_fromRGB_ret5 (copy)
    if not p244 then
        return;
    end;

    p243:Banner(p244, Color3_fromRGB_ret5, 3);
    p243:Kick(0.35, 0.5);
end;

function u7.OnFinish(p245, p246) -- Line: 1173
    local v247 = p246 == "Gate" and p245:ArtSound("Gate");

    if v247 then
        p245:Play2D(v247, 0.9, 1);
    end;

    if p245.StrikeVein then
        p245.StrikeVein:Stop();
    end;

    p245:StopStrike();
    p245.Tablet.Mouth.Visible = false;
end;

function u7.OnState(p248, p249) -- Line: 1187
    if p248.Tithe then
        p248.Tithe:OnState(p249);
    end;

    if p248.Heart then
        p248.Heart:OnState(p249);
    end;

    if p249 == "Gather" then
        p248:StartAmbience();

        return;
    end;

    p248.KindMusic = nil;
    p248:StopAmbience();
    p248:StopStrike();
    p248.Herald.Visible = false;
    p248.Tablet.Banner.Visible = false;
end;

return u7;
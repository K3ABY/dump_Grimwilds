-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local AmbienceHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("AmbienceHandler"));
local GatherNode = require(script.Parent.GatherNode);
local Data = GatherNode.Data;
local GameFolder = ReplicatedStorage:WaitForChild("GameFolder");
local u1 = setmetatable({}, GatherNode);
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(78, 236, 226);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 170, 162);
local u2 = {
    Glowcap = {
        Fx = "Combat.DodgeDust",
        Scale = 0.6,
        Sound = "Sounds.GlowcapPluck",
        Volume = 0.7
    },
    GreatCap = {
        Fx = "Combat.DodgeDust",
        Scale = 1.6,
        Sound = "Sounds.GreatCapCut",
        Volume = 0.9
    },
    DelverTools = {
        Fx = "Combat.DodgeDust",
        Scale = 1,
        Sound = "Sounds.RemainsSearch",
        Volume = 0.7
    },
    Puffcap = {
        Fx = "Combat.DodgeDust",
        Scale = 0.6,
        Sound = "Sounds.GlowcapPluck",
        Volume = 0.6,
        Speed = 0.9
    },
    Carcass = {
        Fx = "Skills.MotherCocoon.Tear",
        Scale = 0.5,
        Sound = "Sounds.CarcassSkin",
        Volume = 0.7
    },
    WebSack = {
        Fx = "Skills.MotherCocoon.Tear",
        Scale = 1,
        Sound = "Sounds.CarcassSkin",
        Volume = 0.5,
        Speed = 1.25
    },
    Glint = {
        Fx = "OreHit",
        Scale = 0.35,
        Sound = "Sounds.AimGlint",
        Volume = 0.7,
        Speed = 1.15
    },
    Remains = {
        Fx = "Combat.DodgeDust",
        Scale = 1,
        Sound = "Sounds.RemainsSearch",
        Volume = 0.7
    },
    Cache = {
        Fx = "Combat.DodgeDust",
        Scale = 1.4,
        Sound = "Sounds.CacheOpen",
        Volume = 0.75
    },
    WardStone = {
        Fx = "OreHit",
        Scale = 0.8,
        Sound = "Sounds.WardStonePry",
        Volume = 0.75
    },
    WickerBundle = {
        Fx = "Combat.DodgeDust",
        Scale = 0.7,
        Sound = "Sounds.WickerPull",
        Volume = 0.47
    },
    Witchroot = {
        Fx = "Combat.DodgeDust",
        Scale = 0.8,
        Sound = "Sounds.HerbPull",
        Volume = 1.6,
        Speed = 0.9
    },
    Nightshade = {
        Fx = "Combat.DodgeDust",
        Scale = 0.6,
        Sound = "Sounds.HerbPull",
        Volume = 1.6,
        Speed = 1.05
    },
    Mandrake = {
        Fx = "Combat.DodgeDust",
        Scale = 1,
        Sound = "Sounds.HerbPull",
        Volume = 1.6,
        Speed = 0.85
    },
    Poppet = {
        Fx = "Skills.MotherCocoon.Tear",
        Scale = 0.5,
        Sound = "Sounds.PoppetSnip",
        Volume = 0.53
    },
    Cauldron = {
        Fx = "Combat.DodgeDust",
        Scale = 1.2,
        Sound = "Sounds.CauldronBurst",
        Volume = 0.25,
        Speed = 1.1
    },
    HexStone = {
        Fx = "OreHit",
        Scale = 0.8,
        Sound = "Sounds.WardStonePry",
        Volume = 0.75
    },
    StandingBlade = {
        Fx = "OreHit",
        Scale = 0.6,
        Sound = "Sounds.WardStonePry",
        Volume = 0.7,
        Speed = 1.1
    },
    RelicBlade = {
        Fx = "OreHit",
        Scale = 0.9,
        Sound = "Sounds.WardStonePry",
        Volume = 0.8,
        Speed = 0.9
    },
    BoneDrift = {
        Fx = "Combat.DodgeDust",
        Scale = 0.9,
        Sound = "Sounds.RemainsSearch",
        Volume = 0.7
    },
    FallenShield = {
        Fx = "Combat.DodgeDust",
        Scale = 1,
        Sound = "Sounds.WardStonePry",
        Volume = 0.6,
        Speed = 0.85
    },
    TornBanner = {
        Fx = "Skills.MotherCocoon.Tear",
        Scale = 0.6,
        Sound = "Sounds.PoppetSnip",
        Volume = 0.53,
        Speed = 0.9
    },
    Reliquary = {
        Fx = "Combat.DodgeDust",
        Scale = 1.2,
        Sound = "Sounds.CacheOpen",
        Volume = 0.75
    },
    Stormbulb = {
        Fx = "Combat.DodgeDust",
        Scale = 0.6,
        Sound = "Sounds.GlowcapPluck",
        Volume = 0.7,
        Speed = 0.95
    },
    Glassreed = {
        Fx = "OreHit",
        Scale = 0.45,
        Sound = "Sounds.GlassreedSnap",
        Volume = 0.7
    },
    Arcbloom = {
        Fx = "Combat.DodgeDust",
        Scale = 0.7,
        Sound = "Sounds.HerbPull",
        Volume = 1.5,
        Speed = 1.1
    },
    StruckTree = {
        Fx = "Combat.DodgeDust",
        Scale = 1,
        Sound = "Sounds.StruckTreeStrip",
        Volume = 0.8
    },
    Stormglass = {
        Fx = "OreHit",
        Scale = 0.8,
        Sound = "Sounds.StormglassPry",
        Volume = 0.8
    },
    StrikeGlass = {
        Fx = "OreHit",
        Scale = 0.5,
        Sound = "Sounds.StormglassPry",
        Volume = 0.7,
        Speed = 1.15
    }
};
local u3 = {
    Spores = {
        Text = "Spores!",
        Colour = Color3.fromRGB(196, 140, 230)
    },
    Burst = {
        Text = "Spiderlings!",
        Colour = Color3.fromRGB(232, 96, 82)
    },
    Map = {
        Text = "A Torn Map",
        Colour = Color3.fromRGB(255, 224, 138)
    },
    Shriek = {
        Text = "Mandrake!",
        Colour = Color3.fromRGB(170, 255, 110)
    },
    CauldronBurst = {
        Text = "It boils over!",
        Colour = Color3.fromRGB(170, 255, 110)
    },
    Lunge = {
        Text = "A Lure!",
        Colour = Color3.fromRGB(232, 96, 82)
    },
    LureCut = {
        Text = "Lure Cut",
        Colour = Color3.fromRGB(150, 236, 206)
    }
};

function u1.new(p4) -- Line: 59
    -- upvalues: GatherNode (copy), u1 (copy), GameFolder (copy), LocalPlayer (copy)
    local v5 = GatherNode.new(p4);
    local u6 = setmetatable(v5, u1);
    u6.Name = "Forage";
    local v7 = u6:Info();

    if u6.Prompt and v7 then
        u6.Prompt.HoldDuration = v7.Hold or 0;
    end;

    if u6:Kind() == "Glint" then
        u6.Sparkle = p4:FindFirstChild("Sparkle", true);

        if u6.Sparkle and not u6.Sparkle:IsA("ParticleEmitter") then
            u6.Sparkle = u6.Sparkle:FindFirstChildOfClass("ParticleEmitter");
        end;

        u6:WatchGlint();
    end;

    u6.Connects.Kind = p4:GetAttributeChangedSignal("Kind"):Connect(function() -- Line: 73
        -- upvalues: u6 (copy)
        local v8 = u6:Info();

        if u6.Prompt and v8 then
            u6.Prompt.HoldDuration = v8.Hold or 0;
        end;
    end);
    u6.Connects.GatherKind = GameFolder:GetAttributeChangedSignal("GatherKind"):Connect(function() -- Line: 79
        -- upvalues: u6 (copy)
        u6:RefreshPrompt();
    end);
    u6.Connects.Lure = p4:GetAttributeChangedSignal("Lure"):Connect(function() -- Line: 82
        -- upvalues: u6 (copy)
        u6:RefreshLure();
    end);

    if p4:GetAttribute("LampOnly") then
        u6.Connects.Lamp = LocalPlayer:GetAttributeChangedSignal("DelverLamp"):Connect(function() -- Line: 86
            -- upvalues: u6 (copy)
            u6:RefreshLamp();
        end);
        u6:RefreshLamp();
    end;

    u6:RefreshPrompt();
    u6:RefreshLure();

    return u6;
end;

function u1.RefreshLamp(p9) -- Line: 96
    -- upvalues: LocalPlayer (copy)
    local v10 = LocalPlayer:GetAttribute("DelverLamp") == true;

    for _, descendant in p9.Model:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = v10 and 0 or 1;
        end;
    end;

    p9:RefreshPrompt();
end;

function u1.CanPrompt(p11) -- Line: 106
    -- upvalues: LocalPlayer (copy), GatherNode (copy)
    if p11.Model:GetAttribute("LampOnly") and LocalPlayer:GetAttribute("DelverLamp") ~= true then
        return false;
    end;

    return GatherNode.CanPrompt(p11);
end;

function u1.Kind(p12) -- Line: 113
    return p12.Model:GetAttribute("Kind") or "Glowcap";
end;

function u1.Info(p13) -- Line: 117
    -- upvalues: Data (copy)
    return Data.Forage[p13:Kind()];
end;

function u1.GetPromptText(p14) -- Line: 121
    local v15 = p14:Info();

    return v15 and v15.Prompt or "Search";
end;

function u1.CutInfo(p16) -- Line: 126
    -- upvalues: Data (copy), GameFolder (copy)
    local v17 = p16:Info();

    if v17 and (v17.Glow and p16:Kind() == "Glowcap") then
        return Data.For(GameFolder:GetAttribute("GatherKind")).Cut;
    end;

    return nil;
end;

function u1.RefreshPrompt(p18) -- Line: 132
    -- upvalues: GatherNode (copy)
    GatherNode.RefreshPrompt(p18);
    local v19 = p18:CutInfo();

    if v19 and not p18.CutPrompt then
        p18:SetupCut(v19);
    end;

    if p18.CutPrompt then
        local CutPrompt = p18.CutPrompt;
        local v20;

        if v19 == nil then
            v20 = false;
        else
            v20 = p18:CanPrompt();
        end;

        CutPrompt.Enabled = v20;
    end;
end;

function u1.AltUI(p21) -- Line: 143
    -- upvalues: LocalPlayer (copy)
    local UIHandler = p21:Client().UIHandler;

    if not UIHandler then
        return nil;
    end;

    if not UIHandler.PromptAlt and (UIHandler.MainUI and UIHandler.MainUI.UI:FindFirstChild("InteractionAlt")) then
        local Prompt = LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("ClientHandler"):WaitForChild("UIHandler"):WaitForChild("Prompt");
        UIHandler.PromptAlt = require(Prompt).new(UIHandler, "InteractionAlt", 74);
    end;

    return UIHandler.PromptAlt or UIHandler.Prompt;
end;

function u1.SetupCut(u22, u23) -- Line: 154
    -- upvalues: AmbienceHandler (copy)
    if not u22.InteractionPart then
        return;
    end;

    local ProximityPrompt = Instance.new("ProximityPrompt");
    ProximityPrompt.Name = "CutPrompt";
    ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom;
    ProximityPrompt.RequiresLineOfSight = false;
    ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.R;
    ProximityPrompt.GamepadKeyCode = Enum.KeyCode.ButtonY;
    ProximityPrompt.HoldDuration = u23.Hold or 1.6;
    ProximityPrompt.MaxActivationDistance = u22.InteractionRange;
    ProximityPrompt.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow;
    ProximityPrompt:SetAttribute("Alt", true);
    ProximityPrompt.Parent = u22.InteractionPart;
    u22.CutPrompt = ProximityPrompt;

    if u22.Prompt then
        u22.Prompt.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow;
    end;

    u22.Connects.CutShown = ProximityPrompt.PromptShown:Connect(function() -- Line: 171
        -- upvalues: u22 (copy), ProximityPrompt (copy), u23 (copy)
        local v24 = u22:AltUI();

        if v24 then
            v24:Show(ProximityPrompt, u23.Prompt);
        end;
    end);
    u22.Connects.CutHidden = ProximityPrompt.PromptHidden:Connect(function() -- Line: 177
        -- upvalues: u22 (copy), ProximityPrompt (copy)
        local v25 = u22:AltUI();

        if v25 then
            v25:Hide(ProximityPrompt);
        end;
    end);
    u22.Connects.CutTriggered = ProximityPrompt.Triggered:Connect(function() -- Line: 183
        -- upvalues: u22 (copy), AmbienceHandler (ref)
        if u22.InteractableHandler.InteractRequest:InvokeServer("Interact", u22.Model, "Cut") then
            u22:Interact();

            return;
        end;

        AmbienceHandler:PlaySound("FailError", true);
    end);
end;

function u1.RefreshLure(p26) -- Line: 193
    local v27;

    if p26.Model:GetAttribute("Lure") == true then
        v27 = not p26.Model:GetAttribute("Taken");
    else
        v27 = false;
    end;

    if v27 and not p26.LureLoop then
        p26:StartLure();

        return;
    end;

    if not v27 and p26.LureLoop then
        p26:StopLure();
    end;
end;

function u1.StartLure(u28) -- Line: 202
    -- upvalues: Color3_fromRGB_ret (copy), LocalPlayer (copy), Color3_fromRGB_ret2 (copy), RunService (copy)
    local Pivot = u28.Model:GetPivot();
    local u29 = {};

    for _, descendant in u28.Model:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name ~= "InteractionPart" then
            local v30 = {
                Part = descendant,
                Rel = Pivot:ToObjectSpace(descendant.CFrame),
                Colour = descendant.Color,
                Material = descendant.Material
            };
            table.insert(u29, v30);

            if descendant.Material == Enum.Material.Neon or descendant.Name:find("Cap") then
                descendant.Color = descendant.Color:Lerp(Color3_fromRGB_ret, 0.45);
            end;
        end;
    end;

    local Glow = u28.Model:FindFirstChild("Glow", true);
    local u31 = Glow and (Glow.Brightness or 1) or 1;
    local v32 = Pivot.Position + Vector3.new(0, 1.6, 0);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u28.Model, LocalPlayer.Character };
    local v33 = workspace:Raycast(v32, Vector3.new(0, 60, 0), RaycastParams_new_ret);
    local v34 = v33 and v33.Position or v32 + Vector3.new(0, 40, 0);
    local Part = Instance.new("Part");
    Part.Name = "LureLine";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.CFrame = CFrame.new(v32);
    Part.Parent = workspace.IgnoreFolder;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = v34;
    Attachment2.Parent = Part;
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.Width0 = 0.05;
    Beam.Width1 = 0.05;
    Beam.FaceCamera = true;
    Beam.LightInfluence = 0.6;
    Beam.Color = ColorSequence.new(Color3_fromRGB_ret2);
    Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.7, 0.75), NumberSequenceKeypoint.new(1, 1) });
    Beam.Parent = Part;
    u28.LureLine = Part;
    local u35 = math.random() * 10;
    local u36 = 0.05 + math.random() * 0.03;
    local u37 = 0.035 + math.random() * 0.02;
    u28.LureParts = u29;
    u28.LureLoop = RunService.RenderStepped:Connect(function() -- Line: 251
        -- upvalues: u28 (copy), u35 (copy), u36 (copy), u37 (copy), Pivot (copy), u29 (copy), Glow (copy), u31 (copy), Attachment (copy)
        if not u28.Model.Parent then
            u28:StopLure();

            return;
        end;

        local v38 = os.clock() + u35;
        local v39 = Pivot * CFrame.Angles(math.sin(v38 * 1.1) * u36, 0, math.sin(v38 * 0.83) * u37);

        for _, v in u29 do
            if v.Part.Parent then
                v.Part.CFrame = v39 * v.Rel;
            end;
        end;

        if Glow then
            Glow.Brightness = u31 * ((math.sin(v38 * 2.7) * 0.5 + 0.5) * 0.45 + 0.7);
        end;

        Attachment.WorldPosition = (v39 * CFrame.new(0, 1.6, 0)).Position;
    end);
end;

function u1.StopLure(p40) -- Line: 271
    if p40.LureLoop then
        p40.LureLoop:Disconnect();
        p40.LureLoop = nil;
    end;

    if p40.LureLine then
        p40.LureLine:Destroy();
        p40.LureLine = nil;
    end;
end;

function u1.WatchGlint(u41) -- Line: 282
    -- upvalues: LocalPlayer (copy)
    local u42 = true;
    task.spawn(function() -- Line: 284
        -- upvalues: u42 (ref), u41 (copy), LocalPlayer (ref)
        while u42 and u41.Model.Parent do
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChild("HumanoidRootPart");
            end;

            local v43 = Character and u41.InteractionPart and (Character.Position - u41.InteractionPart.Position).Magnitude <= 26 and not u41.Model:GetAttribute("Taken") and not u41.Model:GetAttribute("Hidden");

            if u41.Sparkle then
                u41.Sparkle.Enabled = v43 and true or false;
            end;

            task.wait(0.3);
        end;
    end);

    function u41.StopGlint() -- Line: 296
        -- upvalues: u42 (ref)
        u42 = false;
    end;
end;

function u1.Interact(p44) -- Line: 301
    p44:SetBusy(true);
end;

function u1.Lunged(p45, p46) -- Line: 305
    -- upvalues: GatherNode (copy), TweenService (copy)
    GatherNode.Sound("Sounds.LureLunge", p46, 0.9);
    GatherNode.Emit("Combat.DodgeDust", p46, 1.2);

    for _, v in p45.LureParts or {} do
        local Part = v.Part;

        if Part.Parent then
            TweenService:Create(Part, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                Transparency = 1,
                CFrame = Part.CFrame + Vector3.new(0, 7, 0)
            }):Play();
        end;
    end;

    local v47 = p45:GatherUI();

    if v47 and v47.Kick then
        v47:Kick(0.5, 0.6);
    end;
end;

function u1.Foraged(p48, p49, p50) -- Line: 320
    -- upvalues: GatherNode (copy), u2 (copy), u3 (copy), LocalPlayer (copy)
    if not p48.InteractionPart then
        return;
    end;

    local Position = p48.InteractionPart.Position;
    local v51 = p48:Kind();
    local v52 = p48:GatherUI();
    p48:StopLure();

    if p49 == "Spores" then
        GatherNode.Emit("Skills.PuffcapBurst.Cap", Position, 1.2);
        GatherNode.Emit("Skills.PuffcapBurst.Ring", Position - Vector3.new(0, 1, 0), 1);
        GatherNode.Sound("Skills.PuffcapBurst.BurstPop", Position, 1);
    elseif p49 == "Burst" and v51 ~= "Cauldron" then
        GatherNode.Emit("Skills.MotherClutchBurst.Burst", Position, 0.8);
        GatherNode.Sound("Skills.MotherClutchBurst.Shriek.SacRip", Position, 1.1);
        GatherNode.Sound("Skills.MotherClutchBurst.Shriek.BroodSwarm", Position, 0.7);
    elseif p49 == "Lunge" then
        p48:Lunged(Position);
    elseif p49 == "LureCut" then
        GatherNode.Sound("Sounds.LureCut", Position, 0.9);
        GatherNode.Emit("Combat.DodgeDust", Position - Vector3.new(0, 0.6, 0), 0.6);
    else
        local v53 = u2[v51];

        if v53 then
            GatherNode.Emit(v53.Fx, Position - Vector3.new(0, 0.6, 0), v53.Scale);

            if v53.Sound then
                GatherNode.Sound(v53.Sound, Position, v53.Volume, v53.Speed);
            end;
        end;

        if p49 == "Map" then
            GatherNode.Sound("Sounds.MapUnfold", Position, 0.7);
        elseif p49 == "Shriek" then
            GatherNode.Sound("Sounds.MandrakeShriek", Position, 0.55);
        elseif p49 == "Burst" and v51 == "Cauldron" then
            GatherNode.Sound("Sounds.CauldronBurst", Position, 0.6, 0.9);
        end;
    end;

    local v54 = u3[v51 .. p49] or u3[p49];

    if v52 and v54 then
        v52:Callout(Position + Vector3.new(0, 2.5, 0), v54.Text, v54.Colour);
    end;

    if p48.StopGlint then
        p48.StopGlint();
    end;

    if p48.Sparkle then
        p48.Sparkle.Enabled = false;
    end;

    if p49 ~= "Lunge" then
        p48:FadeSpent(0.15);
    end;

    if p50 == LocalPlayer then
        p48:SetBusy(false);
    end;
end;

function u1.Destroy(p55) -- Line: 373
    -- upvalues: GatherNode (copy)
    if p55.StopGlint then
        p55.StopGlint();
    end;

    p55:StopLure();
    GatherNode.Destroy(p55);
end;

return u1;
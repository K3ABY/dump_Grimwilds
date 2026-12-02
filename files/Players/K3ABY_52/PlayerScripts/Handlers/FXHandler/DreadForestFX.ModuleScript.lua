-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local Lighting = game:GetService("Lighting");
local Debris = game:GetService("Debris");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local v1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = {};

local function kit(p4) -- Line: 15
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage.Storage.FX.Skills:FindFirstChild(p4);
end;

local function kitSound(p5, p6) -- Line: 19
    -- upvalues: ReplicatedStorage (copy)
    local v7 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild(p5);

    if v7 then
        v7 = v7:FindFirstChild("Sounds");
    end;

    if v7 then
        v7 = v7:FindFirstChild(p6);
    end;

    return v7;
end;

local function sharedSound(p8) -- Line: 25
    -- upvalues: ReplicatedStorage (copy)
    local FX = ReplicatedStorage.Storage.FX;

    for i in string.gmatch(p8, "[^%.]+") do
        if FX then
            FX = FX:FindFirstChild(i);
        end;
    end;

    return FX;
end;

local function playOn(p9, p10, p11, p12, p13) -- Line: 33
    if not (p10 and (p11 and p9.PlayOnBeat)) then
        return;
    end;

    local v14;

    if p13 and p13 ~= 1 then
        v14 = p10:Clone();
        v14.Volume = p10.Volume * p13;
    else
        v14 = p10;
    end;

    p9:PlayOnBeat(v14, p11, p12 or 0);
end;

local function soundAt(p15) -- Line: 45
    -- upvalues: Debris (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "DreadForestSound";
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p15;
    Debris:AddItem(Attachment, 8);

    return Attachment;
end;

local function isDead(p16) -- Line: 55
    if not (p16 and (p16.Parent and not p16:GetAttribute("Dead"))) then
        return true;
    end;

    local v17 = p16:FindFirstChildOfClass("Humanoid");
    local v18;

    if v17 == nil then
        v18 = false;
    else
        v18 = v17.Health <= 0;
    end;

    return v18;
end;

local function nameOf(p19) -- Line: 63
    return p19:GetAttribute("Name") or p19.Name;
end;

local function rootOf(p20) -- Line: 67
    if p20 then
        p20 = p20:FindFirstChild("HumanoidRootPart") or p20.PrimaryPart;
    end;

    return p20;
end;

local function bodyPos(p21, p22) -- Line: 71
    if p21 then
        local v23 = p21:FindFirstChild("Torso") or p21:FindFirstChild("Body");

        if v23 then
            p21 = v23;
        elseif p21 then
            p21 = p21:FindFirstChild("HumanoidRootPart") or p21.PrimaryPart;
        end;
    end;

    if p21 then
        return p21.Position + Vector3.new(0, p22 or 0, 0);
    end;

    return nil;
end;

local function headTop(u24) -- Line: 79
    local v25;

    if u24 then
        v25 = u24:FindFirstChild("Head") or u24:FindFirstChild("Skull", true);
    else
        v25 = u24;
    end;

    if v25 and v25:IsA("BasePart") then
        return v25.Position + Vector3.new(0, v25.Size.Y / 2, 0);
    end;

    local v26, v27, v28 = pcall(function() -- Line: 84
        -- upvalues: u24 (copy)
        return u24:GetBoundingBox();
    end);

    if v26 then
        return v27.Position + Vector3.new(0, v28.Y / 2, 0);
    end;

    return nil;
end;

local function effectsOf(p29) -- Line: 93
    -- upvalues: HttpService (copy)
    if p29 then
        p29 = p29:GetAttribute("Effects");
    end;

    if not p29 then
        return {};
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p29);

    return success and result and result or {};
end;

local function placeHolder(p30, p31) -- Line: 102
    local v32 = p30:Clone();
    v32.Archivable = false;
    v32.Parent = workspace.Terrain;
    v32.WorldPosition = p31;

    return v32;
end;

local function attachHolder(p33, p34, p35) -- Line: 110
    local v36 = p33:Clone();
    v36.Archivable = false;
    v36.Position = p35 or Vector3.new(0, 0, 0);
    v36.Parent = p34;

    return v36;
end;

local function emitAll(p37) -- Line: 118
    -- upvalues: GameSpeed (copy)
    for _, descendant in ipairs(p37:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitCount");
            local Attribute2 = descendant:GetAttribute("EmitDelay");

            if Attribute and (Attribute2 and Attribute2 > 0) then
                GameSpeed.Delay(Attribute2, function() -- Line: 124
                    -- upvalues: descendant (copy), Attribute (copy)
                    if descendant.Parent then
                        descendant:Emit(Attribute);
                    end;
                end);
            elseif Attribute then
                descendant:Emit(Attribute);
            end;
        end;
    end;
end;

local function flashLights(p38, p39) -- Line: 136
    -- upvalues: TweenService (copy), GameSpeed (copy)
    for _, descendant in ipairs(p38:GetDescendants()) do
        if descendant:IsA("PointLight") then
            descendant.Enabled = true;
            TweenService:Create(descendant, GameSpeed.TweenInfo(p39, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
        end;
    end;
end;

local function setEmitting(p40, p41) -- Line: 145
    for _, descendant in ipairs(p40:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant.Rate > 0 or (descendant:IsA("PointLight") or descendant:IsA("Beam")) then
            descendant.Enabled = p41;
        end;
    end;
end;

local function burst(p42, p43, p44) -- Line: 153
    -- upvalues: emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy)
    if not (p42 and p43) then
        return nil;
    end;

    local v45 = p42:Clone();
    v45.Archivable = false;
    v45.Parent = workspace.Terrain;
    v45.WorldPosition = p43;
    emitAll(v45);
    flashLights(v45, 0.6);
    Debris:AddItem(v45, GameSpeed.Time(p44 or 3));

    return v45;
end;

local function burstLater(u46, u47, p48, u49) -- Line: 164
    -- upvalues: GameSpeed (copy), emitAll (copy), flashLights (copy), Debris (copy)
    if p48 and p48 > 0 then
        GameSpeed.Delay(p48, function() -- Line: 166
            -- upvalues: u46 (copy), u47 (copy), u49 (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
            local v50 = u46;
            local v51 = u47;
            local v52 = u49;

            if v50 then
                if not v51 then
                    return;
                end;

                local v53 = v50:Clone();
                v53.Archivable = false;
                v53.Parent = workspace.Terrain;
                v53.WorldPosition = v51;
                emitAll(v53);
                flashLights(v53, 0.6);
                Debris:AddItem(v53, GameSpeed.Time(v52 or 3));
            end;
        end);

        return;
    end;

    if u46 then
        if not u47 then
            return;
        end;

        local v54 = u46:Clone();
        v54.Archivable = false;
        v54.Parent = workspace.Terrain;
        v54.WorldPosition = u47;
        emitAll(v54);
        flashLights(v54, 0.6);
        Debris:AddItem(v54, GameSpeed.Time(u49 or 3));
    end;
end;

local function retire(p55, p56) -- Line: 174
    -- upvalues: setEmitting (copy), Debris (copy)
    if not p55 then
        return;
    end;

    setEmitting(p55, false);
    Debris:AddItem(p55, p56 or 2);
end;

local function bezier(p57, p58, p59, p60) -- Line: 182
    local v61 = 1 - p60;

    return p57 * (v61 * v61) + p58 * (2 * v61 * p60) + p59 * (p60 * p60);
end;

local function stageOf(...) -- Line: 187
    for i = select("#", ...), 1, -1 do
        local v62 = select(i, ...);

        if type(v62) == "string" then
            return v62;
        end;

        local _ = i;
    end;

    return nil;
end;

local function charsOf(...) -- Line: 197
    local v63 = {};

    for i = 1, select("#", ...) do
        local v64 = select(i, ...);
        local v65;

        if typeof(v64) == "Instance" and v64:IsA("Model") then
            table.insert(v63, v64);
            v65 = i;
        else
            v65 = i;
        end;
    end;

    return v63[1], v63[2];
end;

local function chainHook(p66, p67, u68) -- Line: 208
    local u69 = p66[p67];

    p66[p67] = function(...) -- Line: 210
        -- upvalues: u69 (copy), u68 (copy)
        if u69 then
            u69(...);
        end;

        u68(...);
    end;
end;

local function heartbeat(u70) -- Line: 218
    -- upvalues: RunService (copy), GameSpeed (copy)
    local u71 = nil;
    u71 = RunService.Heartbeat:Connect(function(p72) -- Line: 220
        -- upvalues: u70 (copy), GameSpeed (ref), u71 (ref)
        if u70(p72 * GameSpeed.Get()) == false then
            u71:Disconnect();
        end;
    end);

    return u71;
end;

local function tweenModel(p73, p74, p75) -- Line: 228
    -- upvalues: TweenService (copy), GameSpeed (copy)
    for _, descendant in ipairs(p73:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
            local v76 = descendant:GetAttribute("DreadBaseLTM") or descendant.LocalTransparencyModifier;
            descendant:SetAttribute("DreadBaseLTM", v76);
            TweenService:Create(descendant, GameSpeed.TweenInfo(p75), {
                LocalTransparencyModifier = math.max(v76, p74)
            }):Play();
        end;
    end;
end;

local function shade(p77, p78, p79) -- Line: 238
    -- upvalues: TweenService (copy), GameSpeed (copy), Debris (copy)
    local DreadShade = p77:FindFirstChild("DreadShade");

    if p78 <= 0 then
        if DreadShade then
            TweenService:Create(DreadShade, GameSpeed.TweenInfo(p79), {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
            Debris:AddItem(DreadShade, GameSpeed.Time(p79) + 0.1);
        end;

        return;
    end;

    if not DreadShade then
        DreadShade = Instance.new("Highlight");
        DreadShade.Name = "DreadShade";
        DreadShade.Archivable = false;
        DreadShade.FillColor = Color3.fromRGB(6, 6, 14);
        DreadShade.OutlineColor = Color3.fromRGB(30, 34, 70);
        DreadShade.FillTransparency = 1;
        DreadShade.OutlineTransparency = 1;
        DreadShade.DepthMode = Enum.HighlightDepthMode.Occluded;
        DreadShade.Adornee = p77;
        DreadShade.Parent = p77;
    end;

    TweenService:Create(DreadShade, GameSpeed.TweenInfo(p79), {
        OutlineTransparency = 0.6,
        FillTransparency = 1 - p78
    }):Play();
end;

local u80 = {};

local function dimMoon(p81, p82, p83) -- Line: 264
    -- upvalues: u80 (ref), TweenService (copy), GameSpeed (copy), Lighting (copy), Debris (copy)
    local v84 = workspace:FindFirstChild("Map") or workspace;

    if not p81 or u80.Saved then
        if not p81 and u80.Saved then
            for i, v in pairs(u80.Saved) do
                if i.Parent then
                    TweenService:Create(i, GameSpeed.TweenInfo(p82), {
                        Brightness = v
                    }):Play();
                end;
            end;

            if u80.Grade then
                TweenService:Create(u80.Grade, GameSpeed.TweenInfo(p82), {
                    Brightness = 0,
                    TintColor = Color3.new(1, 1, 1)
                }):Play();
                Debris:AddItem(u80.Grade, GameSpeed.Time(p82) + 0.1);
            end;

            u80 = {};
        end;

        return;
    end;

    u80.Saved = {};

    for _, descendant in ipairs(v84:GetDescendants()) do
        if (descendant:IsA("SpotLight") or descendant:IsA("PointLight")) and (descendant.Parent.Name == "Moon" or (descendant.Name == "Moon" or (string.find(descendant.Parent.Name, "Moonrim") or string.find(descendant.Name, "Moonrim")))) then
            u80.Saved[descendant] = descendant.Brightness;
            TweenService:Create(descendant, GameSpeed.TweenInfo(p82), {
                Brightness = descendant.Brightness * (1 - p83)
            }):Play();
        end;
    end;

    u80.Grade = Instance.new("ColorCorrectionEffect");
    u80.Grade.Name = "EclipseGrade";
    u80.Grade.Archivable = false;
    u80.Grade.Parent = Lighting;
    TweenService:Create(u80.Grade, GameSpeed.TweenInfo(p82), {
        Brightness = -0.08 * p83,
        TintColor = Color3.fromRGB(205, 210, 255)
    }):Play();
end;

function v1.DreadEclipseOn(p85, p86) -- Line: 293
    -- upvalues: ReplicatedStorage (copy), u2 (copy), dimMoon (copy), shade (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), setEmitting (copy)
    local DireWolfEclipse = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DireWolfEclipse");

    if not DireWolfEclipse or u2[p86] then
        return;
    end;

    local u87 = {};
    u2[p86] = u87;
    local Attribute = DireWolfEclipse:GetAttribute("Dim");
    dimMoon(true, Attribute, DireWolfEclipse:GetAttribute("MoonDim"));
    shade(p86, DireWolfEclipse:GetAttribute("BodyDark"), Attribute);
    local Sink = DireWolfEclipse.Sink;
    local v88;

    if p86 then
        v88 = p86:FindFirstChild("Torso") or p86:FindFirstChild("Body");

        if not v88 then
            if p86 then
                v88 = p86:FindFirstChild("HumanoidRootPart") or p86.PrimaryPart;
            else
                v88 = p86;
            end;
        end;
    else
        v88 = p86;
    end;

    local v89;

    if v88 then
        v89 = v88.Position + Vector3.new(0, 0.5, 0);
    else
        v89 = nil;
    end;

    if Sink and v89 then
        local v90 = Sink:Clone();
        v90.Archivable = false;
        v90.Parent = workspace.Terrain;
        v90.WorldPosition = v89;
        emitAll(v90);
        flashLights(v90, 0.6);
        Debris:AddItem(v90, GameSpeed.Time(2.5));
    end;

    local Body = p86:FindFirstChild("Body");

    if not Body then
        if p86 then
            Body = p86:FindFirstChild("HumanoidRootPart") or p86.PrimaryPart;
        else
            Body = p86;
        end;
    end;

    if Body then
        local v91 = DireWolfEclipse.Lurk:Clone();
        v91.Archivable = false;
        v91.Position = Vector3.new(0, 0, 0);
        v91.Parent = Body;
        u87.Lurk = v91;
        setEmitting(u87.Lurk, true);
    end;

    local v92 = p86:FindFirstChild(DireWolfEclipse.Eye:GetAttribute("Bone"), true) or p86:FindFirstChild("Skull", true);

    if v92 then
        local v93 = DireWolfEclipse.Eye:Clone();
        v93.Archivable = false;
        v93.Position = Vector3.new(0, 0, 0);
        v93.Parent = v92;
        u87.Eye = v93;
        GameSpeed.Delay(0.4, function() -- Line: 312
            -- upvalues: u87 (copy), setEmitting (ref)
            if u87.Eye and u87.Eye.Parent then
                setEmitting(u87.Eye, true);
            end;
        end);
    end;
end;

function v1.DreadEclipseOff(p94, p95) -- Line: 320
    -- upvalues: u2 (copy), dimMoon (copy), TweenService (copy), GameSpeed (copy), Debris (copy), setEmitting (copy)
    local v96 = u2[p95];

    if not v96 then
        return;
    end;

    u2[p95] = nil;
    dimMoon(false, 0.6);
    local DreadShade = p95:FindFirstChild("DreadShade");

    if DreadShade then
        TweenService:Create(DreadShade, GameSpeed.TweenInfo(0.35), {
            FillTransparency = 1,
            OutlineTransparency = 1
        }):Play();
        Debris:AddItem(DreadShade, GameSpeed.Time(0.35) + 0.1);
    end;

    local Lurk = v96.Lurk;

    if Lurk then
        setEmitting(Lurk, false);
        Debris:AddItem(Lurk, 2);
    end;

    local Eye = v96.Eye;

    if not Eye then
        return;
    end;

    setEmitting(Eye, false);
    Debris:AddItem(Eye, 1);
end;

function v1.DreadFromTheDark(p97, u98, u99) -- Line: 332
    -- upvalues: ReplicatedStorage (copy), GameSpeed (copy), emitAll (copy), Debris (copy), flashLights (copy)
    local DireWolfFromTheDark = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DireWolfFromTheDark");

    if not (DireWolfFromTheDark and (u98 and u99)) then
        return;
    end;

    local v100;

    if u98 then
        v100 = u98:FindFirstChild("Torso") or u98:FindFirstChild("Body");

        if not v100 then
            if u98 then
                v100 = u98:FindFirstChild("HumanoidRootPart") or u98.PrimaryPart;
            else
                v100 = u98;
            end;
        end;
    else
        v100 = u98;
    end;

    local u101;

    if v100 then
        u101 = v100.Position + Vector3.new(0, 0.5, 0);
    else
        u101 = nil;
    end;

    local v102;

    if u99 then
        v102 = u99:FindFirstChild("Torso") or u99:FindFirstChild("Body");

        if not v102 then
            if u99 then
                v102 = u99:FindFirstChild("HumanoidRootPart") or u99.PrimaryPart;
            else
                v102 = u99;
            end;
        end;
    else
        v102 = u99;
    end;

    local u103;

    if v102 then
        u103 = v102.Position + Vector3.new(0, 0.4, 0);
    else
        u103 = nil;
    end;

    if not (u101 and u103) then
        return;
    end;

    local DireWolfFromTheDark2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DireWolfFromTheDark");

    if DireWolfFromTheDark2 then
        DireWolfFromTheDark2 = DireWolfFromTheDark2:FindFirstChild("Sounds");
    end;

    if DireWolfFromTheDark2 then
        DireWolfFromTheDark2 = DireWolfFromTheDark2:FindFirstChild("WolfFromTheDark");
    end;

    local v104;

    if u98 then
        v104 = u98:FindFirstChild("HumanoidRootPart") or u98.PrimaryPart;
    else
        v104 = u98;
    end;

    local v105;

    if DireWolfFromTheDark2 then
        v105 = DireWolfFromTheDark2:GetAttribute("Delay");
    else
        v105 = DireWolfFromTheDark2;
    end;

    if DireWolfFromTheDark2 and (v104 and p97.PlayOnBeat) then
        p97:PlayOnBeat(DireWolfFromTheDark2, v104, v105 or 0);
    end;

    GameSpeed.Delay(DireWolfFromTheDark:GetAttribute("Launch"), function() -- Line: 344
        -- upvalues: DireWolfFromTheDark (copy), u101 (copy), u103 (copy), emitAll (ref), Debris (ref), GameSpeed (ref)
        local Lunge = DireWolfFromTheDark.Lunge;
        local v106 = u101:Lerp(u103, 0.4);
        local v107 = Lunge:Clone();
        v107.Archivable = false;
        v107.Parent = workspace.Terrain;
        v107.WorldPosition = v106;
        local Unit = (u103 - u101).Unit;

        for _, child in ipairs(v107:GetChildren()) do
            if child:IsA("ParticleEmitter") and child:GetAttribute("Aim") == "Toward" then
                child.EmissionDirection = Enum.NormalId.Front;
            end;
        end;

        v107.WorldCFrame = CFrame.lookAt(v107.WorldPosition, v107.WorldPosition + Unit);
        emitAll(v107);
        Debris:AddItem(v107, GameSpeed.Time(2));
    end);
    GameSpeed.Delay(DireWolfFromTheDark:GetAttribute("Hit"), function() -- Line: 356
        -- upvalues: u99 (copy), u98 (copy), u101 (copy), DireWolfFromTheDark (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
        if u99.Parent then
            local v108 = u99;

            if v108 then
                local v109 = v108:FindFirstChild("Torso") or v108:FindFirstChild("Body");

                if v109 then
                    v108 = v109;
                elseif v108 then
                    v108 = v108:FindFirstChild("HumanoidRootPart") or v108.PrimaryPart;
                end;
            end;

            local v110;

            if v108 then
                v110 = v108.Position + Vector3.new(0, 0.4, 0);
            else
                v110 = nil;
            end;

            local v111 = u98;

            if v111 then
                local v112 = v111:FindFirstChild("Torso") or v111:FindFirstChild("Body");

                if v112 then
                    v111 = v112;
                elseif v111 then
                    v111 = v111:FindFirstChild("HumanoidRootPart") or v111.PrimaryPart;
                end;
            end;

            local v113;

            if v111 then
                v113 = v111.Position + Vector3.new(0, 0.4, 0);
            else
                v113 = nil;
            end;

            local Strike = DireWolfFromTheDark.Strike;
            local v114 = v110 + ((v113 or u101) - v110).Unit;

            if Strike then
                if not v114 then
                    return;
                end;

                local v115 = Strike:Clone();
                v115.Archivable = false;
                v115.Parent = workspace.Terrain;
                v115.WorldPosition = v114;
                emitAll(v115);
                flashLights(v115, 0.6);
                Debris:AddItem(v115, GameSpeed.Time(2.5));
            end;
        end;
    end);
end;

local function hivePart(p116) -- Line: 365
    -- upvalues: ReplicatedStorage (copy), u3 (copy)
    local GrizzleHiveHurl = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GrizzleHiveHurl");

    if GrizzleHiveHurl then
        GrizzleHiveHurl = GrizzleHiveHurl:FindFirstChild("HiveModel");
    end;

    if not GrizzleHiveHurl then
        return nil;
    end;

    local v117 = GrizzleHiveHurl:Clone();
    v117.Archivable = false;

    for _, descendant in ipairs(v117:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
        end;
    end;

    if v117:IsA("BasePart") then
        v117.Anchored = true;
        v117.CanCollide = false;
    end;

    local DreadFX = workspace:FindFirstChild("DreadFX");

    if not DreadFX then
        DreadFX = Instance.new("Folder");
        DreadFX.Name = "DreadFX";
        DreadFX.Archivable = false;
        DreadFX.Parent = workspace;
    end;

    v117.Parent = DreadFX;
    u3[v117] = p116;

    return v117;
end;

local function pawCFrame(p118) -- Line: 395
    -- upvalues: ReplicatedStorage (copy)
    local v119 = p118:FindFirstChild("FrontRightPaw", true) or p118:FindFirstChild("FrontRightLower", true);

    if not v119 then
        return nil;
    end;

    local v120 = p118:FindFirstChild("HumanoidRootPart") or p118.PrimaryPart;
    local GrizzleRobTheHive = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GrizzleRobTheHive");
    local v121 = GrizzleRobTheHive and GrizzleRobTheHive:GetAttribute("HeldOffset") or Vector3.new(0.6, 1.3, -1.1);

    if v120 then
        return CFrame.new(v119.Position) * (v120.CFrame - v120.Position) * CFrame.new(v121);
    end;

    return v119.CFrame * CFrame.new(v121);
end;

function v1.DreadHiveOn(u122, u123) -- Line: 409
    -- upvalues: ReplicatedStorage (copy), u2 (copy), GameSpeed (copy), pawCFrame (copy), hivePart (copy), setEmitting (copy), RunService (copy)
    local GrizzleRobTheHive = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GrizzleRobTheHive");

    if not GrizzleRobTheHive or u2[u123] then
        return;
    end;

    local u124 = {};
    u2[u123] = u124;
    GameSpeed.Delay(GrizzleRobTheHive:GetAttribute("Grab"), function() -- Line: 416
        -- upvalues: u2 (ref), u123 (copy), u124 (copy), pawCFrame (ref), hivePart (ref), GrizzleRobTheHive (copy), setEmitting (ref), u122 (copy), RunService (ref), GameSpeed (ref)
        if u2[u123] ~= u124 then
            return;
        end;

        if not pawCFrame(u123) then
            return;
        end;

        u124.Hive = hivePart(u123);

        if not u124.Hive then
            return;
        end;

        local Attribute = GrizzleRobTheHive:GetAttribute("HiveScale");

        if u124.Hive:IsA("Model") then
            u124.Hive:ScaleTo(Attribute);
        end;

        u124.Anchor = Instance.new("Attachment");
        u124.Anchor.Archivable = false;
        u124.Anchor.Parent = workspace.Terrain;
        local workspace_Terrain = workspace.Terrain;
        local v125 = GrizzleRobTheHive.Held:Clone();
        v125.Archivable = false;
        v125.Position = Vector3.new(0, 0, 0);
        v125.Parent = workspace_Terrain;
        u124.Held = v125;
        setEmitting(u124.Held, true);
        local u126 = 0;
        local u127 = u124.Held:FindFirstChildWhichIsA("PointLight");
        local u128 = u127 and (u127.Brightness or 1) or 1;

        local function u135(p129) -- Line: 440
            -- upvalues: u2 (ref), u123 (ref), u124 (ref), u122 (ref), u126 (ref), pawCFrame (ref), u127 (copy), u128 (copy), GrizzleRobTheHive (ref)
            if u2[u123] ~= u124 then
                return false;
            end;

            local v130 = u123;
            local v131;

            if v130 and (v130.Parent and not v130:GetAttribute("Dead")) then
                local v132 = v130:FindFirstChildOfClass("Humanoid");

                if v132 == nil then
                    v131 = false;
                else
                    v131 = v132.Health <= 0;
                end;
            else
                v131 = true;
            end;

            if v131 or not u123:IsDescendantOf(workspace) then
                u122:DreadHiveOff(u123, false);

                return false;
            end;

            u126 = u126 + p129;
            local v133 = pawCFrame(u123);

            if not v133 then
                return;
            end;

            local CFrame_new_ret = CFrame.new(v133.Position);

            if u124.Hive:IsA("Model") then
                u124.Hive:PivotTo(CFrame_new_ret);
            else
                u124.Hive.CFrame = CFrame_new_ret;
            end;

            u124.Held.WorldPosition = v133.Position;

            if u127 then
                local v134 = u126 * 2 * 3.141592653589793 * GrizzleRobTheHive:GetAttribute("Pulse");
                u127.Brightness = u128 * ((math.sin(v134) * 0.5 + 0.5) * 0.5 + 0.7);
            end;
        end;

        local u136 = nil;
        u136 = RunService.Heartbeat:Connect(function(p137) -- Line: 220
            -- upvalues: u135 (copy), GameSpeed (ref), u136 (ref)
            if u135(p137 * GameSpeed.Get()) == false then
                u136:Disconnect();
            end;
        end);
        u124.Loop = u136;
    end);
end;

function v1.DreadHiveOff(p138, p139, p140) -- Line: 467
    -- upvalues: u2 (copy), setEmitting (copy), Debris (copy), u3 (copy), RunService (copy), GameSpeed (copy)
    local v141 = u2[p139];

    if not v141 then
        return;
    end;

    u2[p139] = nil;

    if v141.Loop then
        v141.Loop:Disconnect();
    end;

    local Held = v141.Held;

    if Held then
        setEmitting(Held, false);
        Debris:AddItem(Held, 1.5);
    end;

    if v141.Anchor then
        v141.Anchor:Destroy();
    end;

    if v141.Hive then
        local Hive = v141.Hive;
        u3[Hive] = nil;

        if p140 then
            local v142;

            if p139 and (p139.Parent and not p139:GetAttribute("Dead")) then
                local v143 = p139:FindFirstChildOfClass("Humanoid");

                if v143 == nil then
                    v142 = false;
                else
                    v142 = v143.Health <= 0;
                end;
            else
                v142 = true;
            end;

            if not v142 then
                local Pivot = Hive:GetPivot();
                local u144 = 0;

                local function u146(p145) -- Line: 486
                    -- upvalues: u144 (ref), Hive (copy), Pivot (copy)
                    u144 = u144 + p145;

                    if not Hive.Parent then
                        return false;
                    end;

                    Hive:PivotTo(Pivot * CFrame.new(0, u144 * -12 * u144, 0) * CFrame.Angles(u144 * 3, 0, u144 * 2));

                    if u144 > 0.6 then
                        Hive:Destroy();

                        return false;
                    end;
                end;

                local u147 = nil;
                u147 = RunService.Heartbeat:Connect(function(p148) -- Line: 220
                    -- upvalues: u146 (copy), GameSpeed (ref), u147 (ref)
                    if u146(p148 * GameSpeed.Get()) == false then
                        u147:Disconnect();
                    end;
                end);

                return;
            end;
        end;

        Hive:Destroy();
    end;
end;

function v1.DreadStung(p149, u150) -- Line: 503
    -- upvalues: ReplicatedStorage (copy), sharedSound (copy), setEmitting (copy), Debris (copy), RunService (copy), GameSpeed (copy)
    local GrizzleRobTheHive = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GrizzleRobTheHive");

    if not (GrizzleRobTheHive and u150) then
        return;
    end;

    p149:DreadHiveOff(u150, true);
    local Stung = GrizzleRobTheHive.Stung;
    local u151 = u150:FindFirstChild("Skull", true) or u150:FindFirstChild("Head", true);

    if not u151 then
        if u150 then
            u151 = u150:FindFirstChild("HumanoidRootPart") or u150.PrimaryPart;
        else
            u151 = u150;
        end;
    end;

    if not u151 then
        return;
    end;

    local v152 = sharedSound("Skills.GrizzleHiveHurl.HiveSmash");
    local v153;

    if u150 then
        v153 = u150:FindFirstChild("HumanoidRootPart") or u150.PrimaryPart;
    else
        v153 = u150;
    end;

    if v152 and (v153 and p149.PlayOnBeat) then
        p149:PlayOnBeat(v152, v153, 0);
    end;

    local v154 = sharedSound("Skills.GrizzleHiveHurl.SwarmBuzz");

    if v154 and (u151 and p149.PlayOnBeat) then
        p149:PlayOnBeat(v154, u151, 0.05);
    end;

    local u155 = Stung:Clone();
    u155.Archivable = false;
    u155.Position = Vector3.new(0, 0, 0);
    u155.Parent = u151;
    setEmitting(u155, true);
    local u156 = {};

    for i = 1, Stung:GetAttribute("Bees") do
        local Part = Instance.new("Part");
        Part.Archivable = false;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Size = Vector3.new(0.18, 0.13, 0.13);
        Part.Color = Color3.fromRGB(242, 184, 46);
        Part.Material = Enum.Material.SmoothPlastic;
        Part.Parent = workspace.Terrain:FindFirstChild("DreadFX") or workspace;
        local v157 = {
            Part = Part,
            R = Stung:GetAttribute("RadiusMin") + math.random() * (Stung:GetAttribute("RadiusMax") - Stung:GetAttribute("RadiusMin")),
            Phase = math.random() * 6.28,
            Speed = (2.2 + math.random() * 1.8) * (i % 2 == 0 and 1 or -1),
            H = -2.5 + math.random() * 4,
            Wob = 0.3 + math.random() * 0.5
        };
        table.insert(u156, v157);
        local _ = i;
    end;

    local u158 = 0;
    local Attribute = Stung:GetAttribute("Life");

    local function u169(p159) -- Line: 536
        -- upvalues: u158 (ref), u151 (copy), Attribute (copy), u150 (copy), u156 (copy), u155 (copy), setEmitting (ref), Debris (ref)
        u158 = u158 + p159;
        local v160 = u151.Parent and u151.Position;

        if v160 and Attribute >= u158 then
            local v161 = u150;
            local v162;

            if v161 and (v161.Parent and not v161:GetAttribute("Dead")) then
                local v163 = v161:FindFirstChildOfClass("Humanoid");

                if v163 == nil then
                    v162 = false;
                else
                    v162 = v163.Health <= 0;
                end;
            else
                v162 = true;
            end;

            if not v162 then
                for _, v in ipairs(u156) do
                    local v164 = v.Phase + v.Speed * u158;
                    local Part = v.Part;
                    local CFrame_new = CFrame.new;
                    local v165 = math.cos(v164) * v.R;
                    local v166 = v.H + math.sin(u158 * 5 + v.Phase) * v.Wob * 0.3;
                    local v167 = math.sin(v164) * v.R;
                    Part.CFrame = CFrame_new(v160 + Vector3.new(v165, v166, v167));
                end;

                return;
            end;
        end;

        for _, v in ipairs(u156) do
            v.Part:Destroy();
        end;

        local v168 = u155;

        if v168 then
            setEmitting(v168, false);
            Debris:AddItem(v168, 1.5);
        end;

        return false;
    end;

    local u170 = nil;
    u170 = RunService.Heartbeat:Connect(function(p171) -- Line: 220
        -- upvalues: u169 (copy), GameSpeed (ref), u170 (ref)
        if u169(p171 * GameSpeed.Get()) == false then
            u170:Disconnect();
        end;
    end);
end;

function v1.DreadGorge(u172, u173) -- Line: 553
    -- upvalues: ReplicatedStorage (copy), GameSpeed (copy), u2 (copy), pawCFrame (copy), emitAll (copy), flashLights (copy), Debris (copy)
    local GrizzleGorge = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GrizzleGorge");

    if not (GrizzleGorge and u173) then
        return;
    end;

    local GrizzleGorge2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GrizzleGorge");

    if GrizzleGorge2 then
        GrizzleGorge2 = GrizzleGorge2:FindFirstChild("Sounds");
    end;

    if GrizzleGorge2 then
        GrizzleGorge2 = GrizzleGorge2:FindFirstChild("GrizzleGorge");
    end;

    local v174;

    if u173 then
        v174 = u173:FindFirstChild("HumanoidRootPart") or u173.PrimaryPart;
    else
        v174 = u173;
    end;

    local v175;

    if GrizzleGorge2 then
        v175 = GrizzleGorge2:GetAttribute("Delay");
    else
        v175 = GrizzleGorge2;
    end;

    if GrizzleGorge2 and (v174 and u172.PlayOnBeat) then
        u172:PlayOnBeat(GrizzleGorge2, v174, v175 or 0);
    end;

    GameSpeed.Delay(GrizzleGorge:GetAttribute("Crush"), function() -- Line: 560
        -- upvalues: u2 (ref), u173 (copy), pawCFrame (ref), u172 (copy), GrizzleGorge (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
        local v176 = u2[u173];
        local v177 = v176 and (v176.Hive and v176.Hive.Parent) and v176.Hive:GetPivot().Position;

        if not v177 then
            v177 = pawCFrame(u173);

            if v177 then
                v177 = v177.Position;
            end;
        end;

        u172:DreadHiveOff(u173, false);
        local v178 = v177 and GrizzleGorge.Eat;

        if v178 then
            if not v177 then
                return;
            end;

            local v179 = v178:Clone();
            v179.Archivable = false;
            v179.Parent = workspace.Terrain;
            v179.WorldPosition = v177;
            emitAll(v179);
            flashLights(v179, 0.6);
            Debris:AddItem(v179, GameSpeed.Time(2.5));
        end;
    end);
    GameSpeed.Delay(GrizzleGorge:GetAttribute("HealAt"), function() -- Line: 572
        -- upvalues: GrizzleGorge (copy), u173 (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
        local Heal = GrizzleGorge.Heal;
        local v180 = u173;

        if v180 then
            local v181 = v180:FindFirstChild("Torso") or v180:FindFirstChild("Body");

            if v181 then
                v180 = v181;
            elseif v180 then
                v180 = v180:FindFirstChild("HumanoidRootPart") or v180.PrimaryPart;
            end;
        end;

        local v182;

        if v180 then
            v182 = v180.Position + Vector3.new(0, 0.5, 0);
        else
            v182 = nil;
        end;

        if Heal then
            if not v182 then
                return;
            end;

            local v183 = Heal:Clone();
            v183.Archivable = false;
            v183.Parent = workspace.Terrain;
            v183.WorldPosition = v182;
            emitAll(v183);
            flashLights(v183, 0.6);
            Debris:AddItem(v183, GameSpeed.Time(3));
        end;
    end);
end;

function v1.DreadHoneyGlob(p184, p185, p186) -- Line: 577
    -- upvalues: ReplicatedStorage (copy), pawCFrame (copy), headTop (copy), setEmitting (copy), Debris (copy), emitAll (copy), flashLights (copy), GameSpeed (copy), RunService (copy)
    local GrizzleGorge = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GrizzleGorge");

    if not (GrizzleGorge and (p185 and p186)) then
        return;
    end;

    local u187 = pawCFrame(p185);
    local v188 = headTop(p186);

    if not (u187 and v188) then
        return;
    end;

    local Attribute = GrizzleGorge.Land:GetAttribute("HeadLift");
    local u189 = v188 + Vector3.new(0, Attribute, 0);
    local Position = u187.Position;
    local u190 = GrizzleGorge.Glob:Clone();
    u190.Archivable = false;
    u190.Parent = workspace.Terrain;
    u190.WorldPosition = Position;
    setEmitting(u190, true);
    local Attribute2 = GrizzleGorge:GetAttribute("GlobFlight");
    local v191 = (u187.Position + u189) / 2;
    local Attribute3 = GrizzleGorge:GetAttribute("GlobArc");
    local u192 = v191 + Vector3.new(0, Attribute3, 0);
    local u193 = 0;

    local function u199(p194) -- Line: 593
        -- upvalues: u193 (ref), Attribute2 (copy), u190 (copy), u187 (copy), u192 (copy), u189 (ref), setEmitting (ref), Debris (ref), GrizzleGorge (copy), emitAll (ref), flashLights (ref), GameSpeed (ref)
        u193 = u193 + p194;
        local math_min_ret = math.min(u193 / Attribute2, 1);
        local v195 = 1 - math_min_ret;
        u190.WorldPosition = u187.Position * (v195 * v195) + u192 * (2 * v195 * math_min_ret) + u189 * (math_min_ret * math_min_ret);

        if math_min_ret >= 1 then
            local v196 = u190;

            if v196 then
                setEmitting(v196, false);
                Debris:AddItem(v196, 1);
            end;

            local Land = GrizzleGorge.Land;
            local v197 = u189;

            if Land and v197 then
                local v198 = Land:Clone();
                v198.Archivable = false;
                v198.Parent = workspace.Terrain;
                v198.WorldPosition = v197;
                emitAll(v198);
                flashLights(v198, 0.6);
                Debris:AddItem(v198, GameSpeed.Time(2));
            end;

            return false;
        end;
    end;

    local u200 = nil;
    u200 = RunService.Heartbeat:Connect(function(p201) -- Line: 220
        -- upvalues: u199 (copy), GameSpeed (ref), u200 (ref)
        if u199(p201 * GameSpeed.Get()) == false then
            u200:Disconnect();
        end;
    end);
end;

function v1.DreadSacOn(u202, u203) -- Line: 605
    -- upvalues: ReplicatedStorage (copy), u2 (copy), RunService (copy), GameSpeed (copy)
    local MotherEggSac = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("MotherEggSac");

    if not MotherEggSac or u2[u203] then
        return;
    end;

    local SacCore = u203:FindFirstChild("SacCore", true);
    local u204 = SacCore and SacCore.Parent or u203:FindFirstChild("Sac", true);

    if not u204 then
        if u203 then
            u204 = u203:FindFirstChild("HumanoidRootPart") or u203.PrimaryPart;
        else
            u204 = u203;
        end;
    end;

    if not u204 then
        return;
    end;

    local u205 = {};
    u2[u203] = u205;
    local MotherEggSac2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("MotherEggSac");
    local u206 = MotherEggSac2 and MotherEggSac2:FindFirstChild("Sounds");

    if u206 then
        u206 = u206:FindFirstChild("MotherEggSacPulse");
    end;

    local u207 = 0;

    if SacCore then
        SacCore = SacCore.Position;
    end;

    local v208 = MotherEggSac.Pulse:Clone();
    v208.Archivable = false;
    v208.Position = SacCore or Vector3.new(0, 0, 0);
    v208.Parent = u204;
    u205.Pulse = v208;
    local Veins = u205.Pulse.Veins;
    local u209 = u205.Pulse:FindFirstChildWhichIsA("PointLight");
    Veins.Enabled = true;
    u205.Pulse.Motes.Enabled = true;

    if u209 then
        u209.Enabled = true;
    end;

    local u210 = 0;

    local function u222(p211) -- Line: 628
        -- upvalues: u2 (ref), u203 (copy), u205 (copy), u210 (ref), MotherEggSac (copy), u207 (ref), u202 (copy), u206 (copy), u204 (copy), Veins (copy), u209 (copy)
        if u2[u203] == u205 then
            local v212 = u203;
            local v213;

            if v212 and (v212.Parent and not v212:GetAttribute("Dead")) then
                local v214 = v212:FindFirstChildOfClass("Humanoid");

                if v214 == nil then
                    v213 = false;
                else
                    v213 = v214.Health <= 0;
                end;
            else
                v213 = true;
            end;

            if not v213 then
                u210 = u210 + p211;
                local v215 = u203:GetAttribute("Tag") or "";
                local v216 = string.find(v215, "IN 1") and MotherEggSac:GetAttribute("BeatFast") or MotherEggSac:GetAttribute("Beat");
                local v217 = u210 % v216 / v216;
                local math_floor_ret = math.floor(u210 / v216);

                if math_floor_ret ~= u207 and v217 >= 0.06 then
                    u207 = math_floor_ret;
                    local v218 = u202;
                    local v219 = u206;
                    local v220 = u204;

                    if v219 and (v220 and v218.PlayOnBeat) then
                        v218:PlayOnBeat(v219, v220, 0);
                    end;
                end;

                local v221 = math.exp(-((v217 - 0.08) / 0.05) ^ 2) + math.exp(-((v217 - 0.24) / 0.06) ^ 2) * 0.7;
                Veins.Brightness = v221 * 0.9 + 0.7;
                Veins.Size = NumberSequence.new(v221 * 0.08 + 1.1);

                if u209 then
                    u209.Brightness = v221 * 0.9 + 0.3;
                end;

                return;
            end;
        end;

        return false;
    end;

    local u223 = nil;
    u223 = RunService.Heartbeat:Connect(function(p224) -- Line: 220
        -- upvalues: u222 (copy), GameSpeed (ref), u223 (ref)
        if u222(p224 * GameSpeed.Get()) == false then
            u223:Disconnect();
        end;
    end);
end;

function v1.DreadSacEnd(p225, p226, p227) -- Line: 650
    -- upvalues: ReplicatedStorage (copy), u2 (copy), setEmitting (copy), Debris (copy), emitAll (copy), flashLights (copy), GameSpeed (copy), sharedSound (copy)
    local MotherEggSac = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("MotherEggSac");
    local v228 = u2[p226];
    u2[p226] = nil;
    local v229 = v228 and v228.Pulse;

    if v229 then
        setEmitting(v229, false);
        Debris:AddItem(v229, 0.5);
    end;

    if not (MotherEggSac and p227) then
        return;
    end;

    local HatchPoint = p226:FindFirstChild("HatchPoint", true);
    local Sac = p226:FindFirstChild("Sac", true);

    if Sac then
        p226 = Sac;
    elseif p226 then
        p226 = p226:FindFirstChild("HumanoidRootPart") or p226.PrimaryPart;
    end;

    local v230 = HatchPoint and (HatchPoint:IsA("Attachment") and HatchPoint.WorldPosition);

    if v230 then
        p226 = v230;
    elseif p226 then
        p226 = p226.Position;
    end;

    if p226 then
        local Hatch = MotherEggSac.Hatch;

        if Hatch and p226 then
            local v231 = Hatch:Clone();
            v231.Archivable = false;
            v231.Parent = workspace.Terrain;
            v231.WorldPosition = p226;
            emitAll(v231);
            flashLights(v231, 0.6);
            Debris:AddItem(v231, GameSpeed.Time(3));
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.Name = "DreadForestSound";
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = p226;
        Debris:AddItem(Attachment, 8);
        local v232 = sharedSound("Skills.MotherClutchBurst.Shriek.SacRip");

        if v232 and (Attachment and p225.PlayOnBeat) then
            p225:PlayOnBeat(v232, Attachment, 0);
        end;

        local v233 = sharedSound("Skills.MotherClutchBurst.Shriek.BroodSwarm");

        if v233 and Attachment then
            if not p225.PlayOnBeat then
                return;
            end;

            p225:PlayOnBeat(v233, Attachment, 0.26);
        end;
    end;
end;

function v1.DreadDrinkOn(u234, u235, u236) -- Line: 671
    -- upvalues: ReplicatedStorage (copy), u2 (copy), setEmitting (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), RunService (copy)
    local MotherDrink = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("MotherDrink");

    if not (MotherDrink and (u235 and (u236 and not u2[u235]))) then
        return;
    end;

    local Mouth = u235:FindFirstChild("Mouth", true);
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Archivable = false;
    Attachment2.Parent = workspace.Terrain;
    local u237 = MotherDrink.Beams.Silk:Clone();
    u237.Archivable = false;
    u237.Attachment0 = Attachment;
    u237.Attachment1 = Attachment2;
    u237.Enabled = true;
    u237.Parent = workspace.Terrain;
    local u238 = {};
    local v239 = MotherDrink.Bead:Clone();
    v239.Archivable = false;
    v239.Parent = workspace.Terrain;
    v239.WorldPosition = Vector3.new(0, 0, 0);
    local v240 = MotherDrink.Bead:Clone();
    v240.Archivable = false;
    v240.Parent = workspace.Terrain;
    v240.WorldPosition = Vector3.new(0, 0, 0);
    u238[1], u238[2] = v239, v240;

    for _, v in ipairs(u238) do
        setEmitting(v, true);
    end;

    local u241 = {
        A0 = Attachment,
        A1 = Attachment2,
        Beam = u237,
        Beads = u238
    };
    u2[u235] = u241;
    local MotherDrink2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("MotherDrink");
    local v242 = MotherDrink2 and MotherDrink2:FindFirstChild("Sounds");

    if v242 then
        v242 = v242:FindFirstChild("MotherDrink");
    end;

    local v243;

    if u235 then
        v243 = u235:FindFirstChild("HumanoidRootPart") or u235.PrimaryPart;
    end;

    local v244;

    if v242 then
        v244 = v242:GetAttribute("Delay");
    else
        v244 = v242;
    end;

    if v242 and (v243 and u234.PlayOnBeat) then
        u234:PlayOnBeat(v242, v243, v244 or 0);
    end;

    local u245 = 0;
    local Attribute = MotherDrink:GetAttribute("BeadEvery");
    local u246 = -1;

    local function u265(p247) -- Line: 700
        -- upvalues: u2 (ref), u235 (copy), u241 (copy), u236 (copy), u234 (copy), u245 (ref), Mouth (copy), MotherDrink (copy), Attachment (copy), Attachment2 (copy), u237 (copy), u238 (copy), Attribute (copy), u246 (ref), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
        if u2[u235] == u241 then
            local v248 = u235;
            local v249;

            if v248 and (v248.Parent and not v248:GetAttribute("Dead")) then
                local v250 = v248:FindFirstChildOfClass("Humanoid");

                if v250 == nil then
                    v249 = false;
                else
                    v249 = v250.Health <= 0;
                end;
            else
                v249 = true;
            end;

            if not v249 and u236.Parent then
                u245 = u245 + p247;
                local v251 = u236;

                if v251 then
                    local v252 = v251:FindFirstChild("Torso") or v251:FindFirstChild("Body");

                    if v252 then
                        v251 = v252;
                    elseif v251 then
                        v251 = v251:FindFirstChild("HumanoidRootPart") or v251.PrimaryPart;
                    end;
                end;

                local v253;

                if v251 then
                    v253 = v251.Position + Vector3.new(0, 0.3, 0);
                else
                    v253 = nil;
                end;

                local u254 = Mouth and (Mouth:IsA("Attachment") and Mouth.WorldPosition or Mouth.Position);

                if not u254 then
                    local v255 = u235;

                    if v255 then
                        local v256 = v255:FindFirstChild("Torso") or v255:FindFirstChild("Body");

                        if v256 then
                            v255 = v256;
                        elseif v255 then
                            v255 = v255:FindFirstChild("HumanoidRootPart") or v255.PrimaryPart;
                        end;
                    end;

                    if v255 then
                        u254 = v255.Position + Vector3.new(0, 0, 0);
                    else
                        u254 = nil;
                    end;
                end;

                if not (v253 and u254) then
                    return;
                end;

                local v257 = math.sin(u245 * 2.2) * MotherDrink:GetAttribute("Sway");
                Attachment.WorldPosition = v253;
                Attachment2.WorldPosition = u254;
                u237.CurveSize0 = MotherDrink:GetAttribute("Lift") + v257;
                u237.CurveSize1 = -(MotherDrink:GetAttribute("Lift") * 0.8) - v257;
                local v258 = MotherDrink:GetAttribute("Lift") * 0.75 + v257;
                local v259 = (v253 + u254) / 2 + Vector3.new(0, v258, 0);

                for i, v in ipairs(u238) do
                    local v260 = (u245 / (Attribute * 2) + (i - 1) * 0.5) % 1;
                    local v261 = 1 - v260;
                    v.WorldPosition = v253 * (v261 * v261) + v259 * (2 * v261 * v260) + u254 * (v260 * v260);
                end;

                local math_floor_ret = math.floor(u245 / Attribute);

                if math_floor_ret ~= u246 then
                    u246 = math_floor_ret;
                    local Sip = MotherDrink.Sip;

                    if Sip and v253 then
                        local v262 = Sip:Clone();
                        v262.Archivable = false;
                        v262.Parent = workspace.Terrain;
                        v262.WorldPosition = v253;
                        emitAll(v262);
                        flashLights(v262, 0.6);
                        Debris:AddItem(v262, GameSpeed.Time(1.6));
                    end;

                    GameSpeed.Delay(Attribute * 0.95, function() -- Line: 725
                        -- upvalues: u2 (ref), u235 (ref), u241 (ref), MotherDrink (ref), u254 (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
                        if u2[u235] == u241 then
                            local Mouth2 = MotherDrink.Mouth;
                            local v263 = u254;

                            if Mouth2 then
                                if not v263 then
                                    return;
                                end;

                                local v264 = Mouth2:Clone();
                                v264.Archivable = false;
                                v264.Parent = workspace.Terrain;
                                v264.WorldPosition = v263;
                                emitAll(v264);
                                flashLights(v264, 0.6);
                                Debris:AddItem(v264, GameSpeed.Time(1.6));
                            end;
                        end;
                    end);
                end;

                return;
            end;
        end;

        u234:DreadDrinkOff(u235);

        return false;
    end;

    local u266 = nil;
    u266 = RunService.Heartbeat:Connect(function(p267) -- Line: 220
        -- upvalues: u265 (copy), GameSpeed (ref), u266 (ref)
        if u265(p267 * GameSpeed.Get()) == false then
            u266:Disconnect();
        end;
    end);
end;

function v1.DreadDrinkOff(p268, p269) -- Line: 734
    -- upvalues: u2 (copy), setEmitting (copy), Debris (copy)
    local v270 = u2[p269];

    if not v270 then
        return;
    end;

    u2[p269] = nil;
    v270.Beam:Destroy();
    v270.A0:Destroy();
    v270.A1:Destroy();

    for _, v in ipairs(v270.Beads) do
        if v then
            setEmitting(v, false);
            Debris:AddItem(v, 0.5);
        end;
    end;
end;

function v1.DreadNetCast(p271, u272, u273) -- Line: 748
    -- upvalues: ReplicatedStorage (copy), GameSpeed (copy), setEmitting (copy), Debris (copy), emitAll (copy), flashLights (copy), RunService (copy)
    local BridgeTrollNetCast = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("BridgeTrollNetCast");

    if not (BridgeTrollNetCast and (u272 and u273)) then
        return;
    end;

    local u274 = u272:FindFirstChild("LeftHand", true) or u272:FindFirstChild("LeftLower", true);

    if not u274 then
        if u272 then
            u274 = u272:FindFirstChild("HumanoidRootPart") or u272.PrimaryPart;
        else
            u274 = u272;
        end;
    end;

    local BridgeTrollNetCast2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("BridgeTrollNetCast");

    if BridgeTrollNetCast2 then
        BridgeTrollNetCast2 = BridgeTrollNetCast2:FindFirstChild("Sounds");
    end;

    if BridgeTrollNetCast2 then
        BridgeTrollNetCast2 = BridgeTrollNetCast2:FindFirstChild("TrollNetCast");
    end;

    local v275;

    if u273 then
        v275 = u273:FindFirstChild("HumanoidRootPart") or u273.PrimaryPart;
    else
        v275 = u273;
    end;

    local v276;

    if BridgeTrollNetCast2 then
        v276 = BridgeTrollNetCast2:GetAttribute("Delay");
    else
        v276 = BridgeTrollNetCast2;
    end;

    if BridgeTrollNetCast2 and (v275 and p271.PlayOnBeat) then
        p271:PlayOnBeat(BridgeTrollNetCast2, v275, v276 or 0);
    end;

    GameSpeed.Delay(BridgeTrollNetCast:GetAttribute("Release"), function() -- Line: 756
        -- upvalues: u274 (copy), u272 (copy), u273 (copy), BridgeTrollNetCast (copy), setEmitting (ref), Debris (ref), emitAll (ref), flashLights (ref), GameSpeed (ref), RunService (ref)
        local u277 = u274 and u274.Position;

        if not u277 then
            local v278 = u272;

            if v278 then
                local v279 = v278:FindFirstChild("Torso") or v278:FindFirstChild("Body");

                if v279 then
                    v278 = v279;
                elseif v278 then
                    v278 = v278:FindFirstChild("HumanoidRootPart") or v278.PrimaryPart;
                end;
            end;

            if v278 then
                u277 = v278.Position + Vector3.new(0, 0, 0);
            else
                u277 = nil;
            end;
        end;

        local v280 = u273;

        if v280 then
            local v281 = v280:FindFirstChild("Torso") or v280:FindFirstChild("Body");

            if v281 then
                v280 = v281;
            elseif v280 then
                v280 = v280:FindFirstChild("HumanoidRootPart") or v280.PrimaryPart;
            end;
        end;

        local u282;

        if v280 then
            u282 = v280.Position + Vector3.new(0, 0.2, 0);
        else
            u282 = nil;
        end;

        if not (u277 and u282) then
            return;
        end;

        local u283 = BridgeTrollNetCast.Flight:Clone();
        u283.Archivable = false;
        u283.Parent = workspace.Terrain;
        u283.WorldPosition = u277;
        u283.Net:Emit(1);
        u283.Coins.Enabled = true;
        local Attribute = BridgeTrollNetCast:GetAttribute("Flight");
        local Attribute2 = BridgeTrollNetCast:GetAttribute("Arc");
        local u284 = (u277 + u282) / 2 + Vector3.new(0, Attribute2, 0);
        local u285 = 0;

        local function u291(p286) -- Line: 768
            -- upvalues: u285 (ref), Attribute (copy), u283 (copy), u277 (copy), u284 (copy), u282 (copy), setEmitting (ref), Debris (ref), BridgeTrollNetCast (ref), emitAll (ref), flashLights (ref), GameSpeed (ref)
            u285 = u285 + p286;
            local math_min_ret = math.min(u285 / Attribute, 1);
            local v287 = 1 - math_min_ret;
            u283.WorldPosition = u277 * (v287 * v287) + u284 * (2 * v287 * math_min_ret) + u282 * (math_min_ret * math_min_ret);

            if math_min_ret >= 1 then
                local v288 = u283;

                if v288 then
                    setEmitting(v288, false);
                    Debris:AddItem(v288, 1.2);
                end;

                local Wrap = BridgeTrollNetCast.Wrap;
                local v289 = u282;

                if Wrap and v289 then
                    local v290 = Wrap:Clone();
                    v290.Archivable = false;
                    v290.Parent = workspace.Terrain;
                    v290.WorldPosition = v289;
                    emitAll(v290);
                    flashLights(v290, 0.6);
                    Debris:AddItem(v290, GameSpeed.Time(2));
                end;

                return false;
            end;
        end;

        local u292 = nil;
        u292 = RunService.Heartbeat:Connect(function(p293) -- Line: 220
            -- upvalues: u291 (copy), GameSpeed (ref), u292 (ref)
            if u291(p293 * GameSpeed.Get()) == false then
                u292:Disconnect();
            end;
        end);
    end);
end;

function v1.DreadNettedOn(p294, u295) -- Line: 781
    -- upvalues: ReplicatedStorage (copy), u2 (copy), setEmitting (copy), RunService (copy), GameSpeed (copy)
    local BridgeTrollNetCast = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("BridgeTrollNetCast");

    if not BridgeTrollNetCast or u2[u295] then
        return;
    end;

    local Torso = u295:FindFirstChild("Torso");

    if not Torso then
        if u295 then
            Torso = u295:FindFirstChild("HumanoidRootPart") or u295.PrimaryPart;
        else
            Torso = u295;
        end;
    end;

    if not Torso then
        return;
    end;

    local u296 = {};
    local v297 = BridgeTrollNetCast.Netted:Clone();
    v297.Archivable = false;
    v297.Position = Vector3.new(0, 0, 0);
    v297.Parent = Torso;
    u296.Holder = v297;
    u2[u295] = u296;
    setEmitting(u296.Holder, true);
    local u298 = 0;
    local u299 = 0.5;

    local function u301(p300) -- Line: 794
        -- upvalues: u2 (ref), u295 (copy), u296 (copy), u298 (ref), u299 (ref), BridgeTrollNetCast (copy)
        if u2[u295] ~= u296 then
            return false;
        end;

        u298 = u298 + p300;

        if u299 <= u298 then
            u299 = u298 + BridgeTrollNetCast.Netted:GetAttribute("GlintEvery") * (0.7 + math.random() * 0.6);
            u296.Holder.Glint:Emit(1);
        end;
    end;

    local u302 = nil;
    u302 = RunService.Heartbeat:Connect(function(p303) -- Line: 220
        -- upvalues: u301 (copy), GameSpeed (ref), u302 (ref)
        if u301(p303 * GameSpeed.Get()) == false then
            u302:Disconnect();
        end;
    end);
end;

function v1.DreadNettedOff(p304, p305, p306) -- Line: 806
    -- upvalues: u2 (copy), setEmitting (copy), Debris (copy), ReplicatedStorage (copy), emitAll (copy), flashLights (copy), GameSpeed (copy)
    local v307 = u2[p305];

    if not v307 then
        return;
    end;

    u2[p305] = nil;
    local WorldPosition = v307.Holder.WorldPosition;
    local Holder = v307.Holder;

    if Holder then
        setEmitting(Holder, false);
        Debris:AddItem(Holder, 0.3);
    end;

    if p306 then
        local TearFree = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("BridgeTrollNetCast").TearFree;

        if TearFree and WorldPosition then
            local v308 = TearFree:Clone();
            v308.Archivable = false;
            v308.Parent = workspace.Terrain;
            v308.WorldPosition = WorldPosition;
            emitAll(v308);
            flashLights(v308, 0.6);
            Debris:AddItem(v308, GameSpeed.Time(2.5));
        end;

        local BridgeTrollNetCast = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("BridgeTrollNetCast");

        if BridgeTrollNetCast then
            BridgeTrollNetCast = BridgeTrollNetCast:FindFirstChild("Sounds");
        end;

        if BridgeTrollNetCast then
            BridgeTrollNetCast = BridgeTrollNetCast:FindFirstChild("TrollNetTear");
        end;

        if p305 then
            p305 = p305:FindFirstChild("HumanoidRootPart") or p305.PrimaryPart;
        end;

        if BridgeTrollNetCast and p305 then
            if not p304.PlayOnBeat then
                return;
            end;

            p304:PlayOnBeat(BridgeTrollNetCast, p305, 0);
        end;
    end;
end;

local u309 = setmetatable({}, {
    __mode = "k"
});

local function debtSlot(p310, p311, p312) -- Line: 822
    -- upvalues: headTop (copy)
    local v313 = headTop(p310);

    if not v313 then
        return nil;
    end;

    if p310 then
        p310 = p310:FindFirstChild("HumanoidRootPart") or p310.PrimaryPart;
    end;

    local v314 = p310 and p310.CFrame.RightVector or Vector3.new(1, 0, 0);
    local Attribute = p312:GetAttribute("Gap");
    local Attribute2 = p312:GetAttribute("Lift");

    return v313 + Vector3.new(0, Attribute2, 0) + v314 * (Attribute * (p311 - 2));
end;

function v1.DreadDebt(p315, u316) -- Line: 833
    -- upvalues: ReplicatedStorage (copy), u309 (copy), debtSlot (copy), headTop (copy), setEmitting (copy), Debris (copy), RunService (copy), GameSpeed (copy), emitAll (copy), flashLights (copy)
    local BridgeTrollInterest = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("BridgeTrollInterest");

    if not BridgeTrollInterest then
        return;
    end;

    local u317 = u309[u316];

    if not u317 then
        u317 = {
            Coins = {},
            Links = {}
        };
        u309[u316] = u317;
        local u318 = 0;

        local function u333(p319) -- Line: 843
            -- upvalues: u309 (ref), u316 (copy), u317 (ref), u318 (ref), debtSlot (ref), BridgeTrollInterest (copy), headTop (ref), setEmitting (ref), Debris (ref)
            if u309[u316] == u317 then
                local v320 = u316;
                local v321;

                if v320 and (v320.Parent and not v320:GetAttribute("Dead")) then
                    local v322 = v320:FindFirstChildOfClass("Humanoid");

                    if v322 == nil then
                        v321 = false;
                    else
                        v321 = v322.Health <= 0;
                    end;
                else
                    v321 = true;
                end;

                if not v321 then
                    u318 = u318 + p319;

                    for i, v in ipairs(u317.Coins) do
                        local v323 = debtSlot(u316, i, BridgeTrollInterest);

                        if v323 then
                            local v324 = math.sin(u318 * 2 + i) * 0.1;
                            v.WorldPosition = v323 + Vector3.new(0, v324, 0);
                        end;
                    end;

                    local v325 = { (headTop(u316)) };

                    for _, v in ipairs(u317.Coins) do
                        table.insert(v325, v.WorldPosition);
                    end;

                    local v326 = 0;

                    for i = 1, #v325 - 1 do
                        local v327 = i;

                        for i2 = 1, BridgeTrollInterest:GetAttribute("ChainLinks") do
                            v326 = v326 + 1;
                            local v328 = u317.Links[v326];

                            if not v328 then
                                v328 = BridgeTrollInterest.Link:Clone();
                                v328.Archivable = false;
                                v328.Parent = workspace.Terrain;
                                v328.WorldPosition = Vector3.new(0, 0, 0);
                                setEmitting(v328, true);
                                u317.Links[v326] = v328;
                            end;

                            local v329 = i2 / (BridgeTrollInterest:GetAttribute("ChainLinks") + 1);
                            local v330 = v325[v327]:Lerp(v325[v327 + 1], v329);
                            local v331 = math.sin(v329 * 3.141592653589793) * 0.25;
                            v328.WorldPosition = v330 - Vector3.new(0, v331, 0);
                            local _ = i2;
                        end;
                    end;

                    for i = #u317.Links, v326 + 1, -1 do
                        local v332 = u317.Links[i];

                        if v332 then
                            setEmitting(v332, false);
                            Debris:AddItem(v332, 0.2);
                        end;

                        u317.Links[i] = nil;
                        local _ = i;
                    end;

                    if math.random() < p319 * 0.05 * #u317.Coins * 20 and #u317.Coins > 0 then
                        u317.Coins[math.random(1, #u317.Coins)].Glint:Emit(1);
                    end;

                    return;
                end;
            end;

            return false;
        end;

        local u334 = nil;
        u334 = RunService.Heartbeat:Connect(function(p335) -- Line: 220
            -- upvalues: u333 (copy), GameSpeed (ref), u334 (ref)
            if u333(p335 * GameSpeed.Get()) == false then
                u334:Disconnect();
            end;
        end);
        u317.Loop = u334;
    end;

    local v336 = u316:GetAttribute("TollDebt") or 0;

    while #u317.Coins < v336 do
        local v337 = #u317.Coins + 1;
        local v338 = debtSlot(u316, v337, BridgeTrollInterest);

        if not v338 then
            break;
        end;

        local v339 = BridgeTrollInterest.Coin:Clone();
        v339.Archivable = false;
        v339.Parent = workspace.Terrain;
        v339.WorldPosition = v338;
        setEmitting(v339, true);
        table.insert(u317.Coins, v339);
        local Add = BridgeTrollInterest.Add;

        if Add and v338 then
            local v340 = Add:Clone();
            v340.Archivable = false;
            v340.Parent = workspace.Terrain;
            v340.WorldPosition = v338;
            emitAll(v340);
            flashLights(v340, 0.6);
            Debris:AddItem(v340, GameSpeed.Time(1.5));
        end;

        local BridgeTrollInterest2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("BridgeTrollInterest");

        if BridgeTrollInterest2 then
            BridgeTrollInterest2 = BridgeTrollInterest2:FindFirstChild("Sounds");
        end;

        if BridgeTrollInterest2 then
            BridgeTrollInterest2 = BridgeTrollInterest2:FindFirstChild("TrollInterestCoin");
        end;

        local v341;

        if u316 then
            v341 = u316:FindFirstChild("HumanoidRootPart") or u316.PrimaryPart;
        else
            v341 = u316;
        end;

        if BridgeTrollInterest2 and (v341 and p315.PlayOnBeat) then
            p315:PlayOnBeat(BridgeTrollInterest2, v341, 0);
        end;

        if v337 >= 3 then
            local workspace_Terrain = workspace.Terrain;
            local v342 = BridgeTrollInterest.Hot:Clone();
            v342.Archivable = false;
            v342.Position = Vector3.new(0, 0, 0);
            v342.Parent = workspace_Terrain;
            v342.WorldPosition = v338;
            setEmitting(v342, true);
            u317.Hot = v342;
        end;
    end;

    if v336 < #u317.Coins then
        for _, v in ipairs(u317.Coins) do
            if v then
                setEmitting(v, false);
                Debris:AddItem(v, 0.2);
            end;
        end;

        for _, v in ipairs(u317.Links) do
            if v then
                setEmitting(v, false);
                Debris:AddItem(v, 0.2);
            end;
        end;

        local Hot = u317.Hot;

        if Hot then
            setEmitting(Hot, false);
            Debris:AddItem(Hot, 0.5);
        end;

        if u317.Loop then
            u317.Loop:Disconnect();
        end;

        u309[u316] = nil;
    end;
end;

function v1.DreadDebtCall(p343, p344) -- Line: 916
    -- upvalues: ReplicatedStorage (copy), debtSlot (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), u309 (copy), setEmitting (copy)
    local BridgeTrollInterest = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("BridgeTrollInterest");
    local v345;

    if BridgeTrollInterest then
        if p344 then
            v345 = debtSlot(p344, 2, BridgeTrollInterest);
        else
            v345 = p344;
        end;
    else
        v345 = BridgeTrollInterest;
    end;

    if v345 then
        local Call = BridgeTrollInterest.Call;

        if Call and v345 then
            local v346 = Call:Clone();
            v346.Archivable = false;
            v346.Parent = workspace.Terrain;
            v346.WorldPosition = v345;
            emitAll(v346);
            flashLights(v346, 0.6);
            Debris:AddItem(v346, GameSpeed.Time(3));
        end;
    end;

    if p344 then
        local BridgeTrollInterest2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("BridgeTrollInterest");

        if BridgeTrollInterest2 then
            BridgeTrollInterest2 = BridgeTrollInterest2:FindFirstChild("Sounds");
        end;

        if BridgeTrollInterest2 then
            BridgeTrollInterest2 = BridgeTrollInterest2:FindFirstChild("TrollCallTheDebt");
        end;

        local v347;

        if p344 then
            v347 = p344:FindFirstChild("HumanoidRootPart") or p344.PrimaryPart;
        else
            v347 = p344;
        end;

        if BridgeTrollInterest2 and (v347 and p343.PlayOnBeat) then
            p343:PlayOnBeat(BridgeTrollInterest2, v347, 0);
        end;
    end;

    local v348 = u309[p344];

    if v348 then
        for _, v in ipairs(v348.Coins) do
            if v then
                setEmitting(v, false);
                Debris:AddItem(v, 0.2);
            end;
        end;

        for _, v in ipairs(v348.Links) do
            if v then
                setEmitting(v, false);
                Debris:AddItem(v, 0.2);
            end;
        end;

        local Hot = v348.Hot;

        if Hot then
            setEmitting(Hot, false);
            Debris:AddItem(Hot, 0.5);
        end;

        if v348.Loop then
            v348.Loop:Disconnect();
        end;

        u309[p344] = nil;
    end;
end;

local u349 = {};

local function threadPoints(p350, p351, p352, p353, p354) -- Line: 943
    local v355 = p351 - p350;
    local v356 = v355:Cross(Vector3.new(0, 1, 0));
    local v357 = v356.Magnitude > 0 and v356.Unit or Vector3.new(0, 0, 1);
    local v358 = {};

    for i = 0, p352 * 4 do
        local v359 = i / (p352 * 4);
        local v360 = math.sin(v359 * 3.141592653589793) * p353;
        local v361 = p350 + v355 * v359 + Vector3.new(0, v360, 0) + v357 * math.sin(v359 * 3.141592653589793 * 2 * p352) * p354;
        table.insert(v358, v361);
        local _ = i;
    end;

    return v358;
end;

local function layThread(p362, p363, p364) -- Line: 955
    local v365 = {};

    for i = 1, #p363 - 1 do
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = p363[i];
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Archivable = false;
        Attachment2.Parent = workspace.Terrain;
        Attachment2.WorldPosition = p363[i + 1];
        local v366 = p362:Clone();
        v366.Archivable = false;
        v366.Attachment0 = Attachment;
        v366.Attachment1 = Attachment2;
        v366.Enabled = i <= p364;
        v366.Parent = workspace.Terrain;
        table.insert(v365, {
            Beam = v366,
            A0 = Attachment,
            A1 = Attachment2
        });
        local _ = i;
    end;

    return v365;
end;

local function clearThread(p367) -- Line: 977
    for _, v in ipairs(p367 or {}) do
        v.Beam:Destroy();
        v.A0:Destroy();
        v.A1:Destroy();
    end;
end;

local u368 = {
    Key = ""
};

local function clearMoreLinks() -- Line: 987
    -- upvalues: u368 (ref), clearThread (copy), setEmitting (copy), Debris (copy)
    for _, v in ipairs(u368) do
        v.Dead = true;

        if v.Follow then
            v.Follow:Disconnect();
        end;

        clearThread(v.Beams);

        for _, v2 in ipairs(v.Ends) do
            if v2 then
                setEmitting(v2, false);
                Debris:AddItem(v2, 0.5);
            end;
        end;
    end;

    u368 = {
        Key = ""
    };
end;

local function stitchLinks(p369) -- Line: 1001
    local v370 = {};
    local v371 = {};

    for _, v in ipairs(p369) do
        local Attribute = v:GetAttribute("StitchId");
        local Attribute2 = v:GetAttribute("StitchTo");

        if Attribute and Attribute2 then
            local v372 = v;

            for _, v2 in ipairs(p369) do
                if v2 ~= v372 and v2:GetAttribute("StitchId") == Attribute2 then
                    local v373 = math.min(Attribute, Attribute2) .. "-" .. math.max(Attribute, Attribute2);

                    if not v370[v373] then
                        v370[v373] = true;
                        table.insert(v371, {
                            v372,
                            v2,
                            Key = v373
                        });
                    end;
                end;
            end;
        end;
    end;

    return v371;
end;

function v1.DreadStitchRefresh(p374) -- Line: 1020
    -- upvalues: ReplicatedStorage (copy), stitchLinks (copy), u368 (ref), clearMoreLinks (copy), threadPoints (copy), layThread (copy), setEmitting (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), RunService (copy), u349 (ref)
    local WickerThreadTheNeedle = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("WickerThreadTheNeedle");

    if not WickerThreadTheNeedle then
        return;
    end;

    local v375 = {};

    for _, v in ipairs({ "Enemies", "Players", "Characters" }) do
        local v376 = workspace:FindFirstChild(v);

        if v376 then
            for _, child in ipairs(v376:GetChildren()) do
                if child:IsA("Model") and child:GetAttribute("Stitched") then
                    local v377;

                    if child and (child.Parent and not child:GetAttribute("Dead")) then
                        local v378 = child:FindFirstChildOfClass("Humanoid");

                        if v378 == nil then
                            v377 = false;
                        else
                            v377 = v378.Health <= 0;
                        end;
                    else
                        v377 = true;
                    end;

                    if not v377 then
                        table.insert(v375, child);
                    end;
                end;
            end;
        end;
    end;

    for _, v in ipairs(game:GetService("Players"):GetPlayers()) do
        local Character = v.Character;

        if Character and (Character:GetAttribute("Stitched") and not table.find(v375, Character)) then
            local v379;

            if Character and (Character.Parent and not Character:GetAttribute("Dead")) then
                local v380 = Character:FindFirstChildOfClass("Humanoid");

                if v380 == nil then
                    v379 = false;
                else
                    v379 = v380.Health <= 0;
                end;
            else
                v379 = true;
            end;

            if not v379 then
                table.insert(v375, Character);
            end;
        end;
    end;

    local v381 = stitchLinks(v375);

    if #v381 >= 2 then
        v375 = { v381[1][1], v381[1][2] };
        local v382 = "";

        for i = 2, #v381 do
            v382 = v382 .. v381[i].Key .. ";";
            local _ = i;
        end;

        if u368.Key ~= v382 then
            clearMoreLinks();
            u368.Key = v382;

            for i = 2, #v381 do
                local v383 = v381[i][1];
                local v384 = v381[i][2];
                v383 = v383;
                local v385;

                if v383 then
                    v385 = v383:FindFirstChild("Torso") or v383:FindFirstChild("Body");

                    if not v385 then
                        v383 = v383;

                        if v383 then
                            v385 = v383:FindFirstChild("HumanoidRootPart") or v383.PrimaryPart;
                        else
                            v385 = v383;
                        end;
                    end;
                end;

                local v386;

                if v385 then
                    v386 = v385.Position + Vector3.new(0, 0.3, 0);
                else
                    v386 = nil;
                end;

                v384 = v384;
                local v387;

                if v384 then
                    v387 = v384:FindFirstChild("Torso") or v384:FindFirstChild("Body");

                    if not v387 then
                        v384 = v384;

                        if v384 then
                            v387 = v384:FindFirstChild("HumanoidRootPart") or v384.PrimaryPart;
                        else
                            v387 = v384;
                        end;
                    end;
                end;

                local v388;

                if v387 then
                    v388 = v387.Position + Vector3.new(0, 0.3, 0);
                else
                    v388 = nil;
                end;

                local v389;

                if v386 and v388 then
                    local u390 = {
                        A = v383,
                        B = v384,
                        Ends = {},
                        Points = threadPoints(v386, v388, WickerThreadTheNeedle:GetAttribute("Loops"), WickerThreadTheNeedle:GetAttribute("Lift"), WickerThreadTheNeedle:GetAttribute("StitchWidth"))
                    };
                    u390.Beams = layThread(WickerThreadTheNeedle.Beams.Thread, u390.Points, (1 / 0));
                    v389 = i;

                    for _, v in ipairs({ v383, v384 }) do
                        local Torso = v:FindFirstChild("Torso");

                        if not Torso then
                            if v then
                                Torso = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;
                            else
                                Torso = v;
                            end;
                        end;

                        if Torso then
                            local v391 = WickerThreadTheNeedle.End:Clone();
                            v391.Archivable = false;
                            v391.Position = Vector3.new(0, 0, 0);
                            v391.Parent = Torso;
                            setEmitting(v391, true);
                            table.insert(u390.Ends, v391);
                        end;
                    end;

                    local Prick = WickerThreadTheNeedle.Prick;

                    if Prick and v388 then
                        local v392 = Prick:Clone();
                        v392.Archivable = false;
                        v392.Parent = workspace.Terrain;
                        v392.WorldPosition = v388;
                        emitAll(v392);
                        flashLights(v392, 0.6);
                        Debris:AddItem(v392, GameSpeed.Time(1.5));
                    end;

                    local function u398() -- Line: 1068
                        -- upvalues: u390 (copy), threadPoints (ref), WickerThreadTheNeedle (copy)
                        if not u390.Beams then
                            return false;
                        end;

                        local A = u390.A;

                        if A then
                            local v393 = A:FindFirstChild("Torso") or A:FindFirstChild("Body");

                            if v393 then
                                A = v393;
                            elseif A then
                                A = A:FindFirstChild("HumanoidRootPart") or A.PrimaryPart;
                            end;
                        end;

                        local v394;

                        if A then
                            v394 = A.Position + Vector3.new(0, 0.3, 0);
                        else
                            v394 = nil;
                        end;

                        local B = u390.B;

                        if B then
                            local v395 = B:FindFirstChild("Torso") or B:FindFirstChild("Body");

                            if v395 then
                                B = v395;
                            elseif B then
                                B = B:FindFirstChild("HumanoidRootPart") or B.PrimaryPart;
                            end;
                        end;

                        local v396;

                        if B then
                            v396 = B.Position + Vector3.new(0, 0.3, 0);
                        else
                            v396 = nil;
                        end;

                        if not (v394 and v396) then
                            return;
                        end;

                        local v397 = threadPoints(v394, v396, WickerThreadTheNeedle:GetAttribute("Loops"), WickerThreadTheNeedle:GetAttribute("Lift"), WickerThreadTheNeedle:GetAttribute("StitchWidth"));
                        u390.Points = v397;

                        for i2, v in ipairs(u390.Beams) do
                            v.A0.WorldPosition = v397[i2];
                            v.A1.WorldPosition = v397[i2 + 1];
                        end;
                    end;

                    local u399 = nil;
                    u399 = RunService.Heartbeat:Connect(function(p400) -- Line: 220
                        -- upvalues: u398 (copy), GameSpeed (ref), u399 (ref)
                        if u398(p400 * GameSpeed.Get()) == false then
                            u399:Disconnect();
                        end;
                    end);
                    u390.Follow = u399;
                    table.insert(u368, u390);
                else
                    v389 = i;
                end;
            end;
        end;
    elseif u368.Key ~= "" then
        clearMoreLinks();
    end;

    if #v375 >= 2 then
        if u349.A == v375[1] and u349.B == v375[2] then
            return;
        end;

        p374:DreadStitchClear();
        local v401 = v375[2];
        u349.A = v375[1];
        u349.B = v401;
        local A = u349.A;

        if A then
            local v402 = A:FindFirstChild("Torso") or A:FindFirstChild("Body");

            if v402 then
                A = v402;
            elseif A then
                A = A:FindFirstChild("HumanoidRootPart") or A.PrimaryPart;
            end;
        end;

        local v403;

        if A then
            v403 = A.Position + Vector3.new(0, 0.3, 0);
        else
            v403 = nil;
        end;

        local B = u349.B;

        if B then
            local v404 = B:FindFirstChild("Torso") or B:FindFirstChild("Body");

            if v404 then
                B = v404;
            elseif B then
                B = B:FindFirstChild("HumanoidRootPart") or B.PrimaryPart;
            end;
        end;

        local u405;

        if B then
            u405 = B.Position + Vector3.new(0, 0.3, 0);
        else
            u405 = nil;
        end;

        if not (v403 and u405) then
            return;
        end;

        local u406 = threadPoints(v403, u405, WickerThreadTheNeedle:GetAttribute("Loops"), WickerThreadTheNeedle:GetAttribute("Lift"), WickerThreadTheNeedle:GetAttribute("StitchWidth"));
        u349.Points = u406;
        u349.Beams = layThread(WickerThreadTheNeedle.Beams.Thread, u406, 0);
        u349.Ends = {};

        for _, v in ipairs({ u349.A, u349.B }) do
            local v407 = v:FindFirstChild("Torso") or v and (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);

            if v407 then
                local v408 = WickerThreadTheNeedle.End:Clone();
                v408.Archivable = false;
                v408.Position = Vector3.new(0, 0, 0);
                v408.Parent = v407;
                setEmitting(v408, true);
                table.insert(u349.Ends, v408);
            end;
        end;

        local Prick = WickerThreadTheNeedle.Prick;

        if Prick and v403 then
            local v409 = Prick:Clone();
            v409.Archivable = false;
            v409.Parent = workspace.Terrain;
            v409.WorldPosition = v403;
            emitAll(v409);
            flashLights(v409, 0.6);
            Debris:AddItem(v409, GameSpeed.Time(1.5));
        end;

        local WickerThreadTheNeedle2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("WickerThreadTheNeedle");
        local v410 = WickerThreadTheNeedle2 and WickerThreadTheNeedle2:FindFirstChild("Sounds");

        if v410 then
            v410 = v410:FindFirstChild("WickerThreadNeedle");
        end;

        local B2 = u349.B;

        if B2 then
            B2 = B2:FindFirstChild("HumanoidRootPart") or B2.PrimaryPart;
        end;

        local v411;

        if v410 then
            v411 = v410:GetAttribute("Delay");
        else
            v411 = v410;
        end;

        if v410 and (B2 and p374.PlayOnBeat) then
            p374:PlayOnBeat(v410, B2, v411 or 0);
        end;

        local u412 = WickerThreadTheNeedle.Tip:Clone();
        u412.Archivable = false;
        u412.Parent = workspace.Terrain;
        u412.WorldPosition = v403;
        setEmitting(u412, true);
        local Attribute = WickerThreadTheNeedle:GetAttribute("StitchTime");
        local u413 = 0;
        local u414 = u349;

        local function u421(p415) -- Line: 1121
            -- upvalues: u349 (ref), u414 (copy), u412 (copy), setEmitting (ref), Debris (ref), u413 (ref), Attribute (copy), u406 (copy), WickerThreadTheNeedle (copy), u405 (copy), emitAll (ref), flashLights (ref), GameSpeed (ref)
            if u349 ~= u414 or not u349.Beams then
                local v416 = u412;

                if v416 then
                    setEmitting(v416, false);
                    Debris:AddItem(v416, 0.3);
                end;

                return false;
            end;

            u413 = u413 + p415;
            local math_min_ret = math.min(u413 / Attribute, 1);
            local math_floor_ret = math.floor(math_min_ret * #u349.Beams + 0.5);

            for i, v in ipairs(u349.Beams) do
                v.Beam.Enabled = i <= math_floor_ret;
            end;

            local v417 = math.floor(math_min_ret * (#u406 - 1)) + 1;
            local math_min_ret2 = math.min(#u406, v417);
            u412.WorldPosition = u406[math.max(1, math_min_ret2)];

            if math_min_ret >= 1 then
                local v418 = u412;

                if v418 then
                    setEmitting(v418, false);
                    Debris:AddItem(v418, 0.3);
                end;

                local Prick2 = WickerThreadTheNeedle.Prick;
                local v419 = u405;

                if Prick2 and v419 then
                    local v420 = Prick2:Clone();
                    v420.Archivable = false;
                    v420.Parent = workspace.Terrain;
                    v420.WorldPosition = v419;
                    emitAll(v420);
                    flashLights(v420, 0.6);
                    Debris:AddItem(v420, GameSpeed.Time(1.5));
                end;

                return false;
            end;
        end;

        local u422 = nil;
        u422 = RunService.Heartbeat:Connect(function(p423) -- Line: 220
            -- upvalues: u421 (copy), GameSpeed (ref), u422 (ref)
            if u421(p423 * GameSpeed.Get()) == false then
                u422:Disconnect();
            end;
        end);

        local function u429() -- Line: 1140
            -- upvalues: u349 (ref), u414 (copy), threadPoints (ref), WickerThreadTheNeedle (copy)
            if u349 ~= u414 or not u349.Beams then
                return false;
            end;

            local A2 = u349.A;

            if A2 then
                local v424 = A2:FindFirstChild("Torso") or A2:FindFirstChild("Body");

                if v424 then
                    A2 = v424;
                elseif A2 then
                    A2 = A2:FindFirstChild("HumanoidRootPart") or A2.PrimaryPart;
                end;
            end;

            local v425;

            if A2 then
                v425 = A2.Position + Vector3.new(0, 0.3, 0);
            else
                v425 = nil;
            end;

            local B3 = u349.B;

            if B3 then
                local v426 = B3:FindFirstChild("Torso") or B3:FindFirstChild("Body");

                if v426 then
                    B3 = v426;
                elseif B3 then
                    B3 = B3:FindFirstChild("HumanoidRootPart") or B3.PrimaryPart;
                end;
            end;

            local v427;

            if B3 then
                v427 = B3.Position + Vector3.new(0, 0.3, 0);
            else
                v427 = nil;
            end;

            if not (v425 and v427) then
                return;
            end;

            local v428 = threadPoints(v425, v427, WickerThreadTheNeedle:GetAttribute("Loops"), WickerThreadTheNeedle:GetAttribute("Lift"), WickerThreadTheNeedle:GetAttribute("StitchWidth"));
            u349.Points = v428;

            for i, v in ipairs(u349.Beams) do
                v.A0.WorldPosition = v428[i];
                v.A1.WorldPosition = v428[i + 1];
            end;
        end;

        local u430 = nil;
        u430 = RunService.Heartbeat:Connect(function(p431) -- Line: 220
            -- upvalues: u429 (copy), GameSpeed (ref), u430 (ref)
            if u429(p431 * GameSpeed.Get()) == false then
                u430:Disconnect();
            end;
        end);
        u349.Follow = u430;
    elseif u349.Beams then
        p374:DreadStitchClear();
    end;

    if #v375 < 2 and u368.Key ~= "" then
        clearMoreLinks();
    end;
end;

function v1.DreadStitchClear(p432) -- Line: 1164
    -- upvalues: u349 (ref), clearThread (copy), setEmitting (copy), Debris (copy)
    if u349.Follow then
        u349.Follow:Disconnect();
    end;

    clearThread(u349.Beams);

    for _, v in ipairs(u349.Ends or {}) do
        if v then
            setEmitting(v, false);
            Debris:AddItem(v, 0.5);
        end;
    end;

    u349 = {};
end;

local function echoAlong(p433, p434, u435, u436, p437, u438) -- Line: 1175
    -- upvalues: setEmitting (copy), sharedSound (copy), Debris (copy), RunService (copy), GameSpeed (copy)
    local Echo = p434.Echo;
    local Points = u435.Points;
    local v439 = u438 and Points[1] or Points[#Points];
    local u440 = p434.Tip:Clone();
    u440.Archivable = false;
    u440.Parent = workspace.Terrain;
    u440.WorldPosition = v439;
    setEmitting(u440, true);
    local Attribute = Echo:GetAttribute("Flare");

    for _, v in ipairs(u435.Beams) do
        v.Beam.Brightness = v.Beam.Brightness * Attribute;
    end;

    local Attribute2 = Echo:GetAttribute("Run");
    local v441 = sharedSound("Sounds.ThornPrick");

    if p437 then
        p437 = p437:FindFirstChild("HumanoidRootPart") or p437.PrimaryPart;
    end;

    if v441 and (p437 and p433.PlayOnBeat) then
        p433:PlayOnBeat(v441, p437, Attribute2 or 0);
    end;

    local u442 = 0;

    local function u446(p443) -- Line: 1187
        -- upvalues: u442 (ref), Attribute2 (copy), u436 (copy), u435 (copy), u438 (copy), u440 (copy), setEmitting (ref), Debris (ref), Attribute (copy)
        u442 = u442 + p443;
        local math_min_ret = math.min(u442 / Attribute2, 1);

        if u436() and u435.Points then
            local Points2 = u435.Points;
            local v444 = math.floor((u438 and math_min_ret and math_min_ret or 1 - math_min_ret) * (#Points2 - 1)) + 1;
            local math_min_ret2 = math.min(#Points2, v444);
            u440.WorldPosition = Points2[math.max(1, math_min_ret2)];
        end;

        if math_min_ret >= 1 then
            local v445 = u440;

            if v445 then
                setEmitting(v445, false);
                Debris:AddItem(v445, 0.3);
            end;

            if u436() and u435.Beams then
                for _, v in ipairs(u435.Beams) do
                    v.Beam.Brightness = v.Beam.Brightness / Attribute;
                end;
            end;

            return false;
        end;
    end;

    local u447 = nil;
    u447 = RunService.Heartbeat:Connect(function(p448) -- Line: 220
        -- upvalues: u446 (copy), GameSpeed (ref), u447 (ref)
        if u446(p448 * GameSpeed.Get()) == false then
            u447:Disconnect();
        end;
    end);
end;

function v1.DreadStitchEcho(p449, u450, u451) -- Line: 1207
    -- upvalues: ReplicatedStorage (copy), u349 (ref), echoAlong (copy), u368 (ref)
    local WickerThreadTheNeedle = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("WickerThreadTheNeedle");

    if not (WickerThreadTheNeedle and u450) then
        return;
    end;

    local function joins(p452, p453) -- Line: 1212
        -- upvalues: u450 (copy), u451 (copy)
        if p452 == u450 or p453 == u450 then
            return (u451 == nil or p452 == u451) and true or p453 == u451;
        end;

        return false;
    end;

    if u349.Beams and u349.Points then
        local A = u349.A;
        local B = u349.B;
        local v454;

        if A == u450 or B == u450 then
            v454 = (u451 == nil or A == u451) and true or B == u451;
        else
            v454 = false;
        end;

        if v454 then
            local u455 = u349;
            echoAlong(p449, WickerThreadTheNeedle, u349, function() -- Line: 1220
                -- upvalues: u349 (ref), u455 (copy)
                return u349 == u455;
            end, u450, u450 == u349.B);

            return;
        end;
    end;

    for _, v in ipairs(u368) do
        if v.Beams and (v.Points and not v.Dead) then
            local A = v.A;
            local B = v.B;
            local v456;

            if A == u450 or B == u450 then
                v456 = (u451 == nil or A == u451) and true or B == u451;
            else
                v456 = false;
            end;

            if v456 then
                echoAlong(p449, WickerThreadTheNeedle, v, function() -- Line: 1227
                    -- upvalues: v (copy)
                    return not v.Dead;
                end, u450, u450 == v.B);

                return;
            end;
        end;
    end;
end;

local u457 = setmetatable({}, {
    __mode = "k"
});

local function candleFlame(p458) -- Line: 1237
    if not p458 then
        return nil;
    end;

    for _, descendant in ipairs(p458:GetDescendants()) do
        if descendant.Name == "CandleFlame" and descendant:IsA("Attachment") then
            return descendant;
        end;
    end;

    return nil;
end;

function v1.DreadCandleBlack(p459, u460) -- Line: 1249
    -- upvalues: ReplicatedStorage (copy), candleFlame (copy), u457 (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), setEmitting (copy)
    local WickerBlackCandle = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("WickerBlackCandle");
    local u461 = candleFlame(u460);

    if not (WickerBlackCandle and u461) then
        return;
    end;

    local WickerBlackCandle2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("WickerBlackCandle");
    local v462 = WickerBlackCandle2 and WickerBlackCandle2:FindFirstChild("Sounds");

    if v462 then
        v462 = v462:FindFirstChild("WickerBlackCandle");
    end;

    local v463;

    if v462 then
        v463 = v462:GetAttribute("Delay");
    else
        v463 = v462;
    end;

    if v462 and (u461 and p459.PlayOnBeat) then
        p459:PlayOnBeat(v462, u461, v463 or 0);
    end;

    local v464 = u457[u460];

    if v464 and v464.Black then
        local Burn = WickerBlackCandle.Burn;
        local WorldPosition = u461.WorldPosition;

        if Burn and WorldPosition then
            local v465 = Burn:Clone();
            v465.Archivable = false;
            v465.Parent = workspace.Terrain;
            v465.WorldPosition = WorldPosition;
            emitAll(v465);
            flashLights(v465, 0.6);
            Debris:AddItem(v465, GameSpeed.Time(1.5));
        end;

        return;
    end;

    local u466 = {};
    u457[u460] = u466;
    local u467 = {};

    for _, child in ipairs(u461:GetChildren()) do
        if child:IsA("ParticleEmitter") or child:IsA("PointLight") then
            table.insert(u467, child);
        end;
    end;

    u466.Normal = u467;
    local v468 = WickerBlackCandle.Gutter:Clone();
    v468.Archivable = false;
    v468.Position = Vector3.new(0, 0, 0);
    v468.Parent = u461;
    u466.Gutter = v468;
    setEmitting(u466.Gutter, true);
    local string_split_ret = string.split(WickerBlackCandle:GetAttribute("Flicker"), ",");
    local v469 = WickerBlackCandle:GetAttribute("Gutter") / #string_split_ret;

    for i, v in ipairs(string_split_ret) do
        GameSpeed.Delay(v469 * (i - 1), function() -- Line: 1276
            -- upvalues: u467 (copy), v (copy)
            for _, v2 in ipairs(u467) do
                if v2.Parent then
                    v2.Enabled = tonumber(v) > 0.2;
                end;
            end;
        end);
    end;

    GameSpeed.Delay(WickerBlackCandle:GetAttribute("Gutter"), function() -- Line: 1284
        -- upvalues: u457 (ref), u460 (copy), u466 (ref), setEmitting (ref), Debris (ref), WickerBlackCandle (copy), u461 (copy), emitAll (ref), flashLights (ref), GameSpeed (ref)
        if u457[u460] ~= u466 then
            return;
        end;

        local Gutter = u466.Gutter;

        if Gutter then
            setEmitting(Gutter, false);
            Debris:AddItem(Gutter, 1.5);
        end;

        local v470 = WickerBlackCandle.Black:Clone();
        v470.Archivable = false;
        v470.Position = Vector3.new(0, 0, 0);
        v470.Parent = u461;
        u466.Black = v470;
        setEmitting(u466.Black, true);
        local Burn = WickerBlackCandle.Burn;
        local WorldPosition = u461.WorldPosition;

        if Burn then
            if not WorldPosition then
                return;
            end;

            local v471 = Burn:Clone();
            v471.Archivable = false;
            v471.Parent = workspace.Terrain;
            v471.WorldPosition = WorldPosition;
            emitAll(v471);
            flashLights(v471, 0.6);
            Debris:AddItem(v471, GameSpeed.Time(1.5));
        end;
    end);
end;

function v1.DreadCandleRelight(p472, p473) -- Line: 1295
    -- upvalues: ReplicatedStorage (copy), candleFlame (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), u457 (copy)
    local WickerBlackCandle = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("WickerBlackCandle");
    local v474 = candleFlame(p473);

    if not (WickerBlackCandle and v474) then
        return;
    end;

    local Relight = WickerBlackCandle.Relight;
    local WorldPosition = v474.WorldPosition;

    if Relight and WorldPosition then
        local v475 = Relight:Clone();
        v475.Archivable = false;
        v475.Parent = workspace.Terrain;
        v475.WorldPosition = WorldPosition;
        emitAll(v475);
        flashLights(v475, 0.6);
        Debris:AddItem(v475, GameSpeed.Time(2.5));
    end;

    local WickerBlackCandle2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("WickerBlackCandle");

    if WickerBlackCandle2 then
        WickerBlackCandle2 = WickerBlackCandle2:FindFirstChild("Sounds");
    end;

    if WickerBlackCandle2 then
        WickerBlackCandle2 = WickerBlackCandle2:FindFirstChild("WickerCandleRelight");
    end;

    local v476;

    if WickerBlackCandle2 then
        v476 = WickerBlackCandle2:GetAttribute("Delay");
    else
        v476 = WickerBlackCandle2;
    end;

    if WickerBlackCandle2 and (v474 and p472.PlayOnBeat) then
        p472:PlayOnBeat(WickerBlackCandle2, v474, v476 or 0);
    end;

    local v477 = u457[p473];

    if v477 and v477.Black then
        local Flame = v477.Black.Flame;
        Flame.Size = NumberSequence.new(0.35);
        GameSpeed.Delay(0.25, function() -- Line: 1308
            -- upvalues: Flame (copy)
            if Flame.Parent then
                Flame.Size = NumberSequence.new(0.52);
            end;
        end);
    end;
end;

function v1.DreadCandleOut(p478, p479) -- Line: 1316
    -- upvalues: u457 (copy), setEmitting (copy), Debris (copy)
    local v480 = u457[p479];

    if not v480 then
        return;
    end;

    u457[p479] = nil;
    local Gutter = v480.Gutter;

    if Gutter then
        setEmitting(Gutter, false);
        Debris:AddItem(Gutter, 0.5);
    end;

    local Black = v480.Black;

    if not Black then
        return;
    end;

    setEmitting(Black, false);
    Debris:AddItem(Black, 1);
end;

local function crownOf(p481) -- Line: 1326
    local v482 = {};

    for _, descendant in ipairs(p481:GetDescendants()) do
        if descendant:IsA("BasePart") and string.find(descendant.Name, "Crown") then
            table.insert(v482, descendant);
        end;
    end;

    if #v482 > 0 then
        return v482;
    end;

    local Head = p481:FindFirstChild("Head");

    if not Head then
        return nil;
    end;

    local v483 = Head.Position.Y + Head.Size.Y * 0.4;
    local v484 = {};

    for _, descendant in ipairs(p481:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant ~= Head and (string.sub(descendant.Name, 1, 5) == "Head_" and (v483 < descendant.Position.Y and (descendant.Position - Head.Position).Magnitude < Head.Size.Y * 1.6))) then
            table.insert(v484, descendant);
        end;
    end;

    if #v484 == 0 then
        for _, descendant in ipairs(p481:GetDescendants()) do
            if descendant:IsA("BasePart") and (descendant ~= Head and (string.find(descendant.Name, "Gold") and (v483 < descendant.Position.Y and (descendant.Position - Head.Position).Magnitude < Head.Size.Y * 1.6))) then
                table.insert(v484, descendant);
            end;
        end;
    end;

    return #v484 > 0 and v484 and v484 or nil;
end;

local function crownModel(p485) -- Line: 1357
    local Model = Instance.new("Model");
    Model.Name = "DreadCrown";
    Model.Archivable = false;
    local v486 = Vector3.new(0, 0, 0);

    for _, v in ipairs(p485) do
        local v487 = v:Clone();
        v487.Archivable = false;
        v487.Anchored = true;
        v487.CanCollide = false;
        v487.CanQuery = false;
        v487.CanTouch = false;
        v487.LocalTransparencyModifier = 0;

        for _, child in ipairs(v487:GetChildren()) do
            if child:IsA("JointInstance") or child:IsA("WeldConstraint") then
                child:Destroy();
            end;
        end;

        v487.Parent = Model;
        v486 = v486 + v.Position;
    end;

    local v488 = v486 / #p485;
    local Part = Instance.new("Part");
    Part.Name = "Pivot";
    Part.Archivable = false;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(v488);
    Part.Parent = Model;
    Model.PrimaryPart = Part;

    return Model, v488;
end;

function v1.DreadCrownToss(p489, p490, u491) -- Line: 1394
    -- upvalues: ReplicatedStorage (copy), crownOf (copy), crownModel (copy), setEmitting (copy), Debris (copy), emitAll (copy), flashLights (copy), GameSpeed (copy), u2 (copy), RunService (copy)
    local GoblinKingCrownToss = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GoblinKingCrownToss");

    if not (GoblinKingCrownToss and (p490 and u491)) then
        return;
    end;

    local u492 = crownOf(p490);
    local Head = u491:FindFirstChild("Head");

    if not (u492 and Head) then
        return;
    end;

    local u493, u494 = crownModel(u492);
    u493.Parent = workspace.Terrain:FindFirstChild("DreadFX") or workspace;

    for _, v in ipairs(u492) do
        v.LocalTransparencyModifier = 1;
    end;

    local u495 = GoblinKingCrownToss.Trail:Clone();
    u495.Archivable = false;
    u495.Parent = workspace.Terrain;
    u495.WorldPosition = u494;
    setEmitting(u495, true);
    local Attribute = GoblinKingCrownToss:GetAttribute("Flight");
    local u496 = 0;
    local Attribute2 = GoblinKingCrownToss:GetAttribute("Spin");
    local Head2 = p490:FindFirstChild("Head");
    local u497 = math.clamp(Head.Size.Y / (Head2 and Head2.Size.Y or Head.Size.Y), 0.45, 1) * GoblinKingCrownToss:GetAttribute("CrownScale") / 0.8;

    local function u506(p498) -- Line: 1416
        -- upvalues: u496 (ref), u493 (copy), Attribute (copy), Head (copy), u494 (copy), GoblinKingCrownToss (copy), Attribute2 (copy), u495 (copy), setEmitting (ref), Debris (ref), u497 (copy), emitAll (ref), flashLights (ref), GameSpeed (ref), u2 (ref), u491 (copy), u492 (copy)
        u496 = u496 + p498;

        if not u493.Parent then
            return false;
        end;

        local math_min_ret = math.min(u496 / Attribute, 1);
        local v499 = Head.Position + Vector3.new(0, Head.Size.Y / 2 + 0.15, 0);
        local Attribute3 = GoblinKingCrownToss:GetAttribute("Arc");
        local v500 = (u494 + v499) / 2 + Vector3.new(0, Attribute3, 0);
        local v501 = 1 - math_min_ret;
        local v502 = u494 * (v501 * v501) + v500 * (2 * v501 * math_min_ret) + v499 * (math_min_ret * math_min_ret);
        u493:PivotTo(CFrame.new(v502) * CFrame.Angles(0, math_min_ret * Attribute2 * 2 * 3.141592653589793, math.sin(math_min_ret * 3.141592653589793) * 0.6));
        u495.WorldPosition = v502;

        if math_min_ret >= 1 then
            local v503 = u495;

            if v503 then
                setEmitting(v503, false);
                Debris:AddItem(v503, 0.6);
            end;

            u493:ScaleTo(u497);
            u493:PivotTo(CFrame.new(v499) * (Head.CFrame - Head.Position));

            for _, child in ipairs(u493:GetChildren()) do
                if child:IsA("BasePart") then
                    child.Anchored = false;
                    child.Massless = true;
                    local WeldConstraint = Instance.new("WeldConstraint");
                    WeldConstraint.Part0 = Head;
                    WeldConstraint.Part1 = child;
                    WeldConstraint.Parent = child;
                end;
            end;

            local Crowned = GoblinKingCrownToss.Crowned;

            if Crowned and v499 then
                local v504 = Crowned:Clone();
                v504.Archivable = false;
                v504.Parent = workspace.Terrain;
                v504.WorldPosition = v499;
                emitAll(v504);
                flashLights(v504, 0.6);
                Debris:AddItem(v504, GameSpeed.Time(2));
            end;

            local PrimaryPart = u493.PrimaryPart;
            local v505 = GoblinKingCrownToss.Halo:Clone();
            v505.Archivable = false;
            v505.Position = Vector3.new(0, 0, 0);
            v505.Parent = PrimaryPart;
            setEmitting(v505, true);
            u2[u491] = {
                Crown = u493,
                Halo = v505,
                Sources = u492
            };

            return false;
        end;
    end;

    local u507 = nil;
    u507 = RunService.Heartbeat:Connect(function(p508) -- Line: 220
        -- upvalues: u506 (copy), GameSpeed (ref), u507 (ref)
        if u506(p508 * GameSpeed.Get()) == false then
            u507:Disconnect();
        end;
    end);
end;

function v1.DreadCrownEnd(p509, p510) -- Line: 1450
    -- upvalues: u2 (copy), setEmitting (copy), Debris (copy)
    local v511 = u2[p510];

    if not v511 then
        return;
    end;

    u2[p510] = nil;
    local Halo = v511.Halo;

    if Halo then
        setEmitting(Halo, false);
        Debris:AddItem(Halo, 0.4);
    end;

    if v511.Crown then
        v511.Crown:Destroy();
    end;

    for _, v in ipairs(v511.Sources or {}) do
        if v.Parent then
            v.LocalTransparencyModifier = 0;
        end;
    end;
end;

function v1.DreadThrone(p512, p513, p514) -- Line: 1467
    -- upvalues: ReplicatedStorage (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), shade (copy), tweenModel (copy), TweenService (copy)
    local GoblinKingCrownToss = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GoblinKingCrownToss");

    if not (GoblinKingCrownToss and p513) then
        return;
    end;

    local v515;

    if p513 then
        v515 = p513:FindFirstChild("HumanoidRootPart") or p513.PrimaryPart;
    else
        v515 = p513;
    end;

    if p514 then
        if v515 then
            local Hide = GoblinKingCrownToss.Hide;
            local v516 = v515.Position - Vector3.new(0, 2, 0);

            if Hide and v516 then
                local v517 = Hide:Clone();
                v517.Archivable = false;
                v517.Parent = workspace.Terrain;
                v517.WorldPosition = v516;
                emitAll(v517);
                flashLights(v517, 0.6);
                Debris:AddItem(v517, GameSpeed.Time(2));
            end;
        end;

        shade(p513, GoblinKingCrownToss:GetAttribute("Dim"), 0.4);
        tweenModel(p513, 0.15, 0.4);

        return;
    end;

    local DreadShade = p513:FindFirstChild("DreadShade");

    if DreadShade then
        TweenService:Create(DreadShade, GameSpeed.TweenInfo(0.3), {
            FillTransparency = 1,
            OutlineTransparency = 1
        }):Play();
        Debris:AddItem(DreadShade, GameSpeed.Time(0.3) + 0.1);
    end;

    tweenModel(p513, 0, 0.3);

    for _, descendant in ipairs(p513:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local Attribute = descendant:GetAttribute("DreadBaseLTM");

            if Attribute then
                TweenService:Create(descendant, GameSpeed.TweenInfo(0.3), {
                    LocalTransparencyModifier = Attribute
                }):Play();
            end;
        end;
    end;
end;

function v1.DreadBanquetOn(p518, p519) -- Line: 1493
    -- upvalues: ReplicatedStorage (copy), u2 (copy), setEmitting (copy)
    local GoblinKingLastBanquet = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GoblinKingLastBanquet");

    if not GoblinKingLastBanquet or u2[p519] then
        return;
    end;

    local v520;

    if p519 then
        v520 = p519:FindFirstChild("HumanoidRootPart") or p519.PrimaryPart;
    else
        v520 = p519;
    end;

    local Head = p519:FindFirstChild("Head");

    if not v520 then
        return;
    end;

    local v521 = {};
    u2[p519] = v521;
    local GoblinKingLastBanquet2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GoblinKingLastBanquet");

    if GoblinKingLastBanquet2 then
        GoblinKingLastBanquet2 = GoblinKingLastBanquet2:FindFirstChild("Sounds");
    end;

    if GoblinKingLastBanquet2 then
        GoblinKingLastBanquet2 = GoblinKingLastBanquet2:FindFirstChild("GoblinLastBanquet");
    end;

    local v522;

    if GoblinKingLastBanquet2 then
        v522 = GoblinKingLastBanquet2:GetAttribute("Delay");
    else
        v522 = GoblinKingLastBanquet2;
    end;

    if GoblinKingLastBanquet2 and (v520 and p518.PlayOnBeat) then
        p518:PlayOnBeat(GoblinKingLastBanquet2, v520, v522 or 0);
    end;

    local v523 = v520.Position + v520.CFrame.LookVector * 3.2 + Vector3.new(0, -0.5, 0);
    local v524 = GoblinKingLastBanquet.Steam:Clone();
    v524.Archivable = false;
    v524.Parent = workspace.Terrain;
    v524.WorldPosition = v523;
    v521.Steam = v524;
    setEmitting(v521.Steam, true);

    if Head then
        local v525 = GoblinKingLastBanquet.Crumbs:Clone();
        v525.Archivable = false;
        v525.Position = Vector3.new(0, -0.3, -0.6);
        v525.Parent = Head;
        v521.Crumbs = v525;
        setEmitting(v521.Crumbs, true);
    end;
end;

function v1.DreadBanquetOff(p526, p527, p528) -- Line: 1515
    -- upvalues: u2 (copy), setEmitting (copy), Debris (copy), ReplicatedStorage (copy), GameSpeed (copy), emitAll (copy), flashLights (copy)
    local v529 = u2[p527];

    if not v529 then
        return;
    end;

    u2[p527] = nil;
    local Steam = v529.Steam;

    if Steam then
        setEmitting(Steam, false);
        Debris:AddItem(Steam, 2);
    end;

    local Crumbs = v529.Crumbs;

    if Crumbs then
        setEmitting(Crumbs, false);
        Debris:AddItem(Crumbs, 1);
    end;

    if p528 then
        local GoblinKingLastBanquet = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GoblinKingLastBanquet");
        local Feast = GoblinKingLastBanquet.Feast;

        if p527 then
            local v530 = p527:FindFirstChild("Torso") or p527:FindFirstChild("Body");

            if v530 then
                p527 = v530;
            elseif p527 then
                p527 = p527:FindFirstChild("HumanoidRootPart") or p527.PrimaryPart;
            end;
        end;

        local u531;

        if p527 then
            u531 = p527.Position + Vector3.new(0, 0.5, 0);
        else
            u531 = nil;
        end;

        local Attribute = GoblinKingLastBanquet.Feast:GetAttribute("Delay");

        if Attribute and Attribute > 0 then
            local u532 = 3;
            GameSpeed.Delay(Attribute, function() -- Line: 166
                -- upvalues: Feast (copy), u531 (copy), u532 (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
                local v533 = Feast;
                local v534 = u531;
                local v535 = u532;

                if v533 then
                    if not v534 then
                        return;
                    end;

                    local v536 = v533:Clone();
                    v536.Archivable = false;
                    v536.Parent = workspace.Terrain;
                    v536.WorldPosition = v534;
                    emitAll(v536);
                    flashLights(v536, 0.6);
                    Debris:AddItem(v536, GameSpeed.Time(v535 or 3));
                end;
            end);

            return;
        end;

        if Feast then
            if not u531 then
                return;
            end;

            local v537 = Feast:Clone();
            v537.Archivable = false;
            v537.Parent = workspace.Terrain;
            v537.WorldPosition = u531;
            emitAll(v537);
            flashLights(v537, 0.6);
            Debris:AddItem(v537, GameSpeed.Time(3));
        end;
    end;
end;

local u538 = setmetatable({}, {
    __mode = "k"
});

local function dreadFolder() -- Line: 1531
    local DreadFX = workspace:FindFirstChild("DreadFX");

    if not DreadFX then
        DreadFX = Instance.new("Folder");
        DreadFX.Name = "DreadFX";
        DreadFX.Archivable = false;
        DreadFX.Parent = workspace;
    end;

    return DreadFX;
end;

local function hiveBounds(u539) -- Line: 1542
    local v540, v541, v542 = pcall(function() -- Line: 1543
        -- upvalues: u539 (copy)
        return u539:GetBoundingBox();
    end);

    if v540 then
        return v541, v542;
    end;

    return nil;
end;

local function hiveShell(p543) -- Line: 1552
    local v544 = {};

    for _, descendant in ipairs(p543:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and descendant.Transparency < 1) then
            table.insert(v544, descendant);
        end;
    end;

    return v544;
end;

local function hiveGhost(p545) -- Line: 1562
    local Model = Instance.new("Model");
    Model.Name = "SwarmHiveGhost";
    Model.Archivable = false;
    local v546 = {};

    for _, v in ipairs(p545) do
        local v547 = v:Clone();
        v547:ClearAllChildren();
        v547.Anchored = true;
        v547.CanCollide = false;
        v547.CanQuery = false;
        v547.CanTouch = false;
        v547.LocalTransparencyModifier = 0;
        v547.CFrame = v.CFrame;
        v547.Parent = Model;
        table.insert(v546, {
            Real = v,
            Ghost = v547
        });
    end;

    local DreadFX = workspace:FindFirstChild("DreadFX");

    if not DreadFX then
        DreadFX = Instance.new("Folder");
        DreadFX.Name = "DreadFX";
        DreadFX.Archivable = false;
        DreadFX.Parent = workspace;
    end;

    Model.Parent = DreadFX;

    return Model, v546;
end;

local function hideShell(p548, p549) -- Line: 1583
    for _, v in ipairs(p548) do
        if v.Real.Parent then
            v.Real.LocalTransparencyModifier = p549 and 1 or 0;
        end;
    end;
end;

function v1.DreadSwarmHiveOn(u550, u551) -- Line: 1591
    -- upvalues: ReplicatedStorage (copy), u538 (copy), hiveShell (copy), hiveGhost (copy), RunService (copy), GameSpeed (copy)
    local SwarmHive = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("SwarmHive");

    if not SwarmHive or u538[u551] then
        return;
    end;

    local u552 = {};
    u538[u551] = u552;
    task.defer(function() -- Line: 1598
        -- upvalues: u538 (ref), u551 (copy), u552 (copy), hiveShell (ref), hiveGhost (ref), SwarmHive (copy), u550 (copy), RunService (ref), GameSpeed (ref)
        if u538[u551] == u552 then
            local v553 = u551;
            local v554;

            if v553 and (v553.Parent and not v553:GetAttribute("Dead")) then
                local v555 = v553:FindFirstChildOfClass("Humanoid");

                if v555 == nil then
                    v554 = false;
                else
                    v554 = v555.Health <= 0;
                end;
            else
                v554 = true;
            end;

            if not v554 then
                local v556 = hiveShell(u551);

                if #v556 == 0 then
                    return;
                end;

                local u557, u558 = hiveGhost(v556);
                u552.Ghost = u557;

                for _, v in ipairs(u558) do
                    if v.Real.Parent then
                        v.Real.LocalTransparencyModifier = 1;
                    end;
                end;

                local Attribute = SwarmHive:GetAttribute("DropHeight");
                local Attribute2 = SwarmHive:GetAttribute("Drop");
                local u559 = 0;

                local function u561(p560) -- Line: 1612
                    -- upvalues: u538 (ref), u551 (ref), u552 (ref), u559 (ref), Attribute2 (copy), Attribute (copy), u558 (copy), u557 (copy), u550 (ref)
                    if u538[u551] ~= u552 then
                        return false;
                    end;

                    u559 = u559 + p560;
                    local math_min_ret = math.min(u559 / Attribute2, 1);
                    local CFrame_new_ret = CFrame.new(0, Attribute * (1 - math_min_ret * math_min_ret), 0);

                    for _, v in ipairs(u558) do
                        if v.Real.Parent then
                            v.Ghost.CFrame = CFrame_new_ret * v.Real.CFrame;
                            v.Ghost.Transparency = v.Real.Transparency;
                        end;
                    end;

                    if math_min_ret >= 1 then
                        u552.Loop = nil;
                        u557:Destroy();
                        u552.Ghost = nil;

                        for _, v in ipairs(u558) do
                            if v.Real.Parent then
                                v.Real.LocalTransparencyModifier = 0;
                            end;
                        end;

                        u550:DreadSwarmHiveLand(u551, u552);

                        return false;
                    end;
                end;

                local u562 = nil;
                u562 = RunService.Heartbeat:Connect(function(p563) -- Line: 220
                    -- upvalues: u561 (copy), GameSpeed (ref), u562 (ref)
                    if u561(p563 * GameSpeed.Get()) == false then
                        u562:Disconnect();
                    end;
                end);
                u552.Loop = u562;
            end;
        end;
    end);
end;

function v1.DreadSwarmHiveLand(p564, u565, p566) -- Line: 1637
    -- upvalues: ReplicatedStorage (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), sharedSound (copy)
    local SwarmHive = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("SwarmHive");
    local v567, v568, v569 = pcall(function() -- Line: 1543
        -- upvalues: u565 (copy)
        return u565:GetBoundingBox();
    end);

    if not v567 then
        v568 = nil;
        v569 = nil;
    end;

    if not (SwarmHive and v568) then
        return;
    end;

    local v570 = v568.Position - Vector3.new(0, v569.Y / 2, 0);
    local v571 = v568.Position + Vector3.new(0, v569.Y / 2, 0);
    local Land = SwarmHive.Land;
    local Attribute = SwarmHive:GetAttribute("LandDrop");
    local v572 = v571 - Vector3.new(0, Attribute, 0);

    if Land and v572 then
        local v573 = Land:Clone();
        v573.Archivable = false;
        v573.Parent = workspace.Terrain;
        v573.WorldPosition = v572;
        emitAll(v573);
        flashLights(v573, 0.6);
        Debris:AddItem(v573, GameSpeed.Time(3));
    end;

    local Attribute2 = SwarmHive:GetAttribute("Ring");

    for i = 1, 6 do
        local v574 = i / 6 * 3.141592653589793 * 2 + math.random() * 0.4;
        local Dust = SwarmHive.Dust;
        local v575 = math.cos(v574) * Attribute2;
        local v576 = math.sin(v574) * Attribute2;
        local v577 = v570 + Vector3.new(v575, 0.15, v576);
        local v578;

        if Dust then
            if v577 then
                local v579 = Dust:Clone();
                v579.Archivable = false;
                v579.Parent = workspace.Terrain;
                v579.WorldPosition = v577;
                emitAll(v579);
                flashLights(v579, 0.6);
                Debris:AddItem(v579, GameSpeed.Time(2));
                v578 = i;
            else
                v578 = i;
            end;
        else
            v578 = i;
        end;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "DreadForestSound";
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v570 + Vector3.new(0, 1, 0);
    Debris:AddItem(Attachment, 8);
    local SwarmHive2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("SwarmHive");

    if SwarmHive2 then
        SwarmHive2 = SwarmHive2:FindFirstChild("Sounds");
    end;

    if SwarmHive2 then
        SwarmHive2 = SwarmHive2:FindFirstChild("HiveLand");
    end;

    if SwarmHive2 and (Attachment and p564.PlayOnBeat) then
        p564:PlayOnBeat(SwarmHive2, Attachment, 0);
    end;

    local v580 = sharedSound("Skills.GrizzleHiveHurl.SwarmBuzz");

    if v580 and (Attachment and p564.PlayOnBeat) then
        local v581 = v580:Clone();
        v581.Volume = v580.Volume * 0.8;
        p564:PlayOnBeat(v581, Attachment, 0.08);
    end;

    p564:DreadSwarmHiveIdle(u565, p566);
end;

function v1.DreadSwarmHiveIdle(p582, u583, u584) -- Line: 1657
    -- upvalues: ReplicatedStorage (copy), setEmitting (copy), u538 (copy), RunService (copy), GameSpeed (copy)
    local SwarmHive = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("SwarmHive");
    local u585;

    if u583 then
        u585 = u583:FindFirstChild("HumanoidRootPart") or u583.PrimaryPart;
    else
        u585 = u583;
    end;

    local v586, v587, v588 = pcall(function() -- Line: 1543
        -- upvalues: u583 (copy)
        return u583:GetBoundingBox();
    end);

    if not v586 then
        v587 = nil;
        v588 = nil;
    end;

    if not (SwarmHive and (u585 and v587)) then
        return;
    end;

    local Idle = SwarmHive.Idle;
    local CFrame2 = u585.CFrame;
    local Position = v587.Position;
    local v589 = v588.Y / 2 + SwarmHive:GetAttribute("CloudLift");
    local u590 = CFrame2:PointToObjectSpace(Position + Vector3.new(0, v589, 0));
    local v591 = Idle:Clone();
    v591.Archivable = false;
    v591.Position = u590 or Vector3.new(0, 0, 0);
    v591.Parent = u585;
    u584.Idle = v591;
    setEmitting(u584.Idle, true);
    local u592 = {};
    local DreadFX = workspace:FindFirstChild("DreadFX");

    if not DreadFX then
        DreadFX = Instance.new("Folder");
        DreadFX.Name = "DreadFX";
        DreadFX.Archivable = false;
        DreadFX.Parent = workspace;
    end;

    for i = 1, Idle:GetAttribute("Bees") do
        local Part = Instance.new("Part");
        Part.Name = "SwarmHiveBee";
        Part.Archivable = false;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Size = Vector3.new(0.17, 0.12, 0.12);
        Part.Color = i % 3 == 0 and Color3.fromRGB(226, 168, 52) or Color3.fromRGB(40, 32, 22);
        Part.Material = Enum.Material.SmoothPlastic;
        Part.Parent = DreadFX;
        local v593 = {
            Part = Part,
            R = Idle:GetAttribute("RadiusMin") + math.random() * (Idle:GetAttribute("RadiusMax") - Idle:GetAttribute("RadiusMin")),
            Phase = math.random() * 6.28,
            Speed = (1.8 + math.random() * 1.6) * (i % 2 == 0 and 1 or -1),
            H = -1.2 + math.random() * 2.2,
            Wob = 0.3 + math.random() * 0.4
        };
        table.insert(u592, v593);
        local _ = i;
    end;

    u584.Dots = u592;
    local u594 = 0;

    local function u601(p595) -- Line: 1687
        -- upvalues: u538 (ref), u583 (copy), u584 (copy), u585 (copy), u594 (ref), u590 (copy), u592 (copy)
        if u538[u583] ~= u584 or not u585.Parent then
            return false;
        end;

        u594 = u594 + p595;
        local v596 = u585.CFrame:PointToWorldSpace(u590);

        for _, v in ipairs(u592) do
            local v597 = v.Phase + v.Speed * u594;
            local Part = v.Part;
            local CFrame_new = CFrame.new;
            local v598 = math.cos(v597) * v.R;
            local v599 = v.H + math.sin(u594 * 6 + v.Phase) * v.Wob;
            local v600 = math.sin(v597) * v.R;
            Part.CFrame = CFrame_new(v596 + Vector3.new(v598, v599, v600)) * CFrame.Angles(0, -v597, 0);
        end;
    end;

    local u602 = nil;
    u602 = RunService.Heartbeat:Connect(function(p603) -- Line: 220
        -- upvalues: u601 (copy), GameSpeed (ref), u602 (ref)
        if u601(p603 * GameSpeed.Get()) == false then
            u602:Disconnect();
        end;
    end);
    u584.IdleLoop = u602;
end;

function v1.DreadSwarmHiveBreak(p604, u605) -- Line: 1700
    -- upvalues: ReplicatedStorage (copy), hiveShell (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), sharedSound (copy), hiveGhost (copy), RunService (copy)
    local SwarmHive = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("SwarmHive");
    local v606, v607, u608 = pcall(function() -- Line: 1543
        -- upvalues: u605 (copy)
        return u605:GetBoundingBox();
    end);

    if not v606 then
        v607 = nil;
        u608 = nil;
    end;

    if not (SwarmHive and v607) then
        return;
    end;

    local v609 = hiveShell(u605);
    local v610 = v607.Position + Vector3.new(0, u608.Y * 0.15, 0);
    local Break = SwarmHive.Break;

    if Break and v610 then
        local v611 = Break:Clone();
        v611.Archivable = false;
        v611.Parent = workspace.Terrain;
        v611.WorldPosition = v610;
        emitAll(v611);
        flashLights(v611, 0.6);
        Debris:AddItem(v611, GameSpeed.Time(3.5));
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "DreadForestSound";
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v610;
    Debris:AddItem(Attachment, 8);
    local SwarmHive2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("SwarmHive");

    if SwarmHive2 then
        SwarmHive2 = SwarmHive2:FindFirstChild("Sounds");
    end;

    if SwarmHive2 then
        SwarmHive2 = SwarmHive2:FindFirstChild("HiveBreak");
    end;

    if SwarmHive2 and (Attachment and p604.PlayOnBeat) then
        p604:PlayOnBeat(SwarmHive2, Attachment, 0);
    end;

    local v612 = sharedSound("Skills.GrizzleHiveHurl.SwarmBuzz");

    if v612 and (Attachment and p604.PlayOnBeat) then
        local v613 = v612:Clone();
        v613.Volume = v612.Volume * 0.9;
        p604:PlayOnBeat(v613, Attachment, 0.05);
    end;

    if #v609 == 0 then
        return;
    end;

    local u614, v615 = hiveGhost(v609);

    for _, v in ipairs(v615) do
        if v.Real.Parent then
            v.Real.LocalTransparencyModifier = 1;
        end;
    end;

    local v616 = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);
    local u617 = v616.Magnitude > 0.01 and v616.Unit or Vector3.new(0, 0, -1);
    local u618 = math.random() < 0.5 and 1 or -1;
    local u619 = u617:Cross(Vector3.new(0, 1, 0)) * u618;
    local u620 = v607.Position - Vector3.new(0, u608.Y / 2, 0);
    local CFrame_new_ret = CFrame.new(u620 + u619 * math.min(u608.X, u608.Z) * 0.45);
    local u621 = {};

    for _, v in ipairs(v615) do
        u621[v.Ghost] = CFrame_new_ret:ToObjectSpace(v.Ghost.CFrame);
        v.Ghost.Transparency = 0;
    end;

    local Attribute = SwarmHive:GetAttribute("Tip");
    local Attribute2 = SwarmHive:GetAttribute("TipAngle");
    local math_rad_ret = math.rad(Attribute2);
    local Attribute3 = SwarmHive:GetAttribute("Sink");
    local Attribute4 = SwarmHive:GetAttribute("SinkDepth");
    local Attribute5 = SwarmHive:GetAttribute("Fade");
    local u622 = false;
    local u623 = 0;

    local function u632(p624) -- Line: 1736
        -- upvalues: u623 (ref), u614 (copy), Attribute (copy), u617 (ref), math_rad_ret (copy), u618 (copy), Attribute4 (copy), Attribute3 (copy), u621 (copy), CFrame_new_ret (copy), Attribute5 (copy), u622 (ref), u620 (copy), u619 (copy), u608 (copy), SwarmHive (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
        u623 = u623 + p624;

        if not u614.Parent then
            return false;
        end;

        local math_min_ret = math.min(u623 / Attribute, 1);
        local math_max_ret = math.max(u623 - Attribute, 0);
        local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(u617, math_rad_ret * math_min_ret * math_min_ret * u618);
        local CFrame_new_ret2 = CFrame.new(0, -Attribute4 * math.min(math_max_ret / Attribute3, 1), 0);

        for i, v in pairs(u621) do
            i.CFrame = CFrame_new_ret2 * CFrame_new_ret * CFrame_fromAxisAngle_ret * v;

            if math_max_ret > 0 then
                i.Transparency = math.min(1, math_max_ret / Attribute5);
            end;
        end;

        if math_min_ret >= 1 and not u622 then
            u622 = true;
            local v625 = u620 + u619 * u608.Y * 0.6;

            for i = 1, 4 do
                local v626 = i / 4 * 3.141592653589793 * 2;
                local Dust = SwarmHive.Dust;
                local v627 = math.cos(v626) * 1.2;
                local v628 = math.sin(v626) * 1.2;
                local v629 = v625 + Vector3.new(v627, 0.15, v628);
                local v630;

                if Dust then
                    if v629 then
                        local v631 = Dust:Clone();
                        v631.Archivable = false;
                        v631.Parent = workspace.Terrain;
                        v631.WorldPosition = v629;
                        emitAll(v631);
                        flashLights(v631, 0.6);
                        Debris:AddItem(v631, GameSpeed.Time(2));
                        v630 = i;
                    else
                        v630 = i;
                    end;
                else
                    v630 = i;
                end;
            end;
        end;

        if math.max(Attribute3, Attribute5) <= math_max_ret then
            u614:Destroy();

            return false;
        end;
    end;

    local u633 = nil;
    u633 = RunService.Heartbeat:Connect(function(p634) -- Line: 220
        -- upvalues: u632 (copy), GameSpeed (ref), u633 (ref)
        if u632(p634 * GameSpeed.Get()) == false then
            u633:Disconnect();
        end;
    end);
end;

function v1.DreadSwarmHiveOff(p635, p636, p637) -- Line: 1766
    -- upvalues: u538 (copy), setEmitting (copy), Debris (copy)
    local v638 = u538[p636];

    if not v638 then
        return;
    end;

    u538[p636] = nil;

    if v638.Loop then
        v638.Loop:Disconnect();
    end;

    if v638.IdleLoop then
        v638.IdleLoop:Disconnect();
    end;

    if v638.Ghost then
        v638.Ghost:Destroy();
    end;

    for _, v in ipairs(v638.Dots or {}) do
        v.Part:Destroy();
    end;

    if v638.Idle then
        local Idle = v638.Idle;
        pcall(function() -- Line: 1786
            -- upvalues: Idle (copy)
            local WorldPosition = Idle.WorldPosition;
            Idle.Parent = workspace.Terrain;
            Idle.WorldPosition = WorldPosition;
        end);

        if Idle then
            setEmitting(Idle, false);
            Debris:AddItem(Idle, 1.5);
        end;
    end;

    if p637 then
        p635:DreadSwarmHiveBreak(p636);
    end;
end;

local function watchUnit(u639, u640) -- Line: 1798
    -- upvalues: GameSpeed (copy), u2 (copy), effectsOf (copy), u309 (copy), u349 (ref)
    if not u640:IsA("Model") or u640:GetAttribute("DreadWatched") then
        return;
    end;

    u640:SetAttribute("DreadWatched", true);
    local v641 = u640:GetAttribute("Name") or u640.Name;
    local u642 = string.sub(v641, 1, 7) == "Egg Sac";
    local u643 = v641 == "Swarm Hive";
    local Attribute = u640:GetAttribute("Windup");

    local function onWindup() -- Line: 1808
        -- upvalues: u640 (copy), Attribute (ref), u639 (copy), GameSpeed (ref), u2 (ref)
        local Attribute2 = u640:GetAttribute("Windup");
        local v644 = Attribute;
        Attribute = Attribute2;

        if Attribute2 == "GrizzleGorge" then
            u639:DreadHiveOn(u640);
        elseif v644 == "GrizzleGorge" and Attribute2 == nil then
            GameSpeed.Delay(0.6, function() -- Line: 1815
                -- upvalues: u2 (ref), u640 (ref), u639 (ref)
                if u2[u640] and not u640:GetAttribute("DreadGorged") then
                    u639:DreadHiveOff(u640, false);
                end;
            end);
        end;

        if Attribute2 == "MotherDrinkDeep" then
            local v645 = nil;

            for _, v in ipairs({ workspace:FindFirstChild("Players"), workspace:FindFirstChild("Characters") }) do
                if v then
                    for _, child in ipairs(v:GetChildren()) do
                        if child:IsA("Model") and child:GetAttribute("WindupMark") then
                            v645 = child;
                        end;
                    end;
                end;
            end;

            if not v645 then
                for _, v in ipairs(game:GetService("Players"):GetPlayers()) do
                    if v.Character and v.Character:GetAttribute("WindupMark") then
                        v645 = v.Character;
                    end;
                end;
            end;

            if v645 then
                u639:DreadDrinkOn(u640, v645);
            end;
        elseif v644 == "MotherDrinkDeep" then
            u639:DreadDrinkOff(u640);
        end;

        if Attribute2 == "GoblinKingBanquetFeast" then
            u639:DreadBanquetOn(u640);

            return;
        end;

        if v644 == "GoblinKingBanquetFeast" then
            GameSpeed.Delay(0.6, function() -- Line: 1848
                -- upvalues: u639 (ref), u640 (ref)
                u639:DreadBanquetOff(u640, false);
            end);
        end;
    end;

    u640:GetAttributeChangedSignal("Windup"):Connect(onWindup);
    u640:GetAttributeChangedSignal("Eclipsed"):Connect(function() -- Line: 1855
        -- upvalues: u640 (copy), u639 (copy)
        if u640:GetAttribute("Eclipsed") then
            u639:DreadEclipseOn(u640);

            return;
        end;

        u639:DreadEclipseOff(u640);
    end);
    u640:GetAttributeChangedSignal("TollDebt"):Connect(function() -- Line: 1863
        -- upvalues: u639 (copy), u640 (copy)
        u639:DreadDebt(u640);
    end);
    u640:GetAttributeChangedSignal("Stitched"):Connect(function() -- Line: 1867
        -- upvalues: u639 (copy)
        u639:DreadStitchRefresh();
    end);
    u640:GetAttributeChangedSignal("Crowned"):Connect(function() -- Line: 1871
        -- upvalues: u640 (copy), u639 (copy)
        if not u640:GetAttribute("Crowned") then
            u639:DreadCrownEnd(u640);
        end;
    end);
    u640:GetAttributeChangedSignal("BehindThrone"):Connect(function() -- Line: 1877
        -- upvalues: u639 (copy), u640 (copy)
        u639:DreadThrone(u640, u640:GetAttribute("BehindThrone") == true);
    end);
    u640:GetAttributeChangedSignal("CandleState"):Connect(function() -- Line: 1881
        -- upvalues: u640 (copy), u639 (copy)
        if u640:GetAttribute("CandleState") ~= "Lit" then
            u639:DreadCandleOut(u640);
        end;
    end);
    local u646 = effectsOf(u640).Netted ~= nil;
    u640:GetAttributeChangedSignal("Effects"):Connect(function() -- Line: 1888
        -- upvalues: effectsOf (ref), u640 (copy), u646 (ref), GameSpeed (ref), u639 (copy)
        local v647 = effectsOf(u640).Netted ~= nil;

        if v647 and not u646 then
            GameSpeed.Delay(0.05, function() -- Line: 1891
                -- upvalues: u639 (ref), u640 (ref)
                u639:DreadNettedOn(u640);
            end);
        elseif u646 and not v647 then
            task.delay(0.25, function() -- Line: 1895
                -- upvalues: effectsOf (ref), u640 (ref), u639 (ref)
                if effectsOf(u640).Netted == nil then
                    u639:DreadNettedOff(u640, u640:GetAttribute("DreadToreFree") == true);
                end;
            end);
        end;

        u646 = v647;
    end);

    if u642 then
        task.defer(function() -- Line: 1905
            -- upvalues: u639 (copy), u640 (copy)
            u639:DreadSacOn(u640);
        end);
    end;

    if u643 then
        u639:DreadSwarmHiveOn(u640);
    end;

    local function gone() -- Line: 1913
        -- upvalues: u643 (copy), u639 (copy), u640 (copy), u642 (copy), u309 (ref), u349 (ref)
        if u643 then
            local v648;

            if u640.Parent == nil then
                v648 = false;
            else
                local v649 = u640;

                if v649 and (v649.Parent and not v649:GetAttribute("Dead")) then
                    local v650 = v649:FindFirstChildOfClass("Humanoid");

                    if v650 == nil then
                        v648 = false;
                    else
                        v648 = v650.Health <= 0;
                    end;
                else
                    v648 = true;
                end;
            end;

            u639:DreadSwarmHiveOff(u640, v648);
        end;

        if u642 then
            u639:DreadSacEnd(u640, u640:GetAttribute("DreadHatching") == true);
        end;

        u639:DreadEclipseOff(u640);
        u639:DreadHiveOff(u640, false);
        u639:DreadDrinkOff(u640);
        u639:DreadNettedOff(u640, false);
        u639:DreadCrownEnd(u640);
        u639:DreadBanquetOff(u640, false);
        u639:DreadCandleOut(u640);

        if u309[u640] then
            u640:SetAttribute("TollDebt", nil);
        end;

        if u349.A == u640 or u349.B == u640 then
            u639:DreadStitchClear();
        end;
    end;

    u640:GetAttributeChangedSignal("Dead"):Connect(function() -- Line: 1934
        -- upvalues: u640 (copy), gone (copy)
        if u640:GetAttribute("Dead") then
            gone();
        end;
    end);
    local v651 = u640:FindFirstChildOfClass("Humanoid");

    if v651 then
        v651.Died:Connect(gone);
    end;

    u640.AncestryChanged:Connect(function() -- Line: 1943
        -- upvalues: u640 (copy), gone (copy)
        if not u640.Parent then
            gone();
        end;
    end);
end;

function v1.DreadHiveSweep(p652) -- Line: 1950
    -- upvalues: u538 (copy), u2 (copy), u3 (copy)
    local v653 = false;

    for i in pairs(u538) do
        local v654;

        if i and (i.Parent and not i:GetAttribute("Dead")) then
            local v655 = i:FindFirstChildOfClass("Humanoid");

            if v655 == nil then
                v654 = false;
            else
                v654 = v655.Health <= 0;
            end;
        else
            v654 = true;
        end;

        if v654 or not i:IsDescendantOf(workspace) then
            p652:DreadSwarmHiveOff(i, false);
        else
            v653 = true;
        end;
    end;

    local DreadFX = workspace:FindFirstChild("DreadFX");

    for _, v in ipairs((v653 or not DreadFX) and {} or (DreadFX:GetChildren() or {})) do
        if v.Name == "SwarmHiveGhost" or v.Name == "SwarmHiveBee" then
            v:Destroy();
        end;
    end;

    for i, v in pairs(u2) do
        if type(v) == "table" and (v.Hive or v.Held) then
            local v656;

            if i and (i.Parent and not i:GetAttribute("Dead")) then
                local v657 = i:FindFirstChildOfClass("Humanoid");

                if v657 == nil then
                    v656 = false;
                else
                    v656 = v657.Health <= 0;
                end;
            else
                v656 = true;
            end;

            if v656 or not i:IsDescendantOf(workspace) then
                p652:DreadHiveOff(i, false);
            end;
        end;
    end;

    for i, v in pairs(u3) do
        local v658 = u2[v];
        local v659;

        if v658 then
            if v658.Hive == i then
                local v660;

                if v and (v.Parent and not v:GetAttribute("Dead")) then
                    local v661 = v:FindFirstChildOfClass("Humanoid");

                    if v661 == nil then
                        v660 = false;
                    else
                        v660 = v661.Health <= 0;
                    end;
                else
                    v660 = true;
                end;

                v659 = not v660 and v:IsDescendantOf(workspace);
            else
                v659 = false;
            end;
        else
            v659 = v658;
        end;

        if not v659 then
            if v658 and v658.Hive == i then
                p652:DreadHiveOff(v, false);
            end;

            u3[i] = nil;

            if i.Parent then
                i:Destroy();
            end;
        end;
    end;
end;

function v1.DreadForestWatch(u662) -- Line: 1985
    -- upvalues: charsOf (copy), stageOf (copy), ReplicatedStorage (copy), pawCFrame (copy), GameSpeed (copy), emitAll (copy), flashLights (copy), Debris (copy), u2 (copy), watchUnit (copy)
    workspace.ChildRemoved:Connect(function(p663) -- Line: 1986
        -- upvalues: u662 (copy)
        if p663.Name == "Map" then
            u662:DreadHiveSweep();
        end;
    end);
    workspace.ChildAdded:Connect(function(p664) -- Line: 1991
        -- upvalues: u662 (copy)
        if p664.Name == "Map" then
            u662:DreadHiveSweep();
        end;
    end);
    task.spawn(function() -- Line: 1996
        -- upvalues: u662 (copy)
        local Map = workspace:WaitForChild("Map", 60);

        if not Map then
            return;
        end;

        Map.ChildAdded:Connect(function() -- Line: 1999
            -- upvalues: u662 (ref)
            u662:DreadHiveSweep();
        end);
        Map.ChildRemoved:Connect(function() -- Line: 2002
            -- upvalues: u662 (ref)
            u662:DreadHiveSweep();
        end);
    end);
    local v665 = u662.SkillHooks or getmetatable(u662) and getmetatable(u662).SkillHooks;

    if v665 then
        local function u668(...) -- Line: 2008
            -- upvalues: charsOf (ref), stageOf (ref), u662 (copy)
            local v666, v667 = charsOf(...);

            if stageOf(...) == "Lunge" then
                u662:DreadFromTheDark(v666, v667);
            end;
        end;

        local DireWolfFromTheDark = v665.DireWolfFromTheDark;

        function v665.DireWolfFromTheDark(...) -- Line: 210
            -- upvalues: DireWolfFromTheDark (copy), u668 (copy)
            if DireWolfFromTheDark then
                DireWolfFromTheDark(...);
            end;

            u668(...);
        end;

        local function u672(...) -- Line: 2014
            -- upvalues: charsOf (ref), stageOf (ref), ReplicatedStorage (ref), u662 (copy)
            local v669 = charsOf(...);

            if v669 and stageOf(...) == "Sink" then
                local DireWolfEclipse = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DireWolfEclipse");

                if DireWolfEclipse then
                    DireWolfEclipse = DireWolfEclipse:FindFirstChild("Sounds");
                end;

                if DireWolfEclipse then
                    DireWolfEclipse = DireWolfEclipse:FindFirstChild("WolfEclipse");
                end;

                local v670 = u662;

                if v669 then
                    v669 = v669:FindFirstChild("HumanoidRootPart") or v669.PrimaryPart;
                end;

                local v671;

                if DireWolfEclipse then
                    v671 = DireWolfEclipse:GetAttribute("Delay");
                else
                    v671 = DireWolfEclipse;
                end;

                if DireWolfEclipse and v669 then
                    if not v670.PlayOnBeat then
                        return;
                    end;

                    v670:PlayOnBeat(DireWolfEclipse, v669, v671 or 0);
                end;
            end;
        end;

        local DireWolfEclipse = v665.DireWolfEclipse;

        function v665.DireWolfEclipse(...) -- Line: 210
            -- upvalues: DireWolfEclipse (copy), u672 (copy)
            if DireWolfEclipse then
                DireWolfEclipse(...);
            end;

            u672(...);
        end;

        local function u684(...) -- Line: 2021
            -- upvalues: charsOf (ref), stageOf (ref), ReplicatedStorage (ref), u662 (copy), pawCFrame (ref), GameSpeed (ref), emitAll (ref), flashLights (ref), Debris (ref)
            local v673 = charsOf(...);
            local v674 = stageOf(...);

            if v674 == "Reach" then
                local GrizzleRobTheHive = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GrizzleRobTheHive");

                if GrizzleRobTheHive then
                    GrizzleRobTheHive = GrizzleRobTheHive:FindFirstChild("Sounds");
                end;

                if GrizzleRobTheHive then
                    GrizzleRobTheHive = GrizzleRobTheHive:FindFirstChild("GrizzleRobHive");
                end;

                local v675 = u662;
                local v676;

                if v673 then
                    v676 = v673:FindFirstChild("HumanoidRootPart") or v673.PrimaryPart;
                else
                    v676 = v673;
                end;

                local v677;

                if GrizzleRobTheHive then
                    v677 = GrizzleRobTheHive:GetAttribute("Delay");
                else
                    v677 = GrizzleRobTheHive;
                end;

                if GrizzleRobTheHive and (v676 and v675.PlayOnBeat) then
                    v675:PlayOnBeat(GrizzleRobTheHive, v676, v677 or 0);
                end;

                local GrizzleRobTheHive2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GrizzleRobTheHive");

                if v673 then
                    v673 = pawCFrame(v673);
                end;

                if GrizzleRobTheHive2 and v673 then
                    local Reach = GrizzleRobTheHive2.Reach;
                    local Position = v673.Position;
                    local Attribute = GrizzleRobTheHive2.Reach:GetAttribute("Delay");

                    if Attribute and Attribute > 0 then
                        local u678 = 2.5;
                        GameSpeed.Delay(Attribute, function() -- Line: 166
                            -- upvalues: Reach (copy), Position (copy), u678 (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
                            local v679 = Reach;
                            local v680 = Position;
                            local v681 = u678;

                            if v679 then
                                if not v680 then
                                    return;
                                end;

                                local v682 = v679:Clone();
                                v682.Archivable = false;
                                v682.Parent = workspace.Terrain;
                                v682.WorldPosition = v680;
                                emitAll(v682);
                                flashLights(v682, 0.6);
                                Debris:AddItem(v682, GameSpeed.Time(v681 or 3));
                            end;
                        end);

                        return;
                    end;

                    if Reach then
                        if not Position then
                            return;
                        end;

                        local v683 = Reach:Clone();
                        v683.Archivable = false;
                        v683.Parent = workspace.Terrain;
                        v683.WorldPosition = Position;
                        emitAll(v683);
                        flashLights(v683, 0.6);
                        Debris:AddItem(v683, GameSpeed.Time(2.5));
                    end;
                end;
            elseif v674 == "Stung" then
                u662:DreadStung(v673);
            end;
        end;

        local GrizzleRobTheHive = v665.GrizzleRobTheHive;

        function v665.GrizzleRobTheHive(...) -- Line: 210
            -- upvalues: GrizzleRobTheHive (copy), u684 (copy)
            if GrizzleRobTheHive then
                GrizzleRobTheHive(...);
            end;

            u684(...);
        end;

        local function u688(...) -- Line: 2036
            -- upvalues: charsOf (ref), stageOf (ref), u662 (copy), GameSpeed (ref)
            local u685, v686 = charsOf(...);
            local v687 = stageOf(...);

            if v687 ~= "Eat" then
                if v687 == "Honey" then
                    u662:DreadHoneyGlob(u685, v686);
                end;

                return;
            end;

            u685:SetAttribute("DreadGorged", true);
            u662:DreadGorge(u685);
            GameSpeed.Delay(2, function() -- Line: 2042
                -- upvalues: u685 (copy)
                if u685.Parent then
                    u685:SetAttribute("DreadGorged", nil);
                end;
            end);
        end;

        local GrizzleGorge = v665.GrizzleGorge;

        function v665.GrizzleGorge(...) -- Line: 210
            -- upvalues: GrizzleGorge (copy), u688 (copy)
            if GrizzleGorge then
                GrizzleGorge(...);
            end;

            u688(...);
        end;

        local function u693(...) -- Line: 2051
            -- upvalues: charsOf (ref), stageOf (ref), ReplicatedStorage (ref), u662 (copy)
            local v689, v690 = charsOf(...);

            if v689 and (not v690 and stageOf(...) == "Cast") and (v689:GetAttribute("Name") or v689.Name) == "Mother Spider" then
                local MotherEggSac = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("MotherEggSac");

                if MotherEggSac then
                    MotherEggSac = MotherEggSac:FindFirstChild("Sounds");
                end;

                if MotherEggSac then
                    MotherEggSac = MotherEggSac:FindFirstChild("MotherEggSacLay");
                end;

                local v691 = u662;

                if v689 then
                    v689 = v689:FindFirstChild("HumanoidRootPart") or v689.PrimaryPart;
                end;

                local v692;

                if MotherEggSac then
                    v692 = MotherEggSac:GetAttribute("Delay");
                else
                    v692 = MotherEggSac;
                end;

                if MotherEggSac and v689 then
                    if not v691.PlayOnBeat then
                        return;
                    end;

                    v691:PlayOnBeat(MotherEggSac, v689, v692 or 0);
                end;
            end;
        end;

        local MotherSilkSnare = v665.MotherSilkSnare;

        function v665.MotherSilkSnare(...) -- Line: 210
            -- upvalues: MotherSilkSnare (copy), u693 (copy)
            if MotherSilkSnare then
                MotherSilkSnare(...);
            end;

            u693(...);
        end;

        local function u696(...) -- Line: 2058
            -- upvalues: charsOf (ref), stageOf (ref)
            local v694 = charsOf(...);

            if v694 and stageOf(...) == "Burst" then
                local v695 = v694:GetAttribute("Name") or v694.Name;

                if string.sub(v695, 1, 7) == "Egg Sac" then
                    v694:SetAttribute("DreadHatching", true);
                end;
            end;
        end;

        local MotherClutchBurst = v665.MotherClutchBurst;

        function v665.MotherClutchBurst(...) -- Line: 210
            -- upvalues: MotherClutchBurst (copy), u696 (copy)
            if MotherClutchBurst then
                MotherClutchBurst(...);
            end;

            u696(...);
        end;

        local function u698(...) -- Line: 2064
            -- upvalues: charsOf (ref), stageOf (ref), u662 (copy)
            local v697 = charsOf(...);

            if stageOf(...) == "CallDebt" then
                u662:DreadDebtCall(v697);
            end;
        end;

        local BridgeTrollInterest = v665.BridgeTrollInterest;

        function v665.BridgeTrollInterest(...) -- Line: 210
            -- upvalues: BridgeTrollInterest (copy), u698 (copy)
            if BridgeTrollInterest then
                BridgeTrollInterest(...);
            end;

            u698(...);
        end;

        local function u702(...) -- Line: 2070
            -- upvalues: charsOf (ref), stageOf (ref), u662 (copy), GameSpeed (ref)
            local u699, v700 = charsOf(...);
            local v701 = stageOf(...);

            if v701 == "Throw" then
                u662:DreadNetCast(u699, v700);
            end;

            if v701 == "Tore" and u699 then
                u699:SetAttribute("DreadToreFree", true);
                u662:DreadNettedOff(u699, true);
                GameSpeed.Delay(0.5, function() -- Line: 2080
                    -- upvalues: u699 (copy)
                    if u699.Parent then
                        u699:SetAttribute("DreadToreFree", nil);
                    end;
                end);
            end;
        end;

        local BridgeTrollNetCast = v665.BridgeTrollNetCast;

        function v665.BridgeTrollNetCast(...) -- Line: 210
            -- upvalues: BridgeTrollNetCast (copy), u702 (copy)
            if BridgeTrollNetCast then
                BridgeTrollNetCast(...);
            end;

            u702(...);
        end;

        local function u705(...) -- Line: 2087
            -- upvalues: charsOf (ref), stageOf (ref), u662 (copy)
            local v703, v704 = charsOf(...);

            if stageOf(...) == "EchoHit" then
                u662:DreadStitchEcho(v703, v704);
            end;
        end;

        local WickerThreadTheNeedle = v665.WickerThreadTheNeedle;

        function v665.WickerThreadTheNeedle(...) -- Line: 210
            -- upvalues: WickerThreadTheNeedle (copy), u705 (copy)
            if WickerThreadTheNeedle then
                WickerThreadTheNeedle(...);
            end;

            u705(...);
        end;

        local function u708(...) -- Line: 2093
            -- upvalues: charsOf (ref), stageOf (ref), u662 (copy)
            local v706 = charsOf(...);
            local v707 = stageOf(...);

            if v707 == "Gutter" then
                u662:DreadCandleBlack(v706);

                return;
            end;

            if v707 == "Rekindle" then
                u662:DreadCandleRelight(v706);
            end;
        end;

        local WickerBlackCandle = v665.WickerBlackCandle;

        function v665.WickerBlackCandle(...) -- Line: 210
            -- upvalues: WickerBlackCandle (copy), u708 (copy)
            if WickerBlackCandle then
                WickerBlackCandle(...);
            end;

            u708(...);
        end;

        local function u714(...) -- Line: 2102
            -- upvalues: charsOf (ref), stageOf (ref), ReplicatedStorage (ref), u662 (copy), GameSpeed (ref)
            local u709, u710 = charsOf(...);

            if stageOf(...) == "Toss" then
                local GoblinKingCrownToss = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GoblinKingCrownToss");
                local GoblinKingCrownToss2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("GoblinKingCrownToss");

                if GoblinKingCrownToss2 then
                    GoblinKingCrownToss2 = GoblinKingCrownToss2:FindFirstChild("Sounds");
                end;

                if GoblinKingCrownToss2 then
                    GoblinKingCrownToss2 = GoblinKingCrownToss2:FindFirstChild("GoblinCrownToss");
                end;

                local v711 = u662;
                local v712;

                if u710 then
                    v712 = u710:FindFirstChild("HumanoidRootPart") or u710.PrimaryPart;
                else
                    v712 = u710;
                end;

                if not v712 then
                    if u709 then
                        v712 = u709:FindFirstChild("HumanoidRootPart") or u709.PrimaryPart;
                    else
                        v712 = u709;
                    end;
                end;

                local v713;

                if GoblinKingCrownToss2 then
                    v713 = GoblinKingCrownToss2:GetAttribute("Delay");
                else
                    v713 = GoblinKingCrownToss2;
                end;

                if GoblinKingCrownToss2 and (v712 and v711.PlayOnBeat) then
                    v711:PlayOnBeat(GoblinKingCrownToss2, v712, v713 or 0);
                end;

                GameSpeed.Delay(GoblinKingCrownToss and GoblinKingCrownToss:GetAttribute("Release") or 0.2, function() -- Line: 2108
                    -- upvalues: u662 (ref), u709 (copy), u710 (copy)
                    u662:DreadCrownToss(u709, u710);
                end);
            end;
        end;

        local GoblinKingCrownToss = v665.GoblinKingCrownToss;

        function v665.GoblinKingCrownToss(...) -- Line: 210
            -- upvalues: GoblinKingCrownToss (copy), u714 (copy)
            if GoblinKingCrownToss then
                GoblinKingCrownToss(...);
            end;

            u714(...);
        end;

        local function u716(...) -- Line: 2113
            -- upvalues: charsOf (ref), u2 (ref), u662 (copy)
            local v715 = charsOf(...);

            if v715 and (u2[v715] and v715:GetAttribute("Windup") == nil) then
                u662:DreadBanquetOff(v715, true);
            end;
        end;

        local GoblinKingFeast = v665.GoblinKingFeast;

        function v665.GoblinKingFeast(...) -- Line: 210
            -- upvalues: GoblinKingFeast (copy), u716 (copy)
            if GoblinKingFeast then
                GoblinKingFeast(...);
            end;

            u716(...);
        end;
    end;

    local function scan(p717) -- Line: 2121
        -- upvalues: watchUnit (ref), u662 (copy)
        for _, child in ipairs(p717:GetChildren()) do
            watchUnit(u662, child);
        end;

        p717.ChildAdded:Connect(function(p718) -- Line: 2125
            -- upvalues: watchUnit (ref), u662 (ref)
            watchUnit(u662, p718);
        end);
    end;

    task.spawn(function() -- Line: 2129
        -- upvalues: scan (copy)
        scan(workspace:WaitForChild("Enemies"));
    end);
    task.spawn(function() -- Line: 2132
        -- upvalues: scan (copy)
        local Players = workspace:FindFirstChild("Players");

        if Players then
            scan(Players);
        end;
    end);

    local function watchPlayer(p719) -- Line: 2138
        -- upvalues: watchUnit (ref), u662 (copy)
        if p719.Character then
            watchUnit(u662, p719.Character);
        end;

        p719.CharacterAdded:Connect(function(p720) -- Line: 2142
            -- upvalues: watchUnit (ref), u662 (ref)
            watchUnit(u662, p720);
        end);
    end;

    for _, v in ipairs(game:GetService("Players"):GetPlayers()) do
        if v.Character then
            watchUnit(u662, v.Character);
        end;

        v.CharacterAdded:Connect(function(p721) -- Line: 2142
            -- upvalues: watchUnit (ref), u662 (copy)
            watchUnit(u662, p721);
        end);
    end;

    game:GetService("Players").PlayerAdded:Connect(watchPlayer);
end;

return v1;
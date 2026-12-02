-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local SettingsData = require(ReplicatedStorage.Data.SettingsData);
local LightningBolt = require(ReplicatedStorage.Classes.LightningBolt);
local Color3_fromRGB_ret = Color3.fromRGB(255, 208, 58);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 244, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 226, 74);
local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret2), ColorSequenceKeypoint.new(0.5, Color3_fromRGB_ret), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret2) });
local u1 = {
    Main = "FlintlockRBore",
    Off = "FlintlockLBore"
};
local u2 = {
    Storm = 1,
    Charged = 0.45
};
local v3 = {};
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = {};

local function folder() -- Line: 28
    local StormslingerFX = workspace:FindFirstChild("StormslingerFX");

    if not StormslingerFX then
        StormslingerFX = Instance.new("Folder");
        StormslingerFX.Name = "StormslingerFX";
        StormslingerFX.Archivable = false;
        StormslingerFX.Parent = workspace;
    end;

    return StormslingerFX;
end;

local function library() -- Line: 39
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage.Storage.FX:FindFirstChild("Storm");
end;

local function bodyOf(p6) -- Line: 43
    if p6 then
        p6 = p6:FindFirstChild("Torso") or p6:FindFirstChild("UpperTorso") or (p6:FindFirstChild("HumanoidRootPart") or p6.PrimaryPart);
    end;

    return p6;
end;

local function rootOf(p7) -- Line: 47
    if p7 then
        local HumanoidRootPart = p7:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            p7 = HumanoidRootPart;
        elseif p7 then
            p7 = p7:FindFirstChild("Torso") or p7:FindFirstChild("UpperTorso") or (p7:FindFirstChild("HumanoidRootPart") or p7.PrimaryPart);
        end;
    end;

    return p7;
end;

local function centre(p8) -- Line: 51
    if p8 then
        p8 = p8:FindFirstChild("Torso") or p8:FindFirstChild("UpperTorso") or (p8:FindFirstChild("HumanoidRootPart") or p8.PrimaryPart);
    end;

    if p8 then
        p8 = p8.Position;
    end;

    return p8;
end;

local function feet(p9) -- Line: 56
    local v10;

    if p9 then
        v10 = p9:FindFirstChild("HumanoidRootPart");
    else
        v10 = p9;
    end;

    if v10 then
        p9 = v10;
    elseif p9 then
        p9 = p9:FindFirstChild("Torso") or p9:FindFirstChild("UpperTorso") or (p9:FindFirstChild("HumanoidRootPart") or p9.PrimaryPart);
    end;

    if p9 then
        return p9.Position - Vector3.new(0, p9.Size.Y / 2 + 2, 0);
    end;

    return nil;
end;

local function bore(p11, p12) -- Line: 63
    -- upvalues: u1 (copy)
    if p11 then
        p11 = p11:FindFirstChild(p11:GetAttribute("Weapon") or "Twin Flintlocks");
    end;

    if p11 then
        p11 = p11:FindFirstChild(u1[p12 or "Main"] or "FlintlockRBore");
    end;

    return p11;
end;

local function muzzle(p13, p14) -- Line: 69
    -- upvalues: u1 (copy)
    local v15;

    if p13 then
        v15 = p13:FindFirstChild(p13:GetAttribute("Weapon") or "Twin Flintlocks");
    else
        v15 = p13;
    end;

    if v15 then
        v15 = v15:FindFirstChild(u1[p14 or "Main"] or "FlintlockRBore");
    end;

    if v15 then
        return v15.Position, -v15.CFrame.RightVector;
    end;

    if p13 then
        p13 = p13:FindFirstChild("Torso") or p13:FindFirstChild("UpperTorso") or (p13:FindFirstChild("HumanoidRootPart") or p13.PrimaryPart);
    end;

    return p13 and (p13.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0), p13 and p13.CFrame.LookVector or Vector3.new(0, 0, 1);
end;

local function sfx(p16, p17, p18, p19, p20, p21) -- Line: 78
    -- upvalues: ReplicatedStorage (copy)
    local v22 = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild(p17);

    if not (v22 and (p18 and p18.Parent)) then
        return;
    end;

    if p20 and p20 ~= 1 or p21 and p21 ~= 1 then
        v22 = v22:Clone();
        v22.Volume = v22.Volume * (p20 or 1);
        v22.PlaybackSpeed = v22.PlaybackSpeed * (p21 or 1);
    end;

    p16:PlayOnBeat(v22, p18, p19 or 0);
end;

local function host(p23, p24) -- Line: 89
    local Part = Instance.new("Part");
    Part.Name = "StormHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p24 and CFrame.lookAt(p23, p23 + p24) * CFrame.Angles(-1.5707963267948966, 0, 0) or CFrame.new(p23);
    local StormslingerFX = workspace:FindFirstChild("StormslingerFX");

    if not StormslingerFX then
        StormslingerFX = Instance.new("Folder");
        StormslingerFX.Name = "StormslingerFX";
        StormslingerFX.Archivable = false;
        StormslingerFX.Parent = workspace;
    end;

    Part.Parent = StormslingerFX;

    return Part;
end;

local function scaled(p25, p26) -- Line: 100
    local v27 = {};

    for _, v in p25.Keypoints do
        table.insert(v27, NumberSequenceKeypoint.new(v.Time, v.Value * p26, v.Envelope * p26));
    end;

    return NumberSequence.new(v27);
end;

local function piece(p28, p29, p30, p31, p32) -- Line: 108
    -- upvalues: ReplicatedStorage (copy), host (copy), scaled (copy), GameSpeed (copy), Debris (copy)
    local v33 = ReplicatedStorage.Storage.FX:FindFirstChild("Storm") and ReplicatedStorage.Storage.FX:FindFirstChild("Storm"):FindFirstChild(p28);

    if not (v33 and p29) then
        return;
    end;

    local v34 = host(p29, p32);
    local v35 = v33:Clone();
    v35.Parent = v34;
    local v36 = 0;

    for _, descendant in v35:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            if p31 and not p31[descendant.Name] then
                descendant:Destroy();
            else
                descendant.Size = scaled(descendant.Size, p30);
                descendant.Speed = NumberRange.new(descendant.Speed.Min * p30, descendant.Speed.Max * p30);
                descendant.Acceleration = descendant.Acceleration * p30;
                local u37 = descendant:GetAttribute("EmitCount") or 1;
                local v38 = descendant:GetAttribute("EmitDelay") or 0;
                v36 = math.max(v36, v38 + descendant.Lifetime.Max);
                GameSpeed.Delay(v38, function() -- Line: 127
                    -- upvalues: descendant (copy), u37 (copy)
                    if descendant.Parent then
                        descendant:Emit(u37);
                    end;
                end);
            end;
        end;
    end;

    Debris:AddItem(v34, v36 + 1);
end;

local function bolt(p39, p40, p41, p42, p43) -- Line: 137
    -- upvalues: LightningBolt (copy), ColorSequence_new_ret (copy), GameSpeed (copy)
    if not (p39 and p40) then
        return;
    end;

    local v44 = p40 - p39;
    local Magnitude = v44.Magnitude;

    if Magnitude >= 0.05 then
        local Unit = v44.Unit;
        local new = LightningBolt.new;
        local math_floor_ret = math.floor(Magnitude * 1.3);
        local v45 = new({
            WorldPosition = p39,
            WorldAxis = Unit
        }, {
            WorldPosition = p40,
            WorldAxis = Unit
        }, (math.clamp(math_floor_ret, 6, 40)));
        v45.Color = ColorSequence_new_ret;
        v45.Thickness = p41 or 0.22;
        local v46 = p43 or math.clamp(Magnitude * 0.07, 0.3, 2.2);
        v45.MinRadius = 0;
        v45.MaxRadius = v46;
        v45.Frequency = 2;
        v45.AnimationSpeed = 9;
        v45.MinThicknessMultiplier = 0.4;
        v45.MaxThicknessMultiplier = 1;
        v45.FadeLength = 0.3;
        v45.PulseLength = 1.2;
        v45.PulseSpeed = 1.2 / math.max(0.05, p42 or 0.18) * GameSpeed.Get();

        return v45;
    end;
end;

local function flash(p47, p48, p49, p50) -- Line: 158
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy), Debris (copy)
    if not p47 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Shape = Enum.PartType.Ball;
    Part.Material = Enum.Material.Neon;
    Part.Color = p50 or Color3_fromRGB_ret2;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(1, 1, 1) * p48;
    Part.Transparency = 0.15;
    Part.CFrame = CFrame.new(p47);
    local StormslingerFX = workspace:FindFirstChild("StormslingerFX");

    if not StormslingerFX then
        StormslingerFX = Instance.new("Folder");
        StormslingerFX.Name = "StormslingerFX";
        StormslingerFX.Archivable = false;
        StormslingerFX.Parent = workspace;
    end;

    Part.Parent = StormslingerFX;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = p48 * 6;
    PointLight.Brightness = 3;
    PointLight.Parent = Part;
    TweenService:Create(Part, GameSpeed.TweenInfo(p49 or 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(1, 1, 1) * p48 * 1.8
    }):Play();
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p49 or 0.12), {
        Brightness = 0
    }):Play();
    Debris:AddItem(Part, (p49 or 0.12) + 0.2);
end;

local function crackle(p51, p52, p53, p54) -- Line: 179
    -- upvalues: bolt (copy)
    local v55 = {};

    for _, descendant in p51:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Transparency < 0.9 and descendant.Name ~= "HumanoidRootPart") then
            table.insert(v55, descendant);
        end;
    end;

    if #v55 == 0 then
        return;
    end;

    for i = 1, p52 do
        local v56 = v55[math.random(1, #v55)];
        local Position = (v56.CFrame * CFrame.new((math.random() - 0.5) * v56.Size.X, (math.random() - 0.5) * v56.Size.Y, (math.random() - 0.5) * v56.Size.Z)).Position;
        local v57 = math.random() - 0.5;
        local v58 = math.random() - 0.3;
        local v59 = math.random() - 0.5;
        bolt(Position, Position + Vector3.new(v57, v58, v59).Unit * (p53 * (0.5 + math.random() * 0.5)), p54 or 0.07, 0.1, p53 * 0.25);
        local _ = i;
    end;
end;

local function gunArcs(p60) -- Line: 195
    -- upvalues: u1 (copy), bolt (copy)
    for _, v in { "Main", "Off" } do
        local v61;

        if p60 then
            v61 = p60:FindFirstChild(p60:GetAttribute("Weapon") or "Twin Flintlocks");
        else
            v61 = p60;
        end;

        if v61 then
            v61 = v61:FindFirstChild(u1[v or "Main"] or "FlintlockRBore");
        end;

        if v61 then
            local Position = v61.Position;
            local v62 = math.random() - 0.5;
            local v63 = math.random() - 0.5;
            bolt(Position, Position + Vector3.new(v62, 0.6, v63).Unit * 1.2, 0.06, 0.12, 0.3);
        end;
    end;
end;

local function fadeLoop(u64, p65, p66, p67) -- Line: 205
    -- upvalues: TweenService (copy)
    if not u64 then
        return;
    end;

    local v68 = TweenService:Create(u64, TweenInfo.new(p66, Enum.EasingStyle.Sine), {
        Volume = p65
    });
    v68:Play();

    if p67 then
        v68.Completed:Once(function() -- Line: 210
            -- upvalues: u64 (copy)
            u64:Destroy();
        end);
    end;
end;

local function setAura(p69, p70) -- Line: 216
    -- upvalues: u5 (copy), fadeLoop (copy), ReplicatedStorage (copy), u2 (copy), TweenService (copy)
    local v71 = u5[p69];

    if not p70 then
        if v71 then
            u5[p69] = nil;
            fadeLoop(v71.Sound, 0, 0.8, true);
        end;

        return;
    end;

    local StormAuraLoop = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormAuraLoop");
    local v72;

    if p69 then
        v72 = p69:FindFirstChild("HumanoidRootPart");

        if not v72 then
            if p69 then
                v72 = p69:FindFirstChild("Torso") or p69:FindFirstChild("UpperTorso") or (p69:FindFirstChild("HumanoidRootPart") or p69.PrimaryPart);
            else
                v72 = p69;
            end;
        end;
    else
        v72 = p69;
    end;

    if not (StormAuraLoop and v72) then
        return;
    end;

    local v73 = StormAuraLoop.Volume * (u2[p70] or 1);

    if v71 then
        if v71.Mode ~= p70 then
            v71.Mode = p70;
            local Sound = v71.Sound;

            if not Sound then
                return;
            end;

            TweenService:Create(Sound, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                Volume = v73
            }):Play();
        end;

        return;
    end;

    local v74 = StormAuraLoop:Clone();
    v74.Looped = true;
    v74.Volume = 0;
    v74.Parent = v72;
    v74:Play();
    u5[p69] = {
        Sound = v74,
        Mode = p70
    };

    if not v74 then
        return;
    end;

    TweenService:Create(v74, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
        Volume = v73
    }):Play();
end;

function v3.StormShot(u75, p76, p77, u78, p79) -- Line: 245
    -- upvalues: u1 (copy), flash (copy), piece (copy), bolt (copy), sfx (copy), GameSpeed (copy)
    local v80;

    if p76 then
        v80 = p76:FindFirstChild(p76:GetAttribute("Weapon") or "Twin Flintlocks");
    else
        v80 = p76;
    end;

    if v80 then
        v80 = v80:FindFirstChild(u1[p77 or "Main"] or "FlintlockRBore");
    end;

    local v81, v82;

    if v80 then
        v81 = v80.Position;
        v82 = -v80.CFrame.RightVector;
    else
        local v83;

        if p76 then
            v83 = p76:FindFirstChild("Torso") or p76:FindFirstChild("UpperTorso") or (p76:FindFirstChild("HumanoidRootPart") or p76.PrimaryPart);
        else
            v83 = p76;
        end;

        v81 = v83 and (v83.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
        v82 = v83 and v83.CFrame.LookVector or Vector3.new(0, 0, 1);
    end;

    local v84;

    if u78 then
        v84 = u78:FindFirstChild("Torso") or u78:FindFirstChild("UpperTorso") or (u78:FindFirstChild("HumanoidRootPart") or u78.PrimaryPart);
    else
        v84 = u78;
    end;

    if v84 then
        v84 = v84.Position;
    end;

    local u85 = v84 or v81 + v82 * 20;
    local u86 = p79 == "Fan";
    flash(v81 + v82 * 0.3, u86 and 0.45 or 0.6, 0.08);
    piece("Burst", v81, u86 and 0.08 or 0.1, {
        Flashhhh = true,
        ["4g"] = true,
        spex = true,
        fard = true
    }, v82);
    bolt(v81, u85, u86 and 0.16 or 0.22, 0.12, 0.45);
    local v87;

    if p76 then
        v87 = p76:FindFirstChild(p76:GetAttribute("Weapon") or "Twin Flintlocks");
    else
        v87 = p76;
    end;

    if v87 then
        v87 = v87:FindFirstChild(u1[p77 or "Main"] or "FlintlockRBore");
    end;

    if v87 then
        p76 = v87;
    elseif p76 then
        local HumanoidRootPart = p76:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            p76 = HumanoidRootPart;
        elseif p76 then
            p76 = p76:FindFirstChild("Torso") or p76:FindFirstChild("UpperTorso") or (p76:FindFirstChild("HumanoidRootPart") or p76.PrimaryPart);
        end;
    end;

    sfx(u75, "StormShot", p76, 0, u86 and 0.75 or 1);

    if u78 then
        GameSpeed.Delay(0.05, function() -- Line: 254
            -- upvalues: piece (ref), u85 (copy), u86 (copy), flash (ref), sfx (ref), u75 (copy), u78 (copy)
            piece("Burst", u85, u86 and 0.09 or 0.12, {
                spex = true,
                Flashhhh = true,
                ["4g"] = true,
                lightningstuffs = true
            });
            flash(u85, u86 and 0.9 or 1.2, 0.12);
            local v88 = u78;

            if v88 then
                v88 = v88:FindFirstChild("Torso") or v88:FindFirstChild("UpperTorso") or (v88:FindFirstChild("HumanoidRootPart") or v88.PrimaryPart);
            end;

            sfx(u75, "StormShotImpact", v88, 0, u86 and 0.8 or 1);
        end);
    end;
end;

function v3.StormArc(p89, p90, p91, p92, p93, p94) -- Line: 262
    -- upvalues: u1 (copy), flash (copy), piece (copy), bolt (copy), ReplicatedStorage (copy), GameSpeed (copy)
    local v95;

    if p90 then
        v95 = p90:FindFirstChild(p90:GetAttribute("Weapon") or "Twin Flintlocks");
    else
        v95 = p90;
    end;

    if v95 then
        v95 = v95:FindFirstChild(u1[p91 or "Main"] or "FlintlockRBore");
    end;

    local v96, v97;

    if v95 then
        v96 = v95.Position;
        v97 = -v95.CFrame.RightVector;
    else
        local v98;

        if p90 then
            v98 = p90:FindFirstChild("Torso") or p90:FindFirstChild("UpperTorso") or (p90:FindFirstChild("HumanoidRootPart") or p90.PrimaryPart);
        else
            v98 = p90;
        end;

        v96 = v98 and (v98.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
        v97 = v98 and v98.CFrame.LookVector or Vector3.new(0, 0, 1);
    end;

    local v99;

    if p92 then
        v99 = p92:FindFirstChild("Torso") or p92:FindFirstChild("UpperTorso") or (p92:FindFirstChild("HumanoidRootPart") or p92.PrimaryPart);
    else
        v99 = p92;
    end;

    if v99 then
        v99 = v99.Position;
    end;

    local u100 = v99 or v96 + v97 * 20;
    flash(v96 + v97 * 0.3, 0.9, 0.1);
    piece("Burst", v96, 0.14, {
        Flashhhh = true,
        ["4g"] = true,
        spex = true,
        fard = true
    }, v97);
    bolt(v96, u100, 0.35, 0.22);
    bolt(v96, u100, 0.12, 0.16, 1);
    piece("Burst", u100, 0.2, {
        spex = true,
        ["1"] = true,
        Flashhhh = true,
        ["4g"] = true,
        lightningstuffs = true,
        ["3"] = true
    });
    flash(u100, 1.8, 0.16);
    local v101;

    if p90 then
        v101 = p90:FindFirstChild(p90:GetAttribute("Weapon") or "Twin Flintlocks");
    else
        v101 = p90;
    end;

    if v101 then
        v101 = v101:FindFirstChild(u1[p91 or "Main"] or "FlintlockRBore");
    end;

    if v101 then
        p90 = v101;
    elseif p90 then
        local HumanoidRootPart = p90:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            p90 = HumanoidRootPart;
        elseif p90 then
            p90 = p90:FindFirstChild("Torso") or p90:FindFirstChild("UpperTorso") or (p90:FindFirstChild("HumanoidRootPart") or p90.PrimaryPart);
        end;
    end;

    local StormArcShot = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormArcShot");

    if StormArcShot and (p90 and p90.Parent) then
        p89:PlayOnBeat(StormArcShot, p90, 0);
    end;

    if p92 then
        p92 = p92:FindFirstChild("Torso") or p92:FindFirstChild("UpperTorso") or (p92:FindFirstChild("HumanoidRootPart") or p92.PrimaryPart);
    end;

    local StormShotImpact = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormShotImpact");

    if StormShotImpact and (p92 and p92.Parent) then
        local v102 = StormShotImpact:Clone();
        v102.Volume = v102.Volume * 1.1;
        v102.PlaybackSpeed = v102.PlaybackSpeed * 1;
        p89:PlayOnBeat(v102, p92, 0);
    end;

    local u103;

    if p93 then
        u103 = p93:FindFirstChild("Torso") or p93:FindFirstChild("UpperTorso") or (p93:FindFirstChild("HumanoidRootPart") or p93.PrimaryPart);
    else
        u103 = p93;
    end;

    if u103 then
        u103 = u103.Position;
    end;

    if u103 then
        if p93 then
            p93 = p93:FindFirstChild("Torso") or p93:FindFirstChild("UpperTorso") or (p93:FindFirstChild("HumanoidRootPart") or p93.PrimaryPart);
        end;

        local v104 = p94 or 0.14;
        local StormZap = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormZap");

        if StormZap and (p93 and p93.Parent) then
            p89:PlayOnBeat(StormZap, p93, v104 or 0);
        end;

        GameSpeed.Delay(p94 or 0.14, function() -- Line: 276
            -- upvalues: bolt (ref), u100 (copy), u103 (copy), piece (ref), flash (ref)
            bolt(u100, u103, 0.5, 0.25, 1.1);
            bolt(u100, u103, 0.16, 0.2, 2);
            piece("Burst", u103, 0.2, {
                spex = true,
                Flashhhh = true,
                ["4g"] = true,
                lightningstuffs = true,
                ["1"] = true
            });
            flash(u103, 1.5, 0.16);
        end);
    end;
end;

function v3.StormSpark(p105, p106) -- Line: 285
    -- upvalues: crackle (copy), ReplicatedStorage (copy)
    if p106 then
        crackle(p106, 3, 1.6, 0.06);

        if p106 then
            p106 = p106:FindFirstChild("Torso") or p106:FindFirstChild("UpperTorso") or (p106:FindFirstChild("HumanoidRootPart") or p106.PrimaryPart);
        end;

        local StormZap = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormZap");

        if StormZap and p106 then
            if not p106.Parent then
                return;
            end;

            local v107 = StormZap:Clone();
            v107.Volume = v107.Volume * 0.6;
            v107.PlaybackSpeed = v107.PlaybackSpeed * 1;
            p105:PlayOnBeat(v107, p106, 0);
        end;
    end;
end;

function v3.StormShocked(p108, p109) -- Line: 292
    -- upvalues: crackle (copy), piece (copy), ReplicatedStorage (copy)
    if not p109 then
        return;
    end;

    crackle(p109, 6, 1.8, 0.1);
    local v110;

    if p109 then
        v110 = p109:FindFirstChild("Torso") or p109:FindFirstChild("UpperTorso") or (p109:FindFirstChild("HumanoidRootPart") or p109.PrimaryPart);
    else
        v110 = p109;
    end;

    if v110 then
        v110 = v110.Position;
    end;

    piece("Burst", v110, 0.08, {
        spex = true,
        lightningstuffs = true
    });

    if p109 then
        p109 = p109:FindFirstChild("Torso") or p109:FindFirstChild("UpperTorso") or (p109:FindFirstChild("HumanoidRootPart") or p109.PrimaryPart);
    end;

    local StormShockHold = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormShockHold");

    if StormShockHold and p109 then
        if not p109.Parent then
            return;
        end;

        p108:PlayOnBeat(StormShockHold, p109, 0);
    end;
end;

function v3.StormThunderclap(p111, p112, u113, p114) -- Line: 299
    -- upvalues: u1 (copy), flash (copy), piece (copy), bolt (copy), ReplicatedStorage (copy), GameSpeed (copy), crackle (copy)
    for i, v in { "Main", "Off" } do
        local v115;

        if p112 then
            v115 = p112:FindFirstChild(p112:GetAttribute("Weapon") or "Twin Flintlocks");
        else
            v115 = p112;
        end;

        if v115 then
            v115 = v115:FindFirstChild(u1[v or "Main"] or "FlintlockRBore");
        end;

        local v116;

        if v115 then
            v116 = v115.Position;
            local _ = -v115.CFrame.RightVector;
        else
            local v117;

            if p112 then
                v117 = p112:FindFirstChild("Torso") or p112:FindFirstChild("UpperTorso") or (p112:FindFirstChild("HumanoidRootPart") or p112.PrimaryPart);
            else
                v117 = p112;
            end;

            v116 = v117 and (v117.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
            local _ = v117 and v117.CFrame.LookVector;
        end;

        flash(v116, 0.8, 0.1);
        piece("Burst", v116, 0.12, {
            Flashhhh = true,
            ["4g"] = true,
            spex = true
        }, Vector3.new(0, 1, 0));
        bolt(v116, v116 + Vector3.new(0, 40, 0), 0.3, 0.2, 1.5);
        local v118;

        if p112 then
            v118 = p112:FindFirstChild(p112:GetAttribute("Weapon") or "Twin Flintlocks");
        else
            v118 = p112;
        end;

        if v118 then
            v118 = v118:FindFirstChild(u1[v or "Main"] or "FlintlockRBore");
        end;

        if not v118 then
            if p112 then
                v118 = p112:FindFirstChild("HumanoidRootPart");

                if not v118 then
                    if p112 then
                        v118 = p112:FindFirstChild("Torso") or p112:FindFirstChild("UpperTorso") or (p112:FindFirstChild("HumanoidRootPart") or p112.PrimaryPart);
                    else
                        v118 = p112;
                    end;
                end;
            else
                v118 = p112;
            end;
        end;

        local v119 = (i - 1) * 0.03;
        local v120 = i == 1 and 0.9 or 0.65;
        local StormShot = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormShot");

        if StormShot and v118 then
            if v118.Parent then
                if v120 then
                    local _ = v120 == 1;
                end;

                local v121 = StormShot:Clone();
                v121.Volume = v121.Volume * (v120 or 1);
                v121.PlaybackSpeed = v121.PlaybackSpeed * 0.92;
                p111:PlayOnBeat(v121, v118, v119 or 0);
            end;
        end;
    end;

    for i, v in u113 or {} do
        local v122;

        if v then
            v122 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v122 = v;
        end;

        local v123 = (p114 or 0.3) + (i - 1) * 0.04;
        local v124 = i == 1 and 1 or 0.6;
        local StormStrike = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormStrike");

        if StormStrike and v122 then
            if v122.Parent then
                if v124 and v124 ~= 1 then
                    StormStrike = StormStrike:Clone();
                    StormStrike.Volume = StormStrike.Volume * (v124 or 1);
                    StormStrike.PlaybackSpeed = StormStrike.PlaybackSpeed * 1;
                end;

                p111:PlayOnBeat(StormStrike, v122, v123 or 0);
            end;
        end;
    end;

    GameSpeed.Delay(p114 or 0.3, function() -- Line: 310
        -- upvalues: u113 (copy), bolt (ref), flash (ref), piece (ref), GameSpeed (ref), crackle (ref)
        for _, v in u113 or {} do
            local v125;

            if v then
                v125 = v:FindFirstChild("HumanoidRootPart");
            else
                v125 = v;
            end;

            if not v125 then
                if v then
                    v125 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
                else
                    v125 = v;
                end;
            end;

            local v126;

            if v125 then
                v126 = v125.Position - Vector3.new(0, v125.Size.Y / 2 + 2, 0);
            else
                v126 = nil;
            end;

            if v126 then
                local v127 = (math.random() - 0.5) * 4;
                local v128 = (math.random() - 0.5) * 4;
                local v129 = v126 + Vector3.new(v127, 45, v128);
                bolt(v129, v126, 0.6, 0.3, 3);
                bolt(v129, v126, 0.2, 0.22, 1.5);
                local v130;

                if v then
                    v130 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
                else
                    v130 = v;
                end;

                if v130 then
                    v130 = v130.Position;
                end;

                flash(v130, 2.4, 0.15);
                piece("Strike", v126, 0.45);
                piece("Burst", v126, 0.22, {
                    spex = true,
                    Flashhhh = true,
                    ["4g"] = true,
                    lightningstuffs = true,
                    rocks = true,
                    smoke2 = true,
                    ["3"] = true
                });
                GameSpeed.Delay(0.15, function() -- Line: 320
                    -- upvalues: v (copy), crackle (ref)
                    if v.Parent then
                        crackle(v, 6, 1.6, 0.1);
                    end;
                end);
            end;
        end;
    end);
end;

function v3.StormLiveWire(p131, u132, p133) -- Line: 330
    -- upvalues: ReplicatedStorage (copy), GameSpeed (copy), crackle (copy), flash (copy), piece (copy)
    local v134;

    if u132 then
        v134 = u132:FindFirstChild("HumanoidRootPart");

        if not v134 then
            if u132 then
                v134 = u132:FindFirstChild("Torso") or u132:FindFirstChild("UpperTorso") or (u132:FindFirstChild("HumanoidRootPart") or u132.PrimaryPart);
            else
                v134 = u132;
            end;
        end;
    else
        v134 = u132;
    end;

    local v135 = p133 or 1.15;
    local StormCharge = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormCharge");

    if StormCharge and (v134 and v134.Parent) then
        p131:PlayOnBeat(StormCharge, v134, v135 or 0);
    end;

    GameSpeed.Delay(p133 or 1.15, function() -- Line: 332
        -- upvalues: u132 (copy), crackle (ref), flash (ref), piece (ref)
        if not u132.Parent then
            return;
        end;

        crackle(u132, 8, 2.4, 0.08);
        local v136 = u132;

        if v136 then
            v136 = v136:FindFirstChild("Torso") or v136:FindFirstChild("UpperTorso") or (v136:FindFirstChild("HumanoidRootPart") or v136.PrimaryPart);
        end;

        if v136 then
            v136 = v136.Position;
        end;

        flash(v136, 1.6, 0.15);
        local v137 = u132;

        if v137 then
            v137 = v137:FindFirstChild("Torso") or v137:FindFirstChild("UpperTorso") or (v137:FindFirstChild("HumanoidRootPart") or v137.PrimaryPart);
        end;

        if v137 then
            v137 = v137.Position;
        end;

        piece("Burst", v137, 0.12, {
            spex = true,
            lightningstuffs = true,
            ["4g"] = true
        });
    end);
end;

function v3.StormCounter(p138, p139, p140) -- Line: 340
    -- upvalues: crackle (copy), bolt (copy), flash (copy), piece (copy), ReplicatedStorage (copy)
    local v141;

    if p139 then
        v141 = p139:FindFirstChild("Torso") or p139:FindFirstChild("UpperTorso") or (p139:FindFirstChild("HumanoidRootPart") or p139.PrimaryPart);
    else
        v141 = p139;
    end;

    if v141 then
        v141 = v141.Position;
    end;

    local v142;

    if p140 then
        v142 = p140:FindFirstChild("Torso") or p140:FindFirstChild("UpperTorso") or (p140:FindFirstChild("HumanoidRootPart") or p140.PrimaryPart);
    else
        v142 = p140;
    end;

    if v142 then
        v142 = v142.Position;
    end;

    if not (v141 and v142) then
        return;
    end;

    crackle(p139, 6, 2.2, 0.08);
    bolt(v141, v142, 0.5, 0.25, 2);
    bolt(v141, v142, 0.18, 0.2, 1);
    flash(v142, 2, 0.15);
    piece("Burst", v142, 0.18, {
        spex = true,
        ["1"] = true,
        ["3"] = true,
        Flashhhh = true,
        ["4g"] = true,
        lightningstuffs = true
    });

    if p139 then
        p139 = p139:FindFirstChild("Torso") or p139:FindFirstChild("UpperTorso") or (p139:FindFirstChild("HumanoidRootPart") or p139.PrimaryPart);
    end;

    local StormZap = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormZap");

    if StormZap and (p139 and p139.Parent) then
        p138:PlayOnBeat(StormZap, p139, 0);
    end;

    if p140 then
        p140 = p140:FindFirstChild("Torso") or p140:FindFirstChild("UpperTorso") or (p140:FindFirstChild("HumanoidRootPart") or p140.PrimaryPart);
    end;

    local StormStrike = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormStrike");

    if StormStrike and p140 then
        if not p140.Parent then
            return;
        end;

        local v143 = StormStrike:Clone();
        v143.Volume = v143.Volume * 0.85;
        v143.PlaybackSpeed = v143.PlaybackSpeed * 1;
        p138:PlayOnBeat(v143, p140, 0.18);
    end;
end;

function v3.StormReload(p144, u145, p146) -- Line: 353
    -- upvalues: ReplicatedStorage (copy), GameSpeed (copy), crackle (copy)
    local v147;

    if u145 then
        v147 = u145:FindFirstChild("HumanoidRootPart");

        if not v147 then
            if u145 then
                v147 = u145:FindFirstChild("Torso") or u145:FindFirstChild("UpperTorso") or (u145:FindFirstChild("HumanoidRootPart") or u145.PrimaryPart);
            else
                v147 = u145;
            end;
        end;
    else
        v147 = u145;
    end;

    local v148 = 0.72 / (p146 or 1);
    local StormReload = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormReload");

    if StormReload and (v147 and v147.Parent) then
        p144:PlayOnBeat(StormReload, v147, v148 or 0);
    end;

    GameSpeed.Delay(0.3 / (p146 or 1), function() -- Line: 355
        -- upvalues: u145 (copy), crackle (ref)
        if u145.Parent then
            crackle(u145, 2, 0.8, 0.05);
        end;
    end);
end;

function v3.StormReloaded(p149, p150) -- Line: 362
    -- upvalues: u1 (copy), flash (copy), Color3_fromRGB_ret (copy), ReplicatedStorage (copy)
    if not p150 then
        return;
    end;

    for _, v in { "Main", "Off" } do
        local v151;

        if p150 then
            v151 = p150:FindFirstChild(p150:GetAttribute("Weapon") or "Twin Flintlocks");
        else
            v151 = p150;
        end;

        if v151 then
            v151 = v151:FindFirstChild(u1[v or "Main"] or "FlintlockRBore");
        end;

        local v152;

        if v151 then
            v152 = v151.Position;
            local _ = -v151.CFrame.RightVector;
        else
            local v153;

            if p150 then
                v153 = p150:FindFirstChild("Torso") or p150:FindFirstChild("UpperTorso") or (p150:FindFirstChild("HumanoidRootPart") or p150.PrimaryPart);
            else
                v153 = p150;
            end;

            v152 = v153 and (v153.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
            local _ = v153 and v153.CFrame.LookVector;
        end;

        flash(v152, 0.35, 0.08, Color3_fromRGB_ret);
    end;

    local v154;

    if p150 then
        v154 = p150:FindFirstChild(p150:GetAttribute("Weapon") or "Twin Flintlocks");
    else
        v154 = p150;
    end;

    if v154 then
        v154 = v154:FindFirstChild(u1.Main or "FlintlockRBore");
    end;

    if v154 then
        p150 = v154;
    elseif p150 then
        local HumanoidRootPart = p150:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            p150 = HumanoidRootPart;
        elseif p150 then
            p150 = p150:FindFirstChild("Torso") or p150:FindFirstChild("UpperTorso") or (p150:FindFirstChild("HumanoidRootPart") or p150.PrimaryPart);
        end;
    end;

    local StormReloaded = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormReloaded");

    if StormReloaded and p150 then
        if not p150.Parent then
            return;
        end;

        p149:PlayOnBeat(StormReloaded, p150, 0);
    end;
end;

function v3.StormDischarge(p155, p156, p157) -- Line: 371
    -- upvalues: u4 (copy), u1 (copy), ReplicatedStorage (copy), gunArcs (copy)
    if not p156 then
        return;
    end;

    local v158 = p157 or 0;
    local v159 = u4[p156] or 0;
    u4[p156] = v158;

    if v159 < v158 then
        local v160;

        if p156 then
            v160 = p156:FindFirstChild(p156:GetAttribute("Weapon") or "Twin Flintlocks");
        else
            v160 = p156;
        end;

        if v160 then
            v160 = v160:FindFirstChild(u1.Main or "FlintlockRBore");
        end;

        if not v160 then
            if p156 then
                v160 = p156:FindFirstChild("HumanoidRootPart");

                if not v160 then
                    if p156 then
                        v160 = p156:FindFirstChild("Torso") or p156:FindFirstChild("UpperTorso") or (p156:FindFirstChild("HumanoidRootPart") or p156.PrimaryPart);
                    else
                        v160 = p156;
                    end;
                end;
            else
                v160 = p156;
            end;
        end;

        local v161 = math.min(v158, 8) * 0.06 + 1;
        local StormStack = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormStack");

        if StormStack and (v160 and v160.Parent) then
            if v161 and v161 ~= 1 then
                StormStack = StormStack:Clone();
                StormStack.Volume = StormStack.Volume * 1;
                StormStack.PlaybackSpeed = StormStack.PlaybackSpeed * (v161 or 1);
            end;

            p155:PlayOnBeat(StormStack, v160, 0);
        end;
    elseif v158 <= 0 and v159 > 0 then
        local v162;

        if p156 then
            v162 = p156:FindFirstChild("HumanoidRootPart");

            if not v162 then
                if p156 then
                    v162 = p156:FindFirstChild("Torso") or p156:FindFirstChild("UpperTorso") or (p156:FindFirstChild("HumanoidRootPart") or p156.PrimaryPart);
                else
                    v162 = p156;
                end;
            end;
        else
            v162 = p156;
        end;

        local StormFizzle = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormFizzle");

        if StormFizzle and (v162 and v162.Parent) then
            p155:PlayOnBeat(StormFizzle, v162, 0);
        end;
    end;

    if v158 > 0 then
        gunArcs(p156);
    end;
end;

function v3.StormbringerOn(u163, u164, p165) -- Line: 386
    -- upvalues: ReplicatedStorage (copy), GameSpeed (copy), flash (copy), piece (copy), bolt (copy), crackle (copy), Color3_fromRGB_ret3 (copy)
    local v166;

    if u164 then
        v166 = u164:FindFirstChild("HumanoidRootPart");

        if not v166 then
            if u164 then
                v166 = u164:FindFirstChild("Torso") or u164:FindFirstChild("UpperTorso") or (u164:FindFirstChild("HumanoidRootPart") or u164.PrimaryPart);
            else
                v166 = u164;
            end;
        end;
    else
        v166 = u164;
    end;

    local v167 = p165 or 1;
    local StormCall = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormCall");

    if StormCall and (v166 and v166.Parent) then
        u163:PlayOnBeat(StormCall, v166, v167 or 0);
    end;

    local v168;

    if u164 then
        v168 = u164:FindFirstChild("HumanoidRootPart");

        if not v168 then
            if u164 then
                v168 = u164:FindFirstChild("Torso") or u164:FindFirstChild("UpperTorso") or (u164:FindFirstChild("HumanoidRootPart") or u164.PrimaryPart);
            else
                v168 = u164;
            end;
        end;
    else
        v168 = u164;
    end;

    local v169 = p165 or 1;
    local StormThunder = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormThunder");

    if StormThunder and (v168 and v168.Parent) then
        u163:PlayOnBeat(StormThunder, v168, v169 or 0);
    end;

    GameSpeed.Delay(p165 or 1, function() -- Line: 389
        -- upvalues: u164 (copy), flash (ref), piece (ref), bolt (ref), crackle (ref)
        if not u164.Parent then
            return;
        end;

        local v170 = u164;
        local v171;

        if v170 then
            v171 = v170:FindFirstChild("HumanoidRootPart");
        else
            v171 = v170;
        end;

        if v171 then
            v170 = v171;
        elseif v170 then
            v170 = v170:FindFirstChild("Torso") or v170:FindFirstChild("UpperTorso") or (v170:FindFirstChild("HumanoidRootPart") or v170.PrimaryPart);
        end;

        local v172;

        if v170 then
            v172 = v170.Position - Vector3.new(0, v170.Size.Y / 2 + 2, 0);
        else
            v172 = nil;
        end;

        local v173 = u164;

        if v173 then
            v173 = v173:FindFirstChild("Torso") or v173:FindFirstChild("UpperTorso") or (v173:FindFirstChild("HumanoidRootPart") or v173.PrimaryPart);
        end;

        if v173 then
            v173 = v173.Position;
        end;

        flash(v173, 3, 0.2);
        local v174 = u164;

        if v174 then
            v174 = v174:FindFirstChild("Torso") or v174:FindFirstChild("UpperTorso") or (v174:FindFirstChild("HumanoidRootPart") or v174.PrimaryPart);
        end;

        if v174 then
            v174 = v174.Position;
        end;

        piece("Burst", v174, 0.25, {
            spex = true,
            lightningstuffs = true,
            ["4g"] = true,
            Flashhhh = true,
            smoke2 = true
        });
        piece("Strike", v172, 0.6);
        local v175 = u164;

        if v175 then
            v175 = v175:FindFirstChild("Torso") or v175:FindFirstChild("UpperTorso") or (v175:FindFirstChild("HumanoidRootPart") or v175.PrimaryPart);
        end;

        if v175 then
            v175 = v175.Position;
        end;

        bolt(v175 + Vector3.new(0, 45, 0), v172, 0.7, 0.3, 3);
        crackle(u164, 12, 3, 0.1);
    end);

    for i = 0, 7 do
        GameSpeed.Delay(i * 0.1 + 1, function() -- Line: 399
            -- upvalues: u164 (copy), u163 (copy), Color3_fromRGB_ret3 (ref)
            if u164.Parent then
                u163:Afterimage(u164, Color3_fromRGB_ret3);
            end;
        end);
        local _ = i;
    end;
end;

function v3.StormHop(p176, p177, p178) -- Line: 407
    -- upvalues: bolt (copy), flash (copy), piece (copy)
    if p177 then
        p177 = p177:FindFirstChild("Torso") or p177:FindFirstChild("UpperTorso") or (p177:FindFirstChild("HumanoidRootPart") or p177.PrimaryPart);
    end;

    if p177 then
        p177 = p177.Position;
    end;

    if p178 then
        p178 = p178:FindFirstChild("Torso") or p178:FindFirstChild("UpperTorso") or (p178:FindFirstChild("HumanoidRootPart") or p178.PrimaryPart);
    end;

    if p178 then
        p178 = p178.Position;
    end;

    if not (p177 and p178) then
        return;
    end;

    bolt(p177, p178, 0.3, 0.16, 0.9);
    flash(p178, 1.6, 0.12);
    piece("Burst", p178, 0.12, {
        spex = true,
        Flashhhh = true,
        ["4g"] = true
    });
end;

function v3.StormRecast(u179, u180, u181, p182, p183, p184) -- Line: 415
    -- upvalues: ReplicatedStorage (copy), GameSpeed (copy), Color3_fromRGB_ret3 (copy), piece (copy), bolt (copy), flash (copy), crackle (copy), u1 (copy), SettingsData (copy), Players (copy), Lighting (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), Debris (copy)
    local u185;

    if u180 then
        u185 = u180:FindFirstChild("Torso") or u180:FindFirstChild("UpperTorso") or (u180:FindFirstChild("HumanoidRootPart") or u180.PrimaryPart);
    else
        u185 = u180;
    end;

    if u185 then
        u185 = u185.Position;
    end;

    local u186 = {
        spex = true,
        Flashhhh = true,
        ["4g"] = true
    };
    local v187;

    if u180 then
        v187 = u180:FindFirstChild("HumanoidRootPart");

        if not v187 then
            if u180 then
                v187 = u180:FindFirstChild("Torso") or u180:FindFirstChild("UpperTorso") or (u180:FindFirstChild("HumanoidRootPart") or u180.PrimaryPart);
            else
                v187 = u180;
            end;
        end;
    else
        v187 = u180;
    end;

    for i, v in p182 do
        local v188 = i % 2 == 1 and 0.9 or 0.75;
        local StormBlink = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormBlink");

        if StormBlink and (v187 and v187.Parent) then
            if v188 and v188 ~= 1 then
                StormBlink = StormBlink:Clone();
                StormBlink.Volume = StormBlink.Volume * (v188 or 1);
                StormBlink.PlaybackSpeed = StormBlink.PlaybackSpeed * 1;
            end;

            u179:PlayOnBeat(StormBlink, v187, v or 0);
        end;

        local v189 = v + 0.02;
        local StormShot = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormShot");

        if StormShot and (v187 and v187.Parent) then
            local v190 = StormShot:Clone();
            v190.Volume = v190.Volume * 0.6;
            v190.PlaybackSpeed = v190.PlaybackSpeed * 1;
            u179:PlayOnBeat(v190, v187, v189 or 0);
        end;

        if u181 and u181[1] then
            local v191 = u181[1];

            if v191 then
                v191 = v191:FindFirstChild("Torso") or v191:FindFirstChild("UpperTorso") or (v191:FindFirstChild("HumanoidRootPart") or v191.PrimaryPart);
            end;

            local v192 = v + 0.06;
            local StormShotImpact = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormShotImpact");

            if StormShotImpact and (v191 and v191.Parent) then
                local v193 = StormShotImpact:Clone();
                v193.Volume = v193.Volume * 0.55;
                v193.PlaybackSpeed = v193.PlaybackSpeed * 1;
                u179:PlayOnBeat(v193, v191, v192 or 0);
            end;
        end;

        GameSpeed.Delay(math.max(0, v - 0.06), function() -- Line: 425
            -- upvalues: u180 (copy), u179 (copy), Color3_fromRGB_ret3 (ref), piece (ref), u186 (copy)
            if not u180.Parent then
                return;
            end;

            u179:Afterimage(u180, Color3_fromRGB_ret3);
            local v194 = u180;

            if v194 then
                v194 = v194:FindFirstChild("Torso") or v194:FindFirstChild("UpperTorso") or (v194:FindFirstChild("HumanoidRootPart") or v194.PrimaryPart);
            end;

            if v194 then
                v194 = v194.Position;
            end;

            piece("Burst", v194, 0.12, u186);
        end);
        GameSpeed.Delay(math.max(0, v - 0.02), function() -- Line: 430
            -- upvalues: u180 (copy), u179 (copy), Color3_fromRGB_ret3 (ref), u185 (ref)
            if not u180.Parent then
                return;
            end;

            u179:Afterimage(u180, Color3_fromRGB_ret3);
            local v195 = u180;

            if v195 then
                v195 = v195:FindFirstChild("Torso") or v195:FindFirstChild("UpperTorso") or (v195:FindFirstChild("HumanoidRootPart") or v195.PrimaryPart);
            end;

            if v195 then
                v195 = v195.Position;
            end;

            u185 = v195;
        end);
        GameSpeed.Delay(v + 0.02, function() -- Line: 435
            -- upvalues: u180 (copy), u179 (copy), Color3_fromRGB_ret3 (ref), u185 (ref), bolt (ref), piece (ref), u186 (copy), flash (ref), crackle (ref), i (copy), u181 (copy), u1 (ref)
            if not u180.Parent then
                return;
            end;

            local v196 = u180;

            if v196 then
                v196 = v196:FindFirstChild("Torso") or v196:FindFirstChild("UpperTorso") or (v196:FindFirstChild("HumanoidRootPart") or v196.PrimaryPart);
            end;

            if v196 then
                v196 = v196.Position;
            end;

            u179:Afterimage(u180, Color3_fromRGB_ret3);

            if u185 and v196 then
                bolt(u185, v196, 0.3, 0.16, 0.8);
                piece("Burst", u185, 0.14, u186);
            end;

            flash(v196, 1.4, 0.1);
            piece("Burst", v196, 0.12, u186);
            crackle(u180, 4, 2.2, 0.06);
            local v197 = i % 2 == 1 and "Main" or "Off";

            for _, v2 in u181 or {} do
                if v2.Parent then
                    local v198 = u180;
                    local v199;

                    if v198 then
                        v199 = v198:FindFirstChild(v198:GetAttribute("Weapon") or "Twin Flintlocks");
                    else
                        v199 = v198;
                    end;

                    if v199 then
                        v199 = v199:FindFirstChild(u1[v197 or "Main"] or "FlintlockRBore");
                    end;

                    local v200;

                    if v199 then
                        v200 = v199.Position;
                        local _ = -v199.CFrame.RightVector;
                    else
                        if v198 then
                            v198 = v198:FindFirstChild("Torso") or v198:FindFirstChild("UpperTorso") or (v198:FindFirstChild("HumanoidRootPart") or v198.PrimaryPart);
                        end;

                        v200 = v198 and (v198.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                        local _ = v198 and v198.CFrame.LookVector;
                    end;

                    local v201;

                    if v2 then
                        v201 = v2:FindFirstChild("Torso") or v2:FindFirstChild("UpperTorso") or (v2:FindFirstChild("HumanoidRootPart") or v2.PrimaryPart);
                    else
                        v201 = v2;
                    end;

                    if v201 then
                        v201 = v201.Position;
                    end;

                    bolt(v200, v201, 0.16, 0.12, 0.45);
                    piece("Burst", v201, 0.1, u186);
                end;
            end;
        end);
        GameSpeed.Delay(v + 0.07, function() -- Line: 456
            -- upvalues: u180 (copy), u179 (copy), Color3_fromRGB_ret3 (ref)
            if u180.Parent then
                u179:Afterimage(u180, Color3_fromRGB_ret3);
            end;
        end);
    end;

    local StormThunder = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormThunder");

    if StormThunder and (v187 and v187.Parent) then
        u179:PlayOnBeat(StormThunder, v187, p183 or 0);
    end;

    for i, v in u181 or {} do
        local v202;

        if v then
            v202 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v202 = v;
        end;

        local v203 = p183 + (i - 1) * 0.03;
        local v204 = i == 1 and 0.8 or 0.5;
        local StormStrike = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormStrike");

        if StormStrike and v202 then
            if v202.Parent then
                if v204 and v204 ~= 1 then
                    StormStrike = StormStrike:Clone();
                    StormStrike.Volume = StormStrike.Volume * (v204 or 1);
                    StormStrike.PlaybackSpeed = StormStrike.PlaybackSpeed * 1;
                end;

                u179:PlayOnBeat(StormStrike, v202, v203 or 0);
            end;
        end;
    end;

    GameSpeed.Delay(p183, function() -- Line: 466
        -- upvalues: u180 (copy), u179 (copy), Color3_fromRGB_ret3 (ref), SettingsData (ref), Players (ref), Lighting (ref), u181 (copy), Color3_fromRGB_ret2 (ref), bolt (ref), flash (ref), piece (ref), GameSpeed (ref), TweenService (ref), Debris (ref)
        if not u180.Parent then
            return;
        end;

        u179:Afterimage(u180, Color3_fromRGB_ret3);
        local v205 = SettingsData.FlashScale[SettingsData.Get(Players.LocalPlayer, "Flashes")] or 1;
        local u206;

        if v205 > 0 then
            u206 = Instance.new("ColorCorrectionEffect");
            u206.Name = "StormImpact";
            u206.Saturation = -v205;
            u206.Contrast = 0.9 * v205;
            u206.Brightness = 0.04 * v205;
            u206.Parent = Lighting;
        else
            u206 = nil;
        end;

        local u207 = {};

        for _, v in u181 or {} do
            local v208;

            if v then
                v208 = v:FindFirstChild("HumanoidRootPart");
            else
                v208 = v;
            end;

            if not v208 then
                if v then
                    v208 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
                else
                    v208 = v;
                end;
            end;

            local v209;

            if v208 then
                v209 = v208.Position - Vector3.new(0, v208.Size.Y / 2 + 2, 0);
            else
                v209 = nil;
            end;

            if v.Parent and v209 then
                local Highlight = Instance.new("Highlight");
                Highlight.Name = "StormImpact";
                Highlight.Adornee = v;
                Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                Highlight.FillColor = Color3.new(1, 1, 1);
                Highlight.FillTransparency = 0;
                Highlight.OutlineColor = Color3_fromRGB_ret2;
                Highlight.OutlineTransparency = 0;
                local StormslingerFX = workspace:FindFirstChild("StormslingerFX");

                if not StormslingerFX then
                    StormslingerFX = Instance.new("Folder");
                    StormslingerFX.Name = "StormslingerFX";
                    StormslingerFX.Archivable = false;
                    StormslingerFX.Parent = workspace;
                end;

                Highlight.Parent = StormslingerFX;
                table.insert(u207, Highlight);
                local v210 = v209 + Vector3.new(0, 50, 0);
                bolt(v210, v209, 0.9, 0.35, 3);
                bolt(v210, v209, 0.3, 0.25, 1.5);
                local v211 = u180;

                if v211 then
                    v211 = v211:FindFirstChild("Torso") or v211:FindFirstChild("UpperTorso") or (v211:FindFirstChild("HumanoidRootPart") or v211.PrimaryPart);
                end;

                if v211 then
                    v211 = v211.Position;
                end;

                local v212;

                if v then
                    v212 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
                else
                    v212 = v;
                end;

                if v212 then
                    v212 = v212.Position;
                end;

                bolt(v211, v212, 0.4, 0.25, 1.2);
                local v213;

                if v then
                    v213 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
                else
                    v213 = v;
                end;

                if v213 then
                    v213 = v213.Position;
                end;

                flash(v213, 3, 0.2);
                piece("Strike", v209, 0.6);
                piece("Burst", v209, 0.26, {
                    spex = true,
                    Flashhhh = true,
                    ["4g"] = true,
                    lightningstuffs = true,
                    rocks = true,
                    smoke2 = true,
                    ["3"] = true,
                    ["1"] = true
                });
            end;
        end;

        GameSpeed.Delay(0.1, function() -- Line: 502
            -- upvalues: GameSpeed (ref), u206 (ref), TweenService (ref), Debris (ref), u207 (copy)
            local v214 = GameSpeed.TweenInfo(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

            if u206 then
                TweenService:Create(u206, v214, {
                    Saturation = 0,
                    Contrast = 0,
                    Brightness = 0
                }):Play();
                Debris:AddItem(u206, GameSpeed.Impact(0.3) + 0.2);
            end;

            for _, v in u207 do
                TweenService:Create(v, v214, {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                }):Play();
                Debris:AddItem(v, GameSpeed.Impact(0.3) + 0.2);
            end;
        end);
    end);
    local math_max_ret = math.max(p183 + 0.1, p184 - 0.12);
    local StormBlink = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormBlink");

    if StormBlink and (v187 and v187.Parent) then
        u179:PlayOnBeat(StormBlink, v187, math_max_ret or 0);
    end;

    local v215 = math_max_ret + 0.12;
    local StormBlink2 = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormBlink");

    if StormBlink2 and (v187 and v187.Parent) then
        local v216 = StormBlink2:Clone();
        v216.Volume = v216.Volume * 0.8;
        v216.PlaybackSpeed = v216.PlaybackSpeed * 1.08;
        u179:PlayOnBeat(v216, v187, v215 or 0);
    end;

    GameSpeed.Delay(math_max_ret - 0.05, function() -- Line: 517
        -- upvalues: u180 (copy), u179 (copy), Color3_fromRGB_ret3 (ref)
        if u180.Parent then
            u179:Afterimage(u180, Color3_fromRGB_ret3);
        end;
    end);
    GameSpeed.Delay(math_max_ret, function() -- Line: 522
        -- upvalues: u180 (copy), u179 (copy), Color3_fromRGB_ret3 (ref), piece (ref), u186 (copy), GameSpeed (ref), bolt (ref), flash (ref), crackle (ref)
        if not u180.Parent then
            return;
        end;

        u179:Afterimage(u180, Color3_fromRGB_ret3);
        local u217 = u180;

        if u217 then
            u217 = u217:FindFirstChild("Torso") or u217:FindFirstChild("UpperTorso") or (u217:FindFirstChild("HumanoidRootPart") or u217.PrimaryPart);
        end;

        if u217 then
            u217 = u217.Position;
        end;

        piece("Burst", u217, 0.14, u186);
        GameSpeed.Delay(0.12, function() -- Line: 527
            -- upvalues: u180 (ref), u179 (ref), Color3_fromRGB_ret3 (ref), bolt (ref), u217 (copy), flash (ref), piece (ref), u186 (ref), crackle (ref)
            if not u180.Parent then
                return;
            end;

            local v218 = u180;

            if v218 then
                v218 = v218:FindFirstChild("Torso") or v218:FindFirstChild("UpperTorso") or (v218:FindFirstChild("HumanoidRootPart") or v218.PrimaryPart);
            end;

            if v218 then
                v218 = v218.Position;
            end;

            u179:Afterimage(u180, Color3_fromRGB_ret3);
            bolt(u217, v218, 0.35, 0.18, 0.8);
            flash(v218, 1.8, 0.14);
            piece("Burst", v218, 0.16, u186);
            crackle(u180, 8, 2.4, 0.08);
        end);
        GameSpeed.Delay(0.18, function() -- Line: 536
            -- upvalues: u180 (ref), u179 (ref), Color3_fromRGB_ret3 (ref)
            if u180.Parent then
                u179:Afterimage(u180, Color3_fromRGB_ret3);
            end;
        end);
    end);
end;

local u219 = {};
local u220 = {};

function v3.SlingerVolley(u221, u222, p223, p224, p225) -- Line: 547
    -- upvalues: u220 (copy), GameSpeed (copy), Color3_fromRGB_ret3 (copy), bolt (copy), piece (copy), crackle (copy), ReplicatedStorage (copy)
    local u226 = {};
    u220[u222] = u226;
    local u227 = {
        spex = true,
        Flashhhh = true,
        ["4g"] = true
    };
    local u228;

    if u222 then
        u228 = u222:FindFirstChild("HumanoidRootPart");

        if not u228 then
            if u222 then
                u228 = u222:FindFirstChild("Torso") or u222:FindFirstChild("UpperTorso") or (u222:FindFirstChild("HumanoidRootPart") or u222.PrimaryPart);
            else
                u228 = u222;
            end;
        end;
    else
        u228 = u222;
    end;

    local u229;

    if u222 then
        u229 = u222:FindFirstChild("Torso") or u222:FindFirstChild("UpperTorso") or (u222:FindFirstChild("HumanoidRootPart") or u222.PrimaryPart);
    else
        u229 = u222;
    end;

    if u229 then
        u229 = u229.Position;
    end;

    for i = 1, p224 do
        GameSpeed.Delay((i - 1) * p225, function() -- Line: 554
            -- upvalues: u220 (ref), u222 (copy), u226 (copy), u221 (copy), Color3_fromRGB_ret3 (ref), u229 (ref), i (copy), bolt (ref), piece (ref), u227 (copy), crackle (ref), u228 (copy), ReplicatedStorage (ref)
            if u220[u222] ~= u226 or not u222.Parent then
                return;
            end;

            u221:Afterimage(u222, Color3_fromRGB_ret3);
            local v230 = u222;

            if v230 then
                v230 = v230:FindFirstChild("Torso") or v230:FindFirstChild("UpperTorso") or (v230:FindFirstChild("HumanoidRootPart") or v230.PrimaryPart);
            end;

            if v230 then
                v230 = v230.Position;
            end;

            if u229 and (v230 and i % 2 == 0) then
                bolt(u229, v230, 0.22, 0.12, 0.5);
            end;

            u229 = v230;
            piece("Burst", v230, 0.1, u227);
            crackle(u222, 2, 1.8, 0.05);

            if i % 3 == 1 then
                local v231 = u221;
                local v232 = u228;
                local StormBlink = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("StormBlink");

                if StormBlink and v232 then
                    if not v232.Parent then
                        return;
                    end;

                    local v233 = StormBlink:Clone();
                    v233.Volume = v233.Volume * 0.5;
                    v233.PlaybackSpeed = v233.PlaybackSpeed * 1.1;
                    v231:PlayOnBeat(v233, v232, 0);
                end;
            end;
        end);
        local _ = i;
    end;
end;

function v3.SlingerVolleyEnd(p234, p235) -- Line: 571
    -- upvalues: u220 (copy), Color3_fromRGB_ret3 (copy), piece (copy)
    u220[p235] = nil;

    if not p235.Parent then
        return;
    end;

    p234:Afterimage(p235, Color3_fromRGB_ret3);

    if p235 then
        p235 = p235:FindFirstChild("Torso") or p235:FindFirstChild("UpperTorso") or (p235:FindFirstChild("HumanoidRootPart") or p235.PrimaryPart);
    end;

    if p235 then
        p235 = p235.Position;
    end;

    piece("Burst", p235, 0.12, {
        spex = true,
        Flashhhh = true
    });
end;

local function auraEmitter(p236, p237) -- Line: 578
    -- upvalues: ReplicatedStorage (copy)
    local v238 = ReplicatedStorage.Storage.FX:FindFirstChild("Storm") and ReplicatedStorage.Storage.FX:FindFirstChild("Storm").Burst:FindFirstChild(p236, true);

    if not v238 then
        return nil;
    end;

    local v239 = v238:Clone();
    v239.Enabled = true;
    v239.Parent = p237;

    return v239;
end;

local function startStormAura(p240) -- Line: 587
    -- upvalues: ReplicatedStorage (copy), Color3_fromRGB_ret (copy)
    local v241;

    if p240 then
        v241 = p240:FindFirstChild("HumanoidRootPart");
    else
        v241 = p240;
    end;

    if not v241 then
        if p240 then
            v241 = p240:FindFirstChild("Torso") or p240:FindFirstChild("UpperTorso") or (p240:FindFirstChild("HumanoidRootPart") or p240.PrimaryPart);
        else
            v241 = p240;
        end;
    end;

    local v242;

    if v241 then
        v242 = v241.Position - Vector3.new(0, v241.Size.Y / 2 + 2, 0);
    else
        v242 = nil;
    end;

    local Part = Instance.new("Part");
    Part.Name = "StormHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(v242 or Vector3.new(0, 0, 0));
    local StormslingerFX = workspace:FindFirstChild("StormslingerFX");

    if not StormslingerFX then
        StormslingerFX = Instance.new("Folder");
        StormslingerFX.Name = "StormslingerFX";
        StormslingerFX.Archivable = false;
        StormslingerFX.Parent = workspace;
    end;

    Part.Parent = StormslingerFX;
    Part.Size = Vector3.new(4, 0.2, 4);

    if p240 then
        p240 = p240:FindFirstChild("Torso") or p240:FindFirstChild("UpperTorso") or (p240:FindFirstChild("HumanoidRootPart") or p240.PrimaryPart);
    end;

    if p240 then
        p240 = p240.Position;
    end;

    local Part2 = Instance.new("Part");
    Part2.Name = "StormHost";
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.Transparency = 1;
    Part2.Size = Vector3.new(0.2, 0.2, 0.2);
    Part2.CFrame = CFrame.new(p240 or Vector3.new(0, 0, 0));
    local StormslingerFX2 = workspace:FindFirstChild("StormslingerFX");

    if not StormslingerFX2 then
        StormslingerFX2 = Instance.new("Folder");
        StormslingerFX2.Name = "StormslingerFX";
        StormslingerFX2.Archivable = false;
        StormslingerFX2.Parent = workspace;
    end;

    Part2.Parent = StormslingerFX2;
    Part2.Size = Vector3.new(2, 2, 2);
    local v243 = ReplicatedStorage.Storage.FX:FindFirstChild("Storm") and ReplicatedStorage.Storage.FX:FindFirstChild("Storm").Burst:FindFirstChild("lightningstuffs", true);
    local v244;

    if v243 then
        v244 = v243:Clone();
        v244.Enabled = true;
        v244.Parent = Part;
    else
        v244 = nil;
    end;

    local v245 = ReplicatedStorage.Storage.FX:FindFirstChild("Storm") and ReplicatedStorage.Storage.FX:FindFirstChild("Storm").Burst:FindFirstChild("spex", true);
    local v246;

    if v245 then
        v246 = v245:Clone();
        v246.Enabled = true;
        v246.Parent = Part;
    else
        v246 = nil;
    end;

    for _, v in { v244, v246 } do
        if v then
            local Volume = Enum.ParticleEmitterShapeStyle.Volume;
            v.Shape = Enum.ParticleEmitterShape.Box;
            v.ShapeStyle = Volume;
            v.EmissionDirection = Enum.NormalId.Top;
            v.SpreadAngle = Vector2.new(8, 8);
            v.Acceleration = Vector3.new(0, 0, 0);
            v.Drag = 0;
            v.LockedToPart = false;
        end;
    end;

    if v244 then
        v244.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.6), NumberSequenceKeypoint.new(1, 0.5) });
        local NumberRange_new_ret = NumberRange.new(0.35, 0.6);
        local NumberRange_new_ret2 = NumberRange.new(5, 8);
        v244.Lifetime = NumberRange_new_ret;
        v244.Speed = NumberRange_new_ret2;
        v244.Rate = 40;
    end;

    if v246 then
        v246.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 0) });
        local NumberRange_new_ret = NumberRange.new(0.5, 0.9);
        local NumberRange_new_ret2 = NumberRange.new(6, 10);
        v246.Lifetime = NumberRange_new_ret;
        v246.Speed = NumberRange_new_ret2;
        v246.Rate = 40;
    end;

    local v247 = ReplicatedStorage.Storage.FX:FindFirstChild("Storm") and ReplicatedStorage.Storage.FX:FindFirstChild("Storm").Burst:FindFirstChild("gow", true);
    local v248;

    if v247 then
        v248 = v247:Clone();
        v248.Enabled = true;
        v248.Parent = Part2;
    else
        v248 = nil;
    end;

    if v248 then
        local Box = Enum.ParticleEmitterShape.Box;
        local NumberRange_new_ret = NumberRange.new(0);
        v248.Shape = Box;
        v248.Speed = NumberRange_new_ret;
        v248.Acceleration = Vector3.new(0, 0, 0);
        v248.Drag = 0;
        v248.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 6), NumberSequenceKeypoint.new(1, 7.5) });
        v248.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.8), NumberSequenceKeypoint.new(1, 1) });
        v248.Lifetime = NumberRange.new(0.5, 0.8);
        v248.Rate = 8;
        v248.LockedToPart = true;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 11;
    PointLight.Brightness = 1;
    PointLight.Parent = Part2;

    return {
        Angle = 0,
        Next = 0,
        NextFork = 0,
        NextBridge = 0,
        Base = Part,
        Core = Part2,
        Emitters = { v244, v246, v248 },
        Glow = PointLight
    };
end;

local function stopStormAura(p249) -- Line: 625
    -- upvalues: u219 (copy), Debris (copy)
    local v250 = u219[p249];

    if not v250 then
        return;
    end;

    u219[p249] = nil;

    for _, v in v250.Emitters do
        if v then
            v.Enabled = false;
        end;
    end;

    v250.Glow:Destroy();
    Debris:AddItem(v250.Base, 1);
    Debris:AddItem(v250.Core, 1);
end;

local function stepStormAura(p251, p252) -- Line: 637
    -- upvalues: u219 (copy), GameSpeed (copy), bolt (copy), u1 (copy)
    local v253 = u219[p251];
    local v254;

    if p251 then
        v254 = p251:FindFirstChild("HumanoidRootPart");
    else
        v254 = p251;
    end;

    if not v254 then
        if p251 then
            v254 = p251:FindFirstChild("Torso") or p251:FindFirstChild("UpperTorso") or (p251:FindFirstChild("HumanoidRootPart") or p251.PrimaryPart);
        else
            v254 = p251;
        end;
    end;

    local v255;

    if v254 then
        v255 = v254.Position - Vector3.new(0, v254.Size.Y / 2 + 2, 0);
    else
        v255 = nil;
    end;

    local v256;

    if p251 then
        v256 = p251:FindFirstChild("Torso") or p251:FindFirstChild("UpperTorso") or (p251:FindFirstChild("HumanoidRootPart") or p251.PrimaryPart);
    else
        v256 = p251;
    end;

    if v256 then
        v256 = v256.Position;
    end;

    if not (v255 and v256) then
        return;
    end;

    v253.Base.CFrame = CFrame.new(v255 + Vector3.new(0, 0.2, 0));
    v253.Core.CFrame = CFrame.new(v256);
    local v257 = GameSpeed.Get();

    for _, v in v253.Emitters do
        if v then
            v.TimeScale = math.min(1, v257);
        end;
    end;

    v253.Glow.Brightness = math.max(1, v253.Glow.Brightness * 0.9);

    if p252 < v253.Next then
        return;
    end;

    v253.Next = p252 + 0.07142857142857142 / v257;
    v253.Angle = v253.Angle + 0.55;

    for i = 0, 1 do
        local v258 = v253.Angle + i * 3.141592653589793;
        local math_cos_ret = math.cos(v258);
        local math_sin_ret = math.sin(v258);
        local v259 = v255 + Vector3.new(math_cos_ret, 0, math_sin_ret) * 3.2;
        local math_cos_ret2 = math.cos(v258 + 0.8);
        local math_sin_ret2 = math.sin(v258 + 0.8);
        bolt(v259, v255 + Vector3.new(math_cos_ret2, 0, math_sin_ret2) * 3.2, 0.1, 0.4, 0.45);
        local _ = i;
    end;

    for i = 1, 3 do
        local v260 = math.random() * 3.141592653589793 * 2;
        local v261 = math.random() * 5 - 2.6;
        local v262 = v260 + (math.random() - 0.5) * 1.6;
        local v263 = v261 + 0.8 + math.random() * 1.4;
        local math_cos_ret = math.cos(v260);
        local math_sin_ret = math.sin(v260);
        local v264 = v256 + Vector3.new(math_cos_ret, 0, math_sin_ret) * (1.7 + math.random() * 0.4) + Vector3.new(0, 1, 0) * v261;
        local math_cos_ret2 = math.cos(v262);
        local math_sin_ret2 = math.sin(v262);
        bolt(v264, v256 + Vector3.new(math_cos_ret2, 0, math_sin_ret2) * (1.7 + math.random() * 0.4) + Vector3.new(0, 1, 0) * v263, 0.1, 0.45, 0.35);
        local _ = i;
    end;

    if v253.NextFork <= p252 then
        v253.NextFork = p252 + (0.2 + math.random() * 0.2) / v257;
        local v265 = math.random() * 3.141592653589793 * 2;
        local v266 = {};

        for _, v in { "Torso", "Right Arm", "Left Arm" } do
            local v267 = p251:FindFirstChild(v);

            if v267 then
                table.insert(v266, v267);
            end;
        end;

        local v268 = v266[math.random(1, (math.max(#v266, 1)))];

        if v268 then
            local math_cos_ret = math.cos(v265);
            local math_sin_ret = math.sin(v265);
            bolt(v255 + Vector3.new(math_cos_ret, 0, math_sin_ret) * 3.2, v268.Position, 0.12, 0.25, 0.7);
            v253.Glow.Brightness = 2.4;
        end;
    end;

    if v253.NextBridge <= p252 then
        v253.NextBridge = p252 + 0.25 / v257;
        local v269;

        if p251 then
            v269 = p251:FindFirstChild(p251:GetAttribute("Weapon") or "Twin Flintlocks");
        else
            v269 = p251;
        end;

        if v269 then
            v269 = v269:FindFirstChild(u1.Main or "FlintlockRBore");
        end;

        if p251 then
            p251 = p251:FindFirstChild(p251:GetAttribute("Weapon") or "Twin Flintlocks");
        end;

        if p251 then
            p251 = p251:FindFirstChild(u1.Off or "FlintlockRBore");
        end;

        if v269 and p251 then
            bolt(v269.Position, p251.Position, 0.07, 0.3, 0.3);
        end;
    end;
end;

function v3.SlingerWatch(p270) -- Line: 683
    -- upvalues: RunService (copy), u5 (copy), fadeLoop (copy), u219 (copy), stopStormAura (copy), setAura (copy), startStormAura (copy), stepStormAura (copy), GameSpeed (copy), crackle (copy), gunArcs (copy)
    local u271 = {};
    local u272 = {};
    RunService.Heartbeat:Connect(function() -- Line: 685
        -- upvalues: u5 (ref), fadeLoop (ref), u219 (ref), stopStormAura (ref), setAura (ref), startStormAura (ref), stepStormAura (ref), u271 (copy), GameSpeed (ref), crackle (ref), u272 (copy), gunArcs (ref)
        local os_clock_ret = os.clock();

        for i in u5 do
            if not i.Parent then
                local v273 = u5[i];

                if v273 then
                    u5[i] = nil;
                    fadeLoop(v273.Sound, 0, 0.8, true);
                end;
            end;
        end;

        for i in u219 do
            if not i.Parent then
                stopStormAura(i);
            end;
        end;

        local v274 = {};

        for _, v in { "Players", "Enemies" } do
            local v275 = workspace:FindFirstChild(v);

            for _, v2 in v275 and v275:GetChildren() or {} do
                table.insert(v274, v2);
            end;
        end;

        for _, v in v274 do
            local v276 = v:GetAttribute("Discharge") or 0;
            local Attribute = v:GetAttribute("Stormcalled");
            local Attribute2 = v:GetAttribute("Charged");
            setAura(v, Attribute and "Storm" or (Attribute2 and "Charged" or nil));

            if Attribute and not u219[v] then
                u219[v] = startStormAura(v);
            elseif not Attribute and u219[v] then
                stopStormAura(v);
            end;

            if u219[v] then
                stepStormAura(v, os_clock_ret);
            end;

            if Attribute2 and (u271[v] or 0) <= os_clock_ret then
                u271[v] = os_clock_ret + 0.25 / GameSpeed.Get();
                crackle(v, 1, 1.4, 0.05);
            end;

            if v276 > 0 and (u272[v] or 0) <= os_clock_ret then
                u272[v] = os_clock_ret + (0.9 - v276 * 0.13) / GameSpeed.Get();
                gunArcs(v);

                if v276 >= 3 then
                    crackle(v, v276 >= 5 and 2 or 1, 1.2, 0.05);
                end;
            end;
        end;
    end);
end;

return v3;
-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local FX = game.ReplicatedStorage.Storage.FX;
local Staging = require(game.ReplicatedStorage.Classes.Staging);
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(230, 40, 40);
local u1 = {
    Quick = {
        Nock = 0.16,
        Width = 0.32,
        Scale = 1,
        Trail = Color3.fromRGB(226, 230, 238)
    },
    Aimed = {
        Nock = 0.3,
        Width = 0.5,
        Scale = 1.35,
        Glint = 0.95,
        Trail = Color3.fromRGB(240, 242, 248)
    },
    Leap = {
        Nock = 0.3,
        Width = 0.34,
        Scale = 1,
        TakeOff = 0.12,
        Land = 0.78,
        Trail = Color3.fromRGB(226, 230, 238)
    }
};
local u2 = { 1.75, 3.42, 5.28 };
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 206, 128);
local Color3_fromRGB_ret3 = Color3.fromRGB(206, 224, 238);
local Color3_fromRGB_ret4 = Color3.fromRGB(150, 170, 205);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 226, 180);
local Color3_fromRGB_ret6 = Color3.fromRGB(236, 242, 255);
local Color3_fromRGB_ret7 = Color3.fromRGB(240, 244, 255);
local u3 = {
    QuickShot = {
        Draw = 0.1,
        DrawGain = 0.85,
        Scale = 1,
        Arc = 0.2,
        Width = 0.36,
        Quiver = 1.13,
        Hand = 2.05
    },
    AimedShot = {
        Draw = 0.35,
        DrawGain = 1,
        Scale = 1.45,
        Arc = 0.05,
        Width = 0.7,
        Heavy = true,
        Warm = true,
        Strands = 0.45,
        TrailLife = 0.22,
        Impact = 1.6,
        Gather = 1,
        GatherFor = 1.15,
        Glint = 1.9,
        Quiver = 2.8,
        Hand = 3
    },
    FallBack = {
        Scale = 1.15,
        Arc = 0.1,
        Width = 0.36,
        TakeOff = 1.08,
        Land = 2.43,
        Quiver = 2.75,
        Hand = 2.85,
        Ghosts = { 1.16, 1.3, 1.46, 1.64 }
    }
};
local u4 = {};
local u5 = {};
local u6 = {
    [2] = "rbxassetid://121934091197657",
    [3] = "rbxassetid://104932472555300",
    [4] = "rbxassetid://120093666053633",
    [5] = "rbxassetid://102266864927607",
    [6] = "rbxassetid://115430880141026",
    [7] = "rbxassetid://113252181910643",
    [8] = "rbxassetid://82779565533252"
};
local u7 = {
    Size = 5.3,
    Drop = 0.8,
    Forward = 2.2,
    Spin = 14,
    SpinFull = 30,
    Tight = 0.86,
    Snap = 0.72,
    Brightness = 1.7,
    Ghost = 0.84,
    FadeWait = 0.15,
    GhostColour = Color3.new(0.55, 0.3, 0.3)
};
local u8 = {};
local u9 = nil;
local u10 = setmetatable({}, {
    __mode = "k"
});
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 120, 110);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 214, 206);
local Color3_fromRGB_ret10 = Color3.fromRGB(232, 240, 246);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 140, 128);
local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret3), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 252, 244)), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret8) });
local ColorSequence_new_ret2 = ColorSequence.new(Color3_fromRGB_ret9, Color3_fromRGB_ret);
local ColorSequence_new_ret3 = ColorSequence.new(Color3.fromRGB(255, 252, 244), Color3_fromRGB_ret);
local u11 = {
    Pull = 0.2,
    PullFor = 0.62,
    Lift = 0.62,
    LiftFor = 0.75,
    TakeOff = 0.86,
    Draw = 1.42,
    Flash = 1.5,
    FlashFor = 0.2,
    Gather = 1.6,
    GatherFor = 0.93,
    Eye = 2.28,
    Settle = 3,
    SettleFor = 0.95,
    Quiver = 3.9,
    Hand = 4,
    EyePoint = Vector3.new(0.21, 0.1, -0.6),
    Tilt = 12,
    Ghosts = { 0.92, 1, 1.08, 1.17, 1.27 },
    Recoil = { 0.07, 0.19, 0.31 },
    Pinches = { 0.12, 0.42, 0.72 },
    Focus = { Vector3.new(-0.241, 25.023, 2.695), Vector3.new(-1.779, 15.953, -5.732), Vector3.new(-1.897, 22.232, 0.122) },
    Frame = {
        Left = -0.75,
        Right = 0.9,
        Bottom = -0.55,
        Top = 0.84
    }
};
local v12 = {};

local function holder(p13) -- Line: 67
    -- upvalues: FX (copy)
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild(p13);
    end;

    return Ranger;
end;

local function ignoreFolder() -- Line: 72
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function move(p14) -- Line: 76
    -- upvalues: FX (copy)
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("Moves");
    end;

    if Ranger then
        Ranger = Ranger:FindFirstChild(p14, true);
    end;

    return Ranger;
end;

local function scaled(p15, p16) -- Line: 82
    local v17 = {};

    for _, v in ipairs(p15.Keypoints) do
        table.insert(v17, NumberSequenceKeypoint.new(v.Time, v.Value * p16, v.Envelope * p16));
    end;

    return NumberSequence.new(v17);
end;

local function flat(p18) -- Line: 90
    local Vector3_new_ret = Vector3.new(p18.X, 0, p18.Z);

    return Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or nil;
end;

local function lookAlong(p19, p20) -- Line: 95
    local v21 = math.abs(p20.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);

    return CFrame.lookAt(p19, p19 + p20, v21);
end;

local function arrowSpan(p22, p23) -- Line: 100
    -- upvalues: u4 (copy)
    local v24 = u4[p22];

    if not v24 then
        local BoundingBox, v25 = p23:GetBoundingBox();
        v24 = {
            Tip = v25.Z / 2 - p23:GetPivot():PointToObjectSpace(BoundingBox.Position).Z,
            Length = v25.Z
        };
        u4[p22] = v24;
    end;

    return v24;
end;

local function scaleEmitters(p26, p27) -- Line: 110
    if not p27 or p27 == 1 then
        return;
    end;

    for _, descendant in ipairs(p26:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v28 = {};

            for _, v in ipairs(descendant.Size.Keypoints) do
                table.insert(v28, NumberSequenceKeypoint.new(v.Time, v.Value * p27, v.Envelope * p27));
            end;

            descendant.Size = NumberSequence.new(v28);
        end;
    end;
end;

local function nockFrame(p29) -- Line: 123
    local Parent = p29.Parent;

    if Parent:IsA("Bone") then
        return Parent.TransformedWorldCFrame;
    end;

    return Parent.CFrame;
end;

local function restPoint(p30, p31) -- Line: 131
    local Parent = p31.Parent;

    if p30 then
        p30 = p30:FindFirstChild("Torso");
    end;

    if not (Parent and (Parent:IsA("BasePart") and p30)) then
        return p31.WorldPosition;
    end;

    local Position = p31.Position;
    local Z = Parent.CFrame:VectorToObjectSpace(p30.CFrame.UpVector).Z;

    if Position.Z ~= 0 and Position.Z > 0 ~= (Z > 0) then
        Position = Vector3.new(Position.X, Position.Y, -Position.Z);
    end;

    return Parent.CFrame:PointToWorldSpace(Position);
end;

local function bowParts(p32) -- Line: 145
    for _, child in ipairs(p32:GetChildren()) do
        local v33 = child:IsA("Model") and child:FindFirstChild("Off");
        local v34;

        if v33 then
            v34 = v33:FindFirstChild("StringNock", true);
        else
            v34 = v33;
        end;

        if v34 then
            return v33, v34, v33:FindFirstChild("ArrowRest");
        end;
    end;

    return nil;
end;

local function shadeNocked(p35, p36) -- Line: 156
    local math_clamp_ret = math.clamp(p36, 0, 1);

    if p35.Shown == math_clamp_ret then
        return;
    end;

    p35.Shown = math_clamp_ret;

    for _, v in ipairs(p35.Parts) do
        v.LocalTransparencyModifier = 1 - math_clamp_ret;
    end;
end;

local function trackNocked(p37) -- Line: 165
    -- upvalues: FX (copy), u5 (copy)
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("NockArrow");
    end;

    if not Ranger then
        return nil;
    end;

    local v38 = Ranger:Clone();
    local v39 = {};

    for _, descendant in ipairs(v38:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(v39, descendant);
        end;
    end;

    v38.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v40 = {
        Mode = "None",
        Available = true,
        Alpha = 0,
        Target = 0,
        Rate = 10,
        Lock = 0,
        Arrow = v38,
        Parts = v39,
        Tail = Ranger:GetAttribute("TailOffset") or 2.5
    };
    local math_clamp_ret = math.clamp(0, 0, 1);

    if v40.Shown ~= math_clamp_ret then
        v40.Shown = math_clamp_ret;

        for _, v in ipairs(v40.Parts) do
            v.LocalTransparencyModifier = 1 - math_clamp_ret;
        end;
    end;

    u5[p37] = v40;

    return v40;
end;

local function dropNocked(p41) -- Line: 182
    -- upvalues: u5 (copy)
    local v42 = u5[p41];

    if v42 then
        v42.Arrow:Destroy();
        u5[p41] = nil;
    end;
end;

local function stepNocked(p43, p44, p45) -- Line: 190
    -- upvalues: bowParts (copy), GameSpeed (copy), restPoint (copy)
    if not (p44.Nock and (p44.Nock.Parent and (p44.Rest and p44.Rest.Parent))) then
        local v46, v47, v48 = bowParts(p43);
        p44.Off = v46;
        p44.Nock = v47;
        p44.Rest = v48;
    end;

    local Nock = p44.Nock;
    local Rest = p44.Rest;
    local v49 = p43:FindFirstChild("Right Arm");

    if not (Nock and (Rest and v49)) then
        p44.Mode = "None";
        p44.Alpha = 0;
        local math_clamp_ret = math.clamp(0, 0, 1);

        if p44.Shown == math_clamp_ret then
            return;
        end;

        p44.Shown = math_clamp_ret;

        for _, v in ipairs(p44.Parts) do
            v.LocalTransparencyModifier = 1 - math_clamp_ret;
        end;

        return;
    end;

    local Y = Nock.Transform.Position.Y;
    local Position = Nock.TransformedWorldCFrame.Position;
    local Position2 = (v49.CFrame * CFrame.new(0, -1, 0)).Position;
    local Magnitude = (Position2 - Position).Magnitude;

    if p44.Mode == "String" then
        if Y < 0.6 then
            p44.Mode = "None";
            p44.Available = false;
            p44.Target = 0;

            if Magnitude > 1 then
                p44.Alpha = 0;
            else
                p44.Rate = 8;
            end;
        end;
    elseif p44.Available and (Y > 0.6 and Magnitude < 0.7) then
        p44.Mode = "String";
        p44.InHand = false;
        p44.Target = 1;
        p44.Rate = 10;
    elseif p44.Available and p44.InHand then
        p44.Mode = "Hand";
        p44.Target = 1;
        p44.Rate = 10;
    elseif p44.Available or (Y <= 1.2 or (Magnitude >= 0.5 or GameSpeed.Clock() <= p44.Lock)) then
        if p44.Mode == "Hand" then
            p44.Mode = "None";
            p44.Target = 0;
        end;
    else
        p44.Available = true;
        p44.Mode = "String";
        p44.Target = 1;
        p44.Rate = 12;
    end;

    if p44.Alpha ~= p44.Target then
        local v50 = p45 * GameSpeed.Get() * p44.Rate;

        if p44.Alpha < p44.Target then
            p44.Alpha = math.min(p44.Target, p44.Alpha + v50);
        else
            p44.Alpha = math.max(p44.Target, p44.Alpha - v50);
        end;
    end;

    if p44.Mode ~= "None" then
        local v51 = p44.Mode == "String" and Position and Position or Position2;
        local v52 = restPoint(p43, Rest) - v51;

        if v52.Magnitude > 0.05 then
            local Unit = v52.Unit;
            p44.Arrow:PivotTo(CFrame.lookAt(v51 + Unit * p44.Tail, v51 + Unit * (p44.Tail + 1)));
        end;
    end;

    local math_clamp_ret = math.clamp(p44.Alpha, 0, 1);

    if p44.Shown == math_clamp_ret then
        return;
    end;

    p44.Shown = math_clamp_ret;

    for _, v in ipairs(p44.Parts) do
        v.LocalTransparencyModifier = 1 - math_clamp_ret;
    end;
end;

task.spawn(function() -- Line: 254
    -- upvalues: RunService (copy), u5 (copy), stepNocked (copy), bowParts (copy), trackNocked (copy)
    local Players = game:GetService("Players");
    RunService.Heartbeat:Connect(function(p53) -- Line: 256
        -- upvalues: u5 (ref), stepNocked (ref)
        for i, v in pairs(u5) do
            if i.Parent and v.Arrow.Parent then
                stepNocked(i, v, p53);
            else
                local v54 = u5[i];

                if v54 then
                    v54.Arrow:Destroy();
                    u5[i] = nil;
                end;
            end;
        end;
    end);

    while true do
        for _, v in ipairs(Players:GetPlayers()) do
            local Character = v.Character;

            if Character and (Character.Parent and (not u5[Character] and bowParts(Character))) then
                trackNocked(Character);
            end;
        end;

        for i in pairs(u5) do
            if not bowParts(i) then
                local v55 = u5[i];

                if v55 then
                    v55.Arrow:Destroy();
                    u5[i] = nil;
                end;
            end;
        end;

        task.wait(0.5);
    end;
end);

function v12.Bow(p56, p57) -- Line: 281
    if not p57 then
        return nil;
    end;

    for _, child in ipairs(p57:GetChildren()) do
        local v58 = child:IsA("Model") and child:FindFirstChild("Off");
        local v59;

        if v58 then
            v59 = v58:FindFirstChild("StringNock", true);
        else
            v59 = v58;
        end;

        if v59 then
            return child, v58, v59;
        end;
    end;

    return nil;
end;

function v12.BowRest(p60, p61) -- Line: 293
    -- upvalues: restPoint (copy)
    local _, v62 = p60:Bow(p61);

    if v62 then
        v62 = v62:FindFirstChild("ArrowRest");
    end;

    if v62 then
        return restPoint(p61, v62);
    end;

    if p61 then
        p61 = p61:FindFirstChild("Left Arm");
    end;

    return p61 and (p61.CFrame * CFrame.new(0, -1, 0)).Position or nil;
end;

function v12.DrawHand(p63, p64) -- Line: 303
    if p64 then
        p64 = p64:FindFirstChild("Right Arm");
    end;

    return p64 and (p64.CFrame * CFrame.new(0, -1.05, 0)).Position or nil;
end;

function v12.RangerAt(p65, p66, p67, p68) -- Line: 308
    -- upvalues: FX (copy), scaleEmitters (copy)
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild(p66);
    end;

    if not Ranger then
        return nil;
    end;

    local v69 = p65:PlaceEffect(Ranger, workspace.Terrain, p67 * Ranger.CFrame);
    scaleEmitters(v69, p68);
    p65:TriggerEmitters(v69);

    return v69;
end;

function v12.TakeNocked(p70, p71) -- Line: 317
    -- upvalues: u5 (copy), GameSpeed (copy)
    local v72 = u5[p71];

    if not v72 then
        return nil;
    end;

    local v73;

    if v72.Mode == "String" and v72.Alpha > 0.5 then
        v73 = v72.Arrow:GetPivot() or nil;
    else
        v73 = nil;
    end;

    v72.Mode = "None";
    v72.Available = false;
    v72.InHand = false;
    v72.Alpha = 0;
    v72.Target = 0;
    v72.Lock = GameSpeed.Clock() + 0.6;
    local math_clamp_ret = math.clamp(0, 0, 1);

    if v72.Shown == math_clamp_ret then
        return v73;
    end;

    v72.Shown = math_clamp_ret;

    for _, v in ipairs(v72.Parts) do
        v.LocalTransparencyModifier = 1 - math_clamp_ret;
    end;

    return v73;
end;

function v12.ArrowToHand(p74, u75, p76) -- Line: 331
    -- upvalues: GameSpeed (copy), u5 (copy)
    GameSpeed.Delay(p76 or 0, function() -- Line: 332
        -- upvalues: u5 (ref), u75 (copy)
        local v77 = u5[u75];

        if v77 and not v77.Available then
            v77.Available = true;
            v77.InHand = true;
        end;
    end);
end;

function v12.ArrowClone(p78, p79, p80) -- Line: 341
    -- upvalues: FX (copy)
    local v81 = p80 or "ArrowModel";
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild(v81);
    end;

    if not Ranger then
        return nil;
    end;

    local v82 = Ranger:Clone();

    if p79 then
        for _, descendant in ipairs(v82:GetDescendants()) do
            if descendant:IsA("BasePart") and string.find(descendant.Name, "Head") then
                descendant.Material = Enum.Material.Neon;
                descendant.Color = p79;
            end;
        end;
    end;

    v82.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return v82;
end;

function v12.DrawString(u83, u84, u85, u86) -- Line: 357
    -- upvalues: GameSpeed (copy), RunService (copy)
    local _, _, u87 = u83:Bow(u84);

    if not u87 then
        return;
    end;

    local Attribute = u87:GetAttribute("RestPosition");

    if not Attribute then
        Attribute = u87.Position;
        u87:SetAttribute("RestPosition", Attribute);
    end;

    local u88 = (u87:GetAttribute("DrawToken") or 0) + 1;
    u87:SetAttribute("DrawToken", u88);
    GameSpeed.Delay(u85, function() -- Line: 367
        -- upvalues: GameSpeed (ref), u86 (copy), u85 (copy), RunService (ref), u87 (copy), u88 (copy), Attribute (ref), u83 (copy), u84 (copy)
        local u89 = GameSpeed.Clock();
        local u90 = u86 - u85;
        local u91 = nil;
        local u92 = nil;
        local u93 = nil;
        u93 = RunService.Heartbeat:Connect(function() -- Line: 372
            -- upvalues: u87 (ref), u88 (ref), u93 (ref), Attribute (ref), GameSpeed (ref), u89 (copy), u90 (copy), u83 (ref), u84 (ref), u92 (ref), u91 (ref)
            if not u87.Parent or u87:GetAttribute("DrawToken") ~= u88 then
                u93:Disconnect();

                return;
            end;

            if u87:IsA("Bone") and u87.Transform ~= CFrame.identity then
                u87.Position = Attribute;
                u93:Disconnect();

                return;
            end;

            local v94 = GameSpeed.Clock() - u89;

            if v94 < u90 then
                local v95 = u83:DrawHand(u84);

                if v95 then
                    local math_clamp_ret = math.clamp(v94 / 0.12, 0, 1);
                    local Parent = u87.Parent;
                    local v96;

                    if Parent:IsA("Bone") then
                        v96 = Parent.TransformedWorldCFrame;
                    else
                        v96 = Parent.CFrame;
                    end;

                    u87.Position = Attribute:Lerp(v96:PointToObjectSpace(v95), math_clamp_ret);
                    u92 = u87.Position;
                end;
            else
                u91 = u91 or GameSpeed.Clock();
                local v97 = GameSpeed.Clock() - u91;
                u87.Position = Attribute + ((u92 or Attribute) - Attribute) * (math.exp(-v97 * 18) * math.cos(v97 * 70)) * 0.35;

                if v97 > 0.3 then
                    u87.Position = Attribute;
                    u93:Disconnect();
                end;
            end;
        end);
    end);
end;

function v12.HoldArrow(u98, u99, u100, u101, u102) -- Line: 406
    -- upvalues: GameSpeed (copy), RunService (copy)
    GameSpeed.Delay(u100, function() -- Line: 407
        -- upvalues: u98 (copy), u102 (copy), GameSpeed (ref), u101 (copy), u100 (copy), RunService (ref), u99 (copy)
        local u103 = u98:ArrowClone(u102);

        if not u103 then
            return;
        end;

        local u104 = GameSpeed.Clock();
        local u105 = u101 - u100;
        local u106 = nil;
        u106 = RunService.Heartbeat:Connect(function() -- Line: 413
            -- upvalues: u98 (ref), u99 (ref), GameSpeed (ref), u104 (copy), u105 (copy), u106 (ref), u103 (copy)
            local v107 = u98:DrawHand(u99);
            local v108 = u98:BowRest(u99);

            if u105 <= GameSpeed.Clock() - u104 or not (v107 and (v108 and u99.Parent)) then
                u106:Disconnect();
                u103:Destroy();

                return;
            end;

            local v109 = (GameSpeed.Clock() - u104) / 0.12;
            local v110 = v108:Lerp(v107, (math.clamp(v109, 0, 1)));
            local v111 = v108 - v110;
            local Unit = (v111.Magnitude < 0.3 and ((v108 - v107).Magnitude > 0.05 and v108 - v107 or Vector3.new(0, 0, -1)) or v111).Unit;
            u103:PivotTo(CFrame.lookAt(v110 + Unit * 1.05, v110 + Unit * 2.05));
        end);
    end);
end;

function v12.FlyArrow(p112, u113, u114, u115, u116, p117, p118, p119, u120, p121) -- Line: 433
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u122 = p112:ArrowClone(p118, p121);

    if not u122 then
        return;
    end;

    local PrimaryPart = u122.PrimaryPart;
    local v123 = PrimaryPart.Size.Z * 0.28;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(p117 / 2, 0, v123);
    Attachment.Parent = PrimaryPart;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(-p117 / 2, 0, v123);
    Attachment2.Parent = PrimaryPart;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Texture = "rbxassetid://128346896684400";
    Trail.Lifetime = 0.14;
    Trail.FaceCamera = true;
    Trail.LightEmission = 0.7;
    Trail.LightInfluence = 0;
    Trail.Color = ColorSequence.new(Color3.new(1, 1, 1), p119 or Color3.fromRGB(220, 224, 232));
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.5), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new(1, 0.2);
    Trail.Parent = PrimaryPart;

    if p118 then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = p118;
        PointLight.Range = 9;
        PointLight.Brightness = 3;
        PointLight.Parent = PrimaryPart;
    end;

    local u124 = GameSpeed.Clock();
    local u125 = u113;
    local u126 = nil;
    u126 = RunService.Heartbeat:Connect(function() -- Line: 466
        -- upvalues: u114 (copy), GameSpeed (ref), u124 (copy), u115 (copy), u113 (copy), u116 (copy), u125 (ref), u122 (copy), u126 (ref), Trail (copy), u120 (copy)
        local v127 = u114();
        local v128 = (GameSpeed.Clock() - u124) / u115;
        local math_clamp_ret = math.clamp(v128, 0, 1);
        local v129 = u113:Lerp(v127, math_clamp_ret);
        local v130 = math.sin(3.141592653589793 * math_clamp_ret) * u116;
        local v131 = v129 + Vector3.new(0, v130, 0);
        local v132 = v131 - u125;

        if v132.Magnitude < 0.01 then
            v132 = v127 - u113;
        end;

        if v132.Magnitude > 0.001 then
            u122:PivotTo(CFrame.lookAt(v131, v131 + v132));
        end;

        u125 = v131;

        if math_clamp_ret >= 1 then
            u126:Disconnect();
            Trail.Enabled = false;
            local Unit = v132.Unit;
            u122:Destroy();

            if u120 then
                u120(v127, Unit);
            end;
        end;
    end);
end;

function v12.StickArrow(p133, u134, p135, p136, p137, p138) -- Line: 490
    -- upvalues: GameSpeed (copy), RunService (copy)
    if not (u134 and u134.Parent) then
        return;
    end;

    local u139 = p133:ArrowClone(p138);

    if not u139 then
        return;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(p135 - p136 * 0.5, p135 + p136);
    local u140 = u134.CFrame:ToObjectSpace(CFrame_lookAt_ret);
    local u141 = GameSpeed.Clock();
    local u142 = {};
    local u143 = p137 or 0.8;

    for _, descendant in ipairs(u139:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(u142, {
                Part = descendant,
                Base = descendant.Transparency
            });
        end;
    end;

    local u144 = nil;
    u144 = RunService.Heartbeat:Connect(function() -- Line: 506
        -- upvalues: GameSpeed (ref), u141 (copy), u134 (copy), u143 (ref), u144 (ref), u139 (copy), u140 (copy), u142 (copy)
        local v145 = GameSpeed.Clock() - u141;

        if not u134.Parent or u143 < v145 then
            u144:Disconnect();
            u139:Destroy();

            return;
        end;

        u139:PivotTo(u134.CFrame * u140);
        local math_clamp_ret = math.clamp((v145 - u143 + 0.25) / 0.25, 0, 1);

        if math_clamp_ret > 0 then
            for _, v in ipairs(u142) do
                v.Part.Transparency = v.Base + (1 - v.Base) * math_clamp_ret;
            end;
        end;
    end);
end;

function v12.ArrowHit(p146, p147, p148, p149, p150, p151) -- Line: 523
    local v152 = p146:BodyPart(p147);

    if not v152 then
        return;
    end;

    local v153 = p146:RangerAt("ArrowHit", CFrame.lookAt(p148, p148 + p149), p150);

    if v153 then
        p146:AimEffect(v153, p148, p149);
    end;

    p146:StickArrow(v152, p148, p149, 0.8, p151);
end;

function v12.ReleaseAt(p154, p155, p156, p157, p158) -- Line: 533
    local v159 = p154:BowRest(p155);
    local v160 = p154:BodyPart(p156);

    if not (v159 and v160) then
        return;
    end;

    p154:RangerAt(p157, CFrame.lookAt(v159, v160.Position), p158);
end;

function v12.RangerPlace(u161, p162, u163, p164, p165) -- Line: 540
    -- upvalues: FX (copy), scaled (copy)
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("Moves");
    end;

    if Ranger then
        Ranger = Ranger:FindFirstChild(p162, true);
    end;

    if not (Ranger and u163) then
        return nil;
    end;

    local u166 = p164 or 1;
    local u167 = p165 or {};
    local u168 = {};

    local function put(p169, p170) -- Line: 548
        -- upvalues: put (copy), u166 (ref), u163 (copy), u167 (ref), scaled (ref), u161 (copy), u168 (copy)
        local v171 = p169:GetAttribute("Lifetime") or (p170 or 2);

        if p169:IsA("Folder") then
            for _, child in ipairs(p169:GetChildren()) do
                put(child, v171);
            end;

            return;
        end;

        if not (p169:IsA("Attachment") or p169:IsA("BasePart")) then
            return;
        end;

        local v172 = CFrame.new(p169.CFrame.Position * u166) * p169.CFrame.Rotation;
        local v173 = u163 * v172;
        local v174 = p169:Clone();

        if v174:IsA("BasePart") then
            v174.Size = p169.Size * u166;
            v174.CFrame = v173;
            v174.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        else
            v174.Parent = workspace.Terrain;
            v174.WorldCFrame = v173;
        end;

        for _, descendant in ipairs(v174:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local v175 = u167.Set and (u167.Set[descendant.Name] or {}) or {};
                local v176 = u166 * (v175.Size or 1);

                if v176 ~= 1 then
                    descendant.Size = scaled(descendant.Size, v176);
                end;

                if v175.Count then
                    descendant:SetAttribute("EmitCount", v175.Count);
                end;

                if v175.Life then
                    descendant.Lifetime = NumberRange.new(v175.Life);
                end;

                if v175.Colour then
                    descendant.Color = typeof(v175.Colour) == "ColorSequence" and v175.Colour or ColorSequence.new(v175.Colour);
                end;

                if v175.Speed then
                    descendant.Speed = NumberRange.new(v175.Speed[1], v175.Speed[2]);
                end;

                if v175.Spread then
                    descendant.SpreadAngle = Vector2.new(v175.Spread, v175.Spread);
                end;

                if v175.Dir then
                    descendant.EmissionDirection = v175.Dir;
                end;

                if v175.Duration then
                    descendant:SetAttribute("EmitDuration", v175.Duration);
                end;

                if u167.Aim and descendant:GetAttribute("Aim") then
                    descendant.Rotation = NumberRange.new(u161:RangerAim(v173.Position, u167.Aim));
                end;
            end;
        end;

        game.Debris:AddItem(v174, v171);
        u161:TriggerEmitters(v174);
        table.insert(u168, {
            Item = v174,
            Offset = v172
        });
    end;

    put(Ranger);

    return u168;
end;

function v12.RangerFollow(p177, u178, u179, u180) -- Line: 611
    -- upvalues: GameSpeed (copy), RunService (copy)
    if not u178 then
        return;
    end;

    local u181 = GameSpeed.Clock();
    local u182 = nil;
    u182 = RunService.Heartbeat:Connect(function() -- Line: 617
        -- upvalues: GameSpeed (ref), u181 (copy), u179 (copy), u178 (copy), u180 (copy), u182 (ref)
        local v183 = GameSpeed.Clock() - u181;
        local v184 = u179(v183);
        local v185 = false;

        for _, v in ipairs(u178) do
            local Item = v.Item;

            if Item.Parent then
                v185 = true;

                if v184 then
                    if Item:IsA("Attachment") then
                        Item.WorldCFrame = v184 * v.Offset;
                    else
                        Item.CFrame = v184 * v.Offset;
                    end;
                end;
            end;
        end;

        if u180 <= v183 or not v185 then
            u182:Disconnect();
        end;
    end);
end;

function v12.RangerScatter(p186, p187, p188, u189, u190) -- Line: 640
    -- upvalues: GameSpeed (copy), RunService (copy)
    if not p187 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    local u191 = p187:Clone();
    u191.Enabled = false;
    u191.Parent = Attachment;
    local math_floor_ret = math.floor(p188 * u189 + 0.5);
    local math_max_ret = math.max(1, math_floor_ret);
    local u192 = 0;
    local u193 = GameSpeed.Clock();
    local u194 = nil;
    u194 = RunService.Heartbeat:Connect(function() -- Line: 653
        -- upvalues: math_max_ret (copy), GameSpeed (ref), u193 (copy), u189 (copy), u192 (ref), u190 (copy), Attachment (copy), u191 (copy), u194 (ref)
        local v195 = (GameSpeed.Clock() - u193) * u189;
        local v196 = math.floor(v195) + 1;
        local math_min_ret = math.min(math_max_ret, v196);

        while u192 < math_min_ret do
            u192 = u192 + 1;
            local v197 = u190();

            if v197 then
                Attachment.WorldCFrame = v197;
                u191:Emit(1);
            end;
        end;

        if math_max_ret <= u192 then
            u194:Disconnect();
            game.Debris:AddItem(Attachment, u191.Lifetime.Max + 0.3);
        end;
    end);
end;

function v12.RangerCue(u198, p199, u200, p201, u202, p203, u204) -- Line: 670
    -- upvalues: FX (copy), GameSpeed (copy)
    local u205 = FX.Sounds:FindFirstChild(p199);

    if not (u205 and u205:IsA("Sound")) then
        return;
    end;

    local v206 = p203 and (u205:GetAttribute("Lead") or 0) or 0;
    local u207 = GameSpeed.Time(p201 or 0) - v206;
    task.delay(math.max(0, u207), function() -- Line: 677
        -- upvalues: u200 (copy), u204 (copy), u198 (copy), u205 (copy), u202 (copy), u207 (copy)
        local v208 = u200 and (u200.Parent and u200) or u204 and u204.Parent and u204;

        if not v208 then
            return;
        end;

        local v209 = u198:PrepareSound(u205, v208);
        v209.Volume = u205.Volume * (u202 or 1);
        v209.TimePosition = v209.TimePosition + math.max(0, -u207);
        v209:Play();
        game.Debris:AddItem(v209, (math.max(3, v209.TimeLength / v209.PlaybackSpeed + 0.5)));
    end);
end;

function v12.RangerAim(p210, p211, p212) -- Line: 690
    return -p210:ScreenAngle(p211, p211 + p212);
end;

function v12.RangerNock(p213, p214) -- Line: 694
    local _, _, v215 = p213:Bow(p214);

    if v215 then
        return v215:IsA("Bone") and v215.TransformedWorldCFrame.Position or v215.WorldPosition;
    end;

    return nil;
end;

function v12.RangerAimDirection(p216, p217) -- Line: 702
    local v218 = p216:BowRest(p217);
    local v219 = p216:RangerNock(p217);

    if v218 and (v219 and (v218 - v219).Magnitude > 0.05) then
        return (v218 - v219).Unit, v218, v219;
    end;

    if p217 then
        p217 = p217:FindFirstChild("HumanoidRootPart");
    end;

    return p217 and p217.CFrame.LookVector or Vector3.new(0, 0, -1), v218, v219;
end;

function v12.RangerTip(p220, p221) -- Line: 712
    local v222, v223, v224 = p220:RangerAimDirection(p221);
    local v225 = v224 or v223;

    if v225 then
        return v225 + v222 * 5.2, v222;
    end;

    return nil;
end;

function v12.RangerFeet(p226, p227) -- Line: 721
    local v228;

    if p227 then
        v228 = p227:FindFirstChild("HumanoidRootPart");
    else
        v228 = p227;
    end;

    if not v228 then
        return nil;
    end;

    local v229 = p227:FindFirstChild("Torso") or v228;
    local v230 = p226:GroundCFrame(v228, { p227 });

    return Vector3.new(v229.Position.X, v230.Position.Y, v229.Position.Z);
end;

function v12.RangerFlash(p231, p232, p233, p234, p235, p236) -- Line: 731
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p232;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p233;
    PointLight.Range = p234;
    PointLight.Brightness = p235;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p236, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, p236 + 0.3);
end;

function v12.RangerRelease(p237, p238, p239, p240, p241, p242, p243, p244) -- Line: 745
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local v245 = math.abs(p240.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    local CFrame_lookAt_ret = CFrame.lookAt(p239, p239 + p240, v245);

    if p241 then
        p241 = p241 - p239;
    end;

    local v246;

    if p241 and p241.Magnitude > 0.1 then
        v246 = p241.Unit or p240;
    else
        v246 = p240;
    end;

    p237:RangerPlace("ShotRelease", CFrame_lookAt_ret, p242, {
        Aim = v246,
        Set = {
            WindBurst = p243 and {
                Life = 0.5
            } or nil,
            Ring = p243 and {
                Size = 0.7272727272727273
            } or nil,
            Streaks = p243 and {
                Count = 16
            } or nil,
            Glow = p244 and {
                Colour = Color3_fromRGB_ret2
            } or nil
        }
    });

    if p244 then
        p237:RangerPlace("ShotReleaseWarm", CFrame_lookAt_ret, 1);
    end;

    if p243 then
        p237:RangerPlace("ShotReleaseHeavy", CFrame_lookAt_ret, 1, {
            Aim = v246
        });
        local v247 = p237:RangerFeet(p238);
        local Vector3_new_ret = Vector3.new(p240.X, 0, p240.Z);
        local v248 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or nil;

        if v247 and v248 then
            p237:RangerPlace("ShotKick", CFrame.lookAt(v247, v247 + v248), 1);
        end;
    end;
end;

function v12.RangerArrow(p249, u250, p251, u252, u253, u254) -- Line: 768
    -- upvalues: FX (copy), arrowSpan (copy), lookAlong (copy), Color3_fromRGB_ret3 (copy), GameSpeed (copy), RunService (copy)
    local v255 = u253.Model or "NockArrow";
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild(v255);
    end;

    local Ranger2 = FX.Skills:FindFirstChild("Ranger");
    local v256 = Ranger2 and Ranger2:FindFirstChild("Moves");

    if v256 then
        v256 = v256:FindFirstChild("ArrowTrail", true);
    end;

    if not (Ranger and (v256 and p251.Magnitude >= 0.01)) then
        return;
    end;

    local u257 = arrowSpan(v255, Ranger);
    local Unit = p251.Unit;

    if u253.FromTail then
        u250 = u250 + Unit * u257.Length or u250;
    end;

    local function pivotFor(p258, p259) -- Line: 778
        -- upvalues: lookAlong (ref), u257 (copy)
        return lookAlong(p258 - p259 * u257.Tip, p259);
    end;

    local u260 = Ranger:Clone();
    local u261 = {};

    for _, descendant in ipairs(u260:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(u261, descendant);
        end;
    end;

    local v262 = u253.Tint or p249.QuiverTintNow and p249:QuiverTintNow();

    if v262 then
        for _, v in ipairs(u261) do
            if string.find(v.Name, "Head") then
                v.Material = Enum.Material.Neon;
                v.Color = v262;
            end;
        end;
    end;

    u260:PivotTo(pivotFor(u250, Unit));
    u260.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v263 = u260.PrimaryPart or u261[1];
    local v264 = u253.Width or 0.36;
    local u265 = u253.TrailLife or 0.14;
    local Pivot = u260:GetPivot();
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = v263;
    Attachment.WorldPosition = (Pivot * CFrame.new(v264 / 2, 0, -u257.Tip)).Position;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = v263;
    Attachment2.WorldPosition = (Pivot * CFrame.new(-v264 / 2, 0, -u257.Tip)).Position;
    local v266 = v256:Clone();
    v266.Lifetime = u265;
    v266.Attachment0 = Attachment;
    v266.Attachment1 = Attachment2;

    if v262 and not u253.Tint then
        v266.Color = ColorSequence.new(v262);
    end;

    v266.Parent = v263;
    local u267 = {};
    local Strands = u253.Strands;

    if Strands then
        Strands = FX.Skills:FindFirstChild("Ranger");

        if Strands then
            Strands = Strands:FindFirstChild("Moves");
        end;

        if Strands then
            Strands = Strands:FindFirstChild("StrandTrail", true);
        end;
    end;

    if Strands then
        for i = 0, 1 do
            local Attachment3 = Instance.new("Attachment");
            Attachment3.Parent = workspace.Terrain;
            Attachment3.WorldPosition = u250;
            local Attachment4 = Instance.new("Attachment");
            Attachment4.Parent = workspace.Terrain;
            Attachment4.WorldPosition = u250 + Vector3.new(0, 0.16, 0);
            local v268 = Strands:Clone();
            v268.Color = ColorSequence.new(u253.StrandColour or Color3_fromRGB_ret3);
            v268.Attachment0 = Attachment3;
            v268.Attachment1 = Attachment4;
            v268.Parent = Attachment3;
            table.insert(u267, {
                A = Attachment3,
                B = Attachment4,
                Phase = i * 3.141592653589793
            });
            local _ = i;
        end;
    end;

    local math_max_ret = math.max(0.01, u253.Flight or 0.2);
    local u269 = u253.Arc or 0;
    local u270 = u250;
    local u271 = GameSpeed.Clock();
    local u272 = nil;
    u272 = RunService.Heartbeat:Connect(function() -- Line: 840
        -- upvalues: GameSpeed (ref), u271 (copy), math_max_ret (copy), u252 (copy), u270 (ref), u250 (copy), u269 (copy), Unit (ref), u260 (copy), pivotFor (copy), u267 (copy), u253 (copy), u272 (ref), u261 (copy), u265 (copy), u254 (copy)
        local v273 = GameSpeed.Clock() - u271;
        local math_clamp_ret = math.clamp(v273 / math_max_ret, 0, 1);
        local v274 = u250:Lerp(u252() or u270, math_clamp_ret);
        local v275 = math.sin(3.141592653589793 * math_clamp_ret) * u269;
        local v276 = v274 + Vector3.new(0, v275, 0);
        local v277 = v276 - u270;

        if v277.Magnitude > 0.001 then
            local v278 = Unit:Lerp(v277.Unit, 0.7);
            Unit = v278.Magnitude > 0.001 and v278.Unit or v277.Unit;
        end;

        u270 = v276;

        if u260.Parent then
            u260:PivotTo(pivotFor(v276, Unit));
        end;

        if #u267 > 0 then
            local v279 = Unit:Cross(Vector3.new(0, 1, 0));
            local v280 = v279.Magnitude > 0.01 and v279.Unit or Vector3.new(1, 0, 0);
            local Unit2 = v280:Cross(Unit).Unit;

            for _, v in ipairs(u267) do
                local v281 = math.min(v273, math_max_ret) * 70 + v.Phase;
                local v282 = v276 + v280 * math.cos(v281) * u253.Strands + Unit2 * math.sin(v281) * u253.Strands - Unit * 0.6;
                v.A.WorldPosition = v282 + Unit2 * 0.08;
                v.B.WorldPosition = v282 - Unit2 * 0.08;
            end;
        end;

        if math_clamp_ret >= 1 then
            u272:Disconnect();

            for _, v in ipairs(u261) do
                v.Transparency = 1;
            end;

            game.Debris:AddItem(u260, u265 + 0.15);

            for _, v in ipairs(u267) do
                game.Debris:AddItem(v.A, 0.4);
                game.Debris:AddItem(v.B, 0.4);
            end;

            if u254 then
                u254(v276, Unit);
            end;
        end;
    end);
end;

function v12.RangerHit(p283, p284, p285, p286, p287, p288, p289) -- Line: 882
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy)
    local v290 = p287 or 1;
    local v291 = math.abs(p286.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    local CFrame_lookAt_ret = CFrame.lookAt(p285, p285 + p286, v291);
    local v292 = {
        Aim = p286
    };
    local v293 = {
        Punch = p288 and {
            Life = 0.42
        } or nil
    };
    local v294 = {};
    local math_round_ret = math.round(6 * v290);
    v294.Count = math.max(1, math_round_ret);
    v294.Size = 1 / v290;
    v293.Splinters = v294;
    local v295 = {};
    local math_round_ret2 = math.round(8 * v290);
    v295.Count = math.max(1, math_round_ret2);
    v293.Streaks = v295;
    v293.Dust = {
        Count = p288 and 3 or 1,
        Size = (p288 and 1.5 or 1) / v290
    };
    v292.Set = v293;
    p283:RangerPlace("ArrowImpact", CFrame_lookAt_ret, v290, v292);

    if p288 then
        p283:RangerPlace("ArrowImpactHeavy", CFrame_lookAt_ret, 1, {
            Aim = p286
        });
        local v296;

        if p284 then
            v296 = p284:FindFirstChild("HumanoidRootPart");
        else
            v296 = p284;
        end;

        if v296 then
            local v297 = p283:GroundCFrame(v296, { p284 });
            local Vector3_new_ret = Vector3.new(p286.X, 0, p286.Z);
            local v298 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or nil or v297.LookVector;
            local v299 = v297.Position + Vector3.new(0, 0.6, 0);
            p283:RangerPlace("DustRing", v297, 5, {
                Set = {
                    Ring = {
                        Life = 0.5
                    }
                }
            });
            p283:RangerPlace("DustPuffs", CFrame.lookAt(v299, v299 + v298) * CFrame.Angles(0.24434609527920614, 0, 0), 2.2, {
                Set = {
                    Puffs = {
                        Count = 3,
                        Spread = 15,
                        Speed = { 3, 7 },
                        Dir = Enum.NormalId.Front
                    }
                }
            });
        end;

        p283:RangerFlash(p285, p289 and Color3_fromRGB_ret5 or Color3_fromRGB_ret6, 16, 5, 0.3);

        if p289 then
            p283:RangerPlace("ArrowImpactWarm", CFrame_lookAt_ret, 1);
        end;
    end;

    local v300 = p283:BodyPart(p284);

    if v300 then
        p283:StickArrow(v300, p285, p286, p288 and 1.2 or 0.8);
    end;
end;

function v12.RangerTunnel(p301, p302, u303, u304, p305) -- Line: 912
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local u306 = p305 or {};
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("Moves");
    end;

    if Ranger then
        Ranger = Ranger:FindFirstChild("WindTunnel", true);
    end;

    local v307 = u303();

    if not (Ranger and v307) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p302;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = workspace.Terrain;
    Attachment2.WorldPosition = v307;
    local u308 = Ranger:Clone();
    u308.Attachment0 = Attachment;
    u308.Attachment1 = Attachment2;
    u308.TextureSpeed = (u306.Speed or Ranger.TextureSpeed) * GameSpeed.Get();

    if u306.Colour then
        u308.Color = ColorSequence.new(u306.Colour);
    end;

    if u306.Brightness then
        u308.Brightness = u306.Brightness;
    end;

    if u306.Length then
        u308.TextureLength = u306.Length;
    end;

    u308.Parent = Attachment;
    local u309 = GameSpeed.Clock();
    local u310 = nil;

    local function update() -- Line: 941
        -- upvalues: GameSpeed (ref), u309 (copy), u304 (copy), Attachment (copy), u310 (ref), Attachment2 (copy), u303 (copy), u306 (ref), u308 (copy)
        local v311 = GameSpeed.Clock() - u309;

        if u304 <= v311 or not Attachment.Parent then
            if u310 then
                u310:Disconnect();
            end;

            Attachment:Destroy();
            Attachment2:Destroy();

            return;
        end;

        local v312 = v311 / u304;
        local v313 = u303();

        if v313 then
            Attachment2.WorldPosition = v313;
        end;

        local v314 = (u306.Width or 1.6) * (1 - v312) ^ (u306.Power or 1.4) + (u306.Base or 0.2);
        u308.Width0 = v314;
        u308.Width1 = v314;
        local v315 = (u306.Alpha or 0.85) * (1 - v312);
        local v316 = {};

        for i = 0, 4 do
            local v317 = i / 4;
            local v318 = u306.Along and u306.Along(v317) or math.min(1, v317 * 6) * (v317 * 0.6 + 0.4);
            local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
            local v319 = 1 - math.clamp(v315 * v318, 0, 1);
            table.insert(v316, NumberSequenceKeypoint_new(v317, v319));
            local _ = i;
        end;

        u308.Transparency = NumberSequence.new(v316);
    end;

    update();

    if Attachment.Parent then
        u310 = RunService.Heartbeat:Connect(update);
    end;
end;

local function inwardFrom(u320, u321, u322, u323, u324) -- Line: 974
    -- upvalues: Random_new_ret (copy)
    return function() -- Line: 975
        -- upvalues: Random_new_ret (ref), u322 (copy), u321 (copy), u320 (copy), u323 (copy), u324 (copy)
        local v325 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v326 = u322 and u321;

        if not v326 then
            local v327 = Random_new_ret:NextNumber();
            v326 = math.sqrt(v327) * u321;
        end;

        local v328 = math.cos(v325) * v326;
        local v329 = math.sin(v325) * v326;
        local v330 = u320 + Vector3.new(v328, u323, v329);
        local Vector3_new_ret = Vector3.new(u320.X, v330.Y, u320.Z);

        if (Vector3_new_ret - v330).Magnitude < 0.3 then
            return nil;
        end;

        local CFrame_lookAt_ret = CFrame.lookAt(v330, Vector3_new_ret);

        if u324 then
            CFrame_lookAt_ret = CFrame_lookAt_ret * CFrame.Angles(0, -0.5585053606381855, 0) * CFrame.Angles(0.20943951023931956, 0, 0);
        end;

        return CFrame_lookAt_ret;
    end;
end;

function v12.RangerGather(u331, u332, p333, u334, p335) -- Line: 991
    -- upvalues: GameSpeed (copy), FX (copy), Random_new_ret (copy)
    local u336 = p335 - 0.02 - p333;
    GameSpeed.Delay(p333, function() -- Line: 993
        -- upvalues: u331 (copy), u332 (copy), u334 (copy), u336 (copy), FX (ref), Random_new_ret (ref)
        local v337, v338 = u331:RangerTip(u332);

        if not v337 then
            return;
        end;

        local v339 = math.abs(v338.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
        local CFrame_lookAt_ret = CFrame.lookAt(v337, v337 + v338, v339);
        u331:RangerFollow(u331:RangerPlace("Gather", CFrame_lookAt_ret, 1, {
            Set = {
                Spiral = {
                    Duration = u334
                },
                GatherGlow = {
                    Duration = u334 + 0.05
                },
                Inrush = {
                    Duration = u334
                },
                Motes = {
                    Duration = u334
                },
                Embers = {
                    Duration = u334
                }
            }
        }), function(p340) -- Line: 1006
            -- upvalues: u336 (ref), u331 (ref), u332 (ref), CFrame_lookAt_ret (ref)
            if p340 < u336 then
                local v341, v342 = u331:RangerTip(u332);

                if v341 then
                    local v343 = math.abs(v342.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                    CFrame_lookAt_ret = CFrame.lookAt(v341, v341 + v342, v343);
                end;
            end;

            return CFrame_lookAt_ret;
        end, u334 + 0.6);
        local u344 = u331:RangerFeet(u332);
        local Ranger = FX.Skills:FindFirstChild("Ranger");

        if Ranger then
            Ranger = Ranger:FindFirstChild("Moves");
        end;

        if Ranger then
            Ranger = Ranger:FindFirstChild("GatherPull", true);
        end;

        if not (u344 and Ranger) then
            return;
        end;

        local u345 = false;
        local u346 = 6.5;
        local u347 = 0.1;
        local u348 = true;
        u331:RangerScatter(Ranger:FindFirstChild("PullLeafG"), u334, 9, function() -- Line: 975
            -- upvalues: Random_new_ret (ref), u345 (copy), u346 (copy), u344 (copy), u347 (copy), u348 (copy)
            local v349 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v350 = u345 and u346;

            if not v350 then
                local v351 = Random_new_ret:NextNumber();
                v350 = math.sqrt(v351) * u346;
            end;

            local v352 = math.cos(v349) * v350;
            local v353 = math.sin(v349) * v350;
            local v354 = u344 + Vector3.new(v352, u347, v353);
            local Vector3_new_ret = Vector3.new(u344.X, v354.Y, u344.Z);

            if (Vector3_new_ret - v354).Magnitude < 0.3 then
                return nil;
            end;

            local CFrame_lookAt_ret2 = CFrame.lookAt(v354, Vector3_new_ret);

            if u348 then
                CFrame_lookAt_ret2 = CFrame_lookAt_ret2 * CFrame.Angles(0, -0.5585053606381855, 0) * CFrame.Angles(0.20943951023931956, 0, 0);
            end;

            return CFrame_lookAt_ret2;
        end);
        local u355 = false;
        local u356 = 6.5;
        local u357 = 0.1;
        local u358 = true;
        u331:RangerScatter(Ranger:FindFirstChild("PullLeafB"), u334, 6, function() -- Line: 975
            -- upvalues: Random_new_ret (ref), u355 (copy), u356 (copy), u344 (copy), u357 (copy), u358 (copy)
            local v359 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v360 = u355 and u356;

            if not v360 then
                local v361 = Random_new_ret:NextNumber();
                v360 = math.sqrt(v361) * u356;
            end;

            local v362 = math.cos(v359) * v360;
            local v363 = math.sin(v359) * v360;
            local v364 = u344 + Vector3.new(v362, u357, v363);
            local Vector3_new_ret = Vector3.new(u344.X, v364.Y, u344.Z);

            if (Vector3_new_ret - v364).Magnitude < 0.3 then
                return nil;
            end;

            local CFrame_lookAt_ret2 = CFrame.lookAt(v364, Vector3_new_ret);

            if u358 then
                CFrame_lookAt_ret2 = CFrame_lookAt_ret2 * CFrame.Angles(0, -0.5585053606381855, 0) * CFrame.Angles(0.20943951023931956, 0, 0);
            end;

            return CFrame_lookAt_ret2;
        end);
        local u365 = true;
        local u366 = 5.5;
        local u367 = 0.3;
        local u368 = false;
        u331:RangerScatter(Ranger:FindFirstChild("PullDust"), u334, 7, function() -- Line: 975
            -- upvalues: Random_new_ret (ref), u365 (copy), u366 (copy), u344 (copy), u367 (copy), u368 (copy)
            local v369 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v370 = u365 and u366;

            if not v370 then
                local v371 = Random_new_ret:NextNumber();
                v370 = math.sqrt(v371) * u366;
            end;

            local v372 = math.cos(v369) * v370;
            local v373 = math.sin(v369) * v370;
            local v374 = u344 + Vector3.new(v372, u367, v373);
            local Vector3_new_ret = Vector3.new(u344.X, v374.Y, u344.Z);

            if (Vector3_new_ret - v374).Magnitude < 0.3 then
                return nil;
            end;

            local CFrame_lookAt_ret2 = CFrame.lookAt(v374, Vector3_new_ret);

            if u368 then
                CFrame_lookAt_ret2 = CFrame_lookAt_ret2 * CFrame.Angles(0, -0.5585053606381855, 0) * CFrame.Angles(0.20943951023931956, 0, 0);
            end;

            return CFrame_lookAt_ret2;
        end);
    end);
end;

function v12.RangerGlint(u375, u376) -- Line: 1026
    local v377 = u375:RangerTip(u376);

    if not v377 then
        return;
    end;

    u375:RangerFollow(u375:RangerPlace("AimGlint", CFrame.new(v377), 1), function() -- Line: 1032
        -- upvalues: u375 (copy), u376 (copy)
        local v378 = u375:RangerTip(u376);

        if v378 then
            v378 = CFrame.new(v378);
        end;

        return v378;
    end, 0.35);
end;

function v12.RangerKeyed(u379, u380, u381, p382, u383, p384, p385, p386) -- Line: 1038
    -- upvalues: u3 (copy), GameSpeed (copy), Color3_fromRGB_ret4 (copy), Random_new_ret (copy), Color3_fromRGB_ret2 (copy)
    local u387 = u3[p384];
    local u388;

    if u380 then
        u388 = u380:FindFirstChild("HumanoidRootPart");
    else
        u388 = u380;
    end;

    local u389 = u379:BodyPart(u381);

    if not (u388 and u389) then
        return;
    end;

    if u387.Draw then
        u379:RangerCue("BowDraw", u388, u387.Draw, u387.DrawGain);
    end;

    for i = 1, p385 do
        local v390 = p382 + (i - 1) * p386;
        u379:RangerCue(u387.Heavy and "RangerAimedRelease" or "BowRelease", u388, v390, 1, true);
        u379:RangerCue(u387.Heavy and "RangerAimedImpact" or "RangerImpact", u389, v390 + u383, 1, true, u388);
        local _ = i;
    end;

    u379:RangerCue("RangerQuiver", u388, u387.Quiver, 1);
    u379:ArrowToHand(u380, u387.Hand);

    if u387.Gather then
        u379:RangerGather(u380, u387.Gather, u387.GatherFor, p382);
        u379:RangerCue("RangerGather", u388, p382 - 0.06, 1, true);
    end;

    if u387.Glint then
        GameSpeed.Delay(u387.Glint, function() -- Line: 1060
            -- upvalues: u379 (copy), u380 (copy)
            u379:RangerGlint(u380);
        end);
    end;

    if u387.TakeOff then
        u379.RangerLeaps = u379.RangerLeaps or {};
        u379.RangerLeaps[u380] = GameSpeed.Clock();
        local v391 = u389.Position - u388.Position;
        local Vector3_new_ret = Vector3.new(v391.X, 0, v391.Z);
        local u392 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or nil;

        if not u392 then
            local LookVector = u388.CFrame.LookVector;
            local Vector3_new_ret2 = Vector3.new(LookVector.X, 0, LookVector.Z);
            u392 = Vector3_new_ret2.Magnitude > 0.01 and Vector3_new_ret2.Unit or nil or Vector3.new(0, 0, -1);
        end;

        u379:RangerCue("RangerLeap", u388, u387.TakeOff, 1, true);
        u379:RangerCue("RangerLand", u388, u387.Land, 1, true);
        GameSpeed.Delay(u387.TakeOff, function() -- Line: 1070
            -- upvalues: u388 (copy), u379 (copy), u380 (copy), u392 (copy)
            if not u388.Parent then
                return;
            end;

            local v393 = u379:GroundCFrame(u388, { u380 });
            u379:RangerPlace("TakeOff", CFrame.lookAt(v393.Position, v393.Position + u392), 1);
        end);

        for _, v in ipairs(u387.Ghosts) do
            GameSpeed.Delay(v, function() -- Line: 1078
                -- upvalues: u380 (copy), u379 (copy), Color3_fromRGB_ret4 (ref)
                if u380.Parent then
                    u379:Afterimage(u380, Color3_fromRGB_ret4);
                end;
            end);
        end;

        GameSpeed.Delay(u387.Land, function() -- Line: 1084
            -- upvalues: u379 (copy), u380 (copy), u392 (copy)
            local v394 = u379:RangerFeet(u380);

            if v394 then
                u379:RangerPlace("Landing", CFrame.lookAt(v394, v394 + u392), 1);
                u379:CameraShake(0.14, 0.14);
            end;
        end);
    end;

    local u395 = nil;

    for i = 1, p385 do
        GameSpeed.Delay(p382 + (i - 1) * p386, function() -- Line: 1094
            -- upvalues: u389 (copy), i (copy), u379 (copy), u380 (copy), u395 (ref), u387 (copy), Random_new_ret (ref), u383 (copy), Color3_fromRGB_ret2 (ref), u381 (copy)
            if not u389.Parent then
                return;
            end;

            local v396 = i == 1 and u379:TakeNocked(u380) or nil;
            local v397, v398, v399 = u379:RangerAimDirection(u380);

            if not v398 then
                return;
            end;

            if v396 then
                v397 = v396.LookVector;
            end;

            if u395 then
                v398 = u395.Rest;
                v397 = u395.Direction;
            else
                u395 = {
                    Rest = v398,
                    Direction = v397
                };
            end;

            local v400 = v396 and v396.Position - v396.LookVector * 2.51 or (i == 1 and v399 and v399 or v398 - v397 * 2.5);
            u379:RangerRelease(u380, v398, v397, u389.Position, i == 1 and u387.Scale or u387.Scale * 0.8, u387.Heavy, u387.Warm);

            if u387.Heavy then
                u379:RangerTunnel(v398, function() -- Line: 1114
                    -- upvalues: u389 (ref)
                    return u389.Parent and u389.Position or nil;
                end, 0.5);
                u379:CameraShake(0.18, 0.16);
            end;

            local v401 = Random_new_ret:NextNumber(-0.3, 0.4);
            local Vector3_new_ret = Vector3.new(0, v401, 0);
            u379:RangerArrow(v400, v397, function() -- Line: 1120
                -- upvalues: u389 (ref), Vector3_new_ret (copy)
                return u389.Parent and u389.Position + Vector3_new_ret or nil;
            end, {
                FromTail = true,
                Flight = u383,
                Arc = u387.Arc,
                Width = u387.Width,
                Strands = u387.Strands,
                StrandColour = Color3_fromRGB_ret2,
                TrailLife = u387.TrailLife
            }, function(p402, p403) -- Line: 1122
                -- upvalues: u379 (ref), u381 (ref), u387 (ref)
                u379:RangerHit(u381, p402, p403, u387.Impact or 1, u387.Heavy, u387.Warm);

                if u387.Heavy then
                    u379:CameraShake(0.28, 0.24);
                end;
            end);
        end);
        local _ = i;
    end;
end;

function v12.RangerVolley(u404, u405, p406, p407, p408, u409) -- Line: 1132
    -- upvalues: FX (copy), GameSpeed (copy), Random_new_ret (copy), lookAlong (copy)
    if u405 then
        u405 = u405:FindFirstChild("HumanoidRootPart");
    end;

    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("Moves");
    end;

    if Ranger then
        Ranger = Ranger:FindFirstChild("RainStreak", true);
    end;

    for i, v in ipairs(p406 or {}) do
        local v410 = p407 + (i - 1) * (p408 or 0.05);

        local function frame() -- Line: 1137
            -- upvalues: v (copy), u404 (copy), u405 (copy)
            local v411 = v.Parent and v:FindFirstChild("HumanoidRootPart");

            if not v411 then
                return nil;
            end;

            local v412 = u404:GroundCFrame(v411, { v });
            local v413, v414, v415;

            if u405 then
                local v416 = v411.Position - u405.Position;
                local Vector3_new_ret = Vector3.new(v416.X, 0, v416.Z);
                v413 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or nil;

                if not v413 then
                    v414 = -v412.LookVector;
                    v415 = Vector3.new(v414.X, 0, v414.Z);
                    v413 = v415.Magnitude > 0.01 and v415.Unit or nil or Vector3.new(1, 0, 0);
                end;
            else
                v414 = -v412.LookVector;
                v415 = Vector3.new(v414.X, 0, v414.Z);
                v413 = v415.Magnitude > 0.01 and v415.Unit or nil or Vector3.new(1, 0, 0);
            end;

            return v411, v412, v413;
        end;

        GameSpeed.Delay(math.max(0, v410 - 0.36), function() -- Line: 1146
            -- upvalues: frame (copy), u404 (copy), Ranger (copy), Random_new_ret (ref), lookAlong (ref)
            local v417, v418, v419 = frame();

            if not v417 then
                return;
            end;

            local Unit = (v419 * 9 + Vector3.new(0, -62, 0)).Unit;
            local u420 = v418.Position - v419 * 5 + Vector3.new(0, 21, 0);
            u404:RangerScatter(Ranger, 0.3, 46, function() -- Line: 1153
                -- upvalues: Random_new_ret (ref), u420 (copy), lookAlong (ref), Unit (copy)
                local v421 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local v422 = Random_new_ret:NextNumber();
                local v423 = math.sqrt(v422) * 3.2;
                local v424 = math.cos(v421) * v423;
                local v425 = math.sin(v421) * v423;

                return lookAlong(u420 + Vector3.new(v424, 0, v425), Unit);
            end);
        end);
        GameSpeed.Delay(math.max(0, v410 - 0.28), function() -- Line: 1160
            -- upvalues: frame (copy), u404 (copy), v (copy), u409 (copy), Random_new_ret (ref), GameSpeed (ref)
            local v426, v427, v428 = frame();
            local v429 = u404:BodyPart(v);

            if not (v426 and v429) then
                return;
            end;

            local v430 = v428:Cross(Vector3.new(0, 1, 0));
            local success, result = pcall(v.GetExtentsSize, v);
            local v431;

            if success then
                local v432 = math.max(result.X, result.Z) * 0.7;
                v431 = math.clamp(v432, 3.4, 6) or 3.4;
            else
                v431 = 3.4;
            end;

            for i2 = 1, 5 do
                local u433;

                if i2 == 1 then
                    u433 = not u409;
                else
                    u433 = false;
                end;

                local v434 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local v435 = Random_new_ret:NextNumber(0.8, v431);
                local u436, v437, v438, v439;

                if u433 then
                    local Position = v429.Position;
                    local v440 = Random_new_ret:NextNumber(-0.3, 0.3);
                    local v441 = Random_new_ret:NextNumber(0, 0.6);
                    u436 = Position + Vector3.new(v440, v441, 0);

                    if not u436 then
                        v437 = v427.Position;
                        v438 = math.cos(v434) * v435;
                        v439 = math.sin(v434) * v435;
                        u436 = v437 + Vector3.new(v438, 0.12, v439);
                    end;
                else
                    v437 = v427.Position;
                    v438 = math.cos(v434) * v435;
                    v439 = math.sin(v434) * v435;
                    u436 = v437 + Vector3.new(v438, 0.12, v439);
                end;

                local u442 = u436 - v428 * Random_new_ret:NextNumber(3, 5) + v430 * Random_new_ret:NextNumber(-1.5, 1.5) + Vector3.new(0, 22, 0);
                local v443 = u433 and 0 or math.max(0, Random_new_ret:NextNumber(-0.04, 0.08));
                GameSpeed.Delay(v443, function() -- Line: 1176
                    -- upvalues: u404 (ref), u442 (copy), u436 (copy), u433 (copy), v (ref)
                    u404:RangerArrow(u442, u436 - u442, function() -- Line: 1177
                        -- upvalues: u436 (ref)
                        return u436;
                    end, {
                        Flight = 0.28,
                        Width = 0.26,
                        TrailLife = 0.12,
                        Model = "ArrowModel"
                    }, function(p444, p445) -- Line: 1179
                        -- upvalues: u433 (ref), u404 (ref), v (ref)
                        if u433 then
                            u404:RangerHit(v, p444, p445, 0.8);

                            return;
                        end;

                        u404:RangerPlace("RainHit", CFrame.new(p444), 1);
                        u404:StickGround(p444, p445);
                    end);
                end);
                local _ = i2;
            end;
        end);
    end;
end;

function v12.RangerTrapTrail(p446, p447) -- Line: 1193
    -- upvalues: FX (copy)
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("Moves");
    end;

    if Ranger then
        Ranger = Ranger:FindFirstChild("TrapTrail", true);
    end;

    local v448 = p447.PrimaryPart or p447:FindFirstChildWhichIsA("BasePart", true);

    if not (Ranger and v448) then
        return nil;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0.35, 0, 0);
    Attachment.Parent = v448;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(-0.35, 0, 0);
    Attachment2.Parent = v448;
    local v449 = Ranger:Clone();
    v449.Attachment0 = Attachment;
    v449.Attachment1 = Attachment2;
    v449.Parent = v448;

    return { v449, Attachment, Attachment2 };
end;

function v12.RangerShot(u450, u451, u452, u453, u454, p455, p456, p457, u458) -- Line: 1212
    -- upvalues: GameSpeed (copy), u3 (copy), u1 (copy), Random_new_ret (copy)
    if p455 == "AimedShot" and (u458 or 0) > 0 then
        GameSpeed.Delay(u453, function() -- Line: 1214
            -- upvalues: u450 (copy), u452 (copy)
            u450:RangerMarkSnap(u452);
        end);
        GameSpeed.Delay(u453 + u454, function() -- Line: 1217
            -- upvalues: u450 (copy), u452 (copy), u458 (copy)
            u450:RangerCashIn(u452, u458, true);
        end);
    end;

    if u3[p455] then
        u450:RangerKeyed(u451, u452, u453, u454, p455, p456 or 1, p457 or 0.14);

        return;
    end;

    local u459 = u1[p455] or u1.Quick;
    local v460 = p457 or 0.14;
    local u461;

    if u451 then
        u461 = u451:FindFirstChild("HumanoidRootPart");
    else
        u461 = u451;
    end;

    u450:DrawString(u451, u459.Nock, u453);
    u450:HoldArrow(u451, u459.Nock, u453);
    u450:PlaySoundOnBeat("BowDraw", u461, u459.Nock + 0.12);

    if u459.TakeOff and u461 then
        u450.RangerLeaps = u450.RangerLeaps or {};
        u450.RangerLeaps[u451] = GameSpeed.Clock();
        GameSpeed.Delay(u459.TakeOff, function() -- Line: 1235
            -- upvalues: u450 (copy), u461 (copy), u451 (copy), u452 (copy)
            u450:RangerAt("LeapDust", u450:GroundCFrame(u461, { u451 }), 0.9);
            u450:DodgeEffect(u451, u452);
        end);
        GameSpeed.Delay(u459.Land, function() -- Line: 1239
            -- upvalues: u451 (copy), u461 (copy), u450 (copy)
            local Torso = u451:FindFirstChild("Torso");
            u450:RangerAt("LeapDust", u450:GroundCFrame({
                Position = (Torso and CFrame.new(Torso.Position.X, u461.Position.Y, Torso.Position.Z) or u461.CFrame).Position,
                CFrame = u461.CFrame
            }, { u451 }), 1);
        end);
    end;

    if u459.Glint then
        local u462 = u459.Gather or u459.Nock + 0.1;
        GameSpeed.Delay(u462, function() -- Line: 1247
            -- upvalues: u450 (copy), u451 (copy), u453 (copy), u462 (copy)
            local v463 = u450:BowRest(u451);

            if v463 then
                local v464 = u450:RangerAt("DrawGlint", CFrame.new(v463));

                if v464 then
                    v464 = v464:FindFirstChild("Wind");
                end;

                if v464 then
                    v464:SetAttribute("EmitDuration", (math.max(0.1, u453 - u462 - 0.25)));
                end;
            end;
        end);
        GameSpeed.Delay(u459.Glint, function() -- Line: 1257
            -- upvalues: u450 (copy), u451 (copy), u461 (copy)
            local v465 = u450:BowRest(u451);

            if v465 then
                u450:RangerAt("DrawGlint", CFrame.new(v465), 1.3);
                u450:PlaySound("AimGlint", u461);
            end;
        end);
    end;

    local u466 = p455 == "Aimed";

    for i = 1, p456 or 1 do
        GameSpeed.Delay(u453 + (i - 1) * v460, function() -- Line: 1267
            -- upvalues: u450 (copy), u451 (copy), u452 (copy), u466 (copy), u461 (copy), Random_new_ret (ref), u454 (copy), u459 (copy)
            local v467 = u450:BowRest(u451);
            local u468 = u450:BodyPart(u452);

            if not (v467 and u468) then
                return;
            end;

            u450:ReleaseAt(u451, u452, u466 and "AimedRelease" or "Release");
            u450:PlaySound(u466 and "HeavyRelease" or "BowRelease", u461);
            u450:PlaySound("ArrowWhizz", u468);

            if u466 then
                u450:CameraShake(0.18, 0.16);
            end;

            local v469 = Random_new_ret:NextNumber(-0.35, 0.45);
            local Vector3_new_ret = Vector3.new(0, v469, 0);
            u450:FlyArrow(v467, function() -- Line: 1279
                -- upvalues: u468 (copy), Vector3_new_ret (copy)
                return u468.Position + Vector3_new_ret;
            end, u454, u466 and 0.05 or 0.2, u459.Width, nil, u459.Trail, function(p470, p471) -- Line: 1279
                -- upvalues: u450 (ref), u452 (ref), u459 (ref), u466 (ref)
                u450:ArrowHit(u452, p470, p471, u459.Scale);

                if u466 then
                    u450:CameraShake(0.25, 0.2);
                end;
            end);
        end);
        local _ = i;
    end;
end;

function v12.RangerPierce(u472, p473, u474) -- Line: 1290
    local v475 = u472:BodyPart(p473);
    local u476 = u472:BodyPart(u474);

    if not (v475 and u476) then
        return;
    end;

    local v477 = u476.Position - v475.Position;

    if v477.Magnitude < 0.1 then
        return;
    end;

    u472:RangerCue("RangerImpact", u476, 0.16, 1, true);
    u472:RangerArrow(v475.Position, v477, function() -- Line: 1297
        -- upvalues: u476 (copy)
        return u476.Parent and u476.Position or nil;
    end, {
        Flight = 0.16,
        Arc = 0.05,
        Width = 0.4
    }, function(p478, p479) -- Line: 1299
        -- upvalues: u472 (copy), u474 (copy)
        u472:RangerHit(u474, p478, p479, 1);
    end);
end;

function v12.RangerQuarry(u480, p481, p482) -- Line: 1304
    -- upvalues: Color3_fromRGB_ret (copy)
    local v483 = u480:BodyPart(p481);
    local u484 = u480:BodyPart(p482);

    if not (v483 and u484) then
        return;
    end;

    u480:FlyBolt(v483.Position, function() -- Line: 1308
        -- upvalues: u484 (copy)
        return u484.Position;
    end, 0.35, nil, "rbxassetid://128346896684400", Color3_fromRGB_ret, 0.5, 2, function() -- Line: 1308
        -- upvalues: u480 (copy), u484 (copy)
        u480:RangerAt("MarkPop", CFrame.new(u484.Position), 1.3);
    end);
end;

local function easeOut(p485, p486) -- Line: 1313
    return 1 - (1 - math.clamp(p485, 0, 1)) ^ (p486 or 2);
end;

local function easeIn(p487, p488) -- Line: 1318
    return math.clamp(p487, 0, 1) ^ (p488 or 2);
end;

local function easeBack(p489) -- Line: 1323
    local math_clamp_ret = math.clamp(p489, 0, 1);

    return 1 + 3.2 * (math_clamp_ret - 1) ^ 3 + 2.2 * (math_clamp_ret - 1) ^ 2;
end;

local function markLabel(p490, p491, p492, p493) -- Line: 1328
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p491;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = p492;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.ZIndex = p493;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p490;

    return ImageLabel;
end;

local function reticleFrame(p494) -- Line: 1343
    return p494.Root.CFrame:PointToWorldSpace(p494.Gui.StudsOffsetWorldSpace), workspace.CurrentCamera.CFrame;
end;

local function reticleFollow(p495) -- Line: 1347
    local v496 = (p495.Body and p495.Body.Parent and p495.Body.Position or p495.Root.Position) + p495.Lift;
    local v497 = workspace.CurrentCamera.CFrame.Position - v496;
    local v498 = v496 - p495.Root.Position;

    if v497.Magnitude > 0.01 then
        v498 = v498 + v497.Unit * p495.Forward or v498;
    end;

    p495.Gui.StudsOffsetWorldSpace = p495.Root.CFrame:VectorToObjectSpace(v498);
end;

local function slotPoint(p499, p500, p501) -- Line: 1357
    -- upvalues: u7 (copy)
    local v502 = p499.Root.CFrame:PointToWorldSpace(p499.Gui.StudsOffsetWorldSpace);
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local math_rad_ret = math.rad(p499.Spin + (p500 - 1) * 360 / p499.Max);
    local v503 = u7.Size * p499.Scale * 0.4 * p499.Tight * (p501 or 1);

    return v502 + CFrame2.RightVector * math.sin(math_rad_ret) * v503 + CFrame2.UpVector * math.cos(math_rad_ret) * v503, v502, CFrame2;
end;

function v12.RangerReticleSlots(p504, p505, p506) -- Line: 1364
    -- upvalues: u6 (copy), markLabel (copy), u7 (copy)
    local math_floor_ret = math.floor(p506);
    local math_max_ret = math.max(1, math_floor_ret);

    for _, v in ipairs(p505.Slots) do
        v.Arc:Destroy();
        v.Ghost:Destroy();
    end;

    p505.Slots = {};
    p505.Max = math_max_ret;
    p505.Count = math.min(p505.Count, math_max_ret);
    local v507 = math_max_ret >= 9 and "rbxassetid://72304426064010" or u6[math.max(2, math_max_ret)];

    for i = 1, math_max_ret do
        p505.Slots[i] = {
            Time = 1,
            Ghost = markLabel(p505.Gui, "Ghost" .. i, v507, 1),
            Arc = markLabel(p505.Gui, "Arc" .. i, v507, 2),
            State = i <= p505.Count and "On" or "Off"
        };
        local _ = i;
    end;

    if p505.Count > 0 and math_max_ret <= p505.Count then
        p505.RingState = "On";
        p505.TightTarget = u7.Tight;

        return;
    end;

    p505.RingState = "Off";
    p505.TightTarget = 1;
end;

function v12.RangerReticle(u508, u509, p510) -- Line: 1391
    -- upvalues: u8 (copy), u7 (copy), Color3_fromRGB_ret (copy), Random_new_ret (copy), markLabel (copy), reticleFollow (copy)
    local v511 = u8[u509];

    if v511 and v511.Gui.Parent then
        if p510 and p510 ~= v511.Max then
            u508:RangerReticleSlots(v511, p510);
        end;

        return v511;
    end;

    local v512;

    if u509 then
        v512 = u509:FindFirstChild("HumanoidRootPart");
    else
        v512 = u509;
    end;

    if not v512 then
        return nil;
    end;

    local v513, v514, v515 = pcall(u509.GetBoundingBox, u509);
    local v516, v517;

    if v513 and v514 then
        v516 = math.clamp(v515.Y, 3.5, 14);
        v517 = v514.Position.Y - v512.Position.Y;
    else
        v516 = 5;
        v517 = -0.5;
    end;

    local v518 = v516 / 5;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "MarkReticle";
    BillboardGui.Size = UDim2.fromScale(u7.Size * v518, u7.Size * v518);
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v517 - u7.Drop * v518, 0);
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Brightness = u7.Brightness;
    BillboardGui.ClipsDescendants = false;
    BillboardGui.ResetOnSpawn = false;
    BillboardGui.Enabled = false;
    BillboardGui.Adornee = v512;
    local PointLight = Instance.new("PointLight");
    PointLight.Name = "MarkGlow";
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = v518 * 9;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = v512;
    local v519 = {
        Count = 0,
        Max = 0,
        Tight = 1,
        TightTarget = 1,
        Kick = 0,
        Time = 0,
        RingState = "Off",
        RingTime = 0,
        Gui = BillboardGui,
        Root = v512,
        Light = PointLight,
        Scale = v518,
        Body = u508:BodyPart(u509),
        Lift = Vector3.new(0, -u7.Drop * v518, 0),
        Forward = u7.Forward * v518,
        Slots = {},
        Spin = Random_new_ret:NextNumber(0, 360),
        Ring = markLabel(BillboardGui, "Ring", "rbxassetid://138957091429515", 3)
    };
    reticleFollow(v519);
    BillboardGui.Parent = v512;
    u8[u509] = v519;
    u508:RangerReticleSlots(v519, p510 or (u509:GetAttribute("MarksMax") or 3));
    u509:GetAttributeChangedSignal("Marks"):Connect(function() -- Line: 1450
        -- upvalues: u508 (copy), u509 (copy)
        u508:RangerMark(u509, u509:GetAttribute("Marks") or 0, false, u509:GetAttribute("MarksMax"));
    end);
    u508:RangerReticleLoop();

    return v519;
end;

function v12.RangerMarkBurst(p520, p521, p522, p523) -- Line: 1457
    -- upvalues: slotPoint (copy), Color3_fromRGB_ret (copy)
    for i = p522, p523 do
        local v524, v525, v526 = slotPoint(p521, i);
        local v527 = slotPoint(p521, i, 1.55);
        p520:RangerPlace("MarkSetBurst", CFrame.lookAt(v524, v526.Position), p521.Scale);
        p520:RangerPlace("MarkSetStreaks", CFrame.lookAt(v527, v525), p521.Scale);
        p520:RangerFlash(v524, Color3_fromRGB_ret, 7 * p521.Scale, 2.2, 0.25);
        local _ = i;
    end;
end;

function v12.RangerMarkLock(p528, p529) -- Line: 1467
    -- upvalues: u7 (copy), Color3_fromRGB_ret (copy)
    p529.RingState = "In";
    p529.RingTime = 0;
    p529.TightTarget = u7.Tight;
    p528:PlaySound("RangerMarkLock", p529.Root);
    local v530 = p529.Root.CFrame:PointToWorldSpace(p529.Gui.StudsOffsetWorldSpace);
    p528:RangerPlace("MarkLockBurst", CFrame.lookAt(v530, workspace.CurrentCamera.CFrame.Position), p529.Scale);
    p528:RangerFlash(v530, Color3_fromRGB_ret, 10 * p529.Scale, 3, 0.4);
end;

function v12.RangerMark(p531, p532, p533, p534, p535) -- Line: 1477
    -- upvalues: u8 (copy), u7 (copy)
    if not p532 then
        return;
    end;

    local v536 = p535 or p532:GetAttribute("MarksMax");
    local math_floor_ret = math.floor(p533 or 0);
    local math_max_ret = math.max(0, math_floor_ret);
    local v537 = u8[p532];

    if math_max_ret == 0 then
        if v537 and (v537.Count > 0 and not v537.FadeAt) then
            v537.FadeAt = v537.Time + u7.FadeWait;
        end;

        return;
    end;

    local v538 = p531:RangerReticle(p532, v536);

    if not v538 then
        return;
    end;

    v538.FadeAt = nil;
    local math_min_ret = math.min(math_max_ret, v538.Max);
    local Count = v538.Count;

    if Count < math_min_ret then
        for i = Count + 1, math_min_ret do
            local v539 = v538.Slots[i];
            v539.State = "In";
            v539.Time = -(i - Count - 1) * 0.06;
            local _ = i;
        end;

        v538.Count = math_min_ret;
        v538.Gui.Enabled = true;
        p531:PlaySound("RangerMarkSet", v538.Root);
        p531:RangerMarkBurst(v538, Count + 1, math_min_ret);

        if v538.Max <= math_min_ret then
            v538.LockAt = v538.Time + 0.14;
        end;
    elseif math_min_ret < Count then
        for i = math_min_ret + 1, Count do
            local v540 = v538.Slots[i];
            local v541;

            if v540.State == "Off" then
                v541 = i;
            else
                v540.State = "Out";
                v540.Time = 0;
                v541 = i;
            end;
        end;

        v538.Count = math_min_ret;
        v538.LockAt = nil;
        v538.TightTarget = 1;

        if v538.RingState ~= "Off" then
            v538.RingState = "Out";
            v538.RingTime = 0;
        end;
    end;
end;

function v12.RangerMarkSnap(p542, p543) -- Line: 1524
    -- upvalues: u8 (copy), u7 (copy)
    local v544 = u8[p543];

    if v544 and v544.Count > 0 then
        v544.TightTarget = u7.Snap;
        v544.Kick = 260;
    end;
end;

function v12.RangerCashIn(u545, p546, p547, p548) -- Line: 1532
    -- upvalues: GameSpeed (copy), u10 (copy), u8 (copy), Color3_fromRGB_ret (copy)
    local v549 = GameSpeed.Clock();

    if not (p548 or (not u10[p546] or v549 - u10[p546] >= 1.5)) then
        return;
    end;

    if p548 then
        u10[p546] = v549;
    end;

    local v550 = u8[p546];

    if v550 and v550.Count > 0 then
        v550.FadeAt = nil;
        v550.LockAt = nil;

        for _, v in ipairs(v550.Slots) do
            if v.State == "On" or v.State == "In" then
                v.State = "Collapse";
                v.Time = 0;
            end;
        end;

        if v550.RingState ~= "Off" then
            v550.RingState = "Collapse";
            v550.RingTime = 0;
        end;

        v550.Count = 0;
        v550.ResetAt = v550.Time + 0.22;
    end;

    local u551 = u545:BodyPart(p546);

    if not u551 then
        return;
    end;

    local v552 = p547 or 1;
    local v553 = math.min(1.6, 0.7 + v552 * 0.12) * (v550 and v550.Scale or 1);
    u545:RangerPlace("MarkCashBurst", CFrame.lookAt(u551.Position, workspace.CurrentCamera.CFrame.Position), v553, {
        Set = {
            MarkCashStreaks = {
                Count = math.floor(8 + v552 * 2)
            }
        }
    });
    GameSpeed.Delay(0.14, function() -- Line: 1563
        -- upvalues: u551 (copy), u545 (copy), Color3_fromRGB_ret (ref)
        if u551.Parent then
            u545:RangerFlash(u551.Position, Color3_fromRGB_ret, 12, 4, 0.45);
        end;
    end);
end;

function v12.RangerReticleStep(p554, p555, p556) -- Line: 1570
    -- upvalues: reticleFollow (copy), u7 (copy)
    p555.Time = p555.Time + p556;
    reticleFollow(p555);

    if p555.FadeAt and p555.Time >= p555.FadeAt then
        p555.FadeAt = nil;
        local v557 = 0;

        for i = p555.Count, 1, -1 do
            local v558 = p555.Slots[i];
            local v559;

            if v558.State == "Off" then
                v559 = i;
            else
                v558.State = "Out";
                v558.Time = -v557 * 0.07;
                v557 = v557 + 1;
                v559 = i;
            end;
        end;

        if p555.RingState ~= "Off" then
            p555.RingState = "Out";
            p555.RingTime = 0;
        end;

        p555.Count = 0;
        p555.LockAt = nil;
        p555.TightTarget = 1;
    end;

    if p555.LockAt and p555.Time >= p555.LockAt then
        p555.LockAt = nil;

        if p555.Count > 0 and p555.Count >= p555.Max then
            p554:RangerMarkLock(p555);
        end;
    end;

    if p555.ResetAt and p555.Time >= p555.ResetAt then
        p555.ResetAt = nil;

        for _, v in ipairs(p555.Slots) do
            if v.State == "Collapse" then
                v.State = "Off";
            end;
        end;

        if p555.RingState == "Collapse" then
            p555.RingState = "Off";
        end;

        p555.Tight = 1;
        p555.TightTarget = 1;
    end;

    local v560;

    if p555.Count > 0 then
        v560 = p555.Count >= p555.Max;
    else
        v560 = false;
    end;

    p555.Spin = (p555.Spin + ((v560 and u7.SpinFull or u7.Spin) + p555.Kick) * p556) % 360;
    p555.Kick = p555.Kick * 0.02 ^ p556;
    p555.Tight = p555.Tight + (p555.TightTarget - p555.Tight) * math.clamp(p556 * 12, 0, 1);
    local v561 = v560 and (math.sin(p555.Time * 3.141592653589793 * 2.6) * 0.5 + 0.5 or 0) or 0;
    local v562 = 360 / p555.Max;
    local v563 = false;

    for i, v in ipairs(p555.Slots) do
        v.Time = v.Time + p556;
        local Time = v.Time;
        local v564 = 1;
        local v565 = 0;
        local v566 = 0;
        local v567 = 1;

        if v.State == "In" then
            local math_clamp_ret = math.clamp(Time / 0.2, 0, 1);
            v564 = 1 + 0.55 * (1 - (1 + 3.2 * (math_clamp_ret - 1) ^ 3 + 2.2 * (math_clamp_ret - 1) ^ 2));
            v566 = -34 * (1 - (1 - (1 - math.clamp(Time / 0.2, 0, 1)) ^ 3));
            v565 = math.clamp(Time / 0.05, 0, 1);

            if Time > 0.36 then
                v.State = "On";
            end;
        elseif v.State == "On" then
            v565 = math.sin(p555.Time * 3 + i) * 0.1 + 0.9;
        elseif v.State == "Collapse" then
            local v568 = Time / 0.2;
            v564 = 1 - 0.82 * math.clamp(v568, 0, 1) ^ 2;
            v566 = 240 * math.clamp(v568, 0, 1) ^ 2;
            v565 = 1 - math.clamp(v568, 0, 1) ^ 3;
        elseif v.State == "Out" then
            local v569 = math.max(0, Time) / 0.65;
            v564 = 1 + 0.12 * (1 - (1 - math.clamp(v569, 0, 1)) ^ 2);
            v565 = 1 - (1 - (1 - math.clamp(v569, 0, 1)) ^ 1.6);
            v567 = 1 - math.min(v569, 1) * 0.55;

            if v569 >= 1 then
                v.State = "Off";
            end;
        end;

        local Arc = v.Arc;
        local v570;

        if v.State == "Off" then
            v570 = false;
        else
            v570 = v565 > 0.003;
        end;

        Arc.Visible = v570;

        if v570 then
            local v571 = p555.Tight * v564;
            Arc.Size = UDim2.fromScale(v571, v571);
            Arc.Rotation = p555.Spin + (i - 1) * v562 + v566;
            Arc.ImageTransparency = 1 - math.clamp(v565, 0, 1);
            Arc.ImageColor3 = Color3.new(1, v567 * 0.4 + 0.6, v567 * 0.4 + 0.6);
            v563 = true;
        end;

        local Ghost = v.Ghost;
        local v572;

        if p555.Count > 0 then
            if v.State == "Off" then
                v572 = true;
            elseif v.State == "In" then
                v572 = Time < 0.05;
            else
                v572 = false;
            end;
        else
            v572 = false;
        end;

        Ghost.Visible = v572;

        if v572 then
            Ghost.Size = UDim2.fromScale(p555.Tight, p555.Tight);
            Ghost.Rotation = p555.Spin + (i - 1) * v562;
            Ghost.ImageTransparency = u7.Ghost;
            Ghost.ImageColor3 = u7.GhostColour;
            v563 = true;
        end;
    end;

    p555.RingTime = p555.RingTime + p556;
    local Ring = p555.Ring;
    local RingTime = p555.RingTime;
    local v573 = 0;
    local v574 = 1;

    if p555.RingState == "In" then
        local v575 = RingTime / 0.28;
        v574 = 1.35 - 0.35 * (1 - (1 - math.clamp(v575, 0, 1)) ^ 3);
        v573 = 1 - (1 - math.clamp(v575, 0, 1)) ^ 2;

        if v575 >= 1.4 then
            p555.RingState = "On";
        end;
    elseif p555.RingState == "On" then
        v573 = 0.62 + 0.38 * v561;
    elseif p555.RingState == "Collapse" then
        local v576 = RingTime / 0.2;
        v574 = 1 - 0.75 * math.clamp(v576, 0, 1) ^ 2;
        v573 = 1 - math.clamp(v576, 0, 1) ^ 2;
    elseif p555.RingState == "Out" then
        local v577 = RingTime / 0.6;
        v574 = 1 + 0.1 * v577;
        v573 = 0.7 * (1 - (1 - (1 - math.clamp(v577, 0, 1)) ^ 2));

        if v577 >= 1 then
            p555.RingState = "Off";
        end;
    end;

    local v578;

    if p555.RingState == "Off" then
        v578 = false;
    else
        v578 = v573 > 0.003;
    end;

    Ring.Visible = v578;

    if v578 then
        Ring.Size = UDim2.fromScale(v574 * 1.02, v574 * 1.02);
        Ring.Rotation = -p555.Spin * 0.45;
        Ring.ImageTransparency = 1 - math.clamp(v573, 0, 1);
        v563 = true;
    end;

    p555.Gui.Brightness = u7.Brightness * (1 + 0.28 * v561);
    p555.Gui.Enabled = v563;
    p555.Light.Brightness = v560 and 0.9 + 0.5 * v561 or (p555.Count > 0 and 0.25 * p555.Count / p555.Max or 0);
end;

function v12.RangerReticleLoop(u579) -- Line: 1705
    -- upvalues: u9 (ref), RunService (copy), GameSpeed (copy), u8 (copy)
    if u9 then
        return;
    end;

    u9 = RunService.Heartbeat:Connect(function(p580) -- Line: 1707
        -- upvalues: GameSpeed (ref), u8 (ref), u579 (copy), u9 (ref)
        local v581 = p580 * GameSpeed.Get();
        local v582 = false;

        for i, v in pairs(u8) do
            if i.Parent and (v.Gui.Parent and v.Root.Parent) then
                u579:RangerReticleStep(v, v581);
                v582 = true;
            else
                v.Gui:Destroy();
                v.Light:Destroy();
                u8[i] = nil;
            end;
        end;

        if not v582 then
            u9:Disconnect();
            u9 = nil;
        end;
    end);
end;

function v12.BearTrapThrow(u583, u584, u585, p586, u587, u588) -- Line: 1727
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy), Random_new_ret (copy)
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("TrapModel");
    end;

    if not Ranger then
        return;
    end;

    local u589 = Ranger:Clone();
    local u590 = {};

    for _, v in ipairs({ "JawA", "JawB" }) do
        local v591 = u589:FindFirstChild(v);

        if v591 then
            u590[v] = {
                Model = v591,
                Offset = u589:GetPivot():ToObjectSpace(v591:GetPivot()),
                Side = v == "JawA" and -1 or 1
            };
        end;
    end;

    local function place(p592, p593) -- Line: 1738
        -- upvalues: u589 (copy), u590 (copy)
        u589:PivotTo(p592);

        for _, v in pairs(u590) do
            v.Model:PivotTo(p592 * v.Offset * CFrame.Angles(0, 0, v.Side * math.rad(80 * p593)));
        end;
    end;

    local function carried() -- Line: 1744
        -- upvalues: u584 (copy)
        local v594 = u584 and u584.Parent and u584:FindFirstChild("Right Arm");

        return v594 and v594.CFrame * CFrame.new(0, -1.3, -0.2) * CFrame.Angles(1.5707963267948966, 0, 0) or nil;
    end;

    local u595 = false;
    local v596;

    if u584 then
        v596 = u584:FindFirstChild("HumanoidRootPart");
    else
        v596 = u584;
    end;

    local v597;

    if u585 then
        v597 = u585:FindFirstChild("HumanoidRootPart");
    else
        v597 = u585;
    end;

    u583:RangerCue("RangerTrapRattle", v596, p586 or 0, 1);
    u583:RangerCue("RangerTrapLand", v597, u588 or 0.98, 1, true, v596);
    GameSpeed.Delay(p586 or 0, function() -- Line: 1753
        -- upvalues: carried (copy), u595 (ref), u589 (copy), place (copy), u583 (copy), u584 (copy), RunService (ref)
        local v598 = carried();

        if not v598 or u595 then
            return;
        end;

        u589.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        place(v598, 1);
        local v599 = u583:DrawHand(u584);

        if v599 then
            u583:RangerPlace("TrapGrabGlint", CFrame.new(v599), 1);
        end;

        local u600 = nil;
        u600 = RunService.Heartbeat:Connect(function() -- Line: 1763
            -- upvalues: u595 (ref), u589 (ref), carried (ref), u600 (ref), place (ref)
            local v601 = not u595 and u589.Parent and carried();

            if v601 then
                place(v601, 1);

                return;
            end;

            u600:Disconnect();
        end);
    end);
    GameSpeed.Delay(u587 or 0.6, function() -- Line: 1772
        -- upvalues: u595 (ref), u585 (copy), u589 (copy), carried (copy), u583 (copy), u588 (copy), u587 (copy), GameSpeed (ref), RunService (ref), place (copy), Random_new_ret (ref)
        u595 = true;
        local v602 = u585 and u585:FindFirstChild("HumanoidRootPart");
        local u603 = u589.Parent and u589:GetPivot() or carried();

        if not (v602 and u603) then
            u589:Destroy();

            return;
        end;

        u589.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local u604 = u583:GroundCFrame(v602, { u585 });
        local u605 = u604.Position + Vector3.new(0, 0.02, 0);
        local math_max_ret = math.max(0.1, (u588 or 0.98) - (u587 or 0.6));
        local u606 = u583:RangerTrapTrail(u589);
        local u607 = GameSpeed.Clock();
        local u608 = nil;
        u608 = RunService.Heartbeat:Connect(function() -- Line: 1787
            -- upvalues: GameSpeed (ref), u607 (copy), math_max_ret (copy), u603 (copy), u605 (copy), u604 (copy), place (ref), u608 (ref), u606 (copy), u583 (ref), Random_new_ret (ref), u585 (ref), u589 (ref)
            local v609 = (GameSpeed.Clock() - u607) / math_max_ret;
            local math_clamp_ret = math.clamp(v609, 0, 1);
            local v610 = u603.Position:Lerp(u605, math_clamp_ret);
            local v611 = math.sin(3.141592653589793 * math_clamp_ret) * 4;
            local v612 = v610 + Vector3.new(0, v611, 0);
            local v613 = (1 - math_clamp_ret) * 3.141592653589793 * 3;
            local v614 = u603.Rotation:Lerp(u604.Rotation, math_clamp_ret);
            place(CFrame.new(v612) * v614 * CFrame.Angles(v613, 0, v613 * 0.4), 1 - math_clamp_ret);

            if math_clamp_ret >= 1 then
                u608:Disconnect();
                place(CFrame.new(u605) * u604.Rotation, 0);

                if u606 then
                    for _, v in ipairs(u606) do
                        game.Debris:AddItem(v, 0.3);
                    end;
                end;

                u583:RangerPlace("TrapLand", u604, 1);
                u583:CameraShake(0.1, 0.12);
                GameSpeed.Delay(0.12, function() -- Line: 1803
                    -- upvalues: u583 (ref), u604 (ref), Random_new_ret (ref)
                    for i = 1, 2 do
                        u583:RangerPlace("JawGlint", u604 * CFrame.new(Random_new_ret:NextNumber(-0.8, 0.8), 0.35, Random_new_ret:NextNumber(-0.2, 0.2)), 1);
                        local _ = i;
                    end;
                end);
                u583.RangerTraps = u583.RangerTraps or {};
                local v615 = u583.RangerTraps[u585];

                if v615 and v615.Model ~= u589 then
                    v615.Model:Destroy();
                end;

                local u616 = {
                    Snapped = false,
                    Model = u589,
                    Place = place,
                    Ground = u604
                };
                u583.RangerTraps[u585] = u616;
                task.spawn(function() -- Line: 1815
                    -- upvalues: u585 (ref), u589 (ref), u616 (copy), u583 (ref)
                    local v617 = os.clock() + 2;

                    while os.clock() < v617 and not u585:GetAttribute("Snared") do
                        task.wait(0.1);
                    end;

                    while u589.Parent and (u585.Parent and (u585:GetAttribute("Snared") and (u585:GetAttribute("Health") or 1) > 0)) do
                        task.wait(0.15);
                    end;

                    task.wait(0.4);

                    if u589.Parent and not u616.Snapped then
                        u583:SinkTrap(u616);
                    end;
                end);
            end;
        end);
    end);
end;

function v12.SinkTrap(p618, p619) -- Line: 1834
    -- upvalues: TweenService (copy)
    local Model = p619.Model;

    if p618.RangerTraps then
        for i, v in pairs(p618.RangerTraps) do
            if v == p619 then
                p618.RangerTraps[i] = nil;
            end;
        end;
    end;

    for _, descendant in ipairs(Model:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            TweenService:Create(descendant, TweenInfo.new(0.5), {
                Transparency = 1
            }):Play();
        end;
    end;

    game.Debris:AddItem(Model, 0.6);
end;

function v12.BearTrapSnap(u620, p621, p622) -- Line: 1851
    -- upvalues: GameSpeed (copy), RunService (copy), Color3_fromRGB_ret7 (copy)
    local u623 = u620.RangerTraps and u620.RangerTraps[p621];
    local v624;

    if p621 then
        v624 = p621:FindFirstChild("HumanoidRootPart");
    else
        v624 = p621;
    end;

    if not v624 then
        return;
    end;

    local u625 = u623 and u623.Ground or u620:GroundCFrame(v624, { p621 });
    u620:RangerCue("RangerTrapSnap", v624, 0.15, 1, true);

    if u623 then
        u623.Snapped = true;
        GameSpeed.Delay(0.06, function() -- Line: 1859
            -- upvalues: GameSpeed (ref), RunService (ref), u623 (copy), u625 (copy)
            local u626 = GameSpeed.Clock();
            local u627 = nil;
            u627 = RunService.Heartbeat:Connect(function() -- Line: 1862
                -- upvalues: GameSpeed (ref), u626 (copy), u623 (ref), u625 (ref), u627 (ref)
                local v628 = (GameSpeed.Clock() - u626) / 0.09;
                local math_clamp_ret = math.clamp(v628, 0, 1);

                if u623.Model.Parent then
                    u623.Place(CFrame.new(u625.Position + Vector3.new(0, 0.02, 0)) * u625.Rotation, math_clamp_ret);
                end;

                if math_clamp_ret >= 1 then
                    u627:Disconnect();
                end;
            end);
        end);
        GameSpeed.Delay(0.9, function() -- Line: 1872
            -- upvalues: u620 (copy), u623 (copy)
            u620:SinkTrap(u623);
        end);
    end;

    GameSpeed.Delay(0.15, function() -- Line: 1876
        -- upvalues: u620 (copy), u625 (copy), Color3_fromRGB_ret7 (ref)
        u620:RangerPlace("TrapBite", u625, 1);
        u620:RangerFlash(u625.Position + Vector3.new(0, 0.5, 0), Color3_fromRGB_ret7, 14, 5, 0.25);
        u620:CameraShake(0.3, 0.24);
    end);
end;

function v12.RainBarrage(u629, p630, p631, p632, u633) -- Line: 1883
    -- upvalues: GameSpeed (copy), Random_new_ret (copy)
    for i, v in ipairs(p630 or {}) do
        GameSpeed.Delay(math.max(0, p631 + (i - 1) * (p632 or 0.05) - 0.28), function() -- Line: 1887
            -- upvalues: v (copy), u629 (copy), u633 (copy), Random_new_ret (ref), GameSpeed (ref), i (copy)
            local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");
            local v634 = u629:BodyPart(v);

            if not (HumanoidRootPart and v634) then
                return;
            end;

            local v635 = u629:GroundCFrame(HumanoidRootPart, { v });
            local ExtentsSize = v:GetExtentsSize();
            local v636 = math.max(ExtentsSize.X, ExtentsSize.Z) * 0.7;
            local math_clamp_ret = math.clamp(v636, 1.8, 6);

            for i2 = 1, 5 do
                local u637;

                if i2 == 1 then
                    u637 = not u633;
                else
                    u637 = false;
                end;

                local v638 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local v639 = Random_new_ret:NextNumber(0.6, math_clamp_ret);
                local u640, v641, v642, v643;

                if u637 then
                    local Position = v634.Position;
                    local v644 = Random_new_ret:NextNumber(-0.3, 0.3);
                    local v645 = Random_new_ret:NextNumber(0, 0.6);
                    u640 = Position + Vector3.new(v644, v645, 0);

                    if not u640 then
                        v641 = v635.Position;
                        v642 = math.cos(v638) * v639;
                        v643 = math.sin(v638) * v639;
                        u640 = v641 + Vector3.new(v642, 0.25, v643);
                    end;
                else
                    v641 = v635.Position;
                    v642 = math.cos(v638) * v639;
                    v643 = math.sin(v638) * v639;
                    u640 = v641 + Vector3.new(v642, 0.25, v643);
                end;

                local v646 = Random_new_ret:NextNumber(3, 5);
                local u647 = u640 + Vector3.new(v646, 22, Random_new_ret:NextNumber(-1.5, 1.5));
                local v648 = u637 and 0 or Random_new_ret:NextNumber(-0.06, 0.08);
                GameSpeed.Delay(math.max(0, v648), function() -- Line: 1901
                    -- upvalues: u629 (ref), u647 (copy), u640 (copy), u637 (copy), v (ref)
                    u629:FlyArrow(u647, function() -- Line: 1902
                        -- upvalues: u640 (ref)
                        return u640;
                    end, 0.28, 0, 0.26, nil, nil, function(p649, p650) -- Line: 1902
                        -- upvalues: u637 (ref), u629 (ref), v (ref)
                        if u637 then
                            u629:ArrowHit(v, p649, p650, 0.8);

                            return;
                        end;

                        u629:RangerAt("RainImpact", CFrame.new(p649));
                        u629:StickGround(p649, p650);
                    end);
                end);
                local _ = i2;
            end;

            if i == 1 then
                u629:PlaySoundOnBeat("ArrowRainLand", HumanoidRootPart, 0.28);
                GameSpeed.Delay(0.28, function() -- Line: 1914
                    -- upvalues: u629 (ref)
                    u629:CameraShake(0.16, 0.16);
                end);
            end;
        end);
    end;
end;

function v12.RangerRainPlan(u651, u652, p653, p654) -- Line: 1922
    -- upvalues: GameSpeed (copy), Random_new_ret (copy), u2 (copy)
    local v655;

    if u652 then
        v655 = u652:FindFirstChild("HumanoidRootPart");
    else
        v655 = u652;
    end;

    for _, v in ipairs(p654.Shots or {}) do
        u651:RangerCue("BowDraw", v655, math.max(0, v - 0.85), 0.75);
        u651:RangerCue("RangerVolley", v655, v, 1, true);
        GameSpeed.Delay(v, function() -- Line: 1927
            -- upvalues: u651 (copy), u652 (copy), GameSpeed (ref), Random_new_ret (ref)
            local v656 = u651:TakeNocked(u652);
            local u657, u658, v659 = u651:RangerAimDirection(u652);

            if not u658 then
                return;
            end;

            if v656 then
                u657 = v656.LookVector;
            end;

            local u660 = v656 and v656.Position - v656.LookVector * 2.51 or (v659 or u658 - u657 * 2.6);
            u651:RangerRelease(u652, u658, u657, nil, 1.25);

            for i = 1, 6 do
                GameSpeed.Delay((i - 1) * 0.02, function() -- Line: 1939
                    -- upvalues: i (copy), u660 (copy), u658 (copy), u657 (ref), Random_new_ret (ref), u651 (ref)
                    local v661 = i == 1 and u660 or u658 - u657 * 2.6;
                    local v662 = Random_new_ret:NextNumber(-3, 3);
                    local v663 = Random_new_ret:NextNumber(-1, 4);
                    local u664 = v661 + u657 * 32 + Vector3.new(v662, v663, Random_new_ret:NextNumber(-3, 3));
                    u651:RangerArrow(v661, u657, function() -- Line: 1942
                        -- upvalues: u664 (copy)
                        return u664;
                    end, {
                        FromTail = true,
                        Flight = 0.32,
                        Width = 0.3,
                        TrailLife = 0.16,
                        Model = i == 1 and "NockArrow" or "ArrowModel"
                    });
                end);
                local _ = i;
            end;
        end);
    end;

    for _, v in ipairs(u2) do
        u651:ArrowToHand(u652, v);
        u651:RangerCue("RangerQuiver", v655, v - 0.1, 0.72);
    end;

    local v665;

    if p653 then
        v665 = p653[1];
    else
        v665 = p653;
    end;

    if v665 then
        v665 = v665:FindFirstChild("HumanoidRootPart");
    end;

    for _, v in ipairs(p654.Lands or {}) do
        u651:RangerVolley(u652, p653, v, p654.Stagger);
        u651:RangerCue("RangerDescend", v665, v, 1, true, v655);
        u651:RangerCue("RangerImpact", v665, v, 0.6, true, v655);
        GameSpeed.Delay(v, function() -- Line: 1959
            -- upvalues: u651 (copy)
            u651:CameraShake(0.16, 0.16);
        end);
    end;

    for _, v in ipairs(p654.Misses or {}) do
        u651:RangerVolley(u652, p653, v, p654.Stagger, true);
        u651:RangerCue("RangerDescend", v665, v, 1, true, v655);
        GameSpeed.Delay(v, function() -- Line: 1966
            -- upvalues: u651 (copy)
            u651:CameraShake(0.1, 0.12);
        end);
    end;
end;

function v12.RangerArrowRain(u666, u667, p668, p669, p670, p671, p672, p673) -- Line: 1972
    -- upvalues: GameSpeed (copy), Random_new_ret (copy)
    if type(p669) == "table" then
        u666:RangerRainPlan(u667, p668, p669);

        return;
    end;

    local v674 = p669 or 0.82;
    local v675 = p670 or 1.55;
    local v676 = p672 or 0.42;
    local v677 = p673 or 0.05;
    u666:DrawString(u667, 0.3, v674);
    u666:HoldArrow(u667, 0.3, v674);
    local u678;

    if u667 then
        u678 = u667:FindFirstChild("HumanoidRootPart");
    else
        u678 = u667;
    end;

    u666:PlaySoundOnBeat("BowDraw", u678, 0.42);
    GameSpeed.Delay(v674, function() -- Line: 1986
        -- upvalues: u666 (copy), u667 (copy), u678 (copy), Random_new_ret (ref), GameSpeed (ref)
        local u679 = u666:BowRest(u667);

        if not u679 then
            return;
        end;

        u666:RangerAt("VolleyUp", CFrame.lookAt(u679, u679 + Vector3.new(0, 1, -0.35)));
        u666:PlaySound("VolleyRelease", u678);

        for i = 1, 6 do
            local v680 = Random_new_ret:NextNumber(-2.5, 2.5);
            local Vector3_new_ret = Vector3.new(v680, 26, Random_new_ret:NextNumber(-6, -2));
            GameSpeed.Delay((i - 1) * 0.02, function() -- Line: 1993
                -- upvalues: u666 (ref), u679 (copy), Vector3_new_ret (copy)
                u666:FlyArrow(u679, function() -- Line: 1994
                    -- upvalues: u679 (ref), Vector3_new_ret (ref)
                    return u679 + Vector3_new_ret;
                end, 0.32, 0, 0.3);
            end);
            local _ = i;
        end;
    end);

    for i = 1, p671 or 1 do
        u666:RainBarrage(p668, v675 + (i - 1) * v676, v677);
        local _ = i;
    end;
end;

function v12.StickGround(p681, p682, p683) -- Line: 2004
    -- upvalues: GameSpeed (copy), TweenService (copy)
    local u684 = p681:ArrowClone();

    if not u684 then
        return;
    end;

    u684:PivotTo(CFrame.lookAt(p682 - p683 * 0.6, p682 + p683));
    local u685 = {};

    for _, descendant in ipairs(u684:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(u685, descendant);
        end;
    end;

    GameSpeed.Delay(1.1, function() -- Line: 2014
        -- upvalues: u685 (copy), TweenService (ref), u684 (copy)
        for _, v in ipairs(u685) do
            TweenService:Create(v, TweenInfo.new(0.35), {
                Transparency = 1
            }):Play();
        end;

        game.Debris:AddItem(u684, 0.4);
    end);
end;

local function stageClient() -- Line: 2022
    local Parent = script.Parent.Parent;

    if Parent then
        Parent = Parent:FindFirstChild("ClientHandler");
    end;

    if not Parent then
        return nil;
    end;

    local success, result = pcall(require, Parent);

    if success and (type(result) == "table" and result.State == "Game") then
        return result;
    end;

    return nil;
end;

function v12.RangerLift(p686, p687, p688) -- Line: 2035
    -- upvalues: Staging (copy), u11 (copy), TweenService (copy), GameSpeed (copy)
    local Parent = script.Parent.Parent;

    if Parent then
        Parent = Parent:FindFirstChild("ClientHandler");
    end;

    local v689;

    if Parent then
        local v690;
        v690, v689 = pcall(require, Parent);

        if not (v690 and (type(v689) == "table" and v689.State == "Game")) then
            v689 = nil;
        end;
    else
        v689 = nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("CameraPart");
    end;

    if not (v689 and (Map and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable)) then
        return nil;
    end;

    local v691 = Staging.Settings(Map);
    v691.Pitch = v691.Pitch + u11.Tilt;
    local table_clone_ret = table.clone(p687);

    for _, v in ipairs({ "Enemies", "Players" }) do
        local v692 = workspace:FindFirstChild(v);

        for _, v2 in ipairs(v692 and v692:GetChildren() or {}) do
            if v2.PrimaryPart and v689:IsStagedFighter(v2) then
                local Attribute = v2:GetAttribute("StageHome");
                local v693 = Staging.Origin(v2);
                Staging.Corners(typeof(Attribute) == "CFrame" and Attribute and Attribute or v693, Staging.ModelBox(v2, v693), table_clone_ret);
            end;
        end;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local Fit = Staging.Fit;
    local v694 = Staging.Rotation(Map, v691);
    local FieldOfView = workspace_CurrentCamera.FieldOfView;
    local v695 = ViewportSize.X / math.max(ViewportSize.Y, 1);
    local success, result = pcall(Fit, v694, table_clone_ret, FieldOfView, v695, u11.Frame);

    if not success then
        return nil;
    end;

    local v696 = v689:UnderCeiling(result);

    if v689.StageTween then
        v689.StageTween:Cancel();
    end;

    local v697 = TweenService:Create(workspace_CurrentCamera, GameSpeed.TweenInfo(p688, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = v696
    });
    v689.StageTween = v697;
    v697:Play();

    return v697;
end;

function v12.RangerSettle(p698, p699, p700) -- Line: 2071
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if not p699 then
        return;
    end;

    local Parent = script.Parent.Parent;

    if Parent then
        Parent = Parent:FindFirstChild("ClientHandler");
    end;

    local v701;

    if Parent then
        local v702;
        v702, v701 = pcall(require, Parent);

        if not (v702 and (type(v701) == "table" and v701.State == "Game")) then
            v701 = nil;
        end;
    else
        v701 = nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (v701 and (v701.StageTween == p699 and (v701.StageCamera and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable))) then
        return;
    end;

    local v703 = TweenService:Create(workspace_CurrentCamera, GameSpeed.TweenInfo(p700, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = v701.StageCamera
    });
    v701.StageTween = v703;
    v703:Play();
end;

function v12.RangerNockTint(p704, p705, p706) -- Line: 2085
    -- upvalues: u5 (copy)
    local v707 = u5[p705];

    if not v707 then
        return;
    end;

    for _, v in ipairs(v707.Parts) do
        if string.find(v.Name, "Head") then
            if p706 then
                if not v:GetAttribute("BaseColour") then
                    v:SetAttribute("BaseColour", v.Color);
                    v:SetAttribute("BaseMaterial", v.Material.Name);
                end;

                v.Color = p706;
                v.Material = Enum.Material.Neon;
            elseif v:GetAttribute("BaseColour") then
                v.Color = v:GetAttribute("BaseColour");
                v.Material = Enum.Material[v:GetAttribute("BaseMaterial")];
                v:SetAttribute("BaseColour", nil);
                v:SetAttribute("BaseMaterial", nil);
            end;
        end;
    end;
end;

local function bonePoint(p708) -- Line: 2109
    return p708:IsA("Bone") and p708.TransformedWorldCFrame.Position or p708.WorldPosition;
end;

function v12.RangerStringFlash(u709, p710, u711) -- Line: 2113
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local _, u712 = u709:Bow(p710);
    local u713;

    if u712 then
        u713 = u712:FindFirstChild("StringTop", true);
    else
        u713 = u712;
    end;

    local u714;

    if u712 then
        u714 = u712:FindFirstChild("StringNock", true);
    else
        u714 = u712;
    end;

    local u715;

    if u712 then
        u715 = u712:FindFirstChild("StringBottom", true);
    else
        u715 = u712;
    end;

    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("Moves");
    end;

    if Ranger then
        Ranger = Ranger:FindFirstChild("UltStringCore", true);
    end;

    local Ranger2 = FX.Skills:FindFirstChild("Ranger");

    if Ranger2 then
        Ranger2 = Ranger2:FindFirstChild("Moves");
    end;

    if Ranger2 then
        Ranger2 = Ranger2:FindFirstChild("UltStringHalo", true);
    end;

    if not (u713 and (u714 and (u715 and (Ranger and Ranger2)))) then
        return;
    end;

    local u716 = u711 + 0.14;
    local u717 = {};

    for _, v in ipairs({
        { Ranger, 0.08, 0.35 },
        { Ranger2, 0.15, 0.2 }
    }) do
        local v718 = v;

        for i, v2 in ipairs({
            { u713, u714 },
            { u714, u715 }
        }) do
            local v719 = v718[1]:Clone();
            v719.Attachment0 = v2[1];
            v719.Attachment1 = v2[2];
            v719.Parent = u712;
            local v720 = {
                Beam = v719,
                Width = v718[2],
                Tail = v718[3],
                Half = i,
                Alpha = v718[1]:GetAttribute("Alpha") or 1
            };
            table.insert(u717, v720);
        end;
    end;

    local function spans() -- Line: 2134
        -- upvalues: u713 (copy), u714 (copy), u715 (copy)
        local v721 = u713;
        local v722 = v721:IsA("Bone") and v721.TransformedWorldCFrame.Position or v721.WorldPosition;
        local v723 = u714;
        local v724 = v723:IsA("Bone") and v723.TransformedWorldCFrame.Position or v723.WorldPosition;
        local v725 = u715;
        local v726 = v725:IsA("Bone") and v725.TransformedWorldCFrame.Position or v725.WorldPosition;

        return v722, v724, v726, (v724 - v722).Magnitude, (v726 - v724).Magnitude;
    end;

    local function spot(p727) -- Line: 2138
        -- upvalues: u713 (copy), u714 (copy), u715 (copy)
        local v728 = u713;
        local v729 = v728:IsA("Bone") and v728.TransformedWorldCFrame.Position or v728.WorldPosition;
        local v730 = u714;
        local v731 = v730:IsA("Bone") and v730.TransformedWorldCFrame.Position or v730.WorldPosition;
        local v732 = u715;
        local v733 = v732:IsA("Bone") and v732.TransformedWorldCFrame.Position or v732.WorldPosition;
        local Magnitude = (v731 - v729).Magnitude;
        local Magnitude2 = (v733 - v731).Magnitude;
        local v734 = math.clamp(p727, 0, 1) * (Magnitude + Magnitude2);

        if v734 <= Magnitude then
            return v729:Lerp(v731, Magnitude > 0 and v734 / Magnitude or 0);
        end;

        return v731:Lerp(v733, Magnitude2 > 0 and (v734 - Magnitude) / Magnitude2 or 1);
    end;

    u709:RangerFollow(u709:RangerPlace("UltStringSpark", CFrame.new(spot(0)), 1), function(p735) -- Line: 2147
        -- upvalues: u712 (copy), spot (copy), u711 (copy)
        return u712.Parent and CFrame.new(spot(p735 / u711)) or nil;
    end, u711 + 0.05);
    u709:RangerPlace("UltStringEnd", CFrame.new(spot(0)), 0.82, {
        Set = {
            StringEndGlint = {
                Life = 0.2
            },
            StringEndGlow = {
                Count = 0
            }
        }
    });
    GameSpeed.Delay(u711, function() -- Line: 2151
        -- upvalues: u712 (copy), u709 (copy), spot (copy)
        if u712.Parent then
            u709:RangerPlace("UltStringEnd", CFrame.new(spot(1)), 1);
        end;
    end);
    local u736 = GameSpeed.Clock();
    local u737 = nil;
    u737 = RunService.Heartbeat:Connect(function() -- Line: 2158
        -- upvalues: GameSpeed (ref), u736 (copy), u716 (copy), u712 (copy), u737 (ref), u717 (copy), u713 (copy), u714 (copy), u715 (copy), u711 (copy)
        local v738 = GameSpeed.Clock() - u736;

        if u716 <= v738 or not u712.Parent then
            u737:Disconnect();

            for _, v in ipairs(u717) do
                v.Beam:Destroy();
            end;

            return;
        end;

        local v739 = u713;
        local v740 = v739:IsA("Bone") and v739.TransformedWorldCFrame.Position or v739.WorldPosition;
        local v741 = u714;
        local v742 = v741:IsA("Bone") and v741.TransformedWorldCFrame.Position or v741.WorldPosition;
        local v743 = u715;
        local v744 = v743:IsA("Bone") and v743.TransformedWorldCFrame.Position or v743.WorldPosition;
        local Magnitude = (v742 - v740).Magnitude;
        local v745 = Magnitude / math.max(Magnitude + (v744 - v742).Magnitude, 0.001);
        local math_min_ret = math.min(1.15, v738 / u711);
        local math_max_ret = math.max(0, 1 - v738 / u716);

        for _, v in ipairs(u717) do
            local v746, v747;

            if v.Half == 2 then
                v746 = v745;
                v747 = 1;
            else
                v747 = v745;
                v746 = 0;
            end;

            local v748 = v;
            local v749 = {};

            for i = 0, 17 do
                local v750 = i / 17;
                local v751 = v746 + (v747 - v746) * v750;
                local v752 = v751 < math_min_ret and (v748.Tail * math_max_ret or 0) or 0;
                local v753 = math.exp(-((v751 - math_min_ret) / v748.Width) ^ 2) + v752;
                local v754 = math.min(1, v753) * v748.Alpha;
                local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                local v755 = 1 - math.clamp(v754, 0, 1);
                table.insert(v749, NumberSequenceKeypoint_new(v750, v755));
                local _ = i;
            end;

            v748.Beam.Transparency = NumberSequence.new(v749);
        end;
    end);
end;

function v12.RangerEyeFlare(p756, p757) -- Line: 2189
    -- upvalues: FX (copy), u11 (copy), GameSpeed (copy)
    if p757 then
        p757 = p757:FindFirstChild("Head");
    end;

    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("Moves");
    end;

    if Ranger then
        Ranger = Ranger:FindFirstChild("UltEyeFlare", true);
    end;

    if not (p757 and Ranger) then
        return;
    end;

    local v758 = Ranger:Clone();
    v758.Position = u11.EyePoint;
    v758.Parent = p757;
    p756:TriggerEmitters(v758);
    game.Debris:AddItem(v758, GameSpeed.Time(0.6) + 0.4);
    local Ranger2 = FX.Skills:FindFirstChild("Ranger");

    if Ranger2 then
        Ranger2 = Ranger2:FindFirstChild("Moves");
    end;

    if Ranger2 then
        Ranger2 = Ranger2:FindFirstChild("UltEyeTrail", true);
    end;

    if not Ranger2 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = u11.EyePoint + Vector3.new(0, 0.11, 0);
    Attachment.Parent = p757;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = u11.EyePoint - Vector3.new(0, 0.11, 0);
    Attachment2.Parent = p757;
    local u759 = Ranger2:Clone();
    u759.Attachment0 = Attachment;
    u759.Attachment1 = Attachment2;
    u759.Parent = p757;
    GameSpeed.Delay(0.55, function() -- Line: 2214
        -- upvalues: u759 (copy)
        u759.Enabled = false;
    end);

    for _, v in ipairs({ u759, Attachment, Attachment2 }) do
        game.Debris:AddItem(v, GameSpeed.Time(0.55) + Ranger2.Lifetime + 0.2);
    end;
end;

function v12.RangerWake(p760, p761, p762) -- Line: 2222
    -- upvalues: FX (copy), GameSpeed (copy)
    local Ranger = FX.Skills:FindFirstChild("Ranger");

    if Ranger then
        Ranger = Ranger:FindFirstChild("Moves");
    end;

    if Ranger then
        Ranger = Ranger:FindFirstChild("UltWake", true);
    end;

    if not (Ranger and p761) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0.75, -1, 0);
    Attachment.Parent = p761;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(-0.75, -1, 0);
    Attachment2.Parent = p761;
    local u763 = Ranger:Clone();
    u763.Attachment0 = Attachment;
    u763.Attachment1 = Attachment2;
    u763.Parent = p761;
    GameSpeed.Delay(p762, function() -- Line: 2237
        -- upvalues: u763 (copy)
        u763.Enabled = false;
    end);

    for _, v in ipairs({ u763, Attachment, Attachment2 }) do
        game.Debris:AddItem(v, GameSpeed.Time(p762) + Ranger.Lifetime + 0.2);
    end;
end;

function v12.RangerUltHit(p764, p765, p766, p767) -- Line: 2245
    -- upvalues: Color3_fromRGB_ret11 (copy), FX (copy)
    p764:RangerHit(p765, p766, p767, 2, true, false);
    local v768 = math.abs(p767.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    p764:RangerPlace("UltHeadshot", CFrame.lookAt(p766, p766 + p767, v768), 1);
    p764:RangerFlash(p766, Color3_fromRGB_ret11, 22, 6, 0.4);
    p764:HitStop({ p765 }, 0.12);
    p764:CameraShake(0.7, 0.35);
    local CritCorrection = FX.Combat:FindFirstChild("CritCorrection");

    if CritCorrection then
        p764:ImpactFrame(CritCorrection);
    end;
end;

function v12.RangerDeathShot(u769, u770, u771, p772, p773) -- Line: 2257
    -- upvalues: u11 (copy), GameSpeed (copy), FX (copy), Random_new_ret (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret4 (copy), ColorSequence_new_ret (copy), ColorSequence_new_ret2 (copy), ColorSequence_new_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret3 (copy)
    local v774 = p772 or {};
    local u775 = v774.FireTime or 2.55;
    local u776 = v774.FlightTime or 0.18;
    local v777 = v774.LandTime or 3.37;
    local u778;

    if u770 then
        u778 = u770:FindFirstChild("HumanoidRootPart");
    else
        u778 = u770;
    end;

    local u779 = u769:BodyPart(u771);

    if not (u778 and u779) then
        return;
    end;

    local u780 = u771:FindFirstChild("Head") or u779;
    local u781 = p773 == true;
    local v782 = u779.Position - u778.Position;
    local Vector3_new_ret = Vector3.new(v782.X, 0, v782.Z);
    local u783 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or nil;

    if not u783 then
        local LookVector = u778.CFrame.LookVector;
        local Vector3_new_ret2 = Vector3.new(LookVector.X, 0, LookVector.Z);
        u783 = Vector3_new_ret2.Magnitude > 0.01 and Vector3_new_ret2.Unit or nil or Vector3.new(0, 0, -1);
    end;

    u769:RangerCue("RangerUltLeap", u778, u11.TakeOff, 1, true);
    u769:RangerCue("BowDraw", u778, u11.Draw, 1);
    u769:RangerCue("RangerStringFlash", u778, u11.Flash, 1, true);
    u769:RangerCue("RangerEyeFlare", u778, u11.Eye, 1, true);
    u769:RangerCue("RangerGather", u778, u775 - 0.03, 1, true);
    u769:RangerCue("RangerUltRelease", u778, u775, 1, true);
    u769:RangerCue("RangerUltImpact", u780, u775 + u776, 1, true, u778);
    u769:RangerCue("RangerLand", u778, v777, 1, true);
    u769:RangerCue("RangerQuiver", u778, u11.Quiver, 0.7);
    u769:ArrowToHand(u770, u11.Hand);
    GameSpeed.Delay(u11.Pull, function() -- Line: 2280
        -- upvalues: u769 (copy), u770 (copy), FX (ref), u11 (ref), Random_new_ret (ref)
        local u784 = u769:RangerFeet(u770);
        local Ranger = FX.Skills:FindFirstChild("Ranger");

        if Ranger then
            Ranger = Ranger:FindFirstChild("Moves");
        end;

        if Ranger then
            Ranger = Ranger:FindFirstChild("GatherPull", true);
        end;

        if not (u784 and Ranger) then
            return;
        end;

        local u785 = false;
        local u786 = 6;
        local u787 = 0.1;
        local u788 = true;
        u769:RangerScatter(Ranger:FindFirstChild("PullLeafG"), u11.PullFor, 12, function() -- Line: 975
            -- upvalues: Random_new_ret (ref), u785 (copy), u786 (copy), u784 (copy), u787 (copy), u788 (copy)
            local v789 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v790 = u785 and u786;

            if not v790 then
                local v791 = Random_new_ret:NextNumber();
                v790 = math.sqrt(v791) * u786;
            end;

            local v792 = math.cos(v789) * v790;
            local v793 = math.sin(v789) * v790;
            local v794 = u784 + Vector3.new(v792, u787, v793);
            local Vector3_new_ret2 = Vector3.new(u784.X, v794.Y, u784.Z);

            if (Vector3_new_ret2 - v794).Magnitude < 0.3 then
                return nil;
            end;

            local CFrame_lookAt_ret = CFrame.lookAt(v794, Vector3_new_ret2);

            if u788 then
                CFrame_lookAt_ret = CFrame_lookAt_ret * CFrame.Angles(0, -0.5585053606381855, 0) * CFrame.Angles(0.20943951023931956, 0, 0);
            end;

            return CFrame_lookAt_ret;
        end);
        local u795 = false;
        local u796 = 6;
        local u797 = 0.1;
        local u798 = true;
        u769:RangerScatter(Ranger:FindFirstChild("PullLeafB"), u11.PullFor, 8, function() -- Line: 975
            -- upvalues: Random_new_ret (ref), u795 (copy), u796 (copy), u784 (copy), u797 (copy), u798 (copy)
            local v799 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v800 = u795 and u796;

            if not v800 then
                local v801 = Random_new_ret:NextNumber();
                v800 = math.sqrt(v801) * u796;
            end;

            local v802 = math.cos(v799) * v800;
            local v803 = math.sin(v799) * v800;
            local v804 = u784 + Vector3.new(v802, u797, v803);
            local Vector3_new_ret2 = Vector3.new(u784.X, v804.Y, u784.Z);

            if (Vector3_new_ret2 - v804).Magnitude < 0.3 then
                return nil;
            end;

            local CFrame_lookAt_ret = CFrame.lookAt(v804, Vector3_new_ret2);

            if u798 then
                CFrame_lookAt_ret = CFrame_lookAt_ret * CFrame.Angles(0, -0.5585053606381855, 0) * CFrame.Angles(0.20943951023931956, 0, 0);
            end;

            return CFrame_lookAt_ret;
        end);
        local u805 = true;
        local u806 = 5;
        local u807 = 0.3;
        local u808 = false;
        u769:RangerScatter(Ranger:FindFirstChild("PullDust"), u11.PullFor, 10, function() -- Line: 975
            -- upvalues: Random_new_ret (ref), u805 (copy), u806 (copy), u784 (copy), u807 (copy), u808 (copy)
            local v809 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v810 = u805 and u806;

            if not v810 then
                local v811 = Random_new_ret:NextNumber();
                v810 = math.sqrt(v811) * u806;
            end;

            local v812 = math.cos(v809) * v810;
            local v813 = math.sin(v809) * v810;
            local v814 = u784 + Vector3.new(v812, u807, v813);
            local Vector3_new_ret2 = Vector3.new(u784.X, v814.Y, u784.Z);

            if (Vector3_new_ret2 - v814).Magnitude < 0.3 then
                return nil;
            end;

            local CFrame_lookAt_ret = CFrame.lookAt(v814, Vector3_new_ret2);

            if u808 then
                CFrame_lookAt_ret = CFrame_lookAt_ret * CFrame.Angles(0, -0.5585053606381855, 0) * CFrame.Angles(0.20943951023931956, 0, 0);
            end;

            return CFrame_lookAt_ret;
        end);
    end);
    local u815 = nil;
    GameSpeed.Delay(u11.Lift, function() -- Line: 2291
        -- upvalues: u778 (copy), u11 (ref), u780 (copy), u815 (ref), u769 (copy)
        if not u778.Parent then
            return;
        end;

        local v816 = {};

        for _, v in ipairs(u11.Focus) do
            table.insert(v816, u778.CFrame:PointToWorldSpace(v));
        end;

        if u780.Parent then
            table.insert(v816, u780.Position + Vector3.new(0, 1.2, 0));
        end;

        u815 = u769:RangerLift(v816, u11.LiftFor);
    end);
    GameSpeed.Delay(u11.Settle, function() -- Line: 2304
        -- upvalues: u769 (copy), u815 (ref), u11 (ref)
        u769:RangerSettle(u815, u11.SettleFor);
    end);
    GameSpeed.Delay(u11.TakeOff, function() -- Line: 2307
        -- upvalues: u778 (copy), u769 (copy), u770 (copy), u783 (copy), Color3_fromRGB_ret10 (ref)
        if not u778.Parent then
            return;
        end;

        local Position = u769:GroundCFrame(u778, { u770 }).Position;
        u769:RangerPlace("UltTakeOff", CFrame.lookAt(Position, Position + u783), 1);
        u769:RangerTunnel(Position, function() -- Line: 2313
            -- upvalues: Position (copy)
            return Position + Vector3.new(0, 13, 0);
        end, 0.45, {
            Width = 2.6,
            Power = 1.3,
            Base = 0.3,
            Alpha = 0.8,
            Brightness = 1.4,
            Speed = 8,
            Colour = Color3_fromRGB_ret10,

            Along = function(p817) -- Line: 2315, Name: Along
                return math.min(1, p817 * 5) * (1 - p817 * 0.7);
            end
        });
        local u818 = u770:FindFirstChild("Torso") or u778;
        u769:RangerFollow(u769:RangerPlace("UltRush", CFrame.new(u818.Position), 1), function() -- Line: 2320
            -- upvalues: u818 (copy)
            return u818.Parent and CFrame.new(u818.Position) or nil;
        end, 0.5);
        u769:RangerWake(u818, 0.6);
        u769:CameraShake(0.28, 0.22);
    end);

    for _, v in ipairs(u11.Ghosts) do
        GameSpeed.Delay(v, function() -- Line: 2327
            -- upvalues: u770 (copy), u769 (copy), Color3_fromRGB_ret4 (ref)
            if u770.Parent then
                u769:Afterimage(u770, Color3_fromRGB_ret4);
            end;
        end);
    end;

    GameSpeed.Delay(u11.Flash, function() -- Line: 2333
        -- upvalues: u769 (copy), u770 (copy), u11 (ref)
        u769:RangerStringFlash(u770, u11.FlashFor);
    end);
    GameSpeed.Delay(u11.Gather, function() -- Line: 2336
        -- upvalues: u769 (copy), u770 (copy), u775 (copy), u11 (ref), GameSpeed (ref), u781 (copy), ColorSequence_new_ret (ref), ColorSequence_new_ret2 (ref), ColorSequence_new_ret3 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret8 (ref)
        local v819, v820 = u769:RangerTip(u770);

        if not v819 then
            return;
        end;

        local v821 = math.abs(v820.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
        local CFrame_lookAt_ret = CFrame.lookAt(v819, v819 + v820, v821);
        local u822 = u775 - 0.02 - u11.Gather;
        local GatherFor = u11.GatherFor;
        local u823 = GameSpeed.Clock();
        local v824 = u769:RangerPlace("UltGather", CFrame_lookAt_ret, 1, {
            Set = {
                UltSpiral = {
                    Duration = GatherFor,
                    Colour = u781 and ColorSequence_new_ret or nil
                },
                UltGlow = {
                    Duration = GatherFor + 0.05,
                    Colour = u781 and ColorSequence_new_ret2 or nil
                },
                UltInrush = {
                    Duration = GatherFor
                },
                UltMotes = {
                    Duration = GatherFor,
                    Colour = u781 and ColorSequence_new_ret3 or nil
                }
            }
        }) or {};

        if u781 then
            for _, v in ipairs(u769:RangerPlace("UltGatherEmbers", CFrame_lookAt_ret, 1, {
                Set = {
                    UltEmbers = {
                        Duration = GatherFor
                    }
                }
            }) or {}) do
                table.insert(v824, v);
            end;

            u769:RangerNockTint(u770, Color3_fromRGB_ret);
        end;

        local function follow() -- Line: 2357
            -- upvalues: GameSpeed (ref), u823 (copy), u822 (copy), u769 (ref), u770 (ref), CFrame_lookAt_ret (ref)
            if GameSpeed.Clock() - u823 < u822 then
                local v825, v826 = u769:RangerTip(u770);

                if v825 then
                    local v827 = math.abs(v826.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                    CFrame_lookAt_ret = CFrame.lookAt(v825, v825 + v826, v827);
                end;
            end;

            return CFrame_lookAt_ret;
        end;

        u769:RangerFollow(v824, follow, GatherFor + 0.6);

        for _, v in ipairs(u11.Pinches) do
            GameSpeed.Delay(v, function() -- Line: 2368
                -- upvalues: u769 (ref), CFrame_lookAt_ret (ref), u781 (ref), Color3_fromRGB_ret8 (ref), follow (copy)
                u769:RangerFollow(u769:RangerPlace("UltGatherRing", CFrame_lookAt_ret, 1, {
                    Set = {
                        UltPinch = {
                            Colour = u781 and Color3_fromRGB_ret8 or nil
                        }
                    }
                }), follow, 0.35);
            end);
        end;
    end);
    GameSpeed.Delay(u11.Eye, function() -- Line: 2374
        -- upvalues: u769 (copy), u770 (copy)
        u769:RangerEyeFlare(u770);
    end);
    GameSpeed.Delay(u775, function() -- Line: 2377
        -- upvalues: u769 (copy), u770 (copy), u779 (copy), u780 (copy), Color3_fromRGB_ret10 (ref), u781 (copy), Color3_fromRGB_ret (ref), u776 (copy), Color3_fromRGB_ret3 (ref), u771 (copy)
        u769:RangerNockTint(u770, nil);

        if not u779.Parent then
            return;
        end;

        local v828 = u769:TakeNocked(u770);
        local v829, v830, v831 = u769:RangerAimDirection(u770);

        if not v830 then
            return;
        end;

        if v828 then
            v829 = v828.LookVector;
        end;

        local v832 = v828 and v828.Position - v828.LookVector * 2.51 or (v831 or v830 - v829 * 2.5);

        local function headPoint() -- Line: 2391
            -- upvalues: u780 (ref)
            return u780.Parent and u780.Position or nil;
        end;

        u769:RangerRelease(u770, v830, v829, u780.Position, 1.8, true, false);
        u769:RangerTunnel(v830, headPoint, 0.6, {
            Width = 2.2,
            Power = 1.4,
            Base = 0.25,
            Alpha = 0.9,
            Brightness = 1.8,
            Speed = -8,
            Colour = Color3_fromRGB_ret10
        });

        if u781 then
            local v833 = math.abs(v829.Unit.Y) > 0.98 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
            u769:RangerPlace("UltCrimsonRelease", CFrame.lookAt(v830, v830 + v829, v833), 1);
            u769:RangerTunnel(v830, headPoint, 0.5, {
                Width = 0.8,
                Power = 1.4,
                Base = 0.1,
                Alpha = 0.8,
                Brightness = 1.6,
                Speed = -11,
                Length = 4,
                Colour = Color3_fromRGB_ret,

                Along = function(p834) -- Line: 2398, Name: Along
                    return math.min(1, p834 * 6);
                end
            });
        end;

        u769:CameraShake(0.32, 0.22);
        u769:RangerArrow(v832, v829, function() -- Line: 2403
            -- upvalues: u780 (ref)
            return u780.Parent and u780.Position + Vector3.new(0, 0.05, 0) or nil;
        end, {
            FromTail = true,
            Width = 0.9,
            Strands = 0.55,
            TrailLife = 0.26,
            Flight = u776,
            StrandColour = u781 and Color3_fromRGB_ret or Color3_fromRGB_ret3,
            Tint = u781 and Color3_fromRGB_ret or nil
        }, function(p835, p836) -- Line: 2405
            -- upvalues: u781 (ref), u769 (ref), u771 (ref)
            if u781 then
                u769:RangerUltHit(u771, p835, p836);

                return;
            end;

            u769:RangerHit(u771, p835, p836, 1.6, true, false);
            u769:CameraShake(0.35, 0.25);
        end);
    end);

    for _, v in ipairs(u11.Recoil) do
        GameSpeed.Delay(u775 + v, function() -- Line: 2415
            -- upvalues: u770 (copy), u769 (copy), Color3_fromRGB_ret4 (ref)
            if u770.Parent then
                u769:Afterimage(u770, Color3_fromRGB_ret4);
            end;
        end);
    end;

    GameSpeed.Delay(v777, function() -- Line: 2421
        -- upvalues: u769 (copy), u770 (copy), u783 (copy)
        local v837 = u769:RangerFeet(u770);

        if not v837 then
            return;
        end;

        u769:RangerPlace("UltLanding", CFrame.lookAt(v837, v837 + u783), 1);
        u769:CameraShake(0.22, 0.2);
    end);
end;

function v12.RangerStatus(u838, u839, p840) -- Line: 2431
    -- upvalues: GameSpeed (copy)
    if p840 ~= "Evasive" then
        return;
    end;

    u838.RangerEvasive = u838.RangerEvasive or {};

    if u838.RangerEvasive[u839] then
        return;
    end;

    u838.RangerEvasive[u839] = true;
    local v841 = u838.RangerLeaps and u838.RangerLeaps[u839];

    if not v841 or GameSpeed.Clock() - v841 >= 1 then
        u838:PlaySound("Dodge", u838:BodyPart(u839));
    end;

    task.spawn(function() -- Line: 2440
        -- upvalues: u839 (copy), u838 (copy)
        local v842 = os.clock() + 2;

        while os.clock() < v842 and not u839:GetAttribute("Evasive") do
            task.wait(0.05);
        end;

        while u839.Parent and (u839:GetAttribute("Evasive") and (u839:GetAttribute("Health") or 1) > 0) do
            u838:Afterimage(u839, Color3.fromRGB(170, 190, 220));
            task.wait(0.7);
        end;

        u838.RangerEvasive[u839] = nil;
    end);
end;

return v12;
-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local DomainData = require(ReplicatedStorage.Data.DomainData);
local FX = ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local u1 = { Color3.fromRGB(84, 104, 52), Color3.fromRGB(108, 88, 56), Color3.fromRGB(70, 90, 44) };
local Color3_fromRGB_ret = Color3.fromRGB(218, 206, 168);
local Color3_fromRGB_ret2 = Color3.fromRGB(26, 20, 16);
local Color3_fromRGB_ret3 = Color3.fromRGB(236, 232, 220);
local v2 = {};

local function fxParent() -- Line: 19
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function skill(p3) -- Line: 23
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild(p3);
end;

local function makePart(p4, p5, p6, p7) -- Line: 27
    local Part = Instance.new("Part");
    Part.Name = "DomainPiece";
    Part.Size = p4;
    Part.Color = p5;
    Part.Material = p7 or Enum.Material.SmoothPlastic;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Archivable = false;
    Part.Parent = p6;

    return Part;
end;

function v2.DomainGround(p8, p9) -- Line: 43
    local v10;

    if p9 then
        v10 = p9:FindFirstChild("HumanoidRootPart");
    else
        v10 = p9;
    end;

    if v10 then
        return p8:GroundCFrame(v10, { p9 }), v10;
    end;

    return nil;
end;

function v2.DomainClearMark(p11, p12) -- Line: 49
    -- upvalues: TweenService (copy), GameSpeed (copy)
    p11.DomainMarks = p11.DomainMarks or {};
    local v13 = p11.DomainMarks[p12];

    if not v13 then
        return;
    end;

    p11.DomainMarks[p12] = nil;

    if v13.Connection then
        v13.Connection:Disconnect();
    end;

    for _, v in ipairs(v13.Parts) do
        TweenService:Create(v, GameSpeed.TweenInfo(0.25), {
            Transparency = 1
        }):Play();
    end;

    if v13.Motes then
        v13.Motes.Enabled = false;
    end;

    game.Debris:AddItem(v13.Model, 1.4);
end;

function v2.DomainMark(u14, u15, p16) -- Line: 66
    -- upvalues: DomainData (copy), GameSpeed (copy), RunService (copy)
    u14:DomainClearMark(u15);
    local v17 = DomainData.Kinds[p16];
    local u18, u19 = u14:DomainGround(u15);

    if not (v17 and u18) then
        return;
    end;

    local Colour = v17.Colour;
    local Model = Instance.new("Model");
    Model.Name = "DomainMark";
    Model.Archivable = false;
    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v20 = {};
    local u21 = {};

    for i = 1, 12 do
        local Neon = Enum.Material.Neon;
        local Part = Instance.new("Part");
        Part.Name = "DomainPiece";
        Part.Size = Vector3.new(0.13, 0.05, 0.62);
        Part.Color = Colour;
        Part.Material = Neon or Enum.Material.SmoothPlastic;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Archivable = false;
        Part.Parent = Model;
        Part.Transparency = 1;
        table.insert(v20, Part);
        table.insert(u21, Part);
        local _ = i;
    end;

    local u22 = {};

    for i = 1, 6 do
        local v23 = Colour:Lerp(Color3.new(1, 1, 1), 0.3);
        local Neon = Enum.Material.Neon;
        local Part = Instance.new("Part");
        Part.Name = "DomainPiece";
        Part.Size = Vector3.new(0.1, 0.05, 0.22);
        Part.Color = v23;
        Part.Material = Neon or Enum.Material.SmoothPlastic;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Archivable = false;
        Part.Parent = Model;
        Part.Transparency = 1;
        table.insert(v20, Part);
        table.insert(u22, Part);
        local _ = i;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldCFrame = u18;
    Attachment.Archivable = false;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://126550609346300";
    ParticleEmitter.Color = ColorSequence.new(Colour);
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.12), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(0.8, 1.4);
    ParticleEmitter.Speed = NumberRange.new(1.2, 2.2);
    ParticleEmitter.SpreadAngle = Vector2.new(8, 8);
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Cylinder;
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
    ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Parent = Attachment;
    game.Debris:AddItem(Attachment, 60);
    local v24 = {
        Model = Model,
        Parts = v20,
        Motes = ParticleEmitter,
        Holder = Attachment
    };
    u14.DomainMarks = u14.DomainMarks or {};
    u14.DomainMarks[u15] = v24;
    local u25 = GameSpeed.Clock();

    local function place(p26) -- Line: 116
        -- upvalues: u19 (copy), u14 (copy), u15 (copy), u18 (copy), u25 (copy), u21 (copy), u22 (copy), Attachment (copy), ParticleEmitter (copy)
        local v27 = u19.Parent and u14:GroundCFrame(u19, { u15 }) or u18;
        local v28 = p26 - u25;
        local v29 = 1 - (1 - math.clamp(v28 / 0.45, 0, 1)) ^ 3;
        local v30 = math.sin(v28 * 4.2) * 0.05 + 1;
        local v31 = ((1 - v29) * 1.6 + 2.6) * v30;
        local v32 = v28 * 0.35;

        for i = 1, 6 do
            local v33 = v32 + i / 6 * 3.141592653589793 * 2;
            local Position = v27.Position;
            local v34 = math.cos(v33) * v31;
            local v35 = math.sin(v33) * v31;
            local v36 = Position + Vector3.new(v34, 0.04, v35);
            local CFrame_lookAt_ret = CFrame.lookAt(v36, (Vector3.new(v27.Position.X, v36.Y, v27.Position.Z)));
            u21[i * 2 - 1].CFrame = CFrame_lookAt_ret * CFrame.Angles(0, 0.6632251157578453, 0) * CFrame.new(0, 0, 0.28);
            u21[i * 2].CFrame = CFrame_lookAt_ret * CFrame.Angles(0, -0.6632251157578453, 0) * CFrame.new(0, 0, 0.28);
            u21[i * 2 - 1].Transparency = 1 - v29 * 0.6;
            u21[i * 2].Transparency = 1 - v29 * 0.6;
            local v37 = v33 + 0.5235987755982988;
            local Position2 = v27.Position;
            local v38 = math.cos(v37) * v31 * 1.04;
            local v39 = math.sin(v37) * v31 * 1.04;
            local v40 = Position2 + Vector3.new(v38, 0.04, v39);
            u22[i].CFrame = CFrame.lookAt(v40, (Vector3.new(v27.Position.X, v40.Y, v27.Position.Z))) * CFrame.Angles(0, 1.5707963267948966, 0);
            u22[i].Transparency = 1 - v29 * 0.45;
            local _ = i;
        end;

        Attachment.WorldCFrame = v27;
        ParticleEmitter.Rate = v29 * 10;
    end;

    place(u25);
    v24.Connection = RunService.Heartbeat:Connect(function() -- Line: 141
        -- upvalues: Model (copy), u15 (copy), u14 (copy), place (copy), GameSpeed (ref)
        if Model.Parent and u15.Parent then
            place(GameSpeed.Clock());

            return;
        end;

        u14:DomainClearMark(u15);
    end);

    if v17.MarkSound then
        u14:PlaySound(v17.MarkSound, u19);
    end;
end;

function v2.DomainVolley(p41, p42) -- Line: 153
    local v43;

    if p42 then
        v43 = p42[1];
    else
        v43 = p42;
    end;

    if v43 then
        v43 = v43:FindFirstChild("HumanoidRootPart");
    end;

    if v43 then
        p41:PlaySoundOnBeat("ArrowWhizz", v43, 0.45);
    end;

    if p41.RainBarrage then
        p41:RainBarrage(p42, 0.9, 0.06);
    end;
end;

function v2.DomainHiveDrop(u44, u45) -- Line: 164
    -- upvalues: FX (copy), Random_new_ret (copy), GameSpeed (copy), RunService (copy)
    local GrizzleHiveHurl = FX.Skills:FindFirstChild("GrizzleHiveHurl");
    local v46;

    if GrizzleHiveHurl then
        v46 = GrizzleHiveHurl:FindFirstChild("HiveModel");
    else
        v46 = GrizzleHiveHurl;
    end;

    local u47;

    if u45 then
        u47 = u44:BodyPart(u45);
    else
        u47 = u45;
    end;

    if not (v46 and u47) then
        return;
    end;

    local u48 = v46:Clone();
    local PrimaryPart = u48.PrimaryPart;

    if not PrimaryPart then
        u48:Destroy();

        return;
    end;

    PrimaryPart.Anchored = true;
    local u49 = u47.Position + Vector3.new(0, 1.2, 0);
    local v50 = Random_new_ret:NextNumber(-1.5, 1.5);
    local u51 = u49 + Vector3.new(v50, 24, Random_new_ret:NextNumber(-1.5, 1.5));
    local u52 = Random_new_ret:NextNumber(1.5, 2.5) * 3.141592653589793 * 2;
    u48:PivotTo(CFrame.new(u51));
    u48.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(u48, 2);
    local u53 = GameSpeed.Clock();
    local SwarmBuzz = GrizzleHiveHurl:FindFirstChild("SwarmBuzz");

    if SwarmBuzz then
        u44:PlaySkillSound(SwarmBuzz, u47);
    end;

    local u54 = nil;
    u54 = RunService.Heartbeat:Connect(function() -- Line: 189
        -- upvalues: GameSpeed (ref), u53 (copy), u47 (copy), u49 (ref), u48 (copy), u51 (copy), u52 (copy), u54 (ref), GrizzleHiveHurl (copy), u44 (copy), u45 (copy)
        local v55 = (GameSpeed.Clock() - u53) / 0.72;
        local math_min_ret = math.min(v55, 1);
        local v56 = math_min_ret * math_min_ret;

        if u47.Parent then
            u49 = u47.Position + Vector3.new(0, 1.2, 0);
        end;

        if u48.Parent then
            u48:PivotTo(CFrame.new(u51:Lerp(u49, v56)) * CFrame.Angles(u52 * math_min_ret, u52 * 0.4 * math_min_ret, 0));
        end;

        if math_min_ret >= 1 then
            u54:Disconnect();

            if u48.Parent then
                u48:Destroy();
            end;

            local HiveSmash = GrizzleHiveHurl:FindFirstChild("HiveSmash");

            if HiveSmash then
                u44:PlaySkillSound(HiveSmash, u47);
            end;

            local Burst = GrizzleHiveHurl:FindFirstChild("Burst");

            if Burst then
                u44:PlaySkillPart(Burst, u45, u45, { u45 });
            end;

            u44:CameraShake(0.14, 0.16);
        end;
    end);
end;

function v2.DomainHoneyWatch(p57, p58) -- Line: 216
    -- upvalues: FX (copy)
    p57.DomainHoney = p57.DomainHoney or {};
    local v59 = p58:GetAttribute("Honeyed") == true;
    local v60 = p57.DomainHoney[p58];

    if not v59 or v60 then
        if not v59 and v60 then
            p57.DomainHoney[p58] = nil;

            for _, child in ipairs(v60:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;

            game.Debris:AddItem(v60, 2);
        end;

        return;
    end;

    local GrizzleHiveHurl = FX.Skills:FindFirstChild("GrizzleHiveHurl");

    if GrizzleHiveHurl then
        GrizzleHiveHurl = GrizzleHiveHurl:FindFirstChild("Burst");
    end;

    if GrizzleHiveHurl then
        GrizzleHiveHurl = GrizzleHiveHurl:FindFirstChild("Honey");
    end;

    local v61 = p58:FindFirstChild("Head") or p57:BodyPart(p58);

    if not (GrizzleHiveHurl and v61) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "DomainHoney";
    Attachment.Archivable = false;
    Attachment.Position = Vector3.new(0, 0.35, 0);
    Attachment.Parent = v61;
    local v62 = GrizzleHiveHurl:Clone();
    v62.Archivable = false;
    v62.Rate = 4;
    v62.Speed = NumberRange.new(0, 0.4);
    v62.Acceleration = Vector3.new(0, -9, 0);
    v62.SpreadAngle = Vector2.new(70, 70);
    v62.Enabled = true;
    v62.Parent = Attachment;
    p57.DomainHoney[p58] = Attachment;
end;

function v2.DomainHoneyEaten(p63, p64, p65) -- Line: 251
    -- upvalues: FX (copy)
    local GrizzleHiveHurl = FX.Skills:FindFirstChild("GrizzleHiveHurl");

    if GrizzleHiveHurl then
        GrizzleHiveHurl = GrizzleHiveHurl:FindFirstChild("Burst");
    end;

    if GrizzleHiveHurl and p64 then
        p63:PlaySkillPart(GrizzleHiveHurl, p64, p64, { p64 });
    end;

    local v66;

    if p65 then
        v66 = p65:FindFirstChild("HumanoidRootPart");
    else
        v66 = p65;
    end;

    if v66 then
        p63:PlaySound("SoulDrain", v66);

        if p63.ActionCallout then
            p63:ActionCallout(p65, "Honey", true);
        end;
    end;
end;

function v2.DomainBrambleBuild(p67, p68) -- Line: 266
    -- upvalues: Random_new_ret (copy), u1 (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), TweenService (copy), RunService (copy)
    local v69, u70 = p67:DomainGround(p68);

    if not v69 then
        return nil;
    end;

    local Model = Instance.new("Model");
    Model.Name = "DomainBrambles";
    Model.Archivable = false;
    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u71 = {};

    for i = 1, 3 do
        local v72 = i / 3 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.3, 0.3);
        local _ = i;
        local v73 = nil;

        for i2 = 0, 9 do
            local v74 = i2 / 9;
            local v75 = v72 + v74 * 3.141592653589793 * 2.6;
            local v76 = 1.4 - v74 * 0.3 + Random_new_ret:NextNumber(-0.06, 0.06);
            local Position = v69.Position;
            local v77 = math.cos(v75) * v76;
            local v78 = math.sin(v75) * v76;
            local v79 = Position + Vector3.new(v77, v74 * 2.1 + 0.1, v78);

            if v73 then
                local Vector3_new_ret = Vector3.new(0.26 - v74 * 0.1, 0.26 - v74 * 0.1, (v79 - v73).Magnitude + 0.08);
                local v80 = u1[Random_new_ret:NextInteger(1, #u1)];
                local Wood = Enum.Material.Wood;
                local Part = Instance.new("Part");
                Part.Name = "DomainPiece";
                Part.Size = Vector3_new_ret;
                Part.Color = v80;
                Part.Material = Wood or Enum.Material.SmoothPlastic;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = false;
                Part.Archivable = false;
                Part.Parent = Model;
                Part.CFrame = CFrame.lookAt((v79 + v73) / 2, v79);
                Part.Transparency = 1;
                table.insert(u71, {
                    Rest = 0,
                    Part = Part,
                    Order = i2
                });

                if i2 % 2 == 0 or i2 == 9 then
                    local v81 = (v79 - v69.Position) * Vector3.new(1, 0, 1);
                    local v82 = v81.Magnitude > 0.01 and v81.Unit or Vector3.new(1, 0, 0);
                    local Wood2 = Enum.Material.Wood;
                    local Part2 = Instance.new("Part");
                    Part2.Name = "DomainPiece";
                    Part2.Size = Vector3.new(0.09, 0.09, 0.36);
                    Part2.Color = Color3_fromRGB_ret;
                    Part2.Material = Wood2 or Enum.Material.SmoothPlastic;
                    Part2.Anchored = true;
                    Part2.CanCollide = false;
                    Part2.CanQuery = false;
                    Part2.CanTouch = false;
                    Part2.CastShadow = false;
                    Part2.Archivable = false;
                    Part2.Parent = Model;
                    Part2.CFrame = CFrame.lookAt(v79, v79 + v82 + Vector3.new(0, 0.35, 0)) * CFrame.new(0, 0, -0.18);
                    Part2.Transparency = 1;
                    table.insert(u71, {
                        Rest = 0,
                        Part = Part2,
                        Order = i2
                    });
                end;
            end;

            local _ = i2;
            v73 = v79;
        end;
    end;

    for _, v in ipairs(u71) do
        v.Offset = u70.CFrame:ToObjectSpace(v.Part.CFrame);
        GameSpeed.Delay(v.Order * 0.035, function() -- Line: 305
            -- upvalues: v (copy), TweenService (ref), GameSpeed (ref)
            if v.Part.Parent then
                TweenService:Create(v.Part, GameSpeed.TweenInfo(0.12), {
                    Transparency = v.Rest
                }):Play();
            end;
        end);
    end;

    return {
        Model = Model,
        Pieces = u71,
        Connection = RunService.Heartbeat:Connect(function() -- Line: 311
            -- upvalues: u70 (copy), Model (copy), u71 (copy)
            if not (u70.Parent and Model.Parent) then
                return;
            end;

            local CFrame2 = u70.CFrame;

            for _, v in ipairs(u71) do
                v.Part.CFrame = CFrame2 * v.Offset;
            end;
        end)
    };
end;

function v2.DomainBrambleRemove(p83, p84, p85) -- Line: 321
    -- upvalues: TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret2 (copy)
    p83.DomainBrambles = p83.DomainBrambles or {};
    local u86 = p83.DomainBrambles[p84];

    if not u86 then
        return;
    end;

    p83.DomainBrambles[p84] = nil;
    local v87 = p85 and 0.9 or 0.35;

    for _, v in ipairs(u86.Pieces) do
        if p85 then
            TweenService:Create(v.Part, GameSpeed.TweenInfo(0.35), {
                Color = Color3_fromRGB_ret2
            }):Play();
        end;

        TweenService:Create(v.Part, GameSpeed.TweenInfo(v87, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, p85 and 0.35 or 0), {
            Transparency = 1
        }):Play();
    end;

    GameSpeed.Delay(v87 + 0.5, function() -- Line: 333
        -- upvalues: u86 (copy)
        if u86.Connection then
            u86.Connection:Disconnect();
        end;

        u86.Model:Destroy();
    end);
end;

function v2.DomainBrambleWatch(p88, p89) -- Line: 341
    -- upvalues: GameSpeed (copy)
    p88.DomainBrambles = p88.DomainBrambles or {};
    local v90 = p89:GetAttribute("Brambled") == true;

    if v90 and not p88.DomainBrambles[p89] then
        p88.DomainBrambles[p89] = p88:DomainBrambleBuild(p89);

        return;
    end;

    if not v90 and p88.DomainBrambles[p89] then
        local v91 = p88.DomainBurning and p88.DomainBurning[p89] and GameSpeed.Clock() - p88.DomainBurning[p89] < 1;
        p88:DomainBrambleRemove(p89, v91);
    end;
end;

function v2.DomainBramble(p92, p93) -- Line: 352
    -- upvalues: FX (copy)
    local HedgeThornhex = FX.Skills:FindFirstChild("HedgeThornhex");

    if HedgeThornhex then
        HedgeThornhex = HedgeThornhex:FindFirstChild("Cast");
    end;

    local v94, v95 = p92:DomainGround(p93);

    if not (HedgeThornhex and v94) then
        return;
    end;

    local Erupt = HedgeThornhex:FindFirstChild("Erupt");

    if Erupt then
        p92:PlaySkillPart(Erupt, p93, p93, { p93 });
    end;

    local ThornEruption = HedgeThornhex:FindFirstChild("ThornEruption");

    if ThornEruption then
        p92:PlaySkillSound(ThornEruption, v95);
    end;
end;

function v2.DomainIgnite(p96, p97) -- Line: 367
    -- upvalues: GameSpeed (copy), FX (copy)
    p96.DomainBurning = p96.DomainBurning or {};
    p96.DomainBurning[p97] = GameSpeed.Clock();
    local HedgeWitchfire = FX.Skills:FindFirstChild("HedgeWitchfire");

    if HedgeWitchfire then
        HedgeWitchfire = HedgeWitchfire:FindFirstChild("Impact");
    end;

    local v98;

    if p97 then
        v98 = p96:BodyPart(p97);
    else
        v98 = p97;
    end;

    if HedgeWitchfire and v98 then
        p96:PlaySkillPart(HedgeWitchfire, p97, p97, { p97 });
        p96:PlaySound("HedgeWitchfireImpact", v98);
        p96:PlaySound("HellswornIgnite", v98);
    end;

    if p96.DomainBrambles and p96.DomainBrambles[p97] then
        p96:DomainBrambleRemove(p97, true);
    end;
end;

function v2.DomainWitchflame(p99, p100) -- Line: 383
    -- upvalues: FX (copy)
    local HedgeWitchfire = FX.Skills:FindFirstChild("HedgeWitchfire");

    if HedgeWitchfire then
        HedgeWitchfire = HedgeWitchfire:FindFirstChild("Impact");
    end;

    local v101;

    if p100 then
        v101 = p99:BodyPart(p100);
    else
        v101 = p100;
    end;

    if HedgeWitchfire and v101 then
        p99:PlaySkillPart(HedgeWitchfire, p100, p100, { p100 });
        p99:PlaySound("HedgeWitchfireImpact", v101);
    end;
end;

function v2.DomainWebDrop(u102, u103) -- Line: 393
    -- upvalues: Color3_fromRGB_ret3 (copy), FX (copy), GameSpeed (copy), RunService (copy), TweenService (copy)
    local u104;

    if u103 then
        u104 = u102:BodyPart(u103);
    else
        u104 = u103;
    end;

    if not u104 then
        return;
    end;

    local u105 = u104.Position + Vector3.new(0, 1.4, 0);
    local u106 = u105 + Vector3.new(0, 22, 0);
    local v107 = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local SmoothPlastic = Enum.Material.SmoothPlastic;
    local Part = Instance.new("Part");
    Part.Name = "DomainPiece";
    Part.Size = Vector3.new(0.9, 0.9, 0.9);
    Part.Color = Color3_fromRGB_ret3;
    Part.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Archivable = false;
    Part.Parent = v107;
    Part.Shape = Enum.PartType.Ball;
    Part.Transparency = 0.15;
    Part.CFrame = CFrame.new(u106);
    local v108 = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local SmoothPlastic2 = Enum.Material.SmoothPlastic;
    local Part2 = Instance.new("Part");
    Part2.Name = "DomainPiece";
    Part2.Size = Vector3.new(0.05, 0.05, 1);
    Part2.Color = Color3_fromRGB_ret3;
    Part2.Material = SmoothPlastic2 or Enum.Material.SmoothPlastic;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Archivable = false;
    Part2.Parent = v108;
    Part2.Transparency = 0.35;
    local MotherSilkSnare = FX.Skills:FindFirstChild("MotherSilkSnare");

    if MotherSilkSnare then
        MotherSilkSnare = MotherSilkSnare:FindFirstChild("Glob");
    end;

    if MotherSilkSnare then
        local v109 = MotherSilkSnare:Clone();
        v109.Parent = Part;

        for _, child in ipairs(v109:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = true;
            end;
        end;
    end;

    local u110 = GameSpeed.Clock();
    local u111 = nil;
    u111 = RunService.Heartbeat:Connect(function() -- Line: 418
        -- upvalues: GameSpeed (ref), u110 (copy), u104 (copy), u105 (ref), u106 (copy), Part (copy), Part2 (copy), u111 (ref), TweenService (ref), u102 (copy), u103 (copy)
        local v112 = (GameSpeed.Clock() - u110) / 0.58;
        local math_min_ret = math.min(v112, 1);

        if u104.Parent then
            u105 = u104.Position + Vector3.new(0, 1.4, 0);
        end;

        local v113 = u106:Lerp(u105, math_min_ret * math_min_ret);
        Part.CFrame = CFrame.new(v113);
        local math_max_ret = math.max((u106 - v113).Magnitude, 0.1);
        Part2.Size = Vector3.new(0.05, 0.05, math_max_ret);
        Part2.CFrame = CFrame.lookAt((u106 + v113) / 2, v113);

        if math_min_ret >= 1 then
            u111:Disconnect();
            Part:Destroy();
            TweenService:Create(Part2, GameSpeed.TweenInfo(0.6), {
                Transparency = 1
            }):Play();
            game.Debris:AddItem(Part2, 0.7);
            u102:SkillEffect("MotherSilkSnare", u103, u103, "Hit");
        end;
    end);
end;

function v2.DomainSpiderDrop(u114, u115, u116) -- Line: 438
    -- upvalues: Color3_fromRGB_ret3 (copy), TweenService (copy), GameSpeed (copy)
    if not u116 then
        return;
    end;

    local v117 = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local SmoothPlastic = Enum.Material.SmoothPlastic;
    local Part = Instance.new("Part");
    Part.Name = "DomainPiece";
    Part.Size = Vector3.new(0.05, 0.05, 26);
    Part.Color = Color3_fromRGB_ret3;
    Part.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Archivable = false;
    Part.Parent = v117;
    Part.CFrame = CFrame.lookAt((u116 + Vector3.new(0, 26, 0) + u116) / 2, u116);
    Part.Transparency = 1;
    TweenService:Create(Part, GameSpeed.TweenInfo(0.2), {
        Transparency = 0.3
    }):Play();
    GameSpeed.Delay(1.1, function() -- Line: 445
        -- upvalues: TweenService (ref), Part (copy), GameSpeed (ref)
        TweenService:Create(Part, GameSpeed.TweenInfo(0.5), {
            Transparency = 1
        }):Play();
        game.Debris:AddItem(Part, 0.6);
    end);
    u114:PlaySoundOnBeat("WickerPull", Part, 0);

    if u114.MotherBroodSpawn then
        GameSpeed.Delay(0.35, function() -- Line: 451
            -- upvalues: u114 (copy), u115 (copy), u116 (copy)
            u114:MotherBroodSpawn(u115, u116);
        end);
    end;
end;

local Color3_fromRGB_ret4 = Color3.fromRGB(176, 220, 232);
local Color3_fromRGB_ret5 = Color3.fromRGB(214, 240, 246);

local function windupColour(p118) -- Line: 466
    local string_match_ret, v119, v120 = string.match(p118 or "", "(%d+),(%d+),(%d+)");

    if string_match_ret then
        return Color3.fromRGB(tonumber(string_match_ret), tonumber(v119), (tonumber(v120)));
    end;

    return Color3.fromRGB(214, 160, 92);
end;

local function windupKit(p121) -- Line: 474
    -- upvalues: FX (copy)
    local Windup = FX:FindFirstChild("Windup");

    if Windup then
        Windup = Windup:FindFirstChild(p121);
    end;

    return Windup;
end;

local function windupAnimate(u122, u123, u124) -- Line: 479
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u125 = GameSpeed.Clock();
    local u126 = nil;
    u126 = RunService.Heartbeat:Connect(function() -- Line: 482
        -- upvalues: GameSpeed (ref), u125 (copy), u122 (copy), u123 (copy), u126 (ref), u124 (copy)
        local v127 = (GameSpeed.Clock() - u125) / u122;
        local math_clamp_ret = math.clamp(v127, 0, 1);
        u123(math_clamp_ret);

        if math_clamp_ret >= 1 then
            u126:Disconnect();

            if u124 then
                u124();
            end;
        end;
    end);
end;

local function tintAll(p128, p129) -- Line: 494
    local v130 = p129:Lerp(Color3.new(1, 1, 1), 0.25);

    for _, descendant in ipairs(p128:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Color = descendant.Name == "Glints" and ColorSequence.new(Color3.new(1, 1, 1), p129) or ColorSequence.new(v130, p129);
        end;
    end;
end;

function v2.WindupShatterRing(p131, p132) -- Line: 503
    -- upvalues: FX (copy), tintAll (copy)
    if p132.Shattered then
        return;
    end;

    p132.Shattered = true;
    p132.Gone = true;
    local Windup = FX:FindFirstChild("Windup");

    if Windup then
        Windup = Windup:FindFirstChild("Shatter");
    end;

    if Windup and p132.Holder.Parent then
        local v133 = Windup:Clone();
        v133.Archivable = false;
        tintAll(v133, p132.Colour);
        local Burst = v133:FindFirstChild("Burst");

        if Burst then
            Burst.Size = NumberSequence.new((p132.Size or 5) * 1.25);
        end;

        v133.Parent = workspace.Terrain;
        v133.WorldCFrame = p132.Holder.WorldCFrame;
        p131:TriggerEmitters(v133);
        game.Debris:AddItem(v133, v133:GetAttribute("Lifetime") or 1.5);
    end;

    p132.Emitter.Transparency = NumberSequence.new(1);
    game.Debris:AddItem(p132.Holder, 0.1);
end;

local function windupFade(u134) -- Line: 525
    -- upvalues: GameSpeed (copy), RunService (copy)
    if u134.Gone then
        return;
    end;

    u134.Gone = true;
    u134.FadedAt = GameSpeed.Clock();
    local u135 = u134.Shade or 0.2;
    local u136 = u134.Size or 5;

    local function u138(p137) -- Line: 531
        -- upvalues: u134 (copy), u135 (copy), u136 (copy)
        if u134.Shattered or not u134.Emitter.Parent then
            return;
        end;

        u134.Emitter.Transparency = NumberSequence.new(u135 + (1 - u135) * p137);
        u134.Emitter.Size = NumberSequence.new(u136 * (1 + 0.15 * p137));
    end;

    local function u139() -- Line: 535
        -- upvalues: u134 (copy)
        if not u134.Shattered then
            u134.Holder:Destroy();
        end;
    end;

    local u140 = GameSpeed.Clock();
    local u141 = nil;
    local u142 = 0.25;
    u141 = RunService.Heartbeat:Connect(function() -- Line: 482
        -- upvalues: GameSpeed (ref), u140 (copy), u142 (copy), u138 (copy), u141 (ref), u139 (copy)
        local v143 = (GameSpeed.Clock() - u140) / u142;
        local math_clamp_ret = math.clamp(v143, 0, 1);
        u138(math_clamp_ret);

        if math_clamp_ret >= 1 then
            u141:Disconnect();

            if u139 then
                u139();
            end;
        end;
    end);
end;

function v2.WindupClearMark(p144, p145) -- Line: 542
    p144.WindupMarks = p144.WindupMarks or {};
    local v146 = p144.WindupMarks[p145];

    if not v146 then
        return;
    end;

    p144.WindupMarks[p145] = nil;

    if v146.Connection then
        v146.Connection:Disconnect();
    end;

    for i, v in pairs(v146.Rings) do
        p144:WindupDrop(p145, i, v);
    end;
end;

function v2.WindupDrop(p147, p148, p149, p150) -- Line: 555
    -- upvalues: GameSpeed (copy), windupFade (copy)
    local string_match_ret = string.match(p149, "^[^#]+");
    local v151 = p147.WindupPending and p147.WindupPending[p148];

    if v151 then
        for i, v in ipairs(v151) do
            if v.Piece == string_match_ret and GameSpeed.Clock() - v.At < 0.4 then
                table.remove(v151, i);
                p147:WindupShatterRing(p150);

                return;
            end;
        end;
    end;

    p147.WindupFaded = p147.WindupFaded or setmetatable({}, {
        __mode = "k"
    });
    local v152 = p147.WindupFaded[p148] or {};
    p147.WindupFaded[p148] = v152;

    for i = #v152, 1, -1 do
        local Ring = v152[i].Ring;
        local v153;

        if Ring.FadedAt and GameSpeed.Clock() - Ring.FadedAt <= 1 then
            v153 = i;
        else
            table.remove(v152, i);
            v153 = i;
        end;
    end;

    table.insert(v152, {
        Piece = string_match_ret,
        Ring = p150
    });
    windupFade(p150);
end;

function v2.WindupRing(p154, p155, p156) -- Line: 580
    -- upvalues: FX (copy), Random_new_ret (copy), GameSpeed (copy)
    local Windup = FX:FindFirstChild("Windup");

    if Windup then
        Windup = Windup:FindFirstChild("Mark");
    end;

    if not Windup then
        return nil;
    end;

    local v157 = Windup:Clone();
    v157.Archivable = false;
    v157.Parent = workspace.Terrain;
    local v158 = v157:FindFirstChildOfClass("ParticleEmitter");
    v158.Color = ColorSequence.new(p155);
    v158.Transparency = NumberSequence.new(1);
    v158.RotSpeed = NumberRange.new(p156 % 2 == 0 and -22 or 22);
    v158.Rotation = NumberRange.new(Random_new_ret:NextNumber(0, 360));
    v158:Emit(1);

    return {
        Holder = v157,
        Emitter = v158,
        Colour = p155,
        Born = GameSpeed.Clock(),
        Slot = p156,
        Shown = p156
    };
end;

function v2.WindupMark(u159, u160, p161) -- Line: 596
    -- upvalues: windupColour (copy), GameSpeed (copy), RunService (copy)
    local u162, u163 = u159:DomainGround(u160);

    if not u162 then
        return;
    end;

    u159.WindupMarks = u159.WindupMarks or {};
    local u164 = u159.WindupMarks[u160];

    if not u164 then
        u164 = {
            Rings = {}
        };
        u159.WindupMarks[u160] = u164;
    end;

    local v165 = 0;
    local v166 = {};
    local v167 = {};

    for i in string.gmatch(p161, "[^;]+") do
        v165 = v165 + 1;
        v166[i] = (v166[i] or 0) + 1;
        v167[i .. "#" .. v166[i]] = {
            Colour = windupColour(i),
            Slot = v165
        };
    end;

    for i, v in pairs(u164.Rings) do
        if not v167[i] then
            u164.Rings[i] = nil;
            u159:WindupDrop(u160, i, v);
        end;
    end;

    for i, v in pairs(v167) do
        local v168 = u164.Rings[i];

        if v168 then
            v168.Slot = v.Slot;
        else
            u164.Rings[i] = u159:WindupRing(v.Colour, v.Slot);
        end;
    end;

    if u164.Connection then
        return;
    end;

    local u169 = GameSpeed.Clock();

    local function u174(p170) -- Line: 627
        -- upvalues: u163 (copy), u159 (copy), u160 (copy), u162 (copy), u169 (ref), u164 (ref)
        local v171 = u163.Parent and u159:GroundCFrame(u163, { u160 }) or u162;
        local math_min_ret = math.min(p170 - u169, 0.1);
        u169 = p170;

        for _, v in pairs(u164.Rings) do
            v.Shown = v.Shown + (v.Slot - v.Shown) * math.min(math_min_ret * 8, 1);
            local v172 = p170 - v.Born;
            local v173 = 1 - (1 - math.clamp(v172 / 0.35, 0, 1)) ^ 3;
            local math_sin_ret = math.sin(v172 * 4 + v.Slot * 1.3);
            v.Size = (2.3 + (v.Shown - 1) * 0.8 + (1 - v173) * 2.4) * (math_sin_ret * 0.04 + 1) * 2 / 0.86;
            v.Shade = 1 - v173 * (math_sin_ret * 0.15 + 0.85);
            v.Holder.WorldCFrame = CFrame.new(v171.Position + Vector3.new(0, 0.03 + v.Slot * 0.01, 0));
            v.Emitter.Size = NumberSequence.new(v.Size);
            v.Emitter.Transparency = NumberSequence.new(v.Shade);
        end;
    end;

    u174(u169);
    u164.Connection = RunService.Heartbeat:Connect(function() -- Line: 646
        -- upvalues: u160 (copy), u159 (copy), u174 (copy), GameSpeed (ref)
        if u160.Parent then
            u174(GameSpeed.Clock());

            return;
        end;

        u159:WindupClearMark(u160);
    end);
end;

function v2.WindupBreak(p175, p176, p177, p178) -- Line: 655
    -- upvalues: windupColour (copy), FX (copy), tintAll (copy), GameSpeed (copy)
    local v179 = windupColour(p178);

    if p176 then
        p176 = p175:BodyPart(p176);
    end;

    local Windup = FX:FindFirstChild("Windup");

    if Windup then
        Windup = Windup:FindFirstChild("Break");
    end;

    if p176 and Windup then
        local v180 = Windup:Clone();
        v180.Archivable = false;
        tintAll(v180, v179);
        v180.Parent = workspace.Terrain;
        v180.WorldCFrame = CFrame.new(p176.Position + Vector3.new(0, 0.6, 0));
        p175:TriggerEmitters(v180);
        game.Debris:AddItem(v180, v180:GetAttribute("Lifetime") or 1.5);
    end;

    if p175.CameraShake then
        p175:CameraShake(0.12, 0.15);
    end;

    if not (p178 and p177) then
        return;
    end;

    p175.WindupPending = p175.WindupPending or setmetatable({}, {
        __mode = "k"
    });

    for _, v in ipairs(p177) do
        local v181 = p175.WindupFaded and p175.WindupFaded[v];
        local v182 = false;
        local v183;

        if v181 then
            v183 = v;

            for i = #v181, 1, -1 do
                local v184 = v181[i];

                if v184.Piece == p178 and (v184.Ring.FadedAt and GameSpeed.Clock() - v184.Ring.FadedAt < 0.4) then
                    table.remove(v181, i);
                    p175:WindupShatterRing(v184.Ring);
                    v182 = true;
                    break;
                end;

                local _ = i;
            end;
        else
            v183 = v;
        end;

        if not v182 then
            p175.WindupPending[v183] = p175.WindupPending[v183] or {};
            local v185 = p175.WindupPending[v183];
            local v186 = {
                Piece = p178,
                At = GameSpeed.Clock()
            };
            table.insert(v185, v186);
        end;
    end;
end;

function v2.WindupStill(p187, p188, p189) -- Line: 694
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), TweenService (copy), GameSpeed (copy)
    p187.WindupStills = p187.WindupStills or {};
    local v190 = p187.WindupStills[p188];

    if not p189 or v190 then
        if not p189 and v190 then
            p187.WindupStills[p188] = nil;

            for _, v in ipairs(v190.Parts) do
                TweenService:Create(v, GameSpeed.TweenInfo(0.3), {
                    Transparency = 1
                }):Play();
            end;

            game.Debris:AddItem(v190.Model, 0.6);
        end;

        return;
    end;

    local HumanoidRootPart = p188:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart then
        HumanoidRootPart = p187:GroundCFrame(HumanoidRootPart, { p188 });
    end;

    if not HumanoidRootPart then
        return;
    end;

    local Model = Instance.new("Model");
    Model.Name = "StillSurface";
    Model.Archivable = false;
    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local Glass = Enum.Material.Glass;
    local Part = Instance.new("Part");
    Part.Name = "DomainPiece";
    Part.Size = Vector3.new(0.04, 7.5, 7.5);
    Part.Color = Color3_fromRGB_ret4;
    Part.Material = Glass or Enum.Material.SmoothPlastic;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Archivable = false;
    Part.Parent = Model;
    Part.Shape = Enum.PartType.Cylinder;
    Part.CFrame = CFrame.new(HumanoidRootPart.Position + Vector3.new(0, 0.07, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part.Transparency = 1;
    local Neon = Enum.Material.Neon;
    local Part2 = Instance.new("Part");
    Part2.Name = "DomainPiece";
    Part2.Size = Vector3.new(0.03, 7.9, 7.9);
    Part2.Color = Color3_fromRGB_ret5;
    Part2.Material = Neon or Enum.Material.SmoothPlastic;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Archivable = false;
    Part2.Parent = Model;
    Part2.Shape = Enum.PartType.Cylinder;
    Part2.CFrame = CFrame.new(HumanoidRootPart.Position + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part2.Transparency = 1;
    TweenService:Create(Part, GameSpeed.TweenInfo(0.4), {
        Transparency = 0.55
    }):Play();
    TweenService:Create(Part2, GameSpeed.TweenInfo(0.4), {
        Transparency = 0.82
    }):Play();
    p187.WindupStills[p188] = {
        Model = Model,
        Parts = { Part, Part2 }
    };
end;

function v2.WindupStillWatch(p191) -- Line: 725
    while true do
        local Enemies = workspace:FindFirstChild("Enemies");
        local v192 = {};

        if Enemies then
            for _, child in ipairs(Enemies:GetChildren()) do
                if child:GetAttribute("StillSurface") then
                    v192[child] = true;
                    p191:WindupStill(child, true);
                end;
            end;
        end;

        for i in pairs(p191.WindupStills or {}) do
            if not v192[i] then
                p191:WindupStill(i, false);
            end;
        end;

        task.wait(0.15);
    end;
end;

function v2.DomainWatchCharacter(u193, u194) -- Line: 746
    u193.DomainWatched = u193.DomainWatched or setmetatable({}, {
        __mode = "k"
    });

    if u193.DomainWatched[u194] then
        return;
    end;

    u193.DomainWatched[u194] = true;
    u194:GetAttributeChangedSignal("DomainMark"):Connect(function() -- Line: 750, Name: mark
        -- upvalues: u194 (copy), u193 (copy)
        local Attribute = u194:GetAttribute("DomainMark");

        if Attribute then
            u193:DomainMark(u194, Attribute);

            return;
        end;

        u193:DomainClearMark(u194);
    end);
    u194:GetAttributeChangedSignal("WindupMark"):Connect(function() -- Line: 759, Name: windupMark
        -- upvalues: u194 (copy), u193 (copy)
        local Attribute = u194:GetAttribute("WindupMark");

        if Attribute then
            u193:WindupMark(u194, Attribute);

            return;
        end;

        u193:WindupClearMark(u194);
    end);

    if u194:GetAttribute("WindupMark") then
        local Attribute = u194:GetAttribute("WindupMark");

        if Attribute then
            u193:WindupMark(u194, Attribute);
        else
            u193:WindupClearMark(u194);
        end;
    end;

    u194:GetAttributeChangedSignal("Brambled"):Connect(function() -- Line: 771
        -- upvalues: u193 (copy), u194 (copy)
        u193:DomainBrambleWatch(u194);
    end);
    u194:GetAttributeChangedSignal("Honeyed"):Connect(function() -- Line: 774
        -- upvalues: u193 (copy), u194 (copy)
        u193:DomainHoneyWatch(u194);
    end);
    u194.AncestryChanged:Connect(function() -- Line: 777
        -- upvalues: u194 (copy), u193 (copy)
        if not u194.Parent then
            u193:DomainClearMark(u194);
            u193:WindupClearMark(u194);

            if u193.DomainBrambles and u193.DomainBrambles[u194] then
                u193:DomainBrambleRemove(u194, false);
            end;
        end;
    end);

    if u194:GetAttribute("DomainMark") then
        local Attribute = u194:GetAttribute("DomainMark");

        if Attribute then
            u193:DomainMark(u194, Attribute);
        else
            u193:DomainClearMark(u194);
        end;
    end;

    u193:DomainBrambleWatch(u194);
    u193:DomainHoneyWatch(u194);
end;

function v2.DomainWatch(u195) -- Line: 793
    task.spawn(function() -- Line: 794
        -- upvalues: u195 (copy)
        u195:WindupStillWatch();
    end);

    if u195.EelWatch then
        task.spawn(function() -- Line: 798
            -- upvalues: u195 (copy)
            u195:EelWatch();
        end);
    end;

    if u195.ConductorWatch then
        task.spawn(function() -- Line: 803
            -- upvalues: u195 (copy)
            u195:ConductorWatch();
        end);
    end;

    local Players = workspace:WaitForChild("Players");

    for _, child in ipairs(Players:GetChildren()) do
        u195:DomainWatchCharacter(child);
    end;

    Players.ChildAdded:Connect(function(p196) -- Line: 811
        -- upvalues: u195 (copy)
        u195:DomainWatchCharacter(p196);
    end);
end;

return v2;
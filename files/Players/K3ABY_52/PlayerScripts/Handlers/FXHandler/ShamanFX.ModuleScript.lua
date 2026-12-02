-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local u1 = {
    Poison = Color3.fromRGB(96, 196, 62),
    Blinded = Color3.fromRGB(112, 64, 156),
    Weakness = Color3.fromRGB(214, 176, 52),
    Heal = Color3.fromRGB(196, 44, 44)
};
local v2 = {};

local function skills(p3, p4) -- Line: 30
    -- upvalues: FX (copy)
    local v5 = FX.Skills:FindFirstChild(p3);

    if v5 and p4 then
        v5 = v5:FindFirstChild(p4);
    end;

    return v5;
end;

local function ignoreFolder() -- Line: 38
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function tint(p6, p7) -- Line: 42
    if not p7 then
        return;
    end;

    local v8 = p7:Lerp(Color3.new(1, 1, 1), 0.35);

    for _, descendant in ipairs(p6:GetDescendants()) do
        if descendant:GetAttribute("Tint") then
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Color = ColorSequence.new(v8, p7);
            elseif descendant:IsA("Light") then
                descendant.Color = p7;
            end;
        end;
    end;
end;

local function scaleCounts(p9, p10) -- Line: 56
    if not p10 or p10 == 1 then
        return;
    end;

    for _, descendant in ipairs(p9:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitCount");

            if Attribute then
                local math_round_ret = math.round(Attribute * p10);
                descendant:SetAttribute("EmitCount", (math.max(1, math_round_ret)));
            end;

            local NumberSequence_new = NumberSequence.new;
            local v11 = {};

            for _, v in ipairs(descendant.Size.Keypoints) do
                local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                local Time = v.Time;
                local v12 = v.Value * math.sqrt(p10);
                table.insert(v11, NumberSequenceKeypoint_new(Time, v12, v.Envelope));
            end;

            descendant.Size = NumberSequence_new(v11);
        end;
    end;
end;

function v2.ShamanBurstAt(u13, p14, u15, u16, u17, p18) -- Line: 76
    -- upvalues: GameSpeed (copy), tint (copy), scaleCounts (copy), TweenService (copy)
    if not p14 then
        return;
    end;

    for _, child in ipairs(p14:GetChildren()) do
        if child:IsA("Attachment") then
            GameSpeed.Delay(child:GetAttribute("Delay") or 0, function() -- Line: 80
                -- upvalues: u13 (copy), child (copy), u15 (copy), tint (ref), u16 (copy), scaleCounts (ref), u17 (copy), TweenService (ref), GameSpeed (ref)
                local v19 = u13:PlaceEffect(child, workspace.Terrain, CFrame.new(u15) * child.CFrame);
                tint(v19, u16);
                scaleCounts(v19, u17);
                u13:TriggerEmitters(v19);

                for _, descendant in ipairs(v19:GetDescendants()) do
                    if descendant:IsA("Light") then
                        TweenService:Create(descendant, GameSpeed.TweenInfo(descendant:GetAttribute("Fade") or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 0
                        }):Play();
                    end;
                end;
            end);
        elseif child:IsA("Sound") and p18 then
            u13:PlayOnBeat(child, p18, child:GetAttribute("Delay") or 0);
        end;
    end;
end;

local function bottleProp(p20, p21, p22) -- Line: 98
    -- upvalues: u1 (copy)
    local v23;

    if p20 then
        v23 = p20:FindFirstChild("Shaman_RightArm_Glass");
    else
        v23 = p20;
    end;

    if not (v23 and v23:IsA("BasePart")) then
        return nil;
    end;

    local CFrame2 = v23.CFrame;
    local u24 = {};

    local function add(p25, p26) -- Line: 103
        -- upvalues: u24 (copy), CFrame2 (copy)
        local v27 = p25:Clone();

        for _, descendant in ipairs(v27:GetDescendants()) do
            if descendant:IsA("JointInstance") or (descendant:IsA("WeldConstraint") or (descendant:IsA("Constraint") or descendant:IsA("Attachment"))) then
                descendant:Destroy();
            end;
        end;

        v27.Anchored = true;
        v27.CanCollide = false;
        v27.CanQuery = false;
        v27.CanTouch = false;
        v27.CastShadow = false;

        if p26 then
            v27.Color = p26;
        end;

        v27.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v28 = {
            Part = v27,
            Offset = CFrame2:ToObjectSpace(p25.CFrame)
        };
        table.insert(u24, v28);

        return v27;
    end;

    local v29 = add(v23);
    local Shaman_RightArm_PotGreen = p20:FindFirstChild("Shaman_RightArm_PotGreen");

    if Shaman_RightArm_PotGreen and (Shaman_RightArm_PotGreen:IsA("BasePart") and not p22) then
        add(Shaman_RightArm_PotGreen, u1[p21] or Shaman_RightArm_PotGreen.Color);
    end;

    return u24, CFrame2, v29;
end;

local function placeProp(p30, p31) -- Line: 130
    for _, v in ipairs(p30) do
        v.Part.CFrame = p31 * v.Offset;
    end;
end;

local function clearProp(p32) -- Line: 136
    for _, v in ipairs(p32) do
        v.Part:Destroy();
    end;
end;

local function addTrail(p33, p34, p35) -- Line: 142
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, p35 / 2, 0);
    Attachment.Parent = p33;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -p35 / 2, 0);
    Attachment2.Parent = p33;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Lifetime = 0.16;
    Trail.FaceCamera = true;
    Trail.LightEmission = 0.4;
    Trail.Color = ColorSequence.new(p34:Lerp(Color3.new(1, 1, 1), 0.4), p34);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.2) });
    Trail.Parent = p33;

    return Trail;
end;

local function flyArc(u36, u37, u38, p39, u40, u41, u42) -- Line: 163
    -- upvalues: GameSpeed (copy), Random_new_ret (copy), RunService (copy)
    local math_max_ret = math.max(0.05, GameSpeed.Time(p39));
    local u43 = 0;
    local v44 = Random_new_ret:NextNumber(-1, 1);
    local v45 = Random_new_ret:NextNumber(-0.3, 0.3);
    local Vector3_new_ret = Vector3.new(v44, v45, Random_new_ret:NextNumber(-1, 1));
    local Unit = (Vector3_new_ret.Magnitude < 0.01 and Vector3.new(1, 0, 0) or Vector3_new_ret).Unit;
    local u46 = nil;
    u46 = RunService.RenderStepped:Connect(function(p47) -- Line: 170
        -- upvalues: u43 (ref), math_max_ret (copy), u38 (copy), u37 (copy), u40 (copy), u36 (copy), Unit (ref), u41 (copy), u46 (ref), u42 (copy)
        u43 = u43 + p47;
        local math_min_ret = math.min(u43 / math_max_ret, 1);
        local v48 = u38();
        local v49 = u37:Lerp(v48, math_min_ret) + Vector3.new(0, 4 * u40 * math_min_ret * (1 - math_min_ret), 0);
        local v50 = CFrame.new(v49) * CFrame.fromAxisAngle(Unit, u41 * math_min_ret);

        for _, v in ipairs(u36) do
            v.Part.CFrame = v50 * v.Offset;
        end;

        if math_min_ret >= 1 then
            u46:Disconnect();

            for _, v in ipairs(u36) do
                v.Part:Destroy();
            end;

            if u42 then
                task.spawn(u42, v48);
            end;
        end;
    end);
end;

local function blobProp(p51, p52) -- Line: 187
    -- upvalues: addTrail (copy)
    local Part = Instance.new("Part");
    Part.Shape = Enum.PartType.Ball;
    Part.Size = Vector3.new(0.35, 0.35, 0.35);
    Part.Material = Enum.Material.Glass;
    Part.Transparency = 0.15;
    Part.Color = p51;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.CFrame = CFrame.new(p52);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    addTrail(Part, p51, 0.3);

    return {
        {
            Part = Part,
            Offset = CFrame.identity
        }
    };
end;

function v2.ShamanSplash(p53, p54, p55, p56, p57) -- Line: 205
    -- upvalues: FX (copy), tint (copy), u1 (copy), scaleCounts (copy)
    local v58 = p53:BodyPart(p54);

    if not v58 then
        return;
    end;

    local ShamanThrowPotion = FX.Skills:FindFirstChild("ShamanThrowPotion");

    if ShamanThrowPotion then
        ShamanThrowPotion = ShamanThrowPotion:FindFirstChild("Splash");
    end;

    if p57 then
        for _, v in ipairs(ShamanThrowPotion and ShamanThrowPotion:GetChildren() or {}) do
            if v:IsA("Attachment") then
                local v59 = p53:PlaceEffect(v, workspace.Terrain, CFrame.new(v58.Position) * v.CFrame);
                tint(v59, u1[p55]);
                scaleCounts(v59, p56);
                p53:TriggerEmitters(v59);
            end;
        end;
    else
        p53:ShamanBurstAt(ShamanThrowPotion, v58.Position, u1[p55], p56, v58);
    end;

    p53:CameraShake(0.1 * (p56 or 1), 0.15);
end;

function v2.ShamanPotionLob(u60, p61, u62, p63, u64, u65) -- Line: 225
    -- upvalues: bottleProp (copy), GameSpeed (copy), addTrail (copy), u1 (copy), flyArc (copy), blobProp (copy)
    local u66 = u60:BodyPart(u62);
    local v67, v68, v69 = bottleProp(p61, u64, false);

    if not (v67 and u66) then
        if u62 then
            GameSpeed.Delay(p63 or 0.45, function() -- Line: 230
                -- upvalues: u60 (copy), u62 (copy), u64 (copy)
                u60:ShamanSplash(u62, u64, 1, u64 == "Heal");
            end);
        end;

        return;
    end;

    addTrail(v69, u1[u64] or Color3.new(1, 1, 1), 0.25);
    local Position = v68.Position;
    flyArc(v67, Position, function() -- Line: 238
        -- upvalues: u66 (copy), Position (copy)
        return u66.Parent and u66.Position or Position;
    end, p63 or 0.45, u64 == "Heal" and 3.84 or 3.2, 9.42477796076938, function(u70) -- Line: 242
        -- upvalues: u60 (copy), u62 (copy), u64 (copy), u65 (copy), blobProp (ref), u1 (ref), flyArc (ref)
        u60:ShamanSplash(u62, u64, 1, u64 == "Heal");
        local u71 = u65 and u60:BodyPart(u65);

        if u71 then
            flyArc(blobProp(u1[u64] or Color3.new(1, 1, 1), u70), u70, function() -- Line: 247
                -- upvalues: u71 (copy), u70 (copy)
                return u71.Parent and u71.Position or u70;
            end, 0.22, 1.4, 0, function() -- Line: 249
                -- upvalues: u60 (ref), u65 (ref), u64 (ref)
                u60:ShamanSplash(u65, u64, 0.5, false);
            end);
        end;
    end);
end;

function v2.ShamanTasteStream(p72, p73, p74, p75) -- Line: 256
    -- upvalues: u1 (copy), GameSpeed (copy), RunService (copy)
    local v76;

    if p73 then
        v76 = p73:FindFirstChild("Shaman_RightArm_Glass");
    else
        v76 = p73;
    end;

    if p73 then
        p73 = p73:FindFirstChild("Head");
    end;

    if not (v76 and p73) then
        return;
    end;

    local v77 = u1[p75] or u1.Poison;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "ShamanStreamA";
    Attachment.Parent = v76;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "ShamanStreamB";
    local v78 = v76.Position - p73.Position;

    if v78.Magnitude < 0.01 then
        v78 = p73.CFrame.LookVector;
    end;

    Attachment2.WorldPosition = p73.Position + v78.Unit * p73.Size.X * 0.42 - Vector3.new(0, p73.Size.Y * 0.18, 0);
    Attachment2.Parent = p73;
    Attachment2.WorldPosition = p73.Position + v78.Unit * p73.Size.X * 0.42 - Vector3.new(0, p73.Size.Y * 0.18, 0);
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.FaceCamera = true;
    Beam.Segments = 8;
    Beam.CurveSize0 = 0.25;
    Beam.LightEmission = 0.25;
    Beam.Color = ColorSequence.new(v77:Lerp(Color3.new(1, 1, 1), 0.3), v77);
    Beam.Transparency = NumberSequence.new(1);
    Beam.Width0 = 0.16;
    Beam.Width1 = 0.1;
    Beam.Parent = v76;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Color = ColorSequence.new(v77);
    ParticleEmitter.LightEmission = 0.2;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.09), NumberSequenceKeypoint.new(1, 0.03) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(0.25, 0.4);
    ParticleEmitter.Speed = NumberRange.new(0.5, 1.2);
    ParticleEmitter.SpreadAngle = Vector2.new(35, 35);
    ParticleEmitter.Acceleration = Vector3.new(0, -18, 0);
    ParticleEmitter.Rate = 26;
    ParticleEmitter.Parent = Attachment2;
    local u79 = GameSpeed.Time(0.06);
    local u80 = GameSpeed.Time(p74 or 0.35);
    local u81 = 0;
    local u82 = nil;
    u82 = RunService.RenderStepped:Connect(function(p83) -- Line: 298
        -- upvalues: u81 (ref), u79 (copy), u80 (copy), Beam (copy), u82 (ref), ParticleEmitter (copy), Attachment (copy), Attachment2 (copy)
        u81 = u81 + p83;
        local v84;

        if u81 < u79 then
            v84 = u81 / u79;
        else
            v84 = u81 <= u80 - u79 and 1 or math.max(0, (u80 - u81) / u79);
        end;

        Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1 - 0.85 * v84), NumberSequenceKeypoint.new(1, 1 - 0.7 * v84) });

        if u80 <= u81 then
            u82:Disconnect();
            ParticleEmitter.Enabled = false;
            Beam:Destroy();
            Attachment:Destroy();
            game.Debris:AddItem(Attachment2, 0.6);
        end;
    end);
end;

function v2.ShamanEmptyToss(u85, p86, p87) -- Line: 319
    -- upvalues: bottleProp (copy), addTrail (copy), flyArc (copy), FX (copy)
    local u88;

    if p86 then
        u88 = p86:FindFirstChild("HumanoidRootPart");
    else
        u88 = p86;
    end;

    local v89, v90, v91 = bottleProp(p86, p87, true);

    if not (u88 and v89) then
        return;
    end;

    addTrail(v91, Color3.fromRGB(210, 226, 220), 0.18);
    local Position = (u85:GroundCFrame(u88, { p86 }) * CFrame.new(1.1, 0.12, 3.2)).Position;
    flyArc(v89, v90.Position, function() -- Line: 326
        -- upvalues: Position (copy)
        return Position;
    end, 0.42, 2, 12.566370614359172, function(p92) -- Line: 328
        -- upvalues: u85 (copy), FX (ref), u88 (copy)
        local ShamanTasteTest = FX.Skills:FindFirstChild("ShamanTasteTest");

        if ShamanTasteTest then
            ShamanTasteTest = ShamanTasteTest:FindFirstChild("Shatter");
        end;

        u85:ShamanBurstAt(ShamanTasteTest, p92, nil, 1, u88);
    end);
end;

local u93 = { "Shaman_Torso_Glass", "Shaman_Torso_PotGreen", "Shaman_Torso_PotPurple", "Shaman_Torso_PotRed", "Shaman_Torso_PotYellow" };

function v2.ShamanBagBurst(p94, p95, p96) -- Line: 335
    -- upvalues: FX (copy), u1 (copy), u93 (copy)
    local v97;

    if p95 then
        v97 = p95:FindFirstChild("Shaman_Torso_Sack") or p94:BodyPart(p95);
    else
        v97 = p95;
    end;

    if not v97 then
        return;
    end;

    local ShamanSmashedBag = FX.Skills:FindFirstChild("ShamanSmashedBag");

    if ShamanSmashedBag then
        ShamanSmashedBag = ShamanSmashedBag:FindFirstChild("Burst");
    end;

    p94:ShamanBurstAt(ShamanSmashedBag, v97.Position, u1[p96], 1, v97);
    p94:CameraShake(0.22, 0.3);

    for _, v in ipairs(u93) do
        local v98 = p95:FindFirstChild(v);

        if v98 and v98:IsA("BasePart") then
            v98.LocalTransparencyModifier = 1;
            v98.Transparency = 1;
        end;
    end;
end;

local function staffSparkles(p99) -- Line: 350
    -- upvalues: FX (copy), GameSpeed (copy)
    if p99 then
        p99 = p99:FindFirstChild("Shaman_Staff_Glass");
    end;

    local ShamanMumboJumbo = FX.Skills:FindFirstChild("ShamanMumboJumbo");

    if ShamanMumboJumbo then
        ShamanMumboJumbo = ShamanMumboJumbo:FindFirstChild("ChantStaff");
    end;

    if not (p99 and ShamanMumboJumbo) then
        return;
    end;

    for _, child in ipairs(ShamanMumboJumbo:GetChildren()) do
        if child:IsA("Attachment") then
            local v100 = child:Clone();
            v100.Parent = p99;
            v100.CFrame = child.CFrame;

            for _, descendant in ipairs(v100:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                    GameSpeed.Delay(descendant:GetAttribute("EmitDuration") or 1.7, function() -- Line: 362
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end);
                end;
            end;

            game.Debris:AddItem(v100, GameSpeed.Time(v100:GetAttribute("Lifetime") or 2.6));
        end;
    end;
end;

v2.SkillHooks = {
    ShamanMumboJumbo = function(p101, p102, p103, p104) -- Line: 373, Name: ShamanMumboJumbo
        -- upvalues: staffSparkles (copy)
        if p104 == "Chant" then
            staffSparkles(p102);
        end;
    end
};

return v2;
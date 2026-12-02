-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(222, 212, 246);
local Color3_fromRGB_ret2 = Color3.fromRGB(186, 170, 208);
local u1 = { Color3.fromRGB(88, 68, 52), Color3.fromRGB(58, 45, 36), Color3.fromRGB(124, 98, 72) };
local Color3_fromRGB_ret3 = Color3.fromRGB(70, 102, 46);
local Color3_fromRGB_ret4 = Color3.fromRGB(104, 138, 62);
local Color3_fromRGB_ret5 = Color3.fromRGB(86, 164, 100);
local u2 = {
    Color3.fromRGB(118, 108, 98),
    Color3.fromRGB(134, 124, 112),
    Color3.fromRGB(104, 94, 84),
    Color3.fromRGB(146, 136, 122)
};
local u3 = { Color3.fromRGB(150, 140, 128), Color3.fromRGB(166, 156, 142), Color3.fromRGB(136, 126, 114) };
local Color3_fromRGB_ret6 = Color3.fromRGB(22, 17, 15);
local Color3_fromRGB_ret7 = Color3.fromRGB(122, 178, 74);
local CFrame_new_ret = CFrame.new(0, -500, 0);
local u4 = {
    Snare = {
        Count = 6,
        Segments = 4,
        Curve = -0.33,
        Sink = 0.5,
        Grow = 0.12,
        Stagger = 0.045,
        Spread = 0.08,
        Crystal = 0,
        Vine = 0.5,
        Radius = { 1.3, 1.9 },
        Length = { 3.8, 4.6 },
        Width = { 0.6, 0.8 },
        Tilt = { -0.05, 0.25 }
    },
    Summon = {
        Count = 8,
        Segments = 6,
        Curve = -0.13,
        Sink = 0.8,
        Grow = 0.14,
        Stagger = 0.05,
        Spread = 0.1,
        Crystal = 0,
        Vine = 0.6,
        Radius = { 2.2, 3.2 },
        Length = { 6.5, 8.5 },
        Width = { 1.1, 1.45 },
        Tilt = { 0.3, 0.5 }
    },
    Grief = {
        Count = 13,
        Segments = 6,
        Curve = -0.1,
        Sink = 0.9,
        Grow = 0.16,
        Stagger = 0.05,
        Spread = 0.1,
        Crystal = 0,
        Vine = 0.55,
        Hold = 2.6,
        Radius = { 5.5, 8 },
        Length = { 5.5, 8 },
        Width = { 0.9, 1.35 },
        Tilt = { 0.15, 0.45 }
    }
};
local v5 = {};

local function findBone(p6, p7) -- Line: 30
    if p6 then
        p6 = p6:FindFirstChild(p7, true);
    end;

    return p6;
end;

local function bonePosition(p8) -- Line: 34
    if p8:IsA("Bone") then
        return p8.TransformedWorldCFrame.Position;
    end;

    return p8.WorldPosition;
end;

local function makePart(p9, p10, p11) -- Line: 41
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Color = p10;
    Part.Size = p9;
    Part.Parent = p11;

    return Part;
end;

local function enableEmitters(p12, p13) -- Line: 56
    for _, descendant in ipairs(p12:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant.Rate > 0 then
            descendant.Enabled = p13;
        end;
    end;
end;

local function hasEffect(p14, p15) -- Line: 64
    -- upvalues: HttpService (copy)
    if p14 then
        p14 = p14:GetAttribute("Effects");
    end;

    if not p14 then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p14);

    if success then
        success = result[p15] ~= nil;
    end;

    return success;
end;

local function flyCarrier(u16, u17, u18, u19, p20, p21, u22) -- Line: 73
    -- upvalues: enableEmitters (copy), GameSpeed (copy), RunService (copy)
    local Color3_new_ret = Color3.new(1, 1, 1);
    local l_workspace = workspace;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Color = Color3_new_ret;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Parent = l_workspace;
    Part.Transparency = 1;
    Part.CastShadow = false;
    Part.CFrame = CFrame.new(u16);
    local u23 = p20:Clone();
    u23.Parent = Part;
    enableEmitters(u23, true);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0.32, 0);
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -0.32, 0);
    Attachment2.Parent = Part;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Texture = "rbxassetid://124321838217126";
    Trail.Lifetime = 0.18;
    Trail.LightEmission = 0.8;
    Trail.FaceCamera = true;
    Trail.Color = ColorSequence.new(Color3.new(1, 1, 1), p21);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, 0.35), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new(1, 0.2);
    Trail.Parent = Part;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p21;
    PointLight.Range = 12;
    PointLight.Brightness = 2;
    PointLight.Parent = Part;
    local u24 = GameSpeed.Clock();
    local u25 = nil;
    u25 = RunService.RenderStepped:Connect(function() -- Line: 105
        -- upvalues: GameSpeed (ref), u24 (copy), u18 (copy), u16 (copy), u17 (copy), u19 (copy), Part (copy), u25 (ref), enableEmitters (ref), u23 (copy), Trail (copy), PointLight (copy), u22 (copy)
        local v26 = (GameSpeed.Clock() - u24) / u18;
        local math_clamp_ret = math.clamp(v26, 0, 1);
        local v27 = math_clamp_ret * 0.6 + math_clamp_ret * math_clamp_ret * 0.4;
        local v28 = u16:Lerp(u17, v27);
        local v29 = math.sin(3.141592653589793 * v27) * u19;
        local v30 = v28 + Vector3.new(0, v29, 0);
        Part.CFrame = CFrame.lookAt(v30, v30 + (u17 - u16));

        if math_clamp_ret >= 1 then
            u25:Disconnect();
            enableEmitters(u23, false);
            Trail.Enabled = false;
            PointLight.Enabled = false;
            game.Debris:AddItem(Part, 0.7);

            if u22 then
                u22();
            end;
        end;
    end);
end;

function v5.GroveBolt(u31, p32, p33, p34, p35) -- Line: 123
    -- upvalues: FX (copy), Color3_fromRGB_ret2 (copy), flyCarrier (copy)
    local GroveBolt = FX.Skills:FindFirstChild("GroveBolt");

    if p32 then
        p32 = p32:FindFirstChild("LanternCore", true);
    end;

    local u36 = u31:BodyPart(p33);

    if not (GroveBolt and (p32 and u36)) then
        return;
    end;

    local v37;

    if p32:IsA("Bone") then
        v37 = p32.TransformedWorldCFrame.Position;
    else
        v37 = p32.WorldPosition;
    end;

    local Position = u36.Position;
    u31:TriggerEmitters((u31:PlaceEffect(GroveBolt.Launch, workspace.Terrain, CFrame.new(v37))));
    u31:PlaySound("LanternBoltCast", p32);
    u31:PlaySound("StaffWhoosh", p32);

    if p35 == "Blight" then
        u31:PlaySound("BlightBoltLayer", p32);
    end;

    local v38 = p35 == "Blight" and Color3.fromRGB(170, 150, 214) or Color3_fromRGB_ret2;
    flyCarrier(v37, Position, p34 or 0.4, math.min(3.5, (Position - v37).Magnitude * 0.07), GroveBolt.Projectile, v38, function() -- Line: 140
        -- upvalues: u31 (copy), GroveBolt (copy), Position (copy), u36 (copy)
        u31:TriggerEmitters((u31:PlaceEffect(GroveBolt.Impact, workspace.Terrain, CFrame.new(Position))));
        u31:PlaySound("LanternBoltImpact", u36);
        u31:CameraShake(0.15, 0.15);
    end);
end;

function v5.GroveMend(u39, p40, u41, p42) -- Line: 148
    -- upvalues: FX (copy), flyCarrier (copy), GameSpeed (copy)
    local MendTheGrove = FX.Skills:FindFirstChild("MendTheGrove");
    local v43;

    if p40 then
        v43 = p40:FindFirstChild("LanternCore", true);
    else
        v43 = p40;
    end;

    local u44;

    if u41 then
        u44 = u41:FindFirstChild("HumanoidRootPart");
    else
        u44 = u41;
    end;

    if not (MendTheGrove and u44) then
        return;
    end;

    local function bloom() -- Line: 155
        -- upvalues: u39 (copy), u44 (copy), u41 (copy), MendTheGrove (copy)
        local v45 = u39:GroundCFrame(u44, { u41 });
        u39:TriggerEmitters((u39:PlaceEffect(MendTheGrove.Bloom, workspace.Terrain, v45)));
        u39:PlaySound("GroveMendBloom", u44);
    end;

    if not v43 or u41 == p40 then
        GameSpeed.Delay(p42 or 0.5, bloom);

        return;
    end;

    local v46;

    if v43:IsA("Bone") then
        v46 = v43.TransformedWorldCFrame.Position;
    else
        v46 = v43.WorldPosition;
    end;

    flyCarrier(v46, u44.Position + Vector3.new(0, 2, 0), p42 or 0.5, 3, MendTheGrove.Stream, Color3.fromRGB(150, 220, 110), bloom);
end;

function v5.GroveWard(p47, p48, p49) -- Line: 168
    p47:SkillEffect("Barkward", p48, p49, "Ward");
end;

function v5.JudgementClear(p50, p51) -- Line: 172
    -- upvalues: enableEmitters (copy)
    p50.JudgementMarks = p50.JudgementMarks or {};
    local v52 = p50.JudgementMarks[p51];

    if not v52 then
        return;
    end;

    p50.JudgementMarks[p51] = nil;

    for _, v in ipairs(v52) do
        if v:IsA("Beam") then
            v:Destroy();
        elseif v.Parent then
            enableEmitters(v, false);
            game.Debris:AddItem(v, 1.6);
        end;
    end;
end;

function v5.JudgementMark(u53, p54, u55) -- Line: 189
    -- upvalues: FX (copy), enableEmitters (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), GameSpeed (copy)
    local Judgement = FX.Skills:FindFirstChild("Judgement");
    local v56;

    if u55 then
        v56 = u55:FindFirstChild("HumanoidRootPart");
    else
        v56 = u55;
    end;

    if not (Judgement and v56) then
        return;
    end;

    if p54 then
        p54 = p54:FindFirstChild("LanternCore", true);
    end;

    if p54 then
        local Flare = Judgement.Flare;
        local workspace_Terrain = workspace.Terrain;
        local CFrame_new = CFrame.new;
        local v57;

        if p54:IsA("Bone") then
            v57 = p54.TransformedWorldCFrame.Position;
        else
            v57 = p54.WorldPosition;
        end;

        u53:TriggerEmitters((u53:PlaceEffect(Flare, workspace_Terrain, CFrame_new(v57))));
    end;

    u53:JudgementClear(u55);
    local v58 = u53:GroundCFrame(v56, { u55 });
    local u59 = Judgement.Mark:Clone();
    u59.Parent = workspace.Terrain;
    u59.WorldCFrame = CFrame.new(v58.Position + Vector3.new(0, 0.05, 0));
    local v60 = Judgement.Crown:Clone();
    v60.Parent = v56;
    v60.CFrame = CFrame.new(0, 3.9, 0);
    enableEmitters(u59, true);
    enableEmitters(v60, true);
    local v61 = { u59, v60 };

    if p54 and p54:IsA("Attachment") then
        local Beam = Instance.new("Beam");
        Beam.Name = "JudgementThread";
        Beam.Attachment0 = p54;
        Beam.Attachment1 = v60;
        Beam.Texture = "rbxassetid://124321838217126";
        Beam.TextureMode = Enum.TextureMode.Stretch;
        Beam.FaceCamera = true;
        Beam.LightEmission = 1;
        Beam.Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret2);
        Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 0.55) });
        Beam.Width0 = 0.08;
        Beam.Width1 = 0.16;
        Beam.CurveSize0 = 2;
        Beam.CurveSize1 = -1;
        Beam.Segments = 24;
        Beam.Parent = v60;
        table.insert(v61, Beam);
    end;

    u53.JudgementMarks = u53.JudgementMarks or {};
    u53.JudgementMarks[u55] = v61;
    GameSpeed.Delay(25, function() -- Line: 232
        -- upvalues: u53 (copy), u55 (copy), u59 (copy)
        if u53.JudgementMarks[u55] and u53.JudgementMarks[u55][1] == u59 then
            u53:JudgementClear(u55);
        end;
    end);
end;

function v5.JudgementStrike(u62, u63, u64, p65) -- Line: 239
    -- upvalues: FX (copy), GameSpeed (copy), Color3_fromRGB_ret (copy), RunService (copy)
    local Judgement = FX.Skills:FindFirstChild("Judgement");
    local u66;

    if u64 then
        u66 = u64:FindFirstChild("HumanoidRootPart");
    else
        u66 = u64;
    end;

    if not (Judgement and u66) then
        return;
    end;

    if u63 then
        u63 = u63:FindFirstChild("HumanoidRootPart");
    end;

    GameSpeed.Delay(math.max(0, (p65 or 0) - 0.16), function() -- Line: 246
        -- upvalues: u63 (copy), u62 (copy)
        if u63 and u63.Parent then
            u62:PlaySound("StaffWhoosh", u63);
        end;
    end);
    GameSpeed.Delay(p65 or 0, function() -- Line: 251
        -- upvalues: u66 (copy), u62 (copy), u64 (copy), Color3_fromRGB_ret (ref), GameSpeed (ref), RunService (ref), Judgement (copy)
        if not u66.Parent then
            return;
        end;

        local v67 = u62:GroundCFrame(u66, { u64 });
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v67.Position;
        Attachment.Parent = workspace.Terrain;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = v67.Position + Vector3.new(0, 40, 0);
        Attachment2.Parent = workspace.Terrain;
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = Attachment2;
        Beam.Attachment1 = Attachment;
        Beam.Texture = "rbxassetid://124321838217126";
        Beam.TextureMode = Enum.TextureMode.Stretch;
        Beam.FaceCamera = true;
        Beam.LightEmission = 0.9;
        Beam.Color = ColorSequence.new(Color3_fromRGB_ret, Color3.new(1, 1, 1));
        Beam.Width0 = 3.4;
        Beam.Width1 = 2.6;
        Beam.Parent = workspace.Terrain;
        local u68 = GameSpeed.Clock();
        local u69 = nil;
        u69 = RunService.RenderStepped:Connect(function() -- Line: 275
            -- upvalues: GameSpeed (ref), u68 (copy), Beam (copy), u69 (ref), Attachment2 (copy), Attachment (copy)
            local v70 = (GameSpeed.Clock() - u68) / 0.45;
            local math_clamp_ret = math.clamp(v70, 0, 1);
            Beam.Width0 = (1 - math_clamp_ret) * 3.4;
            Beam.Width1 = (1 - math_clamp_ret * 0.7) * 2.6;
            Beam.Transparency = NumberSequence.new(math_clamp_ret * math_clamp_ret, math_clamp_ret);

            if math_clamp_ret >= 1 then
                u69:Disconnect();
                Attachment2:Destroy();
                Attachment:Destroy();
                Beam:Destroy();
            end;
        end);
        local v71 = u62:BodyPart(u64) or u66;
        u62:TriggerEmitters((u62:PlaceEffect(Judgement.Strike, workspace.Terrain, CFrame.new(v71.Position))));
        u62:PlaySound("JudgementStrike", v71);
        u62:TriggerEmitters((u62:PlaceEffect(Judgement.StrikeGround, workspace.Terrain, CFrame.new(v67.Position + Vector3.new(0, 0.06, 0)))));
        u62:JudgementClear(u64);
        u62:CameraShake(0.5, 0.3);
    end);
end;

local function buildRoot(p72, p73, p74, p75, p76) -- Line: 298
    -- upvalues: Random_new_ret (copy), u1 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy)
    local v77 = p74:Cross(Vector3.new(0, 1, 0));
    local Segments = p76.Segments;
    local v78 = Random_new_ret:NextNumber(p76.Length[1], p76.Length[2]);
    local v79 = Random_new_ret:NextNumber(p76.Width[1], p76.Width[2]);
    local v80 = Random_new_ret:NextNumber(p76.Tilt[1], p76.Tilt[2]);
    local v81 = Random_new_ret:NextNumber(-0.25, 0.25);
    local v82 = p73 - Vector3.new(0, p76.Sink, 0);
    local v83 = {};

    for i = 1, Segments do
        local Unit = (Vector3.new(0, 1, 0) * math.cos(v80) + p74 * math.sin(v80) + v77 * math.sin(v81)).Unit;
        local v84 = v79 * (1 - 0.68 * ((i - 1) / Segments));
        local v85 = v78 / Segments * (i == 1 and 1.3 or 1);
        local v86 = v82 + Unit * v85 / 2;
        local v87 = CFrame.lookAt(v86, v86 + Unit) * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(0, Random_new_ret:NextNumber(0, 3.141592653589793), 0);
        local Vector3_new_ret = Vector3.new(v84, 0.05, v84);
        local v88 = u1[Random_new_ret:NextInteger(1, #u1)];
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Color = v88;
        Part.Size = Vector3_new_ret;
        Part.Parent = p72;
        Part.CFrame = v87 * CFrame.new(0, -v85 / 2, 0);
        local v89 = {
            Part = Part,
            CFrame = v87,
            Size = Vector3.new(v84, v85, v84),
            Delay = (i - 1) * p76.Stagger
        };
        table.insert(v83, v89);

        if i <= 2 and Random_new_ret:NextNumber() < 0.6 then
            local Vector3_new_ret2 = Vector3.new(v84 * 0.35, 0.05, v84 * 1.12);
            local v90 = u1[3];
            local Part2 = Instance.new("Part");
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Material = Enum.Material.SmoothPlastic;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Color = v90;
            Part2.Size = Vector3_new_ret2;
            Part2.Parent = p72;
            local v91 = v87 * CFrame.new(v84 * 0.4, 0, 0);
            Part2.CFrame = v91 * CFrame.new(0, -v85 / 2, 0);
            local v92 = {
                Part = Part2,
                CFrame = v91,
                Size = Vector3.new(v84 * 0.35, v85 * 0.8, v84 * 1.12),
                Delay = (i - 1) * p76.Stagger
            };
            table.insert(v83, v92);
        end;

        if i > 1 and (i < Segments and Random_new_ret:NextNumber() < p76.Vine) then
            local Vector3_new_ret2 = Vector3.new(v84 * 1.18, 0.05, v84 * 1.18);
            local v93 = Random_new_ret:NextNumber() < 0.5 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
            local Part2 = Instance.new("Part");
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Material = Enum.Material.SmoothPlastic;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Color = v93;
            Part2.Size = Vector3_new_ret2;
            Part2.Parent = p72;
            local v94 = v87 * CFrame.new(0, Random_new_ret:NextNumber(-v85 * 0.2, v85 * 0.2), 0) * CFrame.Angles(0, 0, Random_new_ret:NextNumber(-0.35, 0.35));
            Part2.CFrame = v94;
            local v95 = {
                Part = Part2,
                CFrame = v94
            };
            local math_max_ret = math.max(0.14, v85 * 0.14);
            v95.Size = Vector3.new(v84 * 1.18, math_max_ret, v84 * 1.18);
            v95.Delay = (i - 1) * p76.Stagger + 0.05;
            table.insert(v83, v95);
        end;

        if i == 2 and Random_new_ret:NextNumber() < 0.7 then
            local v96 = v84 * 1.1;
            local Vector3_new_ret2 = Vector3.new(v84 * 0.22, 0.05, v84 * 0.22);
            local v97 = u1[2];
            local Part2 = Instance.new("Part");
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Material = Enum.Material.SmoothPlastic;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Color = v97;
            Part2.Size = Vector3_new_ret2;
            Part2.Parent = p72;
            local CFrame_Angles = CFrame.Angles;
            local v98 = Random_new_ret:NextNumber(55, 75);
            local v99 = v87 * CFrame_Angles(0, 0, math.rad(v98) * (Random_new_ret:NextNumber() < 0.5 and 1 or -1)) * CFrame.new(0, v96 / 2, 0);
            Part2.CFrame = v99 * CFrame.new(0, -v96 / 2, 0);
            local v100 = {
                Part = Part2,
                CFrame = v99,
                Size = Vector3.new(v84 * 0.22, v96, v84 * 0.22),
                Delay = i * p76.Stagger
            };
            table.insert(v83, v100);
        end;

        v82 = v82 + Unit * v85 * 0.9;
        v80 = v80 + p75.Curve + Random_new_ret:NextNumber(-p76.Spread, p76.Spread);
        v81 = v81 + Random_new_ret:NextNumber(-0.15, 0.15);
        local _ = i;
    end;

    if Random_new_ret:NextNumber() < p76.Crystal then
        local v101 = v83[#v83];
        local v102 = Vector3.new(0.18, 0.42, 0.18) * (v79 / 0.7);
        local v103 = v101.CFrame * CFrame.new(0, v101.Size.Y * 0.35, v101.Size.X * 0.4) * CFrame.Angles(0.6108652381980153, 0, 0.3490658503988659);
        local Vector3_new_ret = Vector3.new(v102.X, 0.05, v102.Z);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Color = Color3_fromRGB_ret5;
        Part.Size = Vector3_new_ret;
        Part.Parent = p72;
        Part.CFrame = v103;
        table.insert(v83, {
            Part = Part,
            CFrame = v103,
            Size = v102,
            Delay = Segments * p76.Stagger
        });
    end;

    return v83;
end;

function v5.GroveRoots(p104, u105, p106, p107) -- Line: 351
    -- upvalues: u4 (copy), Random_new_ret (copy), buildRoot (copy), GameSpeed (copy), TweenService (copy), HttpService (copy)
    local u108 = u4[p106];

    if not u108 then
        return;
    end;

    local u109;

    if u105 then
        u109 = u105:FindFirstChild("HumanoidRootPart");
    else
        u109 = u105;
    end;

    local u110 = p107;

    if not u110 and u109 then
        u110 = p104:GroundCFrame(u109, { u105 });
    end;

    if u110 then
        local Model = Instance.new("Model");
        Model.Name = "GroveRoots";
        Model.Parent = workspace;
        local v111 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local u112 = {};

        for i = 1, u108.Count do
            local v113 = v111 + (i - 1) / u108.Count * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.25, 0.25);
            local math_cos_ret = math.cos(v113);
            local math_sin_ret = math.sin(v113);
            local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
            local v114 = u110.Position + Vector3_new_ret * Random_new_ret:NextNumber(u108.Radius[1], u108.Radius[2]);
            local _ = i;

            for _, v in ipairs((buildRoot(Model, v114, Vector3_new_ret, u108, u108))) do
                table.insert(u112, v);
            end;
        end;

        for _, v in ipairs(u112) do
            GameSpeed.Delay(v.Delay, function() -- Line: 378
                -- upvalues: v (copy), TweenService (ref), GameSpeed (ref), u108 (copy)
                if v.Part.Parent then
                    TweenService:Create(v.Part, GameSpeed.TweenInfo(u108.Grow, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = v.Size,
                        CFrame = v.CFrame
                    }):Play();
                end;
            end);
        end;

        local function sink(p115, p116) -- Line: 384
            -- upvalues: u112 (copy), TweenService (ref), GameSpeed (ref)
            for _, v in ipairs(u112) do
                if v.Part.Parent then
                    TweenService:Create(v.Part, GameSpeed.TweenInfo(p116, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        CFrame = v.Part.CFrame - Vector3.new(0, p115, 0)
                    }):Play();
                end;
            end;
        end;

        local function retract() -- Line: 391
            -- upvalues: sink (copy), u108 (copy), Model (copy)
            sink(u108.Length[2] + 2, 0.55);
            game.Debris:AddItem(Model, 0.6);
        end;

        if p106 == "Snare" and u105 then
            task.spawn(function() -- Line: 399
                -- upvalues: GameSpeed (ref), u105 (copy), HttpService (ref), sink (copy), u108 (copy), Model (copy), u110 (ref), u109 (copy), u112 (copy)
                GameSpeed.Wait(1.1);
                local v117 = u105;

                if v117 then
                    v117 = v117:GetAttribute("Effects");
                end;

                local v118;

                if v117 then
                    local v119;
                    v118, v119 = pcall(HttpService.JSONDecode, HttpService, v117);

                    if v118 then
                        v118 = v119.Rooted ~= nil;
                    end;
                else
                    v118 = false;
                end;

                if not v118 then
                    sink(u108.Length[2] + 2, 0.55);
                    game.Debris:AddItem(Model, 0.6);

                    return;
                end;

                sink(1.5, 0.45);
                local Position = u110.Position;
                local v120 = GameSpeed.Clock();
                local v121 = false;

                while Model.Parent and (u105.Parent and GameSpeed.Clock() - v120 < 40) do
                    GameSpeed.Wait(0.2);
                    local v122 = u105;

                    if v122 then
                        v122 = v122:GetAttribute("Effects");
                    end;

                    local v123;

                    if v122 then
                        local v124;
                        v123, v124 = pcall(HttpService.JSONDecode, HttpService, v122);

                        if v123 then
                            v123 = v124.Rooted ~= nil;
                        end;
                    else
                        v123 = false;
                    end;

                    if not v123 then
                        break;
                    end;

                    local v125 = u109 and u109.Parent and ((u109.Position - Position) * Vector3.new(1, 0, 1)).Magnitude > 4;

                    if v125 == v121 then
                        v125 = v121;
                    else
                        for _, v in ipairs(u112) do
                            v.Part.Transparency = v125 and 1 or 0;
                        end;
                    end;

                    v121 = v125;
                end;

                for _, v in ipairs(u112) do
                    v.Part.Transparency = 0;
                end;

                sink(u108.Length[2] + 2, 0.55);
                game.Debris:AddItem(Model, 0.6);
            end);

            return Model;
        end;

        GameSpeed.Delay(u108.Hold or 1.4, retract);

        return Model;
    end;
end;

local function smoothStep(p126) -- Line: 430
    local math_clamp_ret = math.clamp(p126, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function rupturePart(p127, p128, p129, p130, p131) -- Line: 435
    -- upvalues: CFrame_new_ret (copy)
    local Instance_new_ret = Instance.new(p127);
    Instance_new_ret.Anchored = true;
    Instance_new_ret.CanCollide = false;
    Instance_new_ret.CanQuery = false;
    Instance_new_ret.CanTouch = false;
    Instance_new_ret.TopSurface = Enum.SurfaceType.Smooth;
    Instance_new_ret.BottomSurface = Enum.SurfaceType.Smooth;
    Instance_new_ret.Material = p130;
    Instance_new_ret.Color = p129;
    Instance_new_ret.Size = p128;
    Instance_new_ret.CFrame = CFrame_new_ret;
    Instance_new_ret.Parent = p131;

    return Instance_new_ret;
end;

local function groundPoint(p132, p133) -- Line: 451
    local v134 = workspace:Raycast(p132 + Vector3.new(0, 2.5, 0), Vector3.new(0, -16, 0), p133);

    if v134 then
        p132 = v134.Position or p132;
    end;

    return p132;
end;

local function ruptureLight(p135, p136) -- Line: 456
    -- upvalues: CFrame_new_ret (copy), Color3_fromRGB_ret7 (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = CFrame_new_ret.Position;
    Attachment.Parent = workspace.Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret7;
    PointLight.Range = p135;
    PointLight.Brightness = p136;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;

    return Attachment, PointLight;
end;

local function rupturePath(p137, p138, p139, p140) -- Line: 469
    local v141 = p138 - ((p138 - p137) * Vector3.new(1, 0, 1)).Unit * 1.2;
    local v142 = (p137 + v141) / 2 + p139 * p140;
    local v143 = nil;
    local v144 = 0;
    local v145 = {};

    for i = 0, 40 do
        local v146 = i / 40;
        local v147 = p137 * (1 - v146) ^ 2 + v142 * 2 * (1 - v146) * v146 + v141 * v146 ^ 2;
        local Vector3_new_ret = Vector3.new(v147.X, p137.Y + (v141.Y - p137.Y) * v146, v147.Z);

        if v143 then
            v144 = v144 + ((Vector3_new_ret - v143) * Vector3.new(1, 0, 1)).Magnitude;
        end;

        table.insert(v145, {
            S = v144,
            Position = Vector3_new_ret
        });
        v143 = Vector3_new_ret;
        local _ = i;
    end;

    return v145, v144;
end;

local function sampleAt(p148, p149) -- Line: 489
    for i = 2, #p148 do
        local v150 = p148[i];

        if p149 <= v150.S then
            local v151 = p148[i - 1];
            local math_max_ret = math.max(v150.S - v151.S, 0.0001);

            return v151.Position:Lerp(v150.Position, (p149 - v151.S) / math_max_ret), v150.Position - v151.Position;
        end;

        local _ = i;
    end;

    local v152 = #p148;

    return p148[v152].Position, p148[v152].Position - p148[v152 - 1].Position;
end;

local function scaleEmitters(p153, p154, p155) -- Line: 502
    for _, descendant in ipairs(p153:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v156 = descendant;
            local v157 = {};

            for _, v in ipairs(descendant.Size.Keypoints) do
                table.insert(v157, NumberSequenceKeypoint.new(v.Time, v.Value * p154, v.Envelope * p154));
            end;

            v156.Size = NumberSequence.new(v157);
            local Attribute = v156:GetAttribute("EmitCount");

            if Attribute then
                local math_round_ret = math.round(Attribute * p155);
                v156:SetAttribute("EmitCount", (math.max(1, math_round_ret)));
            end;
        end;
    end;
end;

function v5.GroundRupture(u158, p159, p160, p161) -- Line: 518
    -- upvalues: FX (copy), Players (copy), Random_new_ret (copy), u2 (copy), CFrame_new_ret (copy), rupturePath (copy), Color3_fromRGB_ret7 (copy), sampleAt (copy), Color3_fromRGB_ret6 (copy), u3 (copy), scaleEmitters (copy), TweenService (copy), GameSpeed (copy), RunService (copy)
    local v162;

    if p159 then
        v162 = p159:FindFirstChild("HumanoidRootPart");
    else
        v162 = p159;
    end;

    local Groundbreaker = FX.Skills:FindFirstChild("Groundbreaker");

    if Groundbreaker then
        Groundbreaker = Groundbreaker:FindFirstChild("Hit");
    end;

    if v162 and (p160 and p161) then
        local Model = Instance.new("Model");
        Model.Name = "GroundRupture";
        local v163 = { p159, Model };

        for _, v in ipairs(Players:GetPlayers()) do
            if v.Character then
                table.insert(v163, v.Character);
            end;
        end;

        for _, v in ipairs(p160) do
            table.insert(v163, v);
        end;

        for _, v in ipairs({ "Enemies", "IgnoreFolder" }) do
            local v164 = workspace:FindFirstChild(v);

            if v164 then
                table.insert(v163, v164);
            end;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v163;
        RaycastParams_new_ret.IgnoreWater = true;
        local v165 = v162.CFrame.LookVector * Vector3.new(1, 0, 1);
        local v166 = v165.Magnitude > 0.01 and v165.Unit or Vector3.new(0, 0, -1);
        local v167 = v166:Cross(Vector3.new(0, 1, 0));
        local v168 = v162.Position + v166 * 5.6;
        local v169 = workspace:Raycast(v168 + Vector3.new(0, 2.5, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);

        if v169 then
            v168 = v169.Position or v168;
        end;

        local v170 = (1 / 0);
        local v171 = {};

        for i, v in ipairs(p160) do
            local v172;

            if v then
                v172 = v:FindFirstChild("HumanoidRootPart");
            else
                v172 = v;
            end;

            if v172 then
                local Position = v172.Position;
                local v173 = workspace:Raycast(Position + Vector3.new(0, 2.5, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);
                local v174 = v173 and v173.Position or Position;
                local Magnitude = ((v174 - v168) * Vector3.new(1, 0, 1)).Magnitude;
                v170 = math.min(v170, Magnitude);
                table.insert(v171, {
                    Goal = v174,
                    Distance = Magnitude,
                    Arrival = p161[i] or 0.35
                });
            end;
        end;

        local u175 = {};
        local u176 = {};
        local u177 = {};
        local u178 = {};
        local v179 = 0;
        local u180 = {};

        for i = 1, 10 do
            local v181 = i / 10 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.2, 0.2);
            local math_cos_ret = math.cos(v181);
            local math_sin_ret = math.sin(v181);
            local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
            local v182 = Random_new_ret:NextNumber(1.2, 2);
            local v183 = Random_new_ret:NextNumber(0.5, 0.9);
            local Vector3_new_ret2 = Vector3.new(v182, v183, Random_new_ret:NextNumber(1.1, 1.7));
            local v184 = u2[Random_new_ret:NextInteger(1, #u2)];
            local v185 = {
                Time = 0,
                Roll = 0,
                Lift = 0.45,
                Rise = 0.06,
                Hold = 0.45,
                Sink = 0.6
            };
            local Slate = Enum.Material.Slate;
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Material = Slate;
            Part.Color = v184;
            Part.Size = Vector3_new_ret2;
            Part.CFrame = CFrame_new_ret;
            Part.Parent = Model;
            v185.Part = Part;
            v185.Position = v168 + Vector3_new_ret * Random_new_ret:NextNumber(1.4, 2.4);
            v185.Size = Vector3_new_ret2;
            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), Vector3_new_ret);
            local CFrame_Angles = CFrame.Angles;
            local v186 = Random_new_ret:NextNumber(25, 45);
            v185.Yaw = CFrame_lookAt_ret * CFrame_Angles(math.rad(v186), 0, 0);
            table.insert(u175, v185);
            local _ = i;
        end;

        for _, v in ipairs(v171) do
            local v187 = (v.Goal - v168) * Vector3.new(1, 0, 1);
            local v188, v189;

            if v187.Magnitude > 2.4 then
                local Unit = v187.Unit;
                local Vector3_new_ret = Vector3.new(-Unit.Z, 0, Unit.X);
                local v190 = v167:Dot(v187);
                local v191 = Vector3_new_ret:Dot(v167) * (v190 >= 0 and 1 or -1) >= 0 and 1 or -1;
                local v192, v193 = rupturePath(v168, v.Goal, Vector3_new_ret * v191, (v.Distance > v170 + 3 and 0.3 or -0.08) * v187.Magnitude);
                local v194 = (v193 + 1.2) / math.max(v.Arrival, 0.05);
                local v195 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = CFrame_new_ret.Position;
                Attachment.Parent = workspace.Terrain;
                local PointLight = Instance.new("PointLight");
                PointLight.Color = Color3_fromRGB_ret7;
                PointLight.Range = 9;
                PointLight.Brightness = 1.6;
                PointLight.Shadows = false;
                PointLight.Parent = Attachment;
                table.insert(u180, {
                    Holder = Attachment,
                    Light = PointLight,
                    Samples = v192,
                    Total = v193,
                    Speed = v194,
                    Arrival = v.Arrival,
                    Goal = v.Goal
                });
                v188 = v168;
                v189 = v;
                local v196 = 1.6;
                local v197 = 2;

                while v196 <= v193 do
                    local v198, v199 = sampleAt(v192, v196);
                    local v200 = v199 * Vector3.new(1, 0, 1);
                    local v201;

                    if v200.Magnitude > 0.0001 then
                        v201 = v200.Unit or Unit;
                    else
                        v201 = Unit;
                    end;

                    local Vector3_new_ret2 = Vector3.new(-v201.Z, 0, v201.X);
                    local math_clamp_ret = math.clamp((v193 - v196) / 2, 0, 1);
                    local v202 = v198 + Vector3_new_ret2 * ((math.sin(v196 * 0.9 + v195) * 0.28 + Random_new_ret:NextNumber(-0.1, 0.1)) * math_clamp_ret);
                    local v203 = workspace:Raycast(v202 + Vector3.new(0, 2.5, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);

                    if v203 then
                        v202 = v203.Position or v202;
                    end;

                    local v204 = v196 / v194;
                    local Magnitude = (v202 - v168).Magnitude;
                    local CFrame_lookAt_ret = CFrame.lookAt((v168 + v202) / 2 + Vector3.new(0, 0.03, 0), v202 + Vector3.new(0, 0.03, 0));
                    local Vector3_new_ret3 = Vector3.new(0.42, 0.06, Magnitude + 0.1);
                    local Slate = Enum.Material.Slate;
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.TopSurface = Enum.SurfaceType.Smooth;
                    Part.BottomSurface = Enum.SurfaceType.Smooth;
                    Part.Material = Slate;
                    Part.Color = Color3_fromRGB_ret6;
                    Part.Size = Vector3_new_ret3;
                    Part.CFrame = CFrame_new_ret;
                    Part.Parent = Model;
                    Part.CFrame = CFrame_lookAt_ret;
                    Part.Transparency = 1;
                    Part.CastShadow = false;
                    table.insert(u178, {
                        Kind = "Crack",
                        Part = Part,
                        Time = v204
                    });
                    local Vector3_new_ret4 = Vector3.new(0.18, 0.04, Magnitude + 0.05);
                    local Neon = Enum.Material.Neon;
                    local Part2 = Instance.new("Part");
                    Part2.Anchored = true;
                    Part2.CanCollide = false;
                    Part2.CanQuery = false;
                    Part2.CanTouch = false;
                    Part2.TopSurface = Enum.SurfaceType.Smooth;
                    Part2.BottomSurface = Enum.SurfaceType.Smooth;
                    Part2.Material = Neon;
                    Part2.Color = Color3_fromRGB_ret7;
                    Part2.Size = Vector3_new_ret4;
                    Part2.CFrame = CFrame_new_ret;
                    Part2.Parent = Model;
                    Part2.CFrame = CFrame_lookAt_ret + Vector3.new(0, 0.04, 0);
                    Part2.Transparency = 1;
                    Part2.CastShadow = false;
                    table.insert(u178, {
                        Kind = "Seam",
                        Part = Part2,
                        Time = v204
                    });

                    for _, v2 in ipairs({ -1, 1 }) do
                        if Random_new_ret:NextNumber() < 0.85 then
                            local v205 = (math.min(v196 / 6, 1) * 0.5 + 0.75) * 1.45;
                            local v206 = Random_new_ret:NextNumber(0.7, 1.2);
                            local v207 = Random_new_ret:NextNumber(0.35, 0.6);
                            local v208 = Vector3.new(v206, v207, Random_new_ret:NextNumber(0.6, 1.1)) * v205;
                            local v209 = u2[Random_new_ret:NextInteger(1, #u2)];
                            local v210 = {
                                Rise = 0.07
                            };
                            local Slate2 = Enum.Material.Slate;
                            local Part3 = Instance.new("Part");
                            Part3.Anchored = true;
                            Part3.CanCollide = false;
                            Part3.CanQuery = false;
                            Part3.CanTouch = false;
                            Part3.TopSurface = Enum.SurfaceType.Smooth;
                            Part3.BottomSurface = Enum.SurfaceType.Smooth;
                            Part3.Material = Slate2;
                            Part3.Color = v209;
                            Part3.Size = v208;
                            Part3.CFrame = CFrame_new_ret;
                            Part3.Parent = Model;
                            v210.Part = Part3;
                            v210.Time = v204;
                            v210.Position = v202 + Vector3_new_ret2 * v2 * Random_new_ret:NextNumber(0.5, 0.95);
                            v210.Size = v208;
                            local CFrame_Angles = CFrame.Angles;
                            local math_atan2_ret = math.atan2(v201.X, v201.Z);
                            local v211 = Random_new_ret:NextNumber(-20, 20);
                            v210.Yaw = CFrame_Angles(0, math_atan2_ret + math.rad(v211), 0);
                            local v212 = Random_new_ret:NextNumber(18, 38);
                            v210.Roll = v2 * math.rad(v212);
                            v210.Lift = Random_new_ret:NextNumber(0.25, 0.55);
                            v210.Hold = Random_new_ret:NextNumber(0.22, 0.4);
                            v210.Sink = Random_new_ret:NextNumber(0.45, 0.7);
                            table.insert(u175, v210);
                        end;
                    end;

                    if v197 <= v196 then
                        v197 = v196 + 2;
                        table.insert(u176, {
                            Kind = "Puff",
                            Time = v204,
                            Position = v202
                        });
                    end;

                    v196 = v196 + Random_new_ret:NextNumber(0.55, 0.8);
                    v168 = v202;
                end;
            else
                v188 = v168;
                v189 = v;
            end;

            table.insert(u176, {
                Kind = "Erupt",
                Time = v189.Arrival,
                Position = v189.Goal
            });

            for i = 1, 7 do
                local v213 = i / 7 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.25, 0.25);
                local math_cos_ret = math.cos(v213);
                local math_sin_ret = math.sin(v213);
                local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
                local v214 = v189.Goal + Vector3_new_ret * Random_new_ret:NextNumber(1.6, 2.3);
                local v215 = workspace:Raycast(v214 + Vector3.new(0, 2.5, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);

                if v215 then
                    v214 = v215.Position or v214;
                end;

                local v216 = Random_new_ret:NextNumber(3.6, 5.2);
                local v217 = Random_new_ret:NextNumber(1.3, 1.8) / 2;
                local v218 = u3[Random_new_ret:NextInteger(1, #u3)];
                local _ = i;
                local v219 = {};
                local v220 = {};

                for i2 = 0, 3 do
                    local Vector3_new_ret2 = Vector3.new(v217, v216, v217);
                    local Slate = Enum.Material.Slate;
                    local CornerWedgePart = Instance.new("CornerWedgePart");
                    CornerWedgePart.Anchored = true;
                    CornerWedgePart.CanCollide = false;
                    CornerWedgePart.CanQuery = false;
                    CornerWedgePart.CanTouch = false;
                    CornerWedgePart.TopSurface = Enum.SurfaceType.Smooth;
                    CornerWedgePart.BottomSurface = Enum.SurfaceType.Smooth;
                    CornerWedgePart.Material = Slate;
                    CornerWedgePart.Color = v218;
                    CornerWedgePart.Size = Vector3_new_ret2;
                    CornerWedgePart.CFrame = CFrame_new_ret;
                    CornerWedgePart.Parent = Model;
                    table.insert(v219, CornerWedgePart);
                    local v221 = CFrame.Angles(0, i2 * 3.141592653589793 / 2, 0) * CFrame.new(-v217 / 2, v216 / 2, v217 / 2);
                    table.insert(v220, v221);
                    local _ = i2;
                end;

                local v222 = {
                    Parts = v219,
                    Offsets = v220,
                    Time = v189.Arrival + Random_new_ret:NextNumber(0, 0.05),
                    Position = v214,
                    Height = v216
                };
                local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), Vector3_new_ret);
                local CFrame_Angles = CFrame.Angles;
                local v223 = Random_new_ret:NextNumber(14, 28);
                v222.Facing = CFrame_lookAt_ret * CFrame_Angles(-math.rad(v223), Random_new_ret:NextNumber(-0.4, 0.4), 0);
                v222.Hold = Random_new_ret:NextNumber(0.45, 0.6);
                table.insert(u177, v222);
            end;

            local Neon = Enum.Material.Neon;
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Material = Neon;
            Part.Color = Color3_fromRGB_ret7;
            Part.Size = Vector3.new(0.05, 2.6, 2.6);
            Part.CFrame = CFrame_new_ret;
            Part.Parent = Model;
            Part.Shape = Enum.PartType.Cylinder;
            Part.CastShadow = false;
            Part.Transparency = 1;
            Part.CFrame = CFrame.new(v189.Goal + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
            table.insert(u178, {
                Kind = "Ring",
                Part = Part,
                Time = v189.Arrival
            });
            v179 = math.max(v179, v189.Arrival);
            v168 = v188;
        end;

        local function fire(p224) -- Line: 684
            -- upvalues: Groundbreaker (copy), u158 (copy), scaleEmitters (ref), CFrame_new_ret (ref), Color3_fromRGB_ret7 (ref), TweenService (ref), GameSpeed (ref)
            if not Groundbreaker then
                return;
            end;

            if p224.Kind == "Puff" then
                local v225 = u158:PlaceEffect(Groundbreaker.Ground, workspace.Terrain, CFrame.new(p224.Position + Vector3.new(0, 0.1, 0)));
                scaleEmitters(v225, 0.85, 0.5);
                u158:TriggerEmitters(v225);

                return;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = CFrame_new_ret.Position;
            Attachment.Parent = workspace.Terrain;
            local PointLight = Instance.new("PointLight");
            PointLight.Color = Color3_fromRGB_ret7;
            PointLight.Range = 14;
            PointLight.Brightness = 4;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment;
            Attachment.WorldPosition = p224.Position + Vector3.new(0, 1.5, 0);
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(Attachment, 0.5);
            u158:TriggerEmitters((u158:PlaceEffect(Groundbreaker.Ground, workspace.Terrain, CFrame.new(p224.Position) * Groundbreaker.Ground.CFrame)));
            u158:TriggerEmitters((u158:PlaceEffect(Groundbreaker.Earth, workspace.Terrain, CFrame.new(p224.Position) * Groundbreaker.Earth.CFrame)));
            u158:CameraShake(0.3, 0.2);
        end;

        Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local u226 = GameSpeed.Clock();
        local u227 = v179 + 1.4;
        local u228 = nil;
        u228 = RunService.RenderStepped:Connect(function() -- Line: 709
            -- upvalues: Model (copy), u228 (ref), u180 (copy), GameSpeed (ref), u226 (copy), u175 (copy), CFrame_new_ret (ref), u177 (copy), u178 (copy), sampleAt (ref), u176 (copy), fire (copy), u227 (copy)
            if not Model.Parent then
                u228:Disconnect();

                for _, v in ipairs(u180) do
                    v.Holder:Destroy();
                end;

                return;
            end;

            local v229 = GameSpeed.Clock() - u226;
            local v230 = {};
            local v231 = {};

            for _, v in ipairs(u175) do
                local v232 = v229 - v.Time;

                if v232 >= 0 and not v.Done then
                    local math_clamp_ret = math.clamp(v232 / v.Rise, 0, 1);
                    local v233 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                    local math_clamp_ret2 = math.clamp((v232 - v.Hold) / v.Sink, 0, 1);
                    local v234 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
                    local v235 = CFrame_new_ret;

                    if v234 >= 1 then
                        v.Done = true;
                    else
                        local Y = v.Size.Y;
                        v235 = CFrame.new(v.Position.X, v.Position.Y - Y / 2 + (v.Lift + Y / 2) * v233 - (v.Lift + Y) * v234, v.Position.Z) * v.Yaw * CFrame.Angles(0, 0, v.Roll * (0.4 + 0.6 * v233));
                    end;

                    table.insert(v230, v.Part);
                    table.insert(v231, v235);
                end;
            end;

            for _, v in ipairs(u177) do
                local v236 = v229 - v.Time;

                if v236 >= 0 and not v.Done then
                    local math_clamp_ret = math.clamp(v236 / 0.08, 0, 1);
                    local math_clamp_ret2 = math.clamp((v236 - v.Hold) / 0.4, 0, 1);
                    local v237 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
                    local Height = v.Height;
                    local v238 = CFrame.new(v.Position.X, v.Position.Y - Height + Height * 0.9 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)) - Height * v237, v.Position.Z) * v.Facing;

                    if v237 >= 1 then
                        v.Done = true;
                    end;

                    local v239 = v;

                    for i, v2 in ipairs(v.Parts) do
                        table.insert(v230, v2);
                        table.insert(v231, v239.Done and CFrame_new_ret or v238 * v239.Offsets[i]);
                    end;
                end;
            end;

            for _, v in ipairs(u178) do
                local v240 = v229 - v.Time;

                if v240 >= 0 and not v.Done then
                    local v241;

                    if v.Kind == "Crack" then
                        local math_clamp_ret = math.clamp((v240 - 0.6) / 0.5, 0, 1);
                        v241 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                    elseif v.Kind == "Seam" then
                        local math_clamp_ret = math.clamp((v240 - 0.08) / 0.5, 0, 1);
                        v241 = 0.1 + 0.9 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
                    else
                        local math_clamp_ret = math.clamp(v240 / 0.3, 0, 1);
                        local v242 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                        v241 = 0.65 + 0.35 * v242;
                        v.Part.Size = Vector3.new(0.05, 2.6 + v242 * 1.5, 2.6 + v242 * 1.5);
                    end;

                    if v241 >= 1 then
                        v.Done = true;
                    end;

                    v.Part.Transparency = v241;
                end;
            end;

            for _, v in ipairs(u180) do
                if not v.Done then
                    local v243 = sampleAt(v.Samples, (math.min(v229 * v.Speed, v.Total)));
                    v.Holder.WorldPosition = v243 + Vector3.new(0, 1, 0);

                    if v.Arrival <= v229 then
                        v.Done = true;
                        v.Holder:Destroy();
                    end;
                end;
            end;

            for _, v in ipairs(u176) do
                if not v.Done and v.Time <= v229 then
                    v.Done = true;
                    task.spawn(fire, v);
                end;
            end;

            if #v230 > 0 then
                workspace:BulkMoveTo(v230, v231, Enum.BulkMoveMode.FireCFrameChanged);
            end;

            if u227 <= v229 then
                u228:Disconnect();
                Model:Destroy();

                for _, v in ipairs(u180) do
                    v.Holder:Destroy();
                end;
            end;
        end);

        return Model;
    end;
end;

function v5.GroveSummon(p244, p245, p246) -- Line: 801
    -- upvalues: FX (copy)
    local GroveSummon = FX.Skills:FindFirstChild("GroveSummon");

    if not (GroveSummon and p246) then
        return;
    end;

    local CFrame_new_ret2 = CFrame.new(p246);

    for _, child in ipairs(GroveSummon:GetChildren()) do
        if child:IsA("Attachment") then
            local v247 = p244:PlaceEffect(child, workspace.Terrain, CFrame_new_ret2 * child.CFrame);
            p244:TriggerEmitters(v247);

            if child.Name == "Erupt" then
                p244:PlaySound("GroveSummon", v247);
            end;
        end;
    end;

    p244:GroveRoots(nil, "Summon", CFrame_new_ret2);
    p244:CameraShake(0.4, 0.3);
end;

local u248 = {
    ["Hollow Monarch"] = true,
    ["Blightroot Colossus"] = true
};
local Color3_fromRGB_ret8 = Color3.fromRGB(34, 30, 38);
local u249 = {
    ["Blightroot Colossus"] = {
        EyeRot = true,
        EyeBlight = true
    },
    ["Hollow Monarch"] = {
        Ember = true,
        BlightGlow = true
    }
};
local u250 = {
    ["Blightroot Colossus"] = { "EyeRot", "EyeBlight" },
    ["Hollow Monarch"] = { "LanternCore", "Heart" }
};

local function groveSkill(p251) -- Line: 831
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild(p251);
end;

local function bossName(p252) -- Line: 835
    if p252 then
        return p252:GetAttribute("Name") or p252.Name:gsub("%d+$", "");
    end;

    return nil;
end;

local function glowParts(p253, p254) -- Line: 842
    -- upvalues: u249 (copy)
    local v255 = {};
    local v256;

    if p253 then
        v256 = p253:GetAttribute("Name") or p253.Name:gsub("%d+$", "");
    else
        v256 = nil;
    end;

    local v257 = u249[v256] or {};

    for _, descendant in ipairs(p253:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local Attribute = descendant:GetAttribute("Mat");

            if Attribute and (v257[Attribute] and (not p254 or p254(descendant, Attribute))) then
                table.insert(v255, descendant);
            end;
        end;
    end;

    return v255;
end;

local function setGlow(u258, p259, p260) -- Line: 856
    -- upvalues: Color3_fromRGB_ret8 (copy), TweenService (copy), GameSpeed (copy)
    if u258:GetAttribute("GlowColour") == nil then
        u258:SetAttribute("GlowColour", u258.Color);
    end;

    local v261 = p259 and u258:GetAttribute("GlowColour") or Color3_fromRGB_ret8;

    if p259 then
        u258.Material = Enum.Material.Neon;
    end;

    if p260 and p260 > 0 then
        local v262 = TweenService:Create(u258, GameSpeed.TweenInfo(p260, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Color = v261
        });
        v262:Play();

        if not p259 then
            v262.Completed:Connect(function() -- Line: 868
                -- upvalues: u258 (copy), Color3_fromRGB_ret8 (ref)
                if u258:GetAttribute("GlowColour") and u258.Color == Color3_fromRGB_ret8 then
                    u258.Material = Enum.Material.SmoothPlastic;
                end;
            end);
        end;
    else
        u258.Color = v261;

        if not p259 then
            u258.Material = Enum.Material.SmoothPlastic;
        end;
    end;
end;

local function setHolder(p263, p264, p265) -- Line: 882
    local v266 = p263:FindFirstChild(p264, true);

    if not v266 then
        return;
    end;

    for _, child in ipairs(v266:GetChildren()) do
        if child:IsA("ParticleEmitter") or child:IsA("Light") then
            child.Enabled = p265;
        end;
    end;
end;

local function partGround(p267, p268) -- Line: 894
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local table_clone_ret = table.clone(p268 or {});

    for _, v in ipairs({ "Enemies", "Players", "IgnoreFolder" }) do
        local v269 = workspace:FindFirstChild(v);

        if v269 then
            table.insert(table_clone_ret, v269);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
    local v270 = workspace:Raycast(p267 + Vector3.new(0, 4, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);

    if v270 then
        p267 = v270.Position or p267;
    end;

    return p267;
end;

local function attachPoint(p271, p272) -- Line: 909
    if p271 then
        p271 = p271:FindFirstChild(p272, true);
    end;

    if not (p271 and (p271:IsA("Attachment") and p271)) then
        p271 = nil;
    end;

    return p271;
end;

function v5.GroveDormant(u273, u274, p275) -- Line: 914
    -- upvalues: glowParts (copy), Color3_fromRGB_ret8 (copy), u250 (copy), setHolder (copy), GameSpeed (copy), setGlow (copy), FX (copy)
    if p275 then
        for _, v in ipairs((glowParts(u274))) do
            if v:GetAttribute("GlowColour") == nil then
                v:SetAttribute("GlowColour", v.Color);
            end;

            v.Color = Color3_fromRGB_ret8;
            v.Material = Enum.Material.SmoothPlastic;
        end;

        local l_ipairs = ipairs;
        local v276;

        if u274 then
            v276 = u274:GetAttribute("Name") or u274.Name:gsub("%d+$", "");
        else
            v276 = nil;
        end;

        for _, v in l_ipairs(u250[v276] or {}) do
            setHolder(u274, v, false);
        end;

        return;
    end;

    local v277;

    if u274 then
        v277 = u274:GetAttribute("Name") or u274.Name:gsub("%d+$", "");
    else
        v277 = nil;
    end;

    if v277 == "Blightroot Colossus" then
        GameSpeed.Delay(0.5, function() -- Line: 925
            -- upvalues: glowParts (ref), u274 (copy), setGlow (ref), setHolder (ref), FX (ref), u273 (copy)
            for _, v in ipairs((glowParts(u274))) do
                setGlow(v, true, 0.35);
            end;

            setHolder(u274, "EyeRot", true);
            setHolder(u274, "EyeBlight", true);
            local GroveAwaken = FX.Skills:FindFirstChild("GroveAwaken");
            local v278 = u274;

            if v278 then
                v278 = v278:FindFirstChild("EyeBlight", true);
            end;

            if not (v278 and (v278:IsA("Attachment") and v278)) then
                v278 = nil;
            end;

            if GroveAwaken and v278 then
                u273:TriggerEmitters((u273:PlaceEffect(GroveAwaken.EyeSpark, workspace.Terrain, CFrame.new(v278.WorldPosition))));
            end;
        end);

        return;
    end;

    GameSpeed.Delay(0.7, function() -- Line: 939
        -- upvalues: glowParts (ref), u274 (copy), setGlow (ref)
        for _, v in ipairs((glowParts(u274, function(p279, p280) -- Line: 940
            return p280 == "Ember";
        end))) do
            setGlow(v, true, 0.4);
        end;
    end);
    GameSpeed.Delay(1, function() -- Line: 944
        -- upvalues: glowParts (ref), u274 (copy), setGlow (ref), setHolder (ref)
        for _, v in ipairs((glowParts(u274, function(p281, p282) -- Line: 945
            local v283;

            if p282 == "BlightGlow" then
                v283 = not p281.Name:find("^Lantern");
            else
                v283 = false;
            end;

            return v283;
        end))) do
            setGlow(v, true, 0.5);
        end;

        setHolder(u274, "Heart", true);
    end);
    GameSpeed.Delay(1.4, function() -- Line: 950
        -- upvalues: glowParts (ref), u274 (copy), setGlow (ref), setHolder (ref), FX (ref), u273 (copy)
        for _, v in ipairs((glowParts(u274, function(p284, p285) -- Line: 951
            local v286;

            if p285 == "BlightGlow" then
                v286 = p284.Name:find("^Lantern") ~= nil;
            else
                v286 = false;
            end;

            return v286;
        end))) do
            setGlow(v, true, 0.12);
        end;

        setHolder(u274, "LanternCore", true);
        local GroveAwaken = FX.Skills:FindFirstChild("GroveAwaken");
        local v287 = u274;

        if v287 then
            v287 = v287:FindFirstChild("LanternCore", true);
        end;

        if not (v287 and (v287:IsA("Attachment") and v287)) then
            v287 = nil;
        end;

        if GroveAwaken and v287 then
            u273:TriggerEmitters((u273:PlaceEffect(GroveAwaken.Ignite, workspace.Terrain, CFrame.new(v287.WorldPosition))));
            u273:PlaySound("LanternIgnite", v287.Parent);
        end;
    end);
end;

function v5.GroveAwaken(u288, u289, p290) -- Line: 966
    -- upvalues: FX (copy), partGround (copy), GameSpeed (copy)
    local u291;

    if u289 then
        u291 = u289:FindFirstChild("HumanoidRootPart");
    else
        u291 = u289;
    end;

    local GroveAwaken = FX.Skills:FindFirstChild("GroveAwaken");

    if not (u291 and GroveAwaken) then
        return;
    end;

    if not u288.GroveStingAt or os.clock() - u288.GroveStingAt > 5 then
        u288.GroveStingAt = os.clock();
        u288:PlaySting("AwakeningSting");
    end;

    if p290 ~= "Blightroot Colossus" then
        return;
    end;

    local function burstAt(p292, p293, p294) -- Line: 979
        -- upvalues: u289 (copy), partGround (ref), u288 (copy), GroveAwaken (copy), u291 (copy)
        local v295 = u289;

        if v295 then
            v295 = v295:FindFirstChild(p293, true);
        end;

        if not (v295 and (v295:IsA("Attachment") and v295)) then
            v295 = nil;
        end;

        if not v295 then
            return;
        end;

        local v296 = partGround(v295.WorldPosition, { u289 });
        u288:TriggerEmitters((u288:PlaceEffect(GroveAwaken[p292], workspace.Terrain, CFrame.new(v296) * u291.CFrame.Rotation)));

        if p294 then
            u288:PlaySound(p294, u291);
        end;
    end;

    GameSpeed.Delay(1, burstAt, "Tear", "RightFist", "GroveTear");
    GameSpeed.Delay(1.2, burstAt, "Tear", "LeftFist", "GroveTear");
    GameSpeed.Delay(1.83, function() -- Line: 993
        -- upvalues: u291 (copy), u288 (copy), u289 (copy)
        if u291.Parent then
            u288:SkillEffect("ColossusRear", u289, nil, "Roar");
            u288:SkillEffect("Barkward", u289, u289, "Ward");
            u288:CameraShake(0.35, 0.5);
        end;
    end);

    for _, v in ipairs({ 2, 2.13, 2.27 }) do
        GameSpeed.Delay(v, function() -- Line: 1001
            -- upvalues: u289 (copy), u288 (copy), GroveAwaken (copy), u291 (copy)
            local v297 = u289;

            if v297 then
                v297 = v297:FindFirstChild("ChestFront", true);
            end;

            if not (v297 and (v297:IsA("Attachment") and v297)) then
                v297 = nil;
            end;

            if v297 then
                u288:TriggerEmitters((u288:PlaceEffect(GroveAwaken.Beat, workspace.Terrain, CFrame.new(v297.WorldPosition) * u291.CFrame.Rotation)));
                u288:PlaySound("ColossusChestBeat", u291);
                u288:CameraShake(0.12, 0.12);
            end;
        end);
    end;

    GameSpeed.Delay(2.6, function() -- Line: 1011
        -- upvalues: burstAt (copy), u288 (copy)
        burstAt("Land", "RightFist");
        burstAt("Land", "LeftFist");
        u288:CameraShake(0.25, 0.25);
    end);
end;

function v5.ColossusSplit(p298, u299) -- Line: 1018
    -- upvalues: FX (copy), enableEmitters (copy)
    local v300;

    if u299 then
        v300 = u299:FindFirstChild("HumanoidRootPart");
    else
        v300 = u299;
    end;

    local v301;

    if u299 then
        v301 = u299:FindFirstChild("ChestFront", true);
    else
        v301 = u299;
    end;

    if not (v301 and (v301:IsA("Attachment") and v301)) then
        v301 = nil;
    end;

    local ColossusTopple = FX.Skills:FindFirstChild("ColossusTopple");

    if not (v300 and (v301 and ColossusTopple)) then
        return;
    end;

    p298:TriggerEmitters((p298:PlaceEffect(ColossusTopple.SplitBurst, workspace.Terrain, CFrame.new(v301.WorldPosition) * v300.CFrame.Rotation)));
    p298:PlaySound("ToppleSplit", v300);
    p298:CameraShake(0.3, 0.3);
    local SplitSeep = v301.Parent:FindFirstChild("SplitSeep");

    if SplitSeep then
        SplitSeep:Destroy();
    end;

    local u302 = ColossusTopple.Seep:Clone();
    u302.Name = "SplitSeep";
    u302.Parent = v301.Parent;
    u302.WorldCFrame = CFrame.new(v301.WorldPosition) * v300.CFrame.Rotation;
    enableEmitters(u302, true);
    game.Debris:AddItem(u302, 40);
    local u303 = nil;
    u303 = u299:GetAttributeChangedSignal("Toppled"):Connect(function() -- Line: 1040
        -- upvalues: u299 (copy), u303 (ref), u302 (copy), enableEmitters (ref)
        if not u299:GetAttribute("Toppled") then
            u303:Disconnect();

            if u302.Parent then
                enableEmitters(u302, false);
                game.Debris:AddItem(u302, 2);
            end;
        end;
    end);
end;

function v5.RearingMarks(p304, p305, p306) -- Line: 1051
    -- upvalues: enableEmitters (copy), FX (copy), Players (copy)
    p304.RearMarks = p304.RearMarks or {};

    for _, v in ipairs(p304.RearMarks) do
        if v.Parent then
            enableEmitters(v, false);
            game.Debris:AddItem(v, 1.5);
        end;
    end;

    p304.RearMarks = {};
    local ColossusRear = FX.Skills:FindFirstChild("ColossusRear");

    if not (p306 and (ColossusRear and ColossusRear:FindFirstChild("Mark"))) then
        return;
    end;

    for _, v in ipairs(Players:GetPlayers()) do
        local Character = v.Character;
        local v307;

        if Character then
            v307 = Character:FindFirstChild("HumanoidRootPart");
        else
            v307 = Character;
        end;

        if v307 and not Character:GetAttribute("Dead") then
            local v308 = ColossusRear.Mark:Clone();
            v308.Parent = workspace.Terrain;
            v308.WorldCFrame = p304:GroundCFrame(v307, { Character }) + Vector3.new(0, 0.06, 0);
            enableEmitters(v308, true);
            game.Debris:AddItem(v308, 40);
            table.insert(p304.RearMarks, v308);
        end;
    end;
end;

function v5.ColossusFelled(u309, u310, u311) -- Line: 1078
    -- upvalues: FX (copy), GameSpeed (copy), glowParts (copy), setGlow (copy), setHolder (copy), partGround (copy), enableEmitters (copy), Color3_fromRGB_ret8 (copy)
    local u312;

    if u310 then
        u312 = u310:FindFirstChild("HumanoidRootPart");
    else
        u312 = u310;
    end;

    local ColossusFelled = FX.Skills:FindFirstChild("ColossusFelled");

    if not (u312 and ColossusFelled) then
        return;
    end;

    GameSpeed.Delay(0.5, function() -- Line: 1084
        -- upvalues: glowParts (ref), u310 (copy), setGlow (ref), setHolder (ref)
        for _, v in ipairs((glowParts(u310, function(p313, p314) -- Line: 1085
            return p314 == "EyeRot";
        end))) do
            setGlow(v, false, 0.5);
        end;

        setHolder(u310, "EyeRot", false);
    end);
    GameSpeed.Delay(1.4, function() -- Line: 1090
        -- upvalues: u312 (copy), u310 (copy), partGround (ref), u309 (copy), ColossusFelled (copy), u311 (copy), GameSpeed (ref), enableEmitters (ref)
        if not u312.Parent then
            return;
        end;

        local u315 = partGround((u310:FindFirstChild("MainBody") or u312).Position + u312.CFrame.LookVector * 1.5, { u310 });
        u309:TriggerEmitters((u309:PlaceEffect(ColossusFelled.Crash, workspace.Terrain, CFrame.new(u315 + Vector3.new(0, 0.1, 0)))));
        u309:PlaySound("ColossusFelled", u312);
        u309:CameraShake(0.75, 0.5);
        u309.FallenColossusAt = u315;

        if u311 then
            GameSpeed.Delay(0.6, function() -- Line: 1102
                -- upvalues: u309 (ref), ColossusFelled (ref), u315 (copy), enableEmitters (ref)
                if u309.FallenLight and u309.FallenLight.Parent then
                    u309.FallenLight:Destroy();
                end;

                local v316 = ColossusFelled.Ember:Clone();
                v316.Parent = workspace.Terrain;
                v316.WorldCFrame = CFrame.new(u315 + Vector3.new(0, 2.5, 0));
                enableEmitters(v316, true);
                game.Debris:AddItem(v316, 40);
                u309.FallenLight = v316;
            end);
        end;
    end);
    GameSpeed.Delay(1.25, function() -- Line: 1115
        -- upvalues: glowParts (ref), u310 (copy), Color3_fromRGB_ret8 (ref)
        for _, v in ipairs((glowParts(u310, function(p317, p318) -- Line: 1116
            return p318 == "EyeBlight";
        end))) do
            if v:GetAttribute("GlowColour") == nil then
                v:SetAttribute("GlowColour", v.Color);
            end;

            local v319 = v:GetAttribute("GlowColour") or Color3_fromRGB_ret8;
            v.Material = Enum.Material.Neon;
            v.Color = v319;
        end;
    end);

    for i, v in ipairs({ 1.55, 1.7, 1.78 }) do
        GameSpeed.Delay(v, function() -- Line: 1121
            -- upvalues: glowParts (ref), u310 (copy), i (copy), Color3_fromRGB_ret8 (ref)
            for _, v2 in ipairs((glowParts(u310, function(p320, p321) -- Line: 1122
                return p321 == "EyeBlight";
            end))) do
                v2.Color = i % 2 == 1 and Color3_fromRGB_ret8 or (v2:GetAttribute("GlowColour") or v2.Color);
            end;
        end);
    end;

    GameSpeed.Delay(1.95, function() -- Line: 1127
        -- upvalues: glowParts (ref), u310 (copy), setGlow (ref), setHolder (ref)
        for _, v in ipairs((glowParts(u310, function(p322, p323) -- Line: 1128
            return p323 == "EyeBlight";
        end))) do
            setGlow(v, false, 0.6);
        end;

        setHolder(u310, "EyeBlight", false);
    end);
end;

function v5.MonarchFelled(u324, u325) -- Line: 1135
    -- upvalues: FX (copy), GameSpeed (copy), setHolder (copy), glowParts (copy), setGlow (copy)
    local u326;

    if u325 then
        u326 = u325:FindFirstChild("HumanoidRootPart");
    else
        u326 = u325;
    end;

    local MonarchFelled = FX.Skills:FindFirstChild("MonarchFelled");

    if not (u326 and MonarchFelled) then
        return;
    end;

    GameSpeed.Delay(0.93, function() -- Line: 1141
        -- upvalues: u325 (copy), setHolder (ref), u324 (copy), MonarchFelled (copy), u326 (copy)
        local v327 = u325;

        if v327 then
            v327 = v327:FindFirstChild("LanternCore", true);
        end;

        if not (v327 and (v327:IsA("Attachment") and v327)) then
            v327 = nil;
        end;

        if not v327 then
            return;
        end;

        local WorldPosition = v327.WorldPosition;

        for _, descendant in ipairs(u325:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Name:find("^Lantern") then
                descendant.LocalTransparencyModifier = 1;
                descendant.Transparency = 1;
            end;
        end;

        setHolder(u325, "LanternCore", false);
        u324:TriggerEmitters((u324:PlaceEffect(MonarchFelled.Shatter, workspace.Terrain, CFrame.new(WorldPosition))));
        u324:PlaySound("LanternShatter", u326);
        u324:CameraShake(0.25, 0.25);
        u324.LanternRest = WorldPosition;
    end);
    GameSpeed.Delay(1.2, function() -- Line: 1160
        -- upvalues: glowParts (ref), u325 (copy), setGlow (ref), setHolder (ref)
        for _, v in ipairs((glowParts(u325, function(p328, p329) -- Line: 1161
            local v330;

            if p329 == "BlightGlow" then
                v330 = not p328.Name:find("^Lantern");
            else
                v330 = false;
            end;

            return v330;
        end))) do
            setGlow(v, false, 0.6);
        end;

        setHolder(u325, "Heart", false);
    end);
    GameSpeed.Delay(1.4, function() -- Line: 1166
        -- upvalues: u325 (copy), u324 (copy), MonarchFelled (copy), u326 (copy), glowParts (ref), setGlow (ref)
        local v331 = u325;

        if v331 then
            v331 = v331:FindFirstChild("Crown", true);
        end;

        if not (v331 and (v331:IsA("Attachment") and v331)) then
            v331 = nil;
        end;

        if v331 then
            u324:TriggerEmitters((u324:PlaceEffect(MonarchFelled.Crown, workspace.Terrain, CFrame.new(v331.WorldPosition))));
            u324:PlaySound("CrownCrack", u326);
        end;

        for _, v in ipairs((glowParts(u325, function(p332, p333) -- Line: 1173
            return p333 == "Ember";
        end))) do
            setGlow(v, false, 0.5);
        end;
    end);
    GameSpeed.Delay(2, function() -- Line: 1177
        -- upvalues: u325 (copy), u326 (copy), u324 (copy), MonarchFelled (copy)
        local v334 = u325:FindFirstChild("MainBody") or u326;

        if v334.Parent then
            u324:TriggerEmitters((u324:PlaceEffect(MonarchFelled.Collapse, workspace.Terrain, CFrame.new(v334.Position))));
            u324:PlaySound("BarkCollapse", u326);
        end;
    end);
end;

function v5.LastLightStream(u335, u336) -- Line: 1187
    -- upvalues: FX (copy), GameSpeed (copy), flyCarrier (copy), Random_new_ret (copy), Color3_fromRGB_ret2 (copy), enableEmitters (copy), TweenService (copy)
    if u336 then
        u336 = u336:FindFirstChild("LanternCore", true);
    end;

    if not (u336 and (u336:IsA("Attachment") and u336)) then
        u336 = nil;
    end;

    local TheLastLight = FX.Skills:FindFirstChild("TheLastLight");

    if not (u336 and (TheLastLight and TheLastLight:FindFirstChild("Stream"))) then
        return;
    end;

    local u337 = u335.FallenLight and u335.FallenLight.Parent and u335.FallenLight.WorldPosition or u335.FallenColossusAt and u335.FallenColossusAt + Vector3.new(0, 2.5, 0);
    u335:TriggerEmitters((u335:PlaceEffect(TheLastLight.Swell, workspace.Terrain, CFrame.new(u336.WorldPosition))));
    u335:PlaySound("LastLightStream", u336.Parent);

    if u337 then
        for i = 0, 6 do
            GameSpeed.Delay(i * 0.15 + 0.15, function() -- Line: 1199
                -- upvalues: u336 (copy), flyCarrier (ref), u337 (copy), Random_new_ret (ref), TheLastLight (copy), Color3_fromRGB_ret2 (ref)
                if u336.Parent then
                    local WorldPosition = u336.WorldPosition;
                    local v338 = Random_new_ret:NextNumber(-0.8, 0.8);
                    local v339 = Random_new_ret:NextNumber(-0.4, 0.6);
                    flyCarrier(u337 + Vector3.new(v338, v339, Random_new_ret:NextNumber(-0.8, 0.8)), WorldPosition, 0.55, Random_new_ret:NextNumber(1.5, 3.5), TheLastLight.Stream, Color3_fromRGB_ret2);
                end;
            end);
            local _ = i;
        end;
    end;

    GameSpeed.Delay(1.3, function() -- Line: 1207
        -- upvalues: u335 (copy), enableEmitters (ref)
        if u335.FallenLight and u335.FallenLight.Parent then
            enableEmitters(u335.FallenLight, false);
            game.Debris:AddItem(u335.FallenLight, 2);
            u335.FallenLight = nil;
        end;
    end);
    GameSpeed.Delay(1.4, function() -- Line: 1214
        -- upvalues: u335 (copy), u336 (copy), TweenService (ref), GameSpeed (ref)
        u335:PlaySound("LanternsSnuff", u336.Parent);
        local Map = workspace:FindFirstChild("Map");

        if Map then
            Map = Map:FindFirstChild("HollowMonarch");
        end;

        if Map then
            for _, descendant in ipairs(Map:GetDescendants()) do
                if descendant:IsA("PointLight") then
                    TweenService:Create(descendant, GameSpeed.TweenInfo(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();
                elseif descendant:IsA("SpotLight") then
                    TweenService:Create(descendant, GameSpeed.TweenInfo(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Brightness = descendant.Brightness * 0.45
                    }):Play();
                end;
            end;
        end;

        local LanternLight = u336:FindFirstChild("LanternLight");

        if LanternLight then
            TweenService:Create(LanternLight, GameSpeed.TweenInfo(0.6), {
                Brightness = 2.6,
                Range = 20
            }):Play();
        end;

        for _, v in ipairs({ "Flame", "Tongue" }) do
            local v340 = u336:FindFirstChild(v);

            if v340 then
                local v341 = {};

                for _, v2 in ipairs(v340.Size.Keypoints) do
                    table.insert(v341, NumberSequenceKeypoint.new(v2.Time, v2.Value * 1.6, v2.Envelope * 1.6));
                end;

                v340.Size = NumberSequence.new(v341);
                v340.Rate = v340.Rate * 1.4;
            end;
        end;
    end);
end;

function v5.GriefRoots(p342, p343) -- Line: 1245
    local v344;

    if p343 then
        v344 = p343:FindFirstChild("HumanoidRootPart");
    else
        v344 = p343;
    end;

    if v344 then
        p342:GroveRoots(nil, "Grief", p342:GroundCFrame(v344, { p343 }));
        p342:CameraShake(0.6, 0.45);
    end;
end;

function v5.JudgementSnuffed(p345, p346, p347) -- Line: 1253
    -- upvalues: FX (copy)
    local Judgement = FX.Skills:FindFirstChild("Judgement");
    local v348;

    if p347 then
        v348 = p347:FindFirstChild("HumanoidRootPart");
    else
        v348 = p347;
    end;

    if Judgement and (v348 and Judgement:FindFirstChild("Snuff")) then
        p345:TriggerEmitters((p345:PlaceEffect(Judgement.Snuff, workspace.Terrain, CFrame.new(v348.Position + Vector3.new(0, 3.9, 0)))));
        p345:PlaySound("JudgementSnuff", v348);
    end;

    p345:JudgementClear(p347);
end;

function v5.GroveFinale(p349, p350) -- Line: 1264
    -- upvalues: FX (copy), enableEmitters (copy), Color3_fromRGB_ret2 (copy), GameSpeed (copy), RunService (copy)
    local GroveFinale = FX.Skills:FindFirstChild("GroveFinale");

    if not (GroveFinale and GroveFinale:FindFirstChild("Wisp")) then
        return;
    end;

    if p350 then
        p350 = p350:FindFirstChild("HumanoidRootPart");
    end;

    local u351 = p349.LanternRest or (p350 and p350.Position + Vector3.new(0, 3, 0) or p349.FallenColossusAt);

    if not u351 then
        return;
    end;

    p349.LanternRest = nil;
    local Color3_new_ret = Color3.new(1, 1, 1);
    local l_workspace = workspace;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Color = Color3_new_ret;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Parent = l_workspace;
    Part.Transparency = 1;
    Part.CastShadow = false;
    Part.CFrame = CFrame.new(u351);
    local u352 = GroveFinale.Wisp:Clone();
    u352.Parent = Part;
    enableEmitters(u352, true);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Range = 10;
    PointLight.Brightness = 1.6;
    PointLight.Parent = Part;
    p349:PlaySound("FinaleWisp", Part);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v353 = workspace_CurrentCamera.CFrame.RightVector * Vector3.new(1, 0, 1);
    local v354 = workspace_CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);
    local Unit = ((v353.Magnitude > 0.01 and v353.Unit or Vector3.new(1, 0, 0)) * 0.75 + (v354.Magnitude > 0.01 and v354.Unit or Vector3.new(-0, -0, -1)) * 0.65).Unit;
    local u355 = GameSpeed.Clock();
    local u356 = nil;
    u356 = RunService.RenderStepped:Connect(function() -- Line: 1296
        -- upvalues: GameSpeed (ref), u355 (copy), u351 (copy), Unit (copy), Part (copy), PointLight (copy), u356 (ref), enableEmitters (ref), u352 (copy)
        local v357 = GameSpeed.Clock() - u355;
        local math_min_ret = math.min(v357 / 1.2, 1);
        local math_max_ret = math.max(v357 - 1.2, 0);
        local v358 = math_min_ret * (2 - math_min_ret) * 3.2 + math_max_ret * 0.5 + math.sin(v357 * 3) * 0.25;
        local v359 = u351 + Vector3.new(0, v358, 0) + Unit * (math_max_ret * math_max_ret * 1.6 + math_max_ret * 3);
        Part.CFrame = CFrame.new(v359);

        if v357 > 5 then
            PointLight.Brightness = math.max(0, 1.6 * (6 - v357));
        end;

        if v357 > 6 then
            u356:Disconnect();
            enableEmitters(u352, false);
            game.Debris:AddItem(Part, 1.5);
        end;
    end);
end;

function v5.WatchBlight(u360, u361) -- Line: 1313
    -- upvalues: HttpService (copy), FX (copy), enableEmitters (copy)
    if not u361 or u360.BlightWatched and u360.BlightWatched[u361] then
        return;
    end;

    u360.BlightWatched = u360.BlightWatched or setmetatable({}, {
        __mode = "k"
    });
    u360.BlightWatched[u361] = true;
    local u362 = nil;

    local function refresh() -- Line: 1320
        -- upvalues: u361 (copy), HttpService (ref), u362 (ref), u360 (copy), FX (ref), enableEmitters (ref)
        local v363 = u361;

        if v363 then
            v363 = v363:GetAttribute("Effects");
        end;

        local v364;

        if v363 then
            local v365;
            v364, v365 = pcall(HttpService.JSONDecode, HttpService, v363);

            if v364 then
                v364 = v365.Blighted ~= nil;
            end;
        else
            v364 = false;
        end;

        if v364 then
            v364 = not u361:GetAttribute("Dead");
        end;

        if v364 and not (u362 and u362.Parent) then
            local v366 = u360:BodyPart(u361);
            local Blighted = FX.Status:FindFirstChild("Blighted");

            if v366 and Blighted then
                u362 = Blighted:Clone();
                u362.Parent = v366;
                enableEmitters(u362, true);
            end;
        elseif not v364 and u362 then
            enableEmitters(u362, false);
            game.Debris:AddItem(u362, 2.5);
            u362 = nil;
        end;
    end;

    u361:GetAttributeChangedSignal("Effects"):Connect(refresh);
    u361:GetAttributeChangedSignal("Dead"):Connect(refresh);
    refresh();
end;

function v5.WatchGroveBoss(u367, u368) -- Line: 1341
    -- upvalues: u248 (copy)
    if u368 then
        local v369;

        if u368 then
            v369 = u368:GetAttribute("Name") or u368.Name:gsub("%d+$", "");
        else
            v369 = nil;
        end;

        if u248[v369] and not (u367.GroveWatched and u367.GroveWatched[u368]) then
            u367.GroveWatched = u367.GroveWatched or setmetatable({}, {
                __mode = "k"
            });
            u367.GroveWatched[u368] = true;

            if u368:GetAttribute("GroveDormant") then
                u367:GroveDormant(u368, true);
            end;

            u368:GetAttributeChangedSignal("GroveDormant"):Connect(function() -- Line: 1350
                -- upvalues: u367 (copy), u368 (copy)
                u367:GroveDormant(u368, u368:GetAttribute("GroveDormant") == true);
            end);
            local v370;

            if u368 then
                v370 = u368:GetAttribute("Name") or u368.Name:gsub("%d+$", "");
            else
                v370 = nil;
            end;

            if v370 == "Blightroot Colossus" then
                u368:GetAttributeChangedSignal("Rearing"):Connect(function() -- Line: 1354
                    -- upvalues: u367 (copy), u368 (copy)
                    u367:RearingMarks(u368, u368:GetAttribute("Rearing") == true);
                end);
            end;
        end;
    end;
end;

function v5.GroveWatch(u371) -- Line: 1360
    -- upvalues: Players (copy)
    local Enemies = workspace:WaitForChild("Enemies", 30);

    if Enemies then
        Enemies.ChildAdded:Connect(function(p372) -- Line: 1363
            -- upvalues: u371 (copy)
            task.defer(u371.WatchGroveBoss, u371, p372);
        end);

        for _, child in ipairs(Enemies:GetChildren()) do
            u371:WatchGroveBoss(child);
        end;
    end;

    Players.PlayerAdded:Connect(function(p373) -- Line: 1370, Name: watchPlayer
        -- upvalues: u371 (copy)
        p373.CharacterAdded:Connect(function(p374) -- Line: 1371
            -- upvalues: u371 (ref)
            u371:WatchBlight(p374);
        end);

        if p373.Character then
            u371:WatchBlight(p373.Character);
        end;
    end);

    for _, v in ipairs(Players:GetPlayers()) do
        v.CharacterAdded:Connect(function(p375) -- Line: 1371
            -- upvalues: u371 (copy)
            u371:WatchBlight(p375);
        end);

        if v.Character then
            u371:WatchBlight(v.Character);
        end;
    end;
end;

return v5;
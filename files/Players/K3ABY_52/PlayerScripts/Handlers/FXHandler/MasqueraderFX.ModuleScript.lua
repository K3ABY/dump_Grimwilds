-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local Color3_fromRGB_ret = Color3.fromRGB(236, 222, 190);
local u1 = {
    Color3.fromRGB(255, 196, 92),
    Color3.fromRGB(255, 150, 70),
    Color3.fromRGB(235, 60, 70),
    Color3.fromRGB(255, 240, 210)
};
local u2 = { "MasqueraderActHook", "MasqueraderActBuildup", "MasqueraderActClimax", "MasqueraderActFinale" };
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 70, 60);
local Color3_fromRGB_ret3 = Color3.fromRGB(110, 150, 255);
local v3 = {};

local function alive(p4) -- Line: 23
    local v5 = p4 and p4:IsDescendantOf(workspace) and p4:FindFirstChild("HumanoidRootPart") ~= nil;

    return v5;
end;

local function holderAt(p6) -- Line: 27
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p6;
    Attachment.Parent = workspace.Terrain;

    return Attachment;
end;

local function limbPoints(p7, p8) -- Line: 34
    local v9 = {};

    for _, v in { "Right Arm", "Left Arm" } do
        local v10 = p8:FindFirstChild(v);

        if v10 and v10:IsA("BasePart") then
            table.insert(v9, {
                Offset = Vector3.new(0, -0.9, 0),
                Part = v10
            });
        end;
    end;

    local v11 = #v9 == 0 and p7:BodyPart(p8);

    if v11 then
        local v12 = v11.Size.X / 2;
        local v13 = {
            Part = v11,
            Offset = Vector3.new(v12, 0, 0)
        };
        table.insert(v9, v13);
        local v14 = {
            Part = v11,
            Offset = Vector3.new(-v12, 0, 0)
        };
        table.insert(v9, v14);
    end;

    return v9;
end;

local function pinTo(p15) -- Line: 53
    local Attachment = Instance.new("Attachment");
    Attachment.Position = p15.Offset;
    Attachment.Parent = p15.Part;

    return Attachment;
end;

local function makeString(p16, p17, p18, p19) -- Line: 60
    -- upvalues: Color3_fromRGB_ret (copy)
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = p16;
    Beam.Attachment1 = p17;
    Beam.Color = ColorSequence.new(p18 or Color3_fromRGB_ret);
    Beam.Width0 = p19 or 0.05;
    Beam.Width1 = p19 or 0.05;
    Beam.FaceCamera = true;
    Beam.LightEmission = 0.35;
    Beam.LightInfluence = 0.4;
    Beam.Segments = 12;
    Beam.Transparency = NumberSequence.new(1);
    Beam.Parent = p16;

    return Beam;
end;

local function fadeBeams(u20, u21, u22, p23, u24) -- Line: 76
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u25 = GameSpeed.Time(p23);
    local os_clock_ret = os.clock();
    local u26 = nil;
    u26 = RunService.RenderStepped:Connect(function() -- Line: 80
        -- upvalues: os_clock_ret (copy), u25 (copy), u21 (copy), u22 (copy), u20 (copy), u26 (ref), u24 (copy)
        local v27 = (os.clock() - os_clock_ret) / math.max(u25, 0.01);
        local math_clamp_ret = math.clamp(v27, 0, 1);
        local v28 = u21 + (u22 - u21) * math_clamp_ret;

        for _, v in u20 do
            if v.Parent then
                v.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v28 + 0.35))), NumberSequenceKeypoint.new(0.35, v28), NumberSequenceKeypoint.new(1, v28) });
            end;
        end;

        if math_clamp_ret >= 1 then
            u26:Disconnect();

            if u24 then
                u24();
            end;
        end;
    end);
end;

local function cleanup(p29, p30) -- Line: 101
    -- upvalues: GameSpeed (copy)
    for _, v in p29 do
        game.Debris:AddItem(v, GameSpeed.Time(p30) + 0.1);
    end;
end;

local function sparks(p31, p32, p33, p34, p35) -- Line: 107
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p31;
    Attachment.Parent = workspace.Terrain;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds";
    ParticleEmitter.Color = ColorSequence.new(p32);
    ParticleEmitter.LightEmission = 0.8;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(0.5, 0.9);
    ParticleEmitter.Speed = NumberRange.new(p34 * 0.6, p34);
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
    ParticleEmitter.Acceleration = Vector3.new(0, p35, 0);
    ParticleEmitter.Drag = 3;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.TimeScale = GameSpeed.Get();
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter:Emit(p33);
    game.Debris:AddItem(Attachment, 2);
end;

local function flash(p36, p37, p38, p39, p40) -- Line: 128
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p36;
    Attachment.Parent = workspace.Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p37;
    PointLight.Range = p38;
    PointLight.Brightness = p39;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p40, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, GameSpeed.Time(p40) + 0.1);
end;

function v3.MasqueraderSpotlight(p41, p42, p43, p44) -- Line: 140
    -- upvalues: TweenService (copy), GameSpeed (copy), RunService (copy)
    if p42 then
        p42 = p42:FindFirstChild("HumanoidRootPart");
    end;

    if not p42 then
        return;
    end;

    local v45 = p42.Position - Vector3.new(0, 3, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v45 + Vector3.new(0, 9, 0);
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = v45;
    Attachment2.Parent = workspace.Terrain;
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.Color = ColorSequence.new(p43);
    Beam.Width0 = 1.2;
    Beam.Width1 = 5;
    Beam.FaceCamera = true;
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.Brightness = 1.4;
    Beam.Transparency = NumberSequence.new(1);
    Beam.Parent = Attachment;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(v45 + Vector3.new(0, 9, 0));
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local SpotLight = Instance.new("SpotLight");
    SpotLight.Face = Enum.NormalId.Bottom;
    SpotLight.Angle = 40;
    SpotLight.Range = 13;
    SpotLight.Color = p43;
    SpotLight.Brightness = 0;
    SpotLight.Shadows = false;
    SpotLight.Parent = Part;

    local function shaftAt(p46) -- Line: 177
        -- upvalues: Beam (copy)
        Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, p46 + 0.1))), NumberSequenceKeypoint.new(0.7, p46), NumberSequenceKeypoint.new(1, 1) });
    end;

    TweenService:Create(SpotLight, GameSpeed.TweenInfo(0.18), {
        Brightness = 5
    }):Play();
    local u47 = GameSpeed.Time(0.18);
    local u48 = u47 + GameSpeed.Time(p44) + GameSpeed.Time(0.45);
    local os_clock_ret = os.clock();
    local u49 = nil;
    u49 = RunService.RenderStepped:Connect(function() -- Line: 189
        -- upvalues: os_clock_ret (copy), u48 (copy), Part (copy), u49 (ref), Attachment (copy), Attachment2 (copy), u47 (copy), GameSpeed (ref), shaftAt (copy)
        local v50 = os.clock() - os_clock_ret;

        if u48 > v50 and Part.Parent then
            local v51;

            if v50 < u47 then
                v51 = 1 - 0.25 * v50 / u47;
            else
                v51 = v50 < u48 - GameSpeed.Time(0.45) and 0.75 or 0.75 + 0.25 * (v50 - (u48 - GameSpeed.Time(0.45))) / GameSpeed.Time(0.45);
            end;

            shaftAt(v51);

            return;
        end;

        u49:Disconnect();
        Attachment:Destroy();
        Attachment2:Destroy();
        Part:Destroy();
    end);
    task.delay(u48 - GameSpeed.Time(0.45), function() -- Line: 208
        -- upvalues: SpotLight (copy), TweenService (ref), GameSpeed (ref)
        if SpotLight.Parent then
            TweenService:Create(SpotLight, GameSpeed.TweenInfo(0.45), {
                Brightness = 0
            }):Play();
        end;
    end);
end;

function v3.MasqueraderStringsFromAbove(p52, p53, u54, p55) -- Line: 215
    -- upvalues: limbPoints (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), RunService (copy), cleanup (copy)
    local u56 = {};
    local v57 = {};

    for _, v in limbPoints(p52, p53) do
        local Attachment = Instance.new("Attachment");
        Attachment.Position = v.Offset;
        Attachment.Parent = v.Part;
        local v58 = v.Part.Position + Vector3.new(v.Offset.X * 0.6, 7, 0);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = v58;
        Attachment2.Parent = workspace.Terrain;
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = Attachment2;
        Beam.Attachment1 = Attachment;
        Beam.Color = ColorSequence.new(p55 or Color3_fromRGB_ret);
        Beam.Width0 = 0.05;
        Beam.Width1 = 0.05;
        Beam.FaceCamera = true;
        Beam.LightEmission = 0.35;
        Beam.LightInfluence = 0.4;
        Beam.Segments = 12;
        Beam.Transparency = NumberSequence.new(1);
        Beam.Parent = Attachment2;
        table.insert(u56, Beam);
        table.insert(v57, Attachment);
        table.insert(v57, Attachment2);
    end;

    local function u67() -- Line: 225
        -- upvalues: GameSpeed (ref), u54 (copy), u56 (copy), RunService (ref)
        task.delay(GameSpeed.Time(u54), function() -- Line: 226
            -- upvalues: u56 (ref), GameSpeed (ref), RunService (ref)
            local u59 = u56;
            local u60 = GameSpeed.Time(0.4);
            local os_clock_ret = os.clock();
            local u61 = nil;
            local u62 = 0.1;
            local u63 = 1;
            local u64 = nil;
            u61 = RunService.RenderStepped:Connect(function() -- Line: 80
                -- upvalues: os_clock_ret (copy), u60 (copy), u62 (copy), u63 (copy), u59 (copy), u61 (ref), u64 (copy)
                local v65 = (os.clock() - os_clock_ret) / math.max(u60, 0.01);
                local math_clamp_ret = math.clamp(v65, 0, 1);
                local v66 = u62 + (u63 - u62) * math_clamp_ret;

                for _, v in u59 do
                    if v.Parent then
                        v.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v66 + 0.35))), NumberSequenceKeypoint.new(0.35, v66), NumberSequenceKeypoint.new(1, v66) });
                    end;
                end;

                if math_clamp_ret >= 1 then
                    u61:Disconnect();

                    if u64 then
                        u64();
                    end;
                end;
            end);
        end);
    end;

    local u68 = GameSpeed.Time(0.25);
    local os_clock_ret = os.clock();
    local u69 = nil;
    local u70 = 1;
    local u71 = 0.1;
    u69 = RunService.RenderStepped:Connect(function() -- Line: 80
        -- upvalues: os_clock_ret (copy), u68 (copy), u70 (copy), u71 (copy), u56 (copy), u69 (ref), u67 (copy)
        local v72 = (os.clock() - os_clock_ret) / math.max(u68, 0.01);
        local math_clamp_ret = math.clamp(v72, 0, 1);
        local v73 = u70 + (u71 - u70) * math_clamp_ret;

        for _, v in u56 do
            if v.Parent then
                v.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v73 + 0.35))), NumberSequenceKeypoint.new(0.35, v73), NumberSequenceKeypoint.new(1, v73) });
            end;
        end;

        if math_clamp_ret >= 1 then
            u69:Disconnect();

            if u67 then
                u67();
            end;
        end;
    end);
    cleanup(v57, 0.25 + u54 + 0.5);

    return u56, v57;
end;

function v3.MasqueraderStringSnap(u74, u75) -- Line: 234
    -- upvalues: limbPoints (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), TweenService (copy), RunService (copy), sparks (copy), cleanup (copy)
    local u76 = {};
    local u77 = {};
    local u78 = {};

    for _, v in limbPoints(u74, u75) do
        local Attachment = Instance.new("Attachment");
        Attachment.Position = v.Offset;
        Attachment.Parent = v.Part;
        local v79 = v.Part.Position + Vector3.new(v.Offset.X * 0.6, 7, 0);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = v79;
        Attachment2.Parent = workspace.Terrain;
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = Attachment2;
        Beam.Attachment1 = Attachment;
        Beam.Color = ColorSequence.new(Color3_fromRGB_ret);
        Beam.Width0 = 0.05;
        Beam.Width1 = 0.05;
        Beam.FaceCamera = true;
        Beam.LightEmission = 0.35;
        Beam.LightInfluence = 0.4;
        Beam.Segments = 12;
        Beam.Transparency = NumberSequence.new(1);
        Beam.Parent = Attachment2;
        Beam.Transparency = NumberSequence.new(0.1);
        table.insert(u76, Beam);
        table.insert(u77, Attachment2);
        table.insert(u78, Attachment);
        table.insert(u78, Attachment2);
    end;

    task.delay(GameSpeed.Time(0.12), function() -- Line: 247
        -- upvalues: u77 (copy), u76 (copy), u78 (copy), TweenService (ref), GameSpeed (ref), RunService (ref), u74 (copy), u75 (copy), sparks (ref), Color3_fromRGB_ret (ref)
        for i, v in u77 do
            local v80 = u76[i];

            if v80.Parent then
                v80.Attachment1 = nil;
                local v81 = v80.Attachment0.WorldPosition - Vector3.new(0, 1.5, 0);
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v81;
                Attachment.Parent = workspace.Terrain;
                v80.Attachment1 = Attachment;
                table.insert(u78, Attachment);
                v80.CurveSize0 = (i % 2 == 0 and 1 or -1) * 1.5;
                TweenService:Create(v, GameSpeed.TweenInfo(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    WorldPosition = v.WorldPosition + Vector3.new(0, 3, 0)
                }):Play();
                TweenService:Create(Attachment, GameSpeed.TweenInfo(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    WorldPosition = v.WorldPosition + Vector3.new(0, 1.5, 0)
                }):Play();
            end;
        end;

        local u82 = u76;
        local u83 = GameSpeed.Time(0.35);
        local os_clock_ret = os.clock();
        local u84 = nil;
        local u85 = 0.1;
        local u86 = 1;
        local u87 = nil;
        u84 = RunService.RenderStepped:Connect(function() -- Line: 80
            -- upvalues: os_clock_ret (copy), u83 (copy), u85 (copy), u86 (copy), u82 (copy), u84 (ref), u87 (copy)
            local v88 = (os.clock() - os_clock_ret) / math.max(u83, 0.01);
            local math_clamp_ret = math.clamp(v88, 0, 1);
            local v89 = u85 + (u86 - u85) * math_clamp_ret;

            for _, v in u82 do
                if v.Parent then
                    v.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v89 + 0.35))), NumberSequenceKeypoint.new(0.35, v89), NumberSequenceKeypoint.new(1, v89) });
                end;
            end;

            if math_clamp_ret >= 1 then
                u84:Disconnect();

                if u87 then
                    u87();
                end;
            end;
        end);
        local v90 = u74:BodyPart(u75);

        if v90 then
            sparks(v90.Position + Vector3.new(0, 1.5, 0), Color3_fromRGB_ret, 10, 9, -12);
        end;
    end);
    cleanup(u78, 0.9);
end;

function v3.MasqueraderAct(p91, p92, p93) -- Line: 269
    -- upvalues: u2 (copy), u1 (copy)
    local v94 = p92 and p92:IsDescendantOf(workspace) and p92:FindFirstChild("HumanoidRootPart") ~= nil;

    if not (v94 and u2[p93]) then
        return;
    end;

    p91:PlaySound(u2[p93], p91:BodyPart(p92));
    p91:MasqueraderSpotlight(p92, u1[p93], p93 == 3 and 0.9 or 0.6);
end;

function v3.MasqueraderClimax(p95, p96) -- Line: 277
    -- upvalues: sparks (copy), Color3_fromRGB_ret2 (copy), u1 (copy), flash (copy)
    local v97 = p96 and p96:IsDescendantOf(workspace) and p96:FindFirstChild("HumanoidRootPart") ~= nil;

    if not v97 then
        return;
    end;

    local v98 = p95:BodyPart(p96);
    p95:PlaySound("ProcAccent", v98);
    sparks(v98.Position, Color3_fromRGB_ret2, 26, 14, 4);
    sparks(v98.Position, u1[1], 14, 10, 6);
    flash(v98.Position, Color3_fromRGB_ret2, 14, 4, 0.6);
end;

function v3.MasqueraderClimaxEnd(p99, p100) -- Line: 288
    -- upvalues: sparks (copy), Color3_fromRGB_ret3 (copy), flash (copy)
    local v101 = p100 and p100:IsDescendantOf(workspace) and p100:FindFirstChild("HumanoidRootPart") ~= nil;

    if not v101 then
        return;
    end;

    local v102 = p99:BodyPart(p100);
    p99:PlaySound("MasqueraderClimaxDrain", v102);
    sparks(v102.Position + Vector3.new(0, 1, 0), Color3_fromRGB_ret3, 16, 4, -10);
    flash(v102.Position, Color3_fromRGB_ret3, 10, 2, 0.5);
end;

function v3.MasqueraderFinale(p103, p104) -- Line: 298
    -- upvalues: flash (copy), u1 (copy), sparks (copy)
    local v105 = p104 and p104:IsDescendantOf(workspace) and p104:FindFirstChild("HumanoidRootPart") ~= nil;

    if not v105 then
        return;
    end;

    local v106 = p103:BodyPart(p104);
    p103:PlaySound("ProcAccent", v106);
    flash(v106.Position, u1[4], 16, 6, 0.7);
    sparks(v106.Position, u1[4], 22, 12, 2);
    p103:MasqueraderStringsFromAbove(p104, 0.5);
end;

function v3.MasqueraderStrung(p107, p108, p109) -- Line: 309
    -- upvalues: limbPoints (copy), Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy), RunService (copy), cleanup (copy)
    local v110 = p108 and p108:IsDescendantOf(workspace) and p108:FindFirstChild("HumanoidRootPart") ~= nil;

    if not v110 then
        return;
    end;

    p107:PlaySound("MasqueraderStrung", p107:BodyPart(p108));
    local v111 = p109 and p109:IsDescendantOf(workspace) and p109:FindFirstChild("HumanoidRootPart") ~= nil;

    if v111 then
        local v112 = limbPoints(p107, p109);
        local v113 = limbPoints(p107, p108);
        local u114 = {};
        local v115 = {};

        for i, v in v112 do
            local v116 = v113[i] or v113[1];

            if v116 then
                local Attachment = Instance.new("Attachment");
                Attachment.Position = v.Offset;
                Attachment.Parent = v.Part;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.Position = v116.Offset;
                Attachment2.Parent = v116.Part;
                local Beam = Instance.new("Beam");
                Beam.Attachment0 = Attachment;
                Beam.Attachment1 = Attachment2;
                Beam.Color = ColorSequence.new(Color3_fromRGB_ret);
                Beam.Width0 = 0.05;
                Beam.Width1 = 0.05;
                Beam.FaceCamera = true;
                Beam.LightEmission = 0.35;
                Beam.LightInfluence = 0.4;
                Beam.Segments = 12;
                Beam.Transparency = NumberSequence.new(1);
                Beam.Parent = Attachment;
                Beam.CurveSize0 = 1.2;
                Beam.CurveSize1 = -0.6;
                table.insert(u114, Beam);
                table.insert(v115, Attachment);
                table.insert(v115, Attachment2);
            end;
        end;

        local function u125() -- Line: 331
            -- upvalues: u114 (copy), TweenService (ref), GameSpeed (ref), RunService (ref)
            for _, v in u114 do
                TweenService:Create(v, GameSpeed.TweenInfo(0.25), {
                    CurveSize0 = 0,
                    CurveSize1 = 0
                }):Play();
            end;

            task.delay(GameSpeed.Time(0.35), function() -- Line: 335
                -- upvalues: u114 (ref), GameSpeed (ref), RunService (ref)
                local u117 = u114;
                local u118 = GameSpeed.Time(0.3);
                local os_clock_ret = os.clock();
                local u119 = nil;
                local u120 = 0.15;
                local u121 = 1;
                local u122 = nil;
                u119 = RunService.RenderStepped:Connect(function() -- Line: 80
                    -- upvalues: os_clock_ret (copy), u118 (copy), u120 (copy), u121 (copy), u117 (copy), u119 (ref), u122 (copy)
                    local v123 = (os.clock() - os_clock_ret) / math.max(u118, 0.01);
                    local math_clamp_ret = math.clamp(v123, 0, 1);
                    local v124 = u120 + (u121 - u120) * math_clamp_ret;

                    for _, v in u117 do
                        if v.Parent then
                            v.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v124 + 0.35))), NumberSequenceKeypoint.new(0.35, v124), NumberSequenceKeypoint.new(1, v124) });
                        end;
                    end;

                    if math_clamp_ret >= 1 then
                        u119:Disconnect();

                        if u122 then
                            u122();
                        end;
                    end;
                end);
            end);
        end;

        local u126 = GameSpeed.Time(0.12);
        local os_clock_ret = os.clock();
        local u127 = nil;
        local u128 = 1;
        local u129 = 0.15;
        u127 = RunService.RenderStepped:Connect(function() -- Line: 80
            -- upvalues: os_clock_ret (copy), u126 (copy), u128 (copy), u129 (copy), u114 (copy), u127 (ref), u125 (copy)
            local v130 = (os.clock() - os_clock_ret) / math.max(u126, 0.01);
            local math_clamp_ret = math.clamp(v130, 0, 1);
            local v131 = u128 + (u129 - u128) * math_clamp_ret;

            for _, v in u114 do
                if v.Parent then
                    v.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v131 + 0.35))), NumberSequenceKeypoint.new(0.35, v131), NumberSequenceKeypoint.new(1, v131) });
                end;
            end;

            if math_clamp_ret >= 1 then
                u127:Disconnect();

                if u125 then
                    u125();
                end;
            end;
        end);
        cleanup(v115, 1);
    end;

    p107:MasqueraderStringsFromAbove(p108, 0.9);
end;

function v3.MasqueraderRaise(p132, p133, p134) -- Line: 344
    -- upvalues: u1 (copy)
    local v135 = p133 and p133:IsDescendantOf(workspace) and p133:FindFirstChild("HumanoidRootPart") ~= nil;

    if not v135 then
        return;
    end;

    p132:PlaySound("MasqueraderPuppetRaise", p132:BodyPart(p133));
    p132:MasqueraderSpotlight(p133, u1[1], 0.8);
    p132:MasqueraderStringsFromAbove(p133, 1.1);
end;

function v3.MasqueraderCatch(p136, p137, p138) -- Line: 353
    local v139 = p137 and p137:IsDescendantOf(workspace) and p137:FindFirstChild("HumanoidRootPart") ~= nil;

    if not v139 then
        return;
    end;

    p136:PlaySound("MasqueraderStrung", p136:BodyPart(p137));
    p136:MasqueraderStringsFromAbove(p137, 1.2);
end;

function v3.MasqueraderCover(p140, p141, p142) -- Line: 361
    -- upvalues: limbPoints (copy), Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy), RunService (copy), cleanup (copy)
    local v143 = p141 and p141:IsDescendantOf(workspace) and p141:FindFirstChild("HumanoidRootPart") ~= nil;

    if v143 then
        local v144 = p142 and p142:IsDescendantOf(workspace) and p142:FindFirstChild("HumanoidRootPart") ~= nil;

        if v144 then
            p140:PlaySound("MasqueraderPuppetCover", p140:BodyPart(p141));
            local v145 = limbPoints(p140, p142)[1];
            local v146 = p140:BodyPart(p141);

            if not (v145 and v146) then
                return;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.Position = v145.Offset;
            Attachment.Parent = v145.Part;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Parent = v146;
            local Beam = Instance.new("Beam");
            Beam.Attachment0 = Attachment;
            Beam.Attachment1 = Attachment2;
            Beam.Color = ColorSequence.new(Color3_fromRGB_ret);
            Beam.Width0 = 0.05;
            Beam.Width1 = 0.05;
            Beam.FaceCamera = true;
            Beam.LightEmission = 0.35;
            Beam.LightInfluence = 0.4;
            Beam.Segments = 12;
            Beam.Transparency = NumberSequence.new(1);
            Beam.Parent = Attachment;
            Beam.CurveSize0 = 2;
            local u147 = { Beam };

            local function u156() -- Line: 376
                -- upvalues: TweenService (ref), Beam (copy), GameSpeed (ref), RunService (ref)
                TweenService:Create(Beam, GameSpeed.TweenInfo(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    CurveSize0 = 0
                }):Play();
                task.delay(GameSpeed.Time(0.45), function() -- Line: 378
                    -- upvalues: Beam (ref), GameSpeed (ref), RunService (ref)
                    local u148 = { Beam };
                    local u149 = GameSpeed.Time(0.3);
                    local os_clock_ret = os.clock();
                    local u150 = nil;
                    local u151 = 0.1;
                    local u152 = 1;
                    local u153 = nil;
                    u150 = RunService.RenderStepped:Connect(function() -- Line: 80
                        -- upvalues: os_clock_ret (copy), u149 (copy), u151 (copy), u152 (copy), u148 (copy), u150 (ref), u153 (copy)
                        local v154 = (os.clock() - os_clock_ret) / math.max(u149, 0.01);
                        local math_clamp_ret = math.clamp(v154, 0, 1);
                        local v155 = u151 + (u152 - u151) * math_clamp_ret;

                        for _, v in u148 do
                            if v.Parent then
                                v.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v155 + 0.35))), NumberSequenceKeypoint.new(0.35, v155), NumberSequenceKeypoint.new(1, v155) });
                            end;
                        end;

                        if math_clamp_ret >= 1 then
                            u150:Disconnect();

                            if u153 then
                                u153();
                            end;
                        end;
                    end);
                end);
            end;

            local u157 = GameSpeed.Time(0.1);
            local os_clock_ret = os.clock();
            local u158 = nil;
            local u159 = 1;
            local u160 = 0.1;
            u158 = RunService.RenderStepped:Connect(function() -- Line: 80
                -- upvalues: os_clock_ret (copy), u157 (copy), u159 (copy), u160 (copy), u147 (copy), u158 (ref), u156 (copy)
                local v161 = (os.clock() - os_clock_ret) / math.max(u157, 0.01);
                local math_clamp_ret = math.clamp(v161, 0, 1);
                local v162 = u159 + (u160 - u159) * math_clamp_ret;

                for _, v in u147 do
                    if v.Parent then
                        v.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v162 + 0.35))), NumberSequenceKeypoint.new(0.35, v162), NumberSequenceKeypoint.new(1, v162) });
                    end;
                end;

                if math_clamp_ret >= 1 then
                    u158:Disconnect();

                    if u156 then
                        u156();
                    end;
                end;
            end);
            cleanup({ Attachment, Attachment2 }, 1.1);
        end;
    end;
end;

function v3.MasqueraderCollapse(p163, p164) -- Line: 385
    local v165 = p164 and p164:IsDescendantOf(workspace) and p164:FindFirstChild("HumanoidRootPart") ~= nil;

    if not v165 then
        return;
    end;

    p163:PlaySound("MasqueraderPuppetCollapse", p163:BodyPart(p164));
    p163:MasqueraderStringSnap(p164);
end;

function v3.MasqueraderSnap(p166, p167, p168) -- Line: 393
    local v169 = p167 and p167:IsDescendantOf(workspace) and p167:FindFirstChild("HumanoidRootPart") ~= nil;

    if not v169 then
        return;
    end;

    p166:PlaySound("MasqueraderSnap", p166:BodyPart(p167));
    p166:MasqueraderStringSnap(p167);
end;

return v3;
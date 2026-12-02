-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local AnimationData = require(game.ReplicatedStorage.Data.AnimationData);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(128, 236, 210);
local Color3_fromRGB_ret2 = Color3.fromRGB(200, 255, 240);
local Color3_fromRGB_ret3 = Color3.fromRGB(122, 158, 70);
local Color3_fromRGB_ret4 = Color3.fromRGB(82, 110, 48);
local Color3_fromRGB_ret5 = Color3.fromRGB(156, 188, 92);
local Color3_fromRGB_ret6 = Color3.fromRGB(214, 236, 160);
local Color3_fromRGB_ret7 = Color3.fromRGB(226, 168, 186);
local Color3_fromRGB_ret8 = Color3.fromRGB(214, 96, 104);
local Color3_fromRGB_ret9 = Color3.fromRGB(150, 220, 120);
local Color3_fromRGB_ret10 = Color3.fromRGB(240, 234, 214);
local v1 = {
    SkillHooks = {}
};
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = setmetatable({}, {
    __mode = "k"
});
local u6 = setmetatable({}, {
    __mode = "k"
});
local u7 = setmetatable({}, {
    __mode = "k"
});

local function kit(p8, p9) -- Line: 33
    -- upvalues: FX (copy)
    local v10 = FX:FindFirstChild(p8);

    if v10 then
        v10 = v10:FindFirstChild(p9);
    end;

    return v10;
end;

local function find(p11, p12) -- Line: 38
    if p11 then
        p11 = p11:FindFirstChild(p12, true);
    end;

    return p11;
end;

local function rootOf(p13) -- Line: 42
    if p13 then
        p13 = p13:FindFirstChild("HumanoidRootPart");
    end;

    return p13;
end;

local function posOf(p14) -- Line: 46
    if not p14 then
        return nil;
    end;

    if p14:IsA("Attachment") then
        return p14.WorldPosition;
    end;

    return p14.Position;
end;

local function chestOf(p15) -- Line: 56
    if p15 then
        local v16 = p15:FindFirstChild("Torso") or p15:FindFirstChild("UpperTorso");

        if v16 then
            p15 = v16;
        elseif p15 then
            p15 = p15:FindFirstChild("HumanoidRootPart");
        end;
    end;

    return p15 and p15.Position or nil;
end;

local function point(p17, p18) -- Line: 61
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p17;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p18 or 3));

    return Attachment;
end;

local function towardCamera(p19, p20) -- Line: 69
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return p19;
    end;

    local v21 = (workspace_CurrentCamera.CFrame.Position - p19) * Vector3.new(1, 0, 1);

    if v21.Magnitude < 0.01 then
        return p19;
    end;

    return p19 + v21.Unit * p20;
end;

local function mapParams() -- Line: 81
    local RaycastParams_new_ret = RaycastParams.new();
    local Map = workspace:FindFirstChild("Map");

    if Map then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { Map };

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v22 = {};

    for _, v in { "Enemies", "Players", "Allies", "IgnoreFolder" } do
        local v23 = workspace:FindFirstChild(v);

        if v23 then
            table.insert(v22, v23);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v22;

    return RaycastParams_new_ret;
end;

local function feetOf(p24) -- Line: 101
    -- upvalues: mapParams (copy)
    if p24 then
        p24 = p24:FindFirstChild("HumanoidRootPart");
    end;

    if not p24 then
        return nil;
    end;

    local Position = p24.Position;
    local v25 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));

    return Vector3.new(Position.X, v25 and v25.Position.Y or Position.Y - 3, Position.Z);
end;

local function groundAt(p26) -- Line: 111
    -- upvalues: mapParams (copy)
    local v27 = workspace:Raycast(p26 + Vector3.new(0, 4, 0), Vector3.new(0, -40, 0), (mapParams()));

    return v27 and v27.Position or nil;
end;

local function speedFactor() -- Line: 116
    -- upvalues: GameSpeed (copy)
    local v28 = GameSpeed.Time(1);

    return 1 / math.max(v28, 0.01);
end;

local function scaled(p29, p30) -- Line: 120
    local v31 = {};

    for _, v in ipairs(p29.Keypoints) do
        table.insert(v31, NumberSequenceKeypoint.new(v.Time, v.Value * p30, v.Envelope * p30));
    end;

    return NumberSequence.new(v31);
end;

local function emit(p32, p33, p34, p35) -- Line: 128
    -- upvalues: FX (copy), GameSpeed (copy), scaled (copy)
    local v36 = FX:FindFirstChild(p32);

    if v36 then
        v36 = v36:FindFirstChild(p33);
    end;

    if not (v36 and (p34 and (p34.Parent and v36:IsA("ParticleEmitter")))) then
        return nil;
    end;

    local v37 = p35 or {};
    local u38 = v36:Clone();
    local v39 = GameSpeed.Time(1);
    local v40 = 1 / math.max(v39, 0.01);
    u38.Size = scaled(u38.Size, v37.Scale or 1);
    u38.Lifetime = NumberRange.new(GameSpeed.Time(u38.Lifetime.Min), GameSpeed.Time(u38.Lifetime.Max));
    u38.Speed = NumberRange.new(u38.Speed.Min * v40 * (v37.SpeedScale or 1), u38.Speed.Max * v40 * (v37.SpeedScale or 1));
    u38.Acceleration = u38.Acceleration * v40 * v40;

    if u38.RotSpeed.Max ~= 0 then
        u38.RotSpeed = NumberRange.new(u38.RotSpeed.Min * v40, u38.RotSpeed.Max * v40);
    end;

    if v37.Colour then
        u38.Color = ColorSequence.new(v37.Colour);
    end;

    if v37.Spread then
        u38.SpreadAngle = Vector2.new(v37.Spread, v37.Spread);
    end;

    if v37.Direction then
        u38.EmissionDirection = v37.Direction;
    end;

    if v37.Locked then
        u38.LockedToPart = true;
    end;

    if v37.Light then
        u38.LightEmission = v37.Light;
    end;

    if v37.ZOffset then
        u38.ZOffset = v37.ZOffset;
    end;

    u38.Parent = p34;
    local Max = u38.Lifetime.Max;

    if not v37.Rate then
        u38:Emit(v37.Count or 1);
        game.Debris:AddItem(u38, Max + 0.5);

        return u38;
    end;

    u38.Rate = v37.Rate * v40;
    u38.Enabled = true;
    GameSpeed.Delay(v37.For or 0.5, function() -- Line: 166
        -- upvalues: u38 (copy)
        u38.Enabled = false;
    end);
    game.Debris:AddItem(u38, GameSpeed.Time(v37.For or 0.5) + Max + 0.5);

    return u38;
end;

local function thorn(p41, p42, p43) -- Line: 177
    -- upvalues: emit (copy)
    return emit("Thorn", p41, p42, p43);
end;

local function light(p44, p45, p46, p47, p48) -- Line: 181
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if not (p44 and p44.Parent) then
        return nil;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = p45;
    PointLight.Brightness = p46;
    PointLight.Range = p47;
    PointLight.Shadows = false;
    PointLight.Parent = p44;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p48 or 0.5), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(PointLight, GameSpeed.Time((p48 or 0.5) + 0.1));

    return PointLight;
end;

local function shake(p49, p50, p51) -- Line: 196
    -- upvalues: GameSpeed (copy)
    if p49 and p49.CameraShake then
        p49:CameraShake(p50, GameSpeed.Time(p51));
    end;
end;

local function sounds(p52, p53, u54) -- Line: 202
    -- upvalues: FX (copy), GameSpeed (copy)
    local v55 = FX.Skills:FindFirstChild(p52);

    if v55 and p53 then
        v55 = v55:FindFirstChild(p53) or v55;
    end;

    if not (v55 and (u54 and u54.Parent)) then
        return;
    end;

    for _, child in ipairs(v55:GetChildren()) do
        if child:IsA("Sound") then
            local v56 = GameSpeed.Time(child:GetAttribute("Delay") or 0) - (child:GetAttribute("Lead") or 0);
            local math_max_ret = math.max(0, v56);
            task.delay(math_max_ret, function() -- Line: 211
                -- upvalues: u54 (copy), child (copy)
                if not u54.Parent then
                    return;
                end;

                local v57 = child:Clone();
                local v58 = child:GetAttribute("PitchVariance") or 0;
                v57.PlaybackSpeed = child.PlaybackSpeed * (1 + (math.random() * 2 - 1) * v58);
                v57.Parent = u54;
                v57:Play();
                game.Debris:AddItem(v57, v57.TimeLength > 0 and v57.TimeLength / v57.PlaybackSpeed + 0.5 or 6);
            end);
        end;
    end;
end;

local function beam(p59, p60, p61, u62, p63, p64, p65) -- Line: 226
    -- upvalues: FX (copy), GameSpeed (copy), TweenService (copy)
    local Thorn = FX:FindFirstChild("Thorn");

    if Thorn then
        Thorn = Thorn:FindFirstChild("Beam");
    end;

    if not (Thorn and (p59 and p60)) then
        return nil;
    end;

    local u66 = Thorn:Clone();
    u66.Attachment0 = p59;
    u66.Attachment1 = p60;
    u66.Color = ColorSequence.new(p61);
    u66.Width0 = u62;
    u66.Width1 = u62 * 0.8;
    u66.TextureSpeed = (p65 or 2.5) * GameSpeed.Get();
    u66.Transparency = NumberSequence.new(p64 and 1 or 0);
    u66.Parent = p59;

    if p64 then
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 1;
        NumberValue.Changed:Connect(function(p67) -- Line: 243
            -- upvalues: u66 (copy)
            if u66.Parent then
                u66.Transparency = NumberSequence.new(p67);
            end;
        end);
        TweenService:Create(NumberValue, GameSpeed.TweenInfo(p64), {
            Value = 0
        }):Play();
        game.Debris:AddItem(NumberValue, GameSpeed.Time(p64) + 0.1);
    end;

    if p63 then
        GameSpeed.Delay(p63, function() -- Line: 252
            -- upvalues: u66 (copy), u62 (copy), TweenService (ref), GameSpeed (ref)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 0;
            NumberValue.Changed:Connect(function(p68) -- Line: 255
                -- upvalues: u66 (ref), u62 (ref)
                if u66.Parent then
                    u66.Transparency = NumberSequence.new(p68);
                    u66.Width0 = u62 * (1 - p68 * 0.8);
                    u66.Width1 = u62 * 0.8 * (1 - p68 * 0.8);
                end;
            end);
            TweenService:Create(NumberValue, GameSpeed.TweenInfo(0.22), {
                Value = 1
            }):Play();
            game.Debris:AddItem(NumberValue, GameSpeed.Time(0.3));
            game.Debris:AddItem(u66, GameSpeed.Time(0.3));
        end);
    end;

    return u66;
end;

local function eyeOf(p69) -- Line: 270
    if p69 then
        p69 = p69:FindFirstChild("EyeFront", true);
    end;

    return p69;
end;

local function chestPoint(p70, p71) -- Line: 274
    -- upvalues: GameSpeed (copy)
    if p70 then
        local v72 = p70:FindFirstChild("Torso") or p70:FindFirstChild("UpperTorso");

        if v72 then
            p70 = v72;
        elseif p70 then
            p70 = p70:FindFirstChild("HumanoidRootPart");
        end;
    end;

    local v73 = p70 and p70.Position or nil;
    local v74;

    if v73 then
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v73;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(p71 or 2 or 3));
        v74 = Attachment or nil;
    else
        v74 = nil;
    end;

    return v74;
end;

local function heroes() -- Line: 279
    local v75 = {};
    local Players = workspace:FindFirstChild("Players");

    if Players then
        for _, child in ipairs(Players:GetChildren()) do
            if child:IsA("Model") then
                local v76;

                if child then
                    v76 = child:FindFirstChild("HumanoidRootPart");
                else
                    v76 = child;
                end;

                if v76 then
                    table.insert(v75, child);
                end;
            end;
        end;
    end;

    return v75;
end;

local function eyeFlare(p77, p78, p79) -- Line: 292
    -- upvalues: emit (copy), light (copy), Color3_fromRGB_ret (copy)
    if not p77 then
        return;
    end;

    emit("Thorn", "Flare", p77, {
        Locked = true,
        ZOffset = 3,
        Scale = p78 or 1
    });
    light(p77, Color3_fromRGB_ret, p79 or 2, 14 * (p78 or 1), 0.45);
end;

local function beamHit(p80, p81) -- Line: 300
    -- upvalues: emit (copy), Color3_fromRGB_ret2 (copy), light (copy), Color3_fromRGB_ret (copy)
    emit("Thorn", "Flare", p80, {
        Scale = p81
    });
    emit("Thorn", "Speck", p80, {
        SpeedScale = 1.6,
        Colour = Color3_fromRGB_ret2,
        Count = math.floor(14 * p81)
    });
    light(p80, Color3_fromRGB_ret, 1.6 * p81, 9 * p81, 0.4);
end;

function v1.SkillHooks.ThornseerGlare(p82, u83, u84, p85) -- Line: 306
    -- upvalues: GameSpeed (copy), emit (copy), light (copy), Color3_fromRGB_ret (copy), FX (copy), TweenService (copy), beamHit (copy)
    local v86 = p85 == "Again" and 0 or 0.55;
    GameSpeed.Delay(math.max(0, v86 - 0.2), function() -- Line: 308
        -- upvalues: u83 (copy), emit (ref), light (ref), Color3_fromRGB_ret (ref)
        local v87 = u83;

        if v87 then
            v87 = v87:FindFirstChild("EyeFront", true);
        end;

        if not v87 then
            return;
        end;

        emit("Thorn", "Flare", v87, {
            Locked = true,
            Scale = 0.55,
            ZOffset = 3
        });
        light(v87, Color3_fromRGB_ret, 1.6, 7.700000000000001, 0.45);
    end);
    GameSpeed.Delay(v86, function() -- Line: 311
        -- upvalues: u83 (copy), u84 (copy), GameSpeed (ref), Color3_fromRGB_ret (ref), FX (ref), TweenService (ref), beamHit (ref)
        local v88 = u83;

        if v88 then
            v88 = v88:FindFirstChild("EyeFront", true);
        end;

        local v89 = u84;

        if v89 then
            local v90 = v89:FindFirstChild("Torso") or v89:FindFirstChild("UpperTorso");

            if v90 then
                v89 = v90;
            elseif v89 then
                v89 = v89:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v91 = v89 and v89.Position or nil;
        local v92;

        if v91 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v91;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1));
            v92 = Attachment or nil;
        else
            v92 = nil;
        end;

        if not (v88 and v92) then
            return;
        end;

        local v93 = Color3_fromRGB_ret;
        local Thorn = FX:FindFirstChild("Thorn");

        if Thorn then
            Thorn = Thorn:FindFirstChild("Beam");
        end;

        if Thorn and (v88 and v92) then
            local u94 = Thorn:Clone();
            u94.Attachment0 = v88;
            u94.Attachment1 = v92;
            u94.Color = ColorSequence.new(v93);
            u94.Width0 = 0.5;
            u94.Width1 = 0.4;
            u94.TextureSpeed = 4 * GameSpeed.Get();
            u94.Transparency = NumberSequence.new(0);
            u94.Parent = v88;
            local u95 = 0.5;
            GameSpeed.Delay(0.14, function() -- Line: 252
                -- upvalues: u94 (copy), u95 (copy), TweenService (ref), GameSpeed (ref)
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 0;
                NumberValue.Changed:Connect(function(p96) -- Line: 255
                    -- upvalues: u94 (ref), u95 (ref)
                    if u94.Parent then
                        u94.Transparency = NumberSequence.new(p96);
                        u94.Width0 = u95 * (1 - p96 * 0.8);
                        u94.Width1 = u95 * 0.8 * (1 - p96 * 0.8);
                    end;
                end);
                TweenService:Create(NumberValue, GameSpeed.TweenInfo(0.22), {
                    Value = 1
                }):Play();
                game.Debris:AddItem(NumberValue, GameSpeed.Time(0.3));
                game.Debris:AddItem(u94, GameSpeed.Time(0.3));
            end);
        end;

        local Color3_new_ret = Color3.new(1, 1, 1);
        local Thorn2 = FX:FindFirstChild("Thorn");

        if Thorn2 then
            Thorn2 = Thorn2:FindFirstChild("Beam");
        end;

        if Thorn2 and (v88 and v92) then
            local u97 = Thorn2:Clone();
            u97.Attachment0 = v88;
            u97.Attachment1 = v92;
            u97.Color = ColorSequence.new(Color3_new_ret);
            u97.Width0 = 0.16;
            u97.Width1 = 0.128;
            u97.TextureSpeed = 6 * GameSpeed.Get();
            u97.Transparency = NumberSequence.new(0);
            u97.Parent = v88;
            local u98 = 0.16;
            GameSpeed.Delay(0.12, function() -- Line: 252
                -- upvalues: u97 (copy), u98 (copy), TweenService (ref), GameSpeed (ref)
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 0;
                NumberValue.Changed:Connect(function(p99) -- Line: 255
                    -- upvalues: u97 (ref), u98 (ref)
                    if u97.Parent then
                        u97.Transparency = NumberSequence.new(p99);
                        u97.Width0 = u98 * (1 - p99 * 0.8);
                        u97.Width1 = u98 * 0.8 * (1 - p99 * 0.8);
                    end;
                end);
                TweenService:Create(NumberValue, GameSpeed.TweenInfo(0.22), {
                    Value = 1
                }):Play();
                game.Debris:AddItem(NumberValue, GameSpeed.Time(0.3));
                game.Debris:AddItem(u97, GameSpeed.Time(0.3));
            end);
        end;

        beamHit(v92, 0.7);
    end);
end;

function v1.SkillHooks.ThornseerStareWind(p100, u101, u102) -- Line: 323
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret2 (copy), emit (copy), light (copy), Color3_fromRGB_ret (copy), beam (copy), mapParams (copy), RunService (copy)
    GameSpeed.Delay(0.3, function() -- Line: 324
        -- upvalues: u101 (copy), Color3_fromRGB_ret2 (ref), emit (ref)
        local v103 = u101;

        if v103 then
            v103 = v103:FindFirstChild("EyeFront", true);
        end;

        if v103 then
            emit("Thorn", "Speck", v103, {
                Rate = 22,
                For = 0.7,
                SpeedScale = 0.3,
                Scale = 0.8,
                Colour = Color3_fromRGB_ret2
            });
        end;
    end);
    GameSpeed.Delay(0.62, function() -- Line: 330
        -- upvalues: u101 (copy), u102 (copy), GameSpeed (ref), emit (ref), light (ref), Color3_fromRGB_ret (ref), beam (ref), mapParams (ref), RunService (ref), Color3_fromRGB_ret2 (ref)
        local v104 = u101;

        if v104 then
            v104 = v104:FindFirstChild("EyeFront", true);
        end;

        local v105 = u102;
        v105 = v105;
        local v106;

        if v105 then
            v106 = v105:FindFirstChild("Torso") or v105:FindFirstChild("UpperTorso") or v105 and v105:FindFirstChild("HumanoidRootPart");
        else
            v106 = v105;
        end;

        local v107 = v106 and v106.Position or nil;
        local u108;

        if v107 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v107;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(60));
            u108 = Attachment or nil;
        else
            u108 = nil;
        end;

        if not (v104 and u108) then
            return;
        end;

        if v104 then
            emit("Thorn", "Flare", v104, {
                Locked = true,
                Scale = 0.8,
                ZOffset = 3
            });
            light(v104, Color3_fromRGB_ret, 2.5, 11.200000000000001, 0.45);
        end;

        local u109 = beam(v104, u108, Color3_fromRGB_ret, 0.1, nil, 0.3, 1.2);
        local v110 = u102;
        local v111 = v110 and v110:FindFirstChild("HumanoidRootPart");
        local u112;

        if v111 then
            local Position = v111.Position;
            local v113 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            u112 = Vector3.new(Position.X, v113 and v113.Position.Y or Position.Y - 3, Position.Z);
        else
            u112 = nil;
        end;

        if u112 then
            local v114 = u112 + Vector3.new(0, 0.1, 0);
            u112 = Instance.new("Attachment");
            u112.WorldPosition = v114;
            u112.Parent = workspace.Terrain;
            game.Debris:AddItem(u112, GameSpeed.Time(60));
        end;

        local u115 = 0;
        local u116 = 0;
        local u117 = nil;
        u117 = RunService.Heartbeat:Connect(function(p118) -- Line: 343
            -- upvalues: u115 (ref), GameSpeed (ref), u101 (ref), u102 (ref), u117 (ref), u109 (copy), u108 (copy), u112 (copy), u116 (ref), emit (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
            u115 = u115 + p118 * GameSpeed.Get();
            local Parent = u101.Parent;

            if Parent then
                if u101:GetAttribute("Windup") == "ThornseerStare" then
                    Parent = u102.Parent;
                else
                    Parent = false;
                end;
            end;

            if not Parent or u115 > 30 then
                u117:Disconnect();

                if u109 then
                    u109:Destroy();
                end;

                u108:Destroy();

                if u112 then
                    u112:Destroy();
                end;

                return;
            end;

            local v119 = u102;

            if v119 then
                local v120 = v119:FindFirstChild("Torso") or v119:FindFirstChild("UpperTorso");

                if v120 then
                    v119 = v120;
                elseif v119 then
                    v119 = v119:FindFirstChild("HumanoidRootPart");
                end;
            end;

            local v121 = v119 and v119.Position or nil;

            if v121 then
                u108.WorldPosition = v121;
            end;

            if u109 then
                u109.Width0 = math.sin(u115 * 9) * 0.05 + 0.07;
                u109.Width1 = u109.Width0;
            end;

            if u112 and u116 <= u115 then
                u116 = u115 + 0.7;
                emit("Gloom", "DustRing", u112, {
                    Scale = 0.45,
                    Light = 1,
                    Colour = Color3_fromRGB_ret
                });
                emit("Thorn", "Speck", u112, {
                    Count = 4,
                    SpeedScale = 0.4,
                    Colour = Color3_fromRGB_ret2
                });
            end;
        end);
    end);
end;

function v1.SkillHooks.ThornseerStare(u122, u123, u124, p125) -- Line: 374
    -- upvalues: emit (copy), light (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), FX (copy), TweenService (copy), beamHit (copy)
    if p125 == "Blind" then
        if u123 then
            u123 = u123:FindFirstChild("EyeFront", true);
        end;

        if u123 then
            emit("Thorn", "Flare", u123, {
                Locked = true,
                Scale = 1.4,
                ZOffset = 3,
                Colour = Color3.new(1, 1, 1)
            });
            emit("Thorn", "Speck", u123, {
                Count = 24,
                SpeedScale = 2,
                Colour = Color3.new(1, 1, 1)
            });
            emit("Thorn", "Leaves", u123, {
                Count = 6
            });
            light(u123, Color3.new(1, 1, 1), 3, 16, 0.6);
        end;

        return;
    end;

    if p125 then
        return;
    end;

    local v126;

    if u123 then
        v126 = u123:FindFirstChild("EyeFront", true);
    else
        v126 = u123;
    end;

    if v126 then
        emit("Thorn", "Flare", v126, {
            Locked = true,
            Scale = 1.5,
            ZOffset = 3
        });
        light(v126, Color3_fromRGB_ret, 4, 21, 0.45);
    end;

    GameSpeed.Delay(0.24, function() -- Line: 390
        -- upvalues: u123 (copy), u124 (copy), GameSpeed (ref), Color3_fromRGB_ret (ref), FX (ref), TweenService (ref), beamHit (ref), emit (ref), u122 (copy)
        local v127 = u123;

        if v127 then
            v127 = v127:FindFirstChild("EyeFront", true);
        end;

        local v128 = u124;

        if v128 then
            local v129 = v128:FindFirstChild("Torso") or v128:FindFirstChild("UpperTorso");

            if v129 then
                v128 = v129;
            elseif v128 then
                v128 = v128:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v130 = v128 and v128.Position or nil;
        local v131;

        if v130 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v130;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
            v131 = Attachment or nil;
        else
            v131 = nil;
        end;

        if not (v127 and v131) then
            return;
        end;

        local v132 = Color3_fromRGB_ret;
        local Thorn = FX:FindFirstChild("Thorn");

        if Thorn then
            Thorn = Thorn:FindFirstChild("Beam");
        end;

        if Thorn and (v127 and v131) then
            local u133 = Thorn:Clone();
            u133.Attachment0 = v127;
            u133.Attachment1 = v131;
            u133.Color = ColorSequence.new(v132);
            u133.Width0 = 2.2;
            u133.Width1 = 1.7600000000000002;
            u133.TextureSpeed = 7 * GameSpeed.Get();
            u133.Transparency = NumberSequence.new(0);
            u133.Parent = v127;
            local u134 = 2.2;
            GameSpeed.Delay(0.3, function() -- Line: 252
                -- upvalues: u133 (copy), u134 (copy), TweenService (ref), GameSpeed (ref)
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 0;
                NumberValue.Changed:Connect(function(p135) -- Line: 255
                    -- upvalues: u133 (ref), u134 (ref)
                    if u133.Parent then
                        u133.Transparency = NumberSequence.new(p135);
                        u133.Width0 = u134 * (1 - p135 * 0.8);
                        u133.Width1 = u134 * 0.8 * (1 - p135 * 0.8);
                    end;
                end);
                TweenService:Create(NumberValue, GameSpeed.TweenInfo(0.22), {
                    Value = 1
                }):Play();
                game.Debris:AddItem(NumberValue, GameSpeed.Time(0.3));
                game.Debris:AddItem(u133, GameSpeed.Time(0.3));
            end);
        end;

        local Color3_new_ret = Color3.new(1, 1, 1);
        local Thorn2 = FX:FindFirstChild("Thorn");

        if Thorn2 then
            Thorn2 = Thorn2:FindFirstChild("Beam");
        end;

        if Thorn2 and (v127 and v131) then
            local u136 = Thorn2:Clone();
            u136.Attachment0 = v127;
            u136.Attachment1 = v131;
            u136.Color = ColorSequence.new(Color3_new_ret);
            u136.Width0 = 0.7;
            u136.Width1 = 0.5599999999999999;
            u136.TextureSpeed = 9 * GameSpeed.Get();
            u136.Transparency = NumberSequence.new(0);
            u136.Parent = v127;
            local u137 = 0.7;
            GameSpeed.Delay(0.26, function() -- Line: 252
                -- upvalues: u136 (copy), u137 (copy), TweenService (ref), GameSpeed (ref)
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 0;
                NumberValue.Changed:Connect(function(p138) -- Line: 255
                    -- upvalues: u136 (ref), u137 (ref)
                    if u136.Parent then
                        u136.Transparency = NumberSequence.new(p138);
                        u136.Width0 = u137 * (1 - p138 * 0.8);
                        u136.Width1 = u137 * 0.8 * (1 - p138 * 0.8);
                    end;
                end);
                TweenService:Create(NumberValue, GameSpeed.TweenInfo(0.22), {
                    Value = 1
                }):Play();
                game.Debris:AddItem(NumberValue, GameSpeed.Time(0.3));
                game.Debris:AddItem(u136, GameSpeed.Time(0.3));
            end);
        end;

        beamHit(v131, 1.5);
        emit("Thorn", "Spore", v131, {
            Count = 2,
            Scale = 0.8,
            Light = 0.8,
            Colour = Color3_fromRGB_ret
        });
        local v139 = u122;

        if v139 and v139.CameraShake then
            v139:CameraShake(0.55, GameSpeed.Time(0.3));
        end;
    end);
end;

function v1.SkillHooks.ThornseerSweep(p140, u141, p142, p143) -- Line: 404
    -- upvalues: GameSpeed (copy), emit (copy), Color3_fromRGB_ret2 (copy), light (copy), Color3_fromRGB_ret (copy), heroes (copy), FX (copy), RunService (copy), mapParams (copy)
    if p143 == "Stopped" then
        if p142 then
            local v144 = p142:FindFirstChild("Torso") or p142:FindFirstChild("UpperTorso");

            if v144 then
                p142 = v144;
            elseif p142 then
                p142 = p142:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v145 = p142 and p142.Position or nil;
        local v146;

        if v145 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v145;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
            v146 = Attachment or nil;
        else
            v146 = nil;
        end;

        if v146 then
            emit("Thorn", "Flare", v146, {
                Scale = 1.2,
                Colour = Color3.new(1, 1, 1)
            });
            emit("Thorn", "Speck", v146, {
                Count = 22,
                SpeedScale = 1.8,
                Colour = Color3_fromRGB_ret2
            });
            light(v146, Color3_fromRGB_ret, 3, 12, 0.5);
        end;

        return;
    end;

    if p143 then
        return;
    end;

    local v147 = heroes();
    local v148;

    if u141 then
        v148 = u141:FindFirstChild("HumanoidRootPart");
    else
        v148 = u141;
    end;

    if #v147 == 0 or not v148 then
        return;
    end;

    local RightVector = v148.CFrame.RightVector;
    table.sort(v147, function(p149, p150) -- Line: 424
        -- upvalues: RightVector (copy)
        if p149 then
            p149 = p149:FindFirstChild("HumanoidRootPart");
        end;

        local v151 = p149.Position:Dot(RightVector);

        if p150 then
            p150 = p150:FindFirstChild("HumanoidRootPart");
        end;

        return v151 < p150.Position:Dot(RightVector);
    end);
    local v152 = v147[1];

    if v152 then
        local v153 = v152:FindFirstChild("Torso") or v152:FindFirstChild("UpperTorso");

        if v153 then
            v152 = v153;
        elseif v152 then
            v152 = v152:FindFirstChild("HumanoidRootPart");
        end;
    end;

    local u154 = (v152 and v152.Position or nil) - RightVector * 3;
    local v155 = v147[#v147];

    if v155 then
        local v156 = v155:FindFirstChild("Torso") or v155:FindFirstChild("UpperTorso");

        if v156 then
            v155 = v156;
        elseif v155 then
            v155 = v155:FindFirstChild("HumanoidRootPart");
        end;
    end;

    local u157 = (v155 and v155.Position or nil) + RightVector * 3;
    GameSpeed.Delay(0.4, function() -- Line: 429
        -- upvalues: u141 (copy), emit (ref), light (ref), Color3_fromRGB_ret (ref)
        local v158 = u141;

        if v158 then
            v158 = v158:FindFirstChild("EyeFront", true);
        end;

        if not v158 then
            return;
        end;

        emit("Thorn", "Flare", v158, {
            Locked = true,
            Scale = 1,
            ZOffset = 3
        });
        light(v158, Color3_fromRGB_ret, 2.5, 14, 0.45);
    end);
    GameSpeed.Delay(0.55, function() -- Line: 432
        -- upvalues: u141 (copy), u154 (copy), GameSpeed (ref), Color3_fromRGB_ret (ref), FX (ref), RunService (ref), u157 (copy), mapParams (ref), emit (ref), Color3_fromRGB_ret2 (ref)
        local v159 = u141;

        if v159 then
            v159 = v159:FindFirstChild("EyeFront", true);
        end;

        if not v159 then
            return;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = u154;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2.05));
        local v160 = Color3_fromRGB_ret;
        local Thorn = FX:FindFirstChild("Thorn");
        local v161 = Thorn and Thorn:FindFirstChild("Beam");
        local u162;

        if v161 and (v159 and Attachment) then
            u162 = v161:Clone();
            u162.Attachment0 = v159;
            u162.Attachment1 = Attachment;
            u162.Color = ColorSequence.new(v160);
            u162.Width0 = 1.1;
            u162.Width1 = 0.8800000000000001;
            u162.TextureSpeed = 6 * GameSpeed.Get();
            u162.Transparency = NumberSequence.new(0);
            u162.Parent = v159;
        else
            u162 = nil;
        end;

        local Color3_new_ret = Color3.new(1, 1, 1);
        local Thorn2 = FX:FindFirstChild("Thorn");
        local v163 = Thorn2 and Thorn2:FindFirstChild("Beam");
        local u164;

        if v163 and (v159 and Attachment) then
            u164 = v163:Clone();
            u164.Attachment0 = v159;
            u164.Attachment1 = Attachment;
            u164.Color = ColorSequence.new(Color3_new_ret);
            u164.Width0 = 0.35;
            u164.Width1 = 0.27999999999999997;
            u164.TextureSpeed = 8 * GameSpeed.Get();
            u164.Transparency = NumberSequence.new(0);
            u164.Parent = v159;
        else
            u164 = nil;
        end;

        local u165 = 0;
        local u166 = 0;
        local u167 = nil;
        u167 = RunService.Heartbeat:Connect(function(p168) -- Line: 444
            -- upvalues: u165 (ref), GameSpeed (ref), u154 (ref), u157 (ref), Attachment (copy), u166 (ref), mapParams (ref), emit (ref), Color3_fromRGB_ret2 (ref), u141 (ref), u167 (ref), u162 (copy), u164 (copy)
            u165 = u165 + p168 * GameSpeed.Get();
            local math_clamp_ret = math.clamp(u165 / 1.05, 0, 1);
            local v169 = u154:Lerp(u157, math_clamp_ret);
            Attachment.WorldPosition = v169;

            if u166 <= u165 then
                u166 = u165 + 0.09;
                local v170 = workspace:Raycast(v169 + Vector3.new(0, 4, 0), Vector3.new(0, -40, 0), (mapParams()));
                local v171 = v170 and v170.Position or nil;

                if v171 then
                    local Attachment2 = Instance.new("Attachment");
                    Attachment2.WorldPosition = v171 + Vector3.new(0, 0.1, 0);
                    Attachment2.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5));
                    emit("Thorn", "Clods", Attachment2, {
                        Count = 2,
                        SpeedScale = 0.5
                    });
                    emit("Thorn", "Speck", Attachment2, {
                        Count = 3,
                        Colour = Color3_fromRGB_ret2
                    });
                end;
            end;

            if math_clamp_ret >= 1 or not u141.Parent then
                u167:Disconnect();

                for _, v in { u162, u164 } do
                    if v then
                        v:Destroy();
                    end;
                end;
            end;
        end);
    end);
end;

function v1.SkillHooks.ThornseerRake(p172, p173, u174) -- Line: 470
    -- upvalues: GameSpeed (copy), emit (copy), Color3_fromRGB_ret10 (copy)
    GameSpeed.Delay(0.5800000000000001, function() -- Line: 472
        -- upvalues: u174 (copy), GameSpeed (ref), emit (ref)
        local v175 = u174;

        if v175 then
            local v176 = v175:FindFirstChild("Torso") or v175:FindFirstChild("UpperTorso");

            if v176 then
                v175 = v176;
            elseif v175 then
                v175 = v175:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v177 = v175 and v175.Position or nil;

        if v177 then
            local v178 = v177 + Vector3.new(0, 0.3, 0);
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v179 = (workspace_CurrentCamera.CFrame.Position - v178) * Vector3.new(1, 0, 1);

                if v179.Magnitude >= 0.01 then
                    v178 = v178 + v179.Unit * 1.2;
                end;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v178;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
            emit("Thorn", "Rake", Attachment, nil);
        end;
    end);
    GameSpeed.Delay(0.64, function() -- Line: 478
        -- upvalues: u174 (copy), GameSpeed (ref), Color3_fromRGB_ret10 (ref), emit (ref)
        local v180 = u174;

        if v180 then
            local v181 = v180:FindFirstChild("Torso") or v180:FindFirstChild("UpperTorso");

            if v181 then
                v180 = v181;
            elseif v180 then
                v180 = v180:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v182 = v180 and v180.Position or nil;

        if v182 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v183 = (workspace_CurrentCamera.CFrame.Position - v182) * Vector3.new(1, 0, 1);

                if v183.Magnitude >= 0.01 then
                    v182 = v182 + v183.Unit * 1;
                end;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v182;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
            emit("Thorn", "Speck", Attachment, {
                Count = 12,
                SpeedScale = 2,
                Colour = Color3_fromRGB_ret10
            });
            emit("Thorn", "Splinters", Attachment, {
                Count = 5,
                Scale = 0.7
            });
        end;
    end);
end;

function v1.SkillHooks.ThornseerSnap(u184, u185, u186) -- Line: 488
    -- upvalues: GameSpeed (copy), emit (copy), light (copy), Color3_fromRGB_ret8 (copy)
    GameSpeed.Delay(0.755, function() -- Line: 490
        -- upvalues: u186 (copy), GameSpeed (ref), emit (ref), u185 (copy), light (ref), Color3_fromRGB_ret8 (ref), u184 (copy)
        local v187 = u186;

        if v187 then
            local v188 = v187:FindFirstChild("Torso") or v187:FindFirstChild("UpperTorso");

            if v188 then
                v187 = v188;
            elseif v187 then
                v187 = v187:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v189 = v187 and v187.Position or nil;

        if not v189 then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            local v190 = (workspace_CurrentCamera.CFrame.Position - v189) * Vector3.new(1, 0, 1);

            if v190.Magnitude >= 0.01 then
                v189 = v189 + v190.Unit * 1;
            end;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v189;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
        emit("Thorn", "Sap", Attachment, {
            Scale = 1.1
        });
        emit("Thorn", "SapDrop", Attachment, {
            Count = 12
        });
        emit("Thorn", "Leaves", Attachment, {
            Count = 4
        });
        local v191 = u185;

        if v191 then
            v191 = v191:FindFirstChild("TrapMouth", true);
        end;

        if v191 then
            emit("Thorn", "SapDrop", v191, {
                Count = 6,
                Direction = Enum.NormalId.Bottom
            });
        end;

        light(Attachment, Color3_fromRGB_ret8, 1.4, 8, 0.35);
        local v192 = u184;

        if v192 and v192.CameraShake then
            v192:CameraShake(0.4, GameSpeed.Time(0.22));
        end;
    end);
end;

function v1.SkillHooks.ThornseerRoots(u193, u194, u195, p196) -- Line: 508
    -- upvalues: GameSpeed (copy), mapParams (copy), emit (copy)
    if p196 ~= "Erupt" then
        return;
    end;

    GameSpeed.Delay(0.6799999999999999, function() -- Line: 513
        -- upvalues: u194 (copy), mapParams (ref), GameSpeed (ref), emit (ref), u193 (copy)
        local v197 = u194;

        if v197 then
            v197 = v197:FindFirstChild("ClawTip", true);
        end;

        if v197 then
            local v198;

            if v197 then
                if v197:IsA("Attachment") then
                    v198 = v197.WorldPosition;
                else
                    v198 = v197.Position;
                end;
            else
                v198 = nil;
            end;

            local v199 = workspace:Raycast(v198 + Vector3.new(0, 4, 0), Vector3.new(0, -40, 0), (mapParams()));
            v197 = v199 and v199.Position or nil;
        end;

        if v197 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v197 + Vector3.new(0, 0.15, 0);
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2.5));
            emit("Thorn", "Crack", Attachment, {
                Scale = 0.8
            });
            emit("Thorn", "Soil", Attachment, {
                Scale = 0.9
            });
            emit("Thorn", "Clods", Attachment, {
                Count = 10
            });
        end;

        local v200 = u193;

        if v200 and v200.CameraShake then
            v200:CameraShake(0.5, GameSpeed.Time(0.25));
        end;
    end);
    GameSpeed.Delay(0.78, function() -- Line: 524
        -- upvalues: u195 (copy), mapParams (ref), u193 (copy), GameSpeed (ref), emit (ref)
        local v201 = u195;

        if v201 then
            v201 = v201:FindFirstChild("HumanoidRootPart");
        end;

        local v202;

        if v201 then
            local Position = v201.Position;
            local v203 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            v202 = Vector3.new(Position.X, v203 and v203.Position.Y or Position.Y - 3, Position.Z);
        else
            v202 = nil;
        end;

        if not v202 then
            return;
        end;

        if u193.GroveRoots then
            pcall(u193.GroveRoots, u193, u195, "Snare");
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v202 + Vector3.new(0, 0.15, 0);
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2.5));
        emit("Thorn", "Crack", Attachment, {
            Scale = 0.7
        });
        emit("Thorn", "Soil", Attachment, nil);
        emit("Thorn", "Clods", Attachment, {
            Count = 12
        });
        emit("Thorn", "Splinters", Attachment, {
            Count = 6,
            Direction = Enum.NormalId.Top
        });
        emit("Thorn", "Leaves", Attachment, {
            Count = 3
        });
    end);
end;

function v1.SkillHooks.ThornseerSporeVeil(p204, u205) -- Line: 541
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret6 (copy), emit (copy), light (copy), heroes (copy)
    GameSpeed.Delay(0.42, function() -- Line: 543
        -- upvalues: u205 (copy), Color3_fromRGB_ret6 (ref), emit (ref)
        local v206 = u205;

        if v206 then
            v206 = v206:FindFirstChild("Core", true);
        end;

        if v206 then
            emit("Thorn", "Speck", v206, {
                Rate = 40,
                For = 0.3,
                SpeedScale = 0.3,
                Colour = Color3_fromRGB_ret6
            });
        end;
    end);
    GameSpeed.Delay(0.72, function() -- Line: 549
        -- upvalues: u205 (copy), GameSpeed (ref), emit (ref), Color3_fromRGB_ret6 (ref), light (ref), heroes (ref)
        local v207 = u205;

        if v207 then
            v207 = v207:FindFirstChild("Core", true);
        end;

        if v207 then
            local v208;

            if v207 then
                if v207:IsA("Attachment") then
                    v208 = v207.WorldPosition;
                else
                    v208 = v207.Position;
                end;
            else
                v208 = nil;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v208;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(3));
            emit("Thorn", "Spore", Attachment, {
                Count = 7,
                Scale = 1.6,
                SpeedScale = 2.5
            });
            emit("Thorn", "Speck", Attachment, {
                Count = 40,
                SpeedScale = 2.2,
                Colour = Color3_fromRGB_ret6
            });
            light(v207, Color3_fromRGB_ret6, 2, 18, 0.8);
        end;

        for _, v in ipairs((heroes())) do
            local v209;

            if v then
                v209 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso");

                if not v209 then
                    if v then
                        v209 = v:FindFirstChild("HumanoidRootPart");
                    else
                        v209 = v;
                    end;
                end;
            else
                v209 = v;
            end;

            local u210 = v209 and v209.Position or nil;

            if u210 then
                GameSpeed.Delay(0.18 + math.random() * 0.15, function() -- Line: 560
                    -- upvalues: u210 (copy), GameSpeed (ref), emit (ref), Color3_fromRGB_ret6 (ref)
                    local Attachment = Instance.new("Attachment");
                    Attachment.WorldPosition = u210 + Vector3.new(0, 0.8, 0);
                    Attachment.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment, GameSpeed.Time(3));
                    emit("Thorn", "Spore", Attachment, {
                        Count = 3,
                        Scale = 0.9
                    });
                    emit("Thorn", "Speck", Attachment, {
                        Count = 14,
                        Colour = Color3_fromRGB_ret6
                    });
                end);
            end;
        end;
    end);
end;

local function hide(p211, p212) -- Line: 570
    -- upvalues: u4 (copy)
    if not p212 then
        local v213 = u4[p211];
        u4[p211] = nil;

        for _, v in ipairs(v213 or {}) do
            if v.Parent then
                if v:IsA("BillboardGui") then
                    v.Enabled = true;
                else
                    v.LocalTransparencyModifier = 0;
                end;
            end;
        end;

        return;
    end;

    if u4[p211] then
        return;
    end;

    local v214 = {};
    u4[p211] = v214;

    for _, descendant in ipairs(p211:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 1;
            table.insert(v214, descendant);
        elseif descendant:IsA("BillboardGui") and descendant.Enabled then
            descendant.Enabled = false;
            table.insert(v214, descendant);
        end;
    end;
end;

function v1.SkillHooks.ThornseerSwallowWind(p215, u216) -- Line: 601
    -- upvalues: GameSpeed (copy), emit (copy), Color3_fromRGB_ret8 (copy)
    GameSpeed.Delay(0.4, function() -- Line: 602
        -- upvalues: u216 (copy), emit (ref), Color3_fromRGB_ret8 (ref)
        local v217 = u216;

        if v217 then
            v217 = v217:FindFirstChild("TrapMouth", true);
        end;

        if v217 then
            emit("Thorn", "SapDrop", v217, {
                Rate = 5,
                For = 1,
                SpeedScale = 0.2,
                Direction = Enum.NormalId.Bottom
            });
            emit("Under", "Suction", v217, {
                Scale = 0.6,
                Colour = Color3_fromRGB_ret8
            });
        end;
    end);
end;

function v1.SkillHooks.ThornseerSwallow(u218, u219, u220, p221) -- Line: 611
    -- upvalues: GameSpeed (copy), emit (copy), hide (copy), light (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), u4 (copy)
    if u219 then
        u219 = u219:FindFirstChild("TrapMouth", true);
    end;

    if p221 ~= "Gulp" then
        if p221 == "Miss" then
            if u219 then
                emit("Thorn", "SapDrop", u219, {
                    Count = 6
                });

                return;
            end;
        elseif p221 == "Digest" then
            if u219 then
                emit("Murk", "Bubble", u219, {
                    Count = 10,
                    Colour = Color3_fromRGB_ret9
                });
                emit("Thorn", "SapDrop", u219, {
                    Rate = 6,
                    For = 0.6,
                    SpeedScale = 0.2,
                    Direction = Enum.NormalId.Bottom
                });

                return;
            end;
        elseif p221 == "Struggle" then
            if u219 then
                emit("Thorn", "Sap", u219, {
                    Scale = 0.7
                });
                emit("Thorn", "SapDrop", u219, {
                    Count = 8
                });
                emit("Thorn", "Leaves", u219, {
                    Count = 3
                });
            end;

            if u218 and u218.CameraShake then
                u218:CameraShake(0.3, GameSpeed.Time(0.2));

                return;
            end;
        else
            if p221 == "Spit" then
                GameSpeed.Delay(0.4, function() -- Line: 650
                    -- upvalues: u220 (copy), u4 (ref), GameSpeed (ref), emit (ref), u219 (copy)
                    if u220 then
                        local v222 = u220;
                        local v223 = u4[v222];
                        u4[v222] = nil;

                        for _, v in ipairs(v223 or {}) do
                            if v.Parent then
                                if v:IsA("BillboardGui") then
                                    v.Enabled = true;
                                else
                                    v.LocalTransparencyModifier = 0;
                                end;
                            end;
                        end;

                        local v224 = u220;

                        if v224 then
                            local v225 = v224:FindFirstChild("Torso") or v224:FindFirstChild("UpperTorso");

                            if v225 then
                                v224 = v225;
                            elseif v224 then
                                v224 = v224:FindFirstChild("HumanoidRootPart");
                            end;
                        end;

                        local v226 = v224 and v224.Position or nil;

                        if v226 then
                            local workspace_CurrentCamera = workspace.CurrentCamera;

                            if workspace_CurrentCamera then
                                local v227 = (workspace_CurrentCamera.CFrame.Position - v226) * Vector3.new(1, 0, 1);

                                if v227.Magnitude >= 0.01 then
                                    v226 = v226 + v227.Unit * 0.6;
                                end;
                            end;

                            local Attachment = Instance.new("Attachment");
                            Attachment.WorldPosition = v226;
                            Attachment.Parent = workspace.Terrain;
                            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
                            emit("Thorn", "Sap", Attachment, {
                                Scale = 1.4
                            });
                            emit("Thorn", "SapDrop", Attachment, {
                                Count = 18
                            });
                        end;
                    end;

                    if u219 then
                        emit("Thorn", "Sap", u219, {
                            Scale = 0.9
                        });
                    end;
                end);

                return;
            end;

            if p221 == "Numb" and u219 then
                emit("Thorn", "Speck", u219, {
                    Count = 16,
                    SpeedScale = 1.5,
                    Colour = Color3.new(1, 1, 1)
                });
                emit("Thorn", "Flare", u219, {
                    Scale = 0.7,
                    Colour = Color3.new(1, 1, 1)
                });
                light(u219, Color3.new(1, 1, 1), 2, 10, 0.5);
            end;
        end;

        return;
    end;

    if u220 then
        local v228;

        if u220 then
            v228 = u220:FindFirstChild("Torso") or u220:FindFirstChild("UpperTorso");

            if not v228 then
                if u220 then
                    v228 = u220:FindFirstChild("HumanoidRootPart");
                else
                    v228 = u220;
                end;
            end;
        else
            v228 = u220;
        end;

        local v229 = v228 and v228.Position or nil;

        if v229 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v230 = (workspace_CurrentCamera.CFrame.Position - v229) * Vector3.new(1, 0, 1);

                if v230.Magnitude >= 0.01 then
                    v229 = v229 + v230.Unit * 0.8;
                end;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v229;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
            emit("Thorn", "Sap", Attachment, {
                Scale = 1.2
            });
            emit("Thorn", "SapDrop", Attachment, {
                Count = 14
            });
            emit("Thorn", "Leaves", Attachment, {
                Count = 5
            });
        end;
    end;

    GameSpeed.Delay(0.12, function() -- Line: 623
        -- upvalues: u220 (copy), hide (ref), u219 (copy), emit (ref), light (ref), Color3_fromRGB_ret8 (ref), u218 (copy), GameSpeed (ref)
        if u220 then
            hide(u220, true);
        end;

        if u219 then
            emit("Thorn", "SapDrop", u219, {
                Count = 10
            });
            light(u219, Color3_fromRGB_ret8, 1.6, 10, 0.4);
        end;

        local v231 = u218;

        if v231 and v231.CameraShake then
            v231:CameraShake(0.45, GameSpeed.Time(0.25));
        end;
    end);
end;

local u232 = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" };

local function clump(p233, p234, p235, p236) -- Line: 675
    local Part = Instance.new("Part");
    Part.Name = "ThornMoss";
    Part.Size = p234;
    Part.Color = p236;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Massless = true;
    Part.CastShadow = false;
    Part.CFrame = p233.CFrame * p235;
    local Weld = Instance.new("Weld");
    Weld.Part0 = p233;
    Weld.Part1 = Part;
    Weld.C0 = p235;
    Weld.Parent = Part;
    Part.Parent = p233;

    return Part;
end;

local function faceOffset(p237, p238) -- Line: 696
    local Size = p237.Size;
    local v239 = p238 % 5;
    local v240 = (math.random() - 0.5) * 0.7;
    local v241 = (math.random() - 0.5) * 0.7;

    if v239 == 0 then
        return CFrame.new(v240 * Size.X, v241 * Size.Y, -Size.Z / 2);
    end;

    if v239 == 1 then
        return CFrame.new(v240 * Size.X, v241 * Size.Y, Size.Z / 2);
    end;

    if v239 == 2 then
        return CFrame.new(-Size.X / 2, v241 * Size.Y, v240 * Size.Z);
    end;

    if v239 == 3 then
        return CFrame.new(Size.X / 2, v241 * Size.Y, v240 * Size.Z);
    end;

    return CFrame.new(v240 * Size.X, Size.Y / 2, v241 * Size.Z);
end;

local function setMoss(p242, p243) -- Line: 713
    -- upvalues: u2 (copy), GameSpeed (copy), emit (copy), Color3_fromRGB_ret5 (copy), sounds (copy), TweenService (copy), u232 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), clump (copy), faceOffset (copy)
    local v244 = u2[p242] or {};
    u2[p242] = v244;
    local v245 = p243 * 3;

    if #v244 < v245 then
        local v246;

        if p242 then
            v246 = p242:FindFirstChild("Torso") or p242:FindFirstChild("UpperTorso");

            if not v246 then
                if p242 then
                    v246 = p242:FindFirstChild("HumanoidRootPart");
                else
                    v246 = p242;
                end;
            end;
        else
            v246 = p242;
        end;

        local v247 = v246 and v246.Position or nil;
        local v248;

        if p242 then
            v248 = p242:FindFirstChild("HumanoidRootPart");
        else
            v248 = p242;
        end;

        if v247 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v247;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2));
            emit("Thorn", "Moss", Attachment, {
                Count = 5,
                SpeedScale = 0.6
            });
            emit("Thorn", "Speck", Attachment, {
                Count = 6,
                Colour = Color3_fromRGB_ret5
            });
        end;

        if v248 then
            sounds("ThornseerOvergrowth", "Grow", v248);
        end;
    end;

    while v245 < #v244 do
        local table_remove_ret = table.remove(v244);

        if table_remove_ret and table_remove_ret.Parent then
            TweenService:Create(table_remove_ret, GameSpeed.TweenInfo(0.25), {
                Transparency = 1,
                Size = table_remove_ret.Size * 0.2
            }):Play();
            game.Debris:AddItem(table_remove_ret, GameSpeed.Time(0.3));
        end;
    end;

    while true do
        local v249 = #v244 < v245 and p242:FindFirstChild(u232[math.random(1, #u232)]);

        if not v249 then
            break;
        end;

        local v250 = 0.28 + math.random() * 0.3;
        local v251 = { Color3_fromRGB_ret3, Color3_fromRGB_ret4, Color3_fromRGB_ret5 };
        local v252 = clump(v249, Vector3.new(v250 * 1.3, v250 * 0.6, v250), faceOffset(v249, #v244 + math.random(0, 4)), v251[math.random(1, 3)]);
        local Size = v252.Size;
        v252.Size = Size * 0.1;
        TweenService:Create(v252, GameSpeed.TweenInfo(0.3, Enum.EasingStyle.Back), {
            Size = Size
        }):Play();
        table.insert(v244, v252);
    end;
end;

local function setShell(p253, p254) -- Line: 752
    -- upvalues: u3 (copy), u232 (copy), clump (copy), Color3_fromRGB_ret4 (copy), faceOffset (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy), GameSpeed (copy), emit (copy), sounds (copy), TweenService (copy)
    local v255;

    if p253 then
        v255 = p253:FindFirstChild("HumanoidRootPart");
    else
        v255 = p253;
    end;

    if p254 then
        if u3[p253] then
            return;
        end;

        local v256 = {};
        u3[p253] = v256;

        for _, v in ipairs(u232) do
            local v257 = p253:FindFirstChild(v);

            if v257 then
                local v258 = clump(v257, v257.Size + Vector3.new(0.22, 0.12, 0.22), CFrame.new(), Color3_fromRGB_ret4);
                v258.Transparency = 0.15;
                table.insert(v256, v258);

                for i = 1, 4 do
                    local v259 = 0.35 + math.random() * 0.3;
                    local v260 = clump(v257, Vector3.new(v259, v259 * 0.7, v259), faceOffset(v257, i + math.random(0, 3)), i % 2 == 0 and Color3_fromRGB_ret5 or Color3_fromRGB_ret3);
                    table.insert(v256, v260);
                    local _ = i;
                end;
            end;
        end;

        if p253 then
            local v261 = p253:FindFirstChild("Torso") or p253:FindFirstChild("UpperTorso");

            if v261 then
                p253 = v261;
            elseif p253 then
                p253 = p253:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v262 = p253 and p253.Position or nil;

        if v262 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v262;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2));
            emit("Thorn", "Moss", Attachment, {
                Count = 18
            });
            emit("Thorn", "Leaves", Attachment, {
                Count = 6,
                SpeedScale = 0.6
            });
            emit("Thorn", "Speck", Attachment, {
                Count = 18,
                Colour = Color3_fromRGB_ret5
            });
        end;

        if v255 then
            sounds("ThornseerOvergrowth", "Bind", v255);
        end;
    else
        local v263 = u3[p253];
        u3[p253] = nil;

        if p253 then
            local v264 = p253:FindFirstChild("Torso") or p253:FindFirstChild("UpperTorso");

            if v264 then
                p253 = v264;
            elseif p253 then
                p253 = p253:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v265 = p253 and p253.Position or nil;

        if v265 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v265;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2));
            emit("Thorn", "Moss", Attachment, {
                Count = 24,
                SpeedScale = 1.3
            });
            emit("Thorn", "Leaves", Attachment, {
                Count = 5
            });
        end;

        if v255 then
            sounds("ThornseerOvergrowth", "Break", v255);
        end;

        for _, v in ipairs(v263 or {}) do
            if v.Parent then
                TweenService:Create(v, GameSpeed.TweenInfo(0.3), {
                    Transparency = 1
                }):Play();
                game.Debris:AddItem(v, GameSpeed.Time(0.35));
            end;
        end;
    end;
end;

function v1.SkillHooks.ThornseerOvergrowth(p266, p267, p268, p269) -- Line: 803
    -- upvalues: GameSpeed (copy), emit (copy)
    if p267 then
        local v270 = p267:FindFirstChild("Torso") or p267:FindFirstChild("UpperTorso");

        if v270 then
            p267 = v270;
        elseif p267 then
            p267 = p267:FindFirstChild("HumanoidRootPart");
        end;
    end;

    local v271 = p267 and p267.Position or nil;

    if not v271 then
        return;
    end;

    if p269 ~= "Grow" then
        if p269 == "Bind" then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v271;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2));
            emit("Thorn", "Moss", Attachment, {
                Count = 12
            });
        end;

        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v271;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
    emit("Thorn", "Moss", Attachment, {
        Count = 5
    });
end;

function v1.SkillHooks.ThornseerDrip(p272, p273, p274, p275) -- Line: 815
    local v276 = p272.SkillHooks and p272.SkillHooks.GloomhangDrip;

    if v276 then
        v276(p272, p273, p274);
    end;
end;

function v1.SkillHooks.ThornseerHurt(p277, p278) -- Line: 822
    -- upvalues: GameSpeed (copy), emit (copy)
    if p278 then
        p278 = p278:FindFirstChild("Core", true);
    end;

    if p278 then
        local v279;

        if p278 then
            if p278:IsA("Attachment") then
                v279 = p278.WorldPosition;
            else
                v279 = p278.Position;
            end;
        else
            v279 = nil;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v279;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2));
        emit("Thorn", "Leaves", Attachment, {
            Count = 3
        });
        emit("Thorn", "Splinters", Attachment, {
            Count = 3,
            Scale = 0.8
        });
        emit("Thorn", "SapDrop", Attachment, {
            Count = 4
        });
    end;
end;

function v1.SkillHooks.ThornseerUproot(u280, p281, p282, p283) -- Line: 832
    -- upvalues: GameSpeed (copy), emit (copy)
    local u284;

    if p281 then
        u284 = p281:FindFirstChild("RoofPoint", true);
    else
        u284 = p281;
    end;

    if p283 == "Tear" then
        GameSpeed.Delay(0.4, function() -- Line: 835
            -- upvalues: u284 (copy), GameSpeed (ref), emit (ref), u280 (copy)
            if u284 then
                local v285 = u284;
                local v286;

                if v285 then
                    if v285:IsA("Attachment") then
                        v286 = v285.WorldPosition;
                    else
                        v286 = v285.Position;
                    end;
                else
                    v286 = nil;
                end;

                for i = 1, 4 do
                    local v287 = (math.random() - 0.5) * 10;
                    local v288 = (math.random() - 0.5) * 8;
                    local v289 = v286 + Vector3.new(v287, -0.5, v288);
                    local Attachment = Instance.new("Attachment");
                    Attachment.WorldPosition = v289;
                    Attachment.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment, GameSpeed.Time(4));
                    emit("Gloom", "DustFall", Attachment, {
                        Scale = 0.8
                    });
                    emit("Thorn", "Clods", Attachment, {
                        Count = 5,
                        SpeedScale = 0.4,
                        Direction = Enum.NormalId.Bottom
                    });
                    local _ = i;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v286 - Vector3.new(0, 0.6, 0);
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(3));
                emit("Thorn", "Splinters", Attachment, {
                    Count = 12,
                    Direction = Enum.NormalId.Bottom
                });
                emit("Thorn", "Leaves", Attachment, {
                    Count = 12,
                    Direction = Enum.NormalId.Bottom
                });
                emit("Gloom", "RoofHit", Attachment);
            end;

            local v290 = u280;

            if v290 and v290.CameraShake then
                v290:CameraShake(0.6, GameSpeed.Time(0.5));
            end;
        end);

        return;
    end;

    if p283 == "Drop" then
        if u284 then
            local v291;

            if u284 then
                if u284:IsA("Attachment") then
                    v291 = u284.WorldPosition;
                else
                    v291 = u284.Position;
                end;
            else
                v291 = nil;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v291 - Vector3.new(0, 0.6, 0);
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2));
            emit("Gloom", "RoofHit", Attachment, {
                Scale = 1.3
            });
        end;

        if p281 then
            p281 = p281:FindFirstChild("Core", true);
        end;

        if p281 then
            local v292;

            if p281 then
                if p281:IsA("Attachment") then
                    v292 = p281.WorldPosition;
                else
                    v292 = p281.Position;
                end;
            else
                v292 = nil;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v292;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(3));
            emit("Thorn", "Leaves", Attachment, {
                Count = 16
            });
            emit("Thorn", "Splinters", Attachment, {
                Count = 8
            });
            emit("Gloom", "DustBurst", Attachment, {
                Scale = 1.2
            });
        end;

        if u280 and u280.CameraShake then
            u280:CameraShake(0.9, GameSpeed.Time(0.45));
        end;
    end;
end;

local function setBloom(p293) -- Line: 865
    -- upvalues: u7 (copy), GameSpeed (copy), TweenService (copy), Color3_fromRGB_ret7 (copy)
    if u7[p293] then
        return;
    end;

    u7[p293] = true;
    local u294 = GameSpeed.TweenInfo(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

    for _, child in ipairs(p293:GetChildren()) do
        if child:IsA("MeshPart") then
            if child:GetAttribute("Husk") then
                TweenService:Create(child, u294, {
                    Transparency = 1
                }):Play();
            elseif child:GetAttribute("Bloom") then
                child.Transparency = 1;
                local v295 = child:GetAttribute("Mat") or "";
                local v296 = string.sub(v295, 1, 5) == "Petal";
                GameSpeed.Delay(v296 and 0.1 or 0, function() -- Line: 878
                    -- upvalues: TweenService (ref), child (copy), u294 (copy)
                    TweenService:Create(child, u294, {
                        Transparency = 0
                    }):Play();
                end);
            end;
        end;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3_fromRGB_ret7;
    Highlight.OutlineTransparency = 1;
    Highlight.FillTransparency = 0.55;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Parent = p293;
    TweenService:Create(Highlight, GameSpeed.TweenInfo(0.8), {
        FillTransparency = 1
    }):Play();
    game.Debris:AddItem(Highlight, GameSpeed.Time(0.9));
end;

function v1.SkillHooks.ThornseerBloom(p297, p298, p299, p300) -- Line: 894
    -- upvalues: Color3_fromRGB_ret7 (copy), emit (copy), light (copy), setBloom (copy), GameSpeed (copy), Color3_fromRGB_ret (copy)
    local v301;

    if p298 then
        v301 = p298:FindFirstChild("Core", true);
    else
        v301 = p298;
    end;

    if p300 == "Build" then
        if v301 then
            emit("Thorn", "Speck", v301, {
                Rate = 30,
                For = 0.8,
                SpeedScale = 0.3,
                Colour = Color3_fromRGB_ret7
            });
            light(v301, Color3_fromRGB_ret7, 1.5, 16, 0.9);
        end;
    elseif p300 == "Open" then
        setBloom(p298);

        if v301 then
            local v302;

            if v301 then
                if v301:IsA("Attachment") then
                    v302 = v301.WorldPosition;
                else
                    v302 = v301.Position;
                end;
            else
                v302 = nil;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v302;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(3));
            emit("Thorn", "Spore", Attachment, {
                Count = 8,
                Scale = 2,
                SpeedScale = 3
            });
            emit("Thorn", "Petals", Attachment, {
                Count = 34
            });
            emit("Thorn", "Speck", Attachment, {
                Count = 40,
                SpeedScale = 2.5,
                Colour = Color3_fromRGB_ret7
            });
            emit("Thorn", "Flare", v301, {
                Scale = 2.2
            });
            light(v301, Color3_fromRGB_ret, 4, 26, 1.2);
        end;

        if p297 and p297.CameraShake then
            p297:CameraShake(0.7, GameSpeed.Time(0.4));
        end;
    end;
end;

function v1.SkillHooks.ThornseerDeath(p303, u304) -- Line: 915
    -- upvalues: GameSpeed (copy), emit (copy), u7 (copy)
    local u305;

    if u304 then
        u305 = u304:FindFirstChild("Core", true);
    else
        u305 = u304;
    end;

    if u305 then
        GameSpeed.Delay(0.12, function() -- Line: 918
            -- upvalues: u305 (copy), GameSpeed (ref), emit (ref), u7 (ref), u304 (copy)
            local v306 = u305;
            local v307;

            if v306 then
                if v306:IsA("Attachment") then
                    v307 = v306.WorldPosition;
                else
                    v307 = v306.Position;
                end;
            else
                v307 = nil;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v307;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(4));
            emit("Thorn", "Leaves", Attachment, {
                Count = 30
            });
            emit("Thorn", "Splinters", Attachment, {
                Count = 14
            });
            emit("Thorn", "Spore", Attachment, {
                Count = 4,
                Scale = 1.4
            });

            if u7[u304] then
                emit("Thorn", "Petals", Attachment, {
                    Count = 24
                });
            end;
        end);
    end;
end;

local function setDrop(p308, p309) -- Line: 930
    -- upvalues: u6 (copy), TweenService (copy), GameSpeed (copy)
    local DropMotor6D = p308:FindFirstChild("DropMotor6D", true);

    if not DropMotor6D then
        return;
    end;

    local v310 = u6[p308];

    if not v310 then
        v310 = DropMotor6D.C0;
        u6[p308] = v310;
    end;

    local Scale = p308:GetScale();
    local v311 = v310 * CFrame.new(0, -((p309 == 2 and 3.5 or (p309 == 1 and 2.5 or 0)) * Scale), 0);
    TweenService:Create(DropMotor6D, GameSpeed.TweenInfo(p309 == 2 and 1.2 or 0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        C0 = v311
    }):Play();
end;

local function rootRig(p312, p313) -- Line: 946
    -- upvalues: FX (copy), mapParams (copy), AnimationData (copy)
    local DreadLurkingRoot = FX.Skills:FindFirstChild("DreadLurkingRoot");

    if DreadLurkingRoot then
        DreadLurkingRoot = DreadLurkingRoot:FindFirstChild("LurkingRoot");
    end;

    local v314;

    if p312 then
        v314 = p312:FindFirstChild("HumanoidRootPart");
    else
        v314 = p312;
    end;

    if p313 then
        p313 = p313:FindFirstChild("HumanoidRootPart");
    end;

    if not (DreadLurkingRoot and (v314 and p313)) then
        return nil;
    end;

    if p312 then
        p312 = p312:FindFirstChild("HumanoidRootPart");
    end;

    local v315;

    if p312 then
        local Position = p312.Position;
        local v316 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
        v315 = Vector3.new(Position.X, v316 and v316.Position.Y or Position.Y - 3, Position.Z);
    else
        v315 = nil;
    end;

    local v317 = (p313.Position - v314.Position) * Vector3.new(1, 0, 1);
    local v318 = v317.Magnitude > 0.1 and v317.Unit or Vector3.new(0, 0, 1);
    local v319 = v315 - v318 * 16;
    local v320 = DreadLurkingRoot:Clone();
    local Vector3_new_ret = Vector3.new(v319.X, v315.Y + 1, v319.Z);
    v320:PivotTo(CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v318));
    v320.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v321 = v320:FindFirstChildOfClass("AnimationController"):FindFirstChildOfClass("Animator");
    local v322 = {};

    for _, v in { "Rise", "RiseHold", "Hook", "Withdraw", "Severed", "Hit" } do
        local v323 = AnimationData["LurkingRoot" .. v];

        if v323 then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. tostring(v323);
            local v324 = v321:LoadAnimation(Animation);
            v324.Priority = Enum.AnimationPriority.Action;
            v322[v] = v324;
        end;
    end;

    return {
        Rig = v320,
        Tracks = v322,
        Base = v319,
        Root = v320:FindFirstChild("HumanoidRootPart")
    };
end;

local function playRoot(p325, p326, p327) -- Line: 977
    -- upvalues: GameSpeed (copy)
    for i, v in pairs(p325.Tracks) do
        if i ~= p326 and v.IsPlaying then
            v:Stop(p327 or 0.1);
        end;
    end;

    local v328 = p325.Tracks[p326];

    if v328 then
        v328:Play(p327 or 0.1);
        v328:AdjustSpeed(GameSpeed.Get());
    end;

    return v328;
end;

local function rootGone(p329, p330) -- Line: 991
    -- upvalues: u5 (copy), GameSpeed (copy)
    local u331 = u5[p329];

    if not u331 then
        return;
    end;

    u5[p329] = nil;
    GameSpeed.Delay(p330 or 1, function() -- Line: 997
        -- upvalues: u331 (copy)
        if u331.Rig then
            u331.Rig:Destroy();
        end;
    end);
end;

local function rootBurst(p332, p333) -- Line: 1004
    -- upvalues: GameSpeed (copy), emit (copy)
    local v334 = p332.Base + Vector3.new(0, 0.15, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v334;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(4));
    emit("Thorn", "Crack", Attachment, {
        Scale = 0.75 * p333
    });
    emit("Thorn", "Soil", Attachment, {
        Scale = 0.85 * p333
    });
    emit("Thorn", "Clods", Attachment, {
        Count = math.floor(12 * p333)
    });
    emit("Thorn", "Splinters", Attachment, {
        Count = math.floor(4 * p333),
        Direction = Enum.NormalId.Top
    });
end;

local function slide(p335, p336, p337) -- Line: 1012
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Rig = p335.Rig;

    if not (Rig and Rig.Parent) then
        return;
    end;

    local Pivot = Rig:GetPivot();
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = Pivot;
    CFrameValue.Changed:Connect(function(p338) -- Line: 1020
        -- upvalues: Rig (copy)
        if Rig.Parent then
            Rig:PivotTo(p338);
        end;
    end);
    local v339 = TweenService:Create(CFrameValue, GameSpeed.TweenInfo(p337, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = Pivot * CFrame.new(0, 0, -p336)
    });
    v339.Completed:Connect(function() -- Line: 1026
        -- upvalues: CFrameValue (copy)
        CFrameValue:Destroy();
    end);
    v339:Play();
end;

local function rootUp(u340, p341) -- Line: 1032
    -- upvalues: u5 (copy), rootRig (copy), GameSpeed (copy), rootBurst (copy), sounds (copy), playRoot (copy)
    if u5[u340] then
        return;
    end;

    local u342 = rootRig(u340, p341);

    if not u342 then
        return;
    end;

    u5[u340] = u342;
    GameSpeed.Delay(0.18, function() -- Line: 1041
        -- upvalues: rootBurst (ref), u342 (copy)
        rootBurst(u342, 1);
    end);
    sounds("ThornseerRoot", "Rise", u342.Root);
    playRoot(u342, "Rise", 0);
    GameSpeed.Delay(0.95, function() -- Line: 1046
        -- upvalues: u5 (ref), u340 (copy), u342 (copy), playRoot (ref)
        local v343 = u5[u340] == u342 and playRoot(u342, "RiseHold", 0.15);

        if v343 then
            v343.Looped = true;
        end;
    end);
end;

function v1.SkillHooks.ThornseerRoot(u344, p345, u346, p347) -- Line: 1056
    -- upvalues: u5 (copy), GameSpeed (copy), emit (copy), rootUp (copy), playRoot (copy), slide (copy), Color3_fromRGB_ret10 (copy), mapParams (copy), rootBurst (copy)
    u346 = u346;
    local u348;

    if u346 then
        u348 = u5[u346];
    else
        u348 = u346;
    end;

    if p347 == "Chip" then
        for _, v in pairs(u5) do
            if v.Tracks.Hit then
                v.Tracks.Hit:Play(0.05);
            end;

            local v349 = v.Base + Vector3.new(0, 6, 0);
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v349;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
            emit("Thorn", "Splinters", Attachment, {
                Count = 5,
                Scale = 0.8
            });
            emit("Thorn", "SapDrop", Attachment, {
                Count = 4
            });
        end;

        return;
    end;

    if not u348 and (u346 and (p347 == "Hook" or p347 == "Caught")) then
        rootUp(u346, p345);
        u348 = u5[u346];
    end;

    if not u348 then
        return;
    end;

    if p347 == "Hook" then
        playRoot(u348, "Hook", 0.08);
        slide(u348, 4, 0.4);
        GameSpeed.Delay(0.42, function() -- Line: 1079
            -- upvalues: u346 (copy), GameSpeed (ref), emit (ref), Color3_fromRGB_ret10 (ref), u344 (copy)
            local v350 = u346;

            if v350 then
                local v351 = v350:FindFirstChild("Torso") or v350:FindFirstChild("UpperTorso");

                if v351 then
                    v350 = v351;
                elseif v350 then
                    v350 = v350:FindFirstChild("HumanoidRootPart");
                end;
            end;

            local v352 = v350 and v350.Position or nil;

            if v352 then
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v353 = (workspace_CurrentCamera.CFrame.Position - v352) * Vector3.new(1, 0, 1);

                    if v353.Magnitude >= 0.01 then
                        v352 = v352 + v353.Unit * 0.8;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v352;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
                emit("Thorn", "Rake", Attachment, {
                    Scale = 0.8
                });
                emit("Thorn", "Splinters", Attachment, {
                    Count = 6
                });
                emit("Thorn", "Speck", Attachment, {
                    Count = 8,
                    SpeedScale = 1.5,
                    Colour = Color3_fromRGB_ret10
                });
            end;

            local v354 = u344;

            if v354 and v354.CameraShake then
                v354:CameraShake(0.45, GameSpeed.Time(0.25));
            end;
        end);
        GameSpeed.Delay(0.55, function() -- Line: 1089
            -- upvalues: u346 (copy), mapParams (ref), GameSpeed (ref), emit (ref)
            local v355 = u346;

            if v355 then
                v355 = v355:FindFirstChild("HumanoidRootPart");
            end;

            local v356;

            if v355 then
                local Position = v355.Position;
                local v357 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                v356 = Vector3.new(Position.X, v357 and v357.Position.Y or Position.Y - 3, Position.Z);
            else
                v356 = nil;
            end;

            if v356 then
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v356 + Vector3.new(0, 0.15, 0);
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(2));
                emit("Thorn", "Soil", Attachment, {
                    Scale = 0.6
                });
                emit("Thorn", "Clods", Attachment, {
                    Count = 6,
                    SpeedScale = 0.6
                });
            end;
        end);
        GameSpeed.Delay(1.25, function() -- Line: 1097
            -- upvalues: playRoot (ref), u348 (ref), slide (ref), rootBurst (ref)
            playRoot(u348, "Withdraw", 0.1);
            slide(u348, -4, 0.5);
            rootBurst(u348, 0.5);
        end);
        local u358 = u5[u346];

        if u358 then
            u5[u346] = nil;
            GameSpeed.Delay(2.3, function() -- Line: 997
                -- upvalues: u358 (copy)
                if u358.Rig then
                    u358.Rig:Destroy();
                end;
            end);
        end;
    elseif p347 == "Caught" then
        playRoot(u348, "Hook", 0.08);
        slide(u348, 4, 0.4);
        GameSpeed.Delay(0.42, function() -- Line: 1106
            -- upvalues: u346 (copy), GameSpeed (ref), emit (ref), Color3_fromRGB_ret10 (ref), playRoot (ref), u348 (ref)
            local v359 = u346;

            if v359 then
                local v360 = v359:FindFirstChild("Torso") or v359:FindFirstChild("UpperTorso");

                if v360 then
                    v359 = v360;
                elseif v359 then
                    v359 = v359:FindFirstChild("HumanoidRootPart");
                end;
            end;

            local v361 = v359 and v359.Position or nil;

            if v361 then
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v361;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
                emit("Thorn", "Splinters", Attachment, {
                    Count = 14,
                    SpeedScale = 1.2
                });
                emit("Thorn", "Speck", Attachment, {
                    Count = 12,
                    SpeedScale = 1.8,
                    Colour = Color3_fromRGB_ret10
                });
                emit("Thorn", "SapDrop", Attachment, {
                    Count = 8
                });
            end;

            playRoot(u348, "Severed", 0.08);
        end);
        local u362 = u5[u346];

        if u362 then
            u5[u346] = nil;
            GameSpeed.Delay(2.4, function() -- Line: 997
                -- upvalues: u362 (copy)
                if u362.Rig then
                    u362.Rig:Destroy();
                end;
            end);
        end;
    elseif p347 == "Severed" then
        playRoot(u348, "Severed", 0.08);
        local v363 = u348.Base + Vector3.new(0, 7, 0);
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v363;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2));
        emit("Thorn", "Splinters", Attachment, {
            Count = 16,
            SpeedScale = 1.2
        });
        emit("Thorn", "Sap", Attachment, {
            Scale = 0.9
        });
        emit("Thorn", "SapDrop", Attachment, {
            Count = 10
        });
        emit("Thorn", "Leaves", Attachment, {
            Count = 6
        });
        local u364 = u5[u346];

        if u364 then
            u5[u346] = nil;
            GameSpeed.Delay(1.9, function() -- Line: 997
                -- upvalues: u364 (copy)
                if u364.Rig then
                    u364.Rig:Destroy();
                end;
            end);
        end;
    elseif p347 == "Withdraw" then
        playRoot(u348, "Withdraw", 0.1);
        rootBurst(u348, 0.5);
        local u365 = u5[u346];

        if u365 then
            u5[u346] = nil;
            GameSpeed.Delay(1.1, function() -- Line: 997
                -- upvalues: u365 (copy)
                if u365.Rig then
                    u365.Rig:Destroy();
                end;
            end);
        end;
    end;
end;

local function boss() -- Line: 1132
    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return nil;
    end;

    for _, child in ipairs(Enemies:GetChildren()) do
        if child:GetAttribute("Name") == "Thornseer" then
            return child;
        end;
    end;

    return nil;
end;

local function scan() -- Line: 1145
    -- upvalues: boss (copy), setDrop (copy), setBloom (copy), heroes (copy), u2 (copy), setMoss (copy), u3 (copy), setShell (copy), u4 (copy), hide (copy), u5 (copy), rootUp (copy), GameSpeed (copy), playRoot (copy), rootBurst (copy), sounds (copy)
    local v366 = boss();

    if v366 then
        local Attribute = v366:GetAttribute("ThornDrop");

        if Attribute and v366:GetAttribute("ThornDropShown") ~= Attribute then
            v366:SetAttribute("ThornDropShown", Attribute);
            setDrop(v366, Attribute);
        end;

        if v366:GetAttribute("ThornBloom") then
            setBloom(v366);
        end;
    end;

    for _, v in ipairs((heroes())) do
        local v367 = v:GetAttribute("Overgrowth") or 0;
        local v368 = u2[v];

        if v367 > 0 or v368 and #v368 > 0 then
            setMoss(v, v367);
        end;

        local v369 = v:GetAttribute("Mossbound") == true;

        if v369 ~= (u3[v] ~= nil) then
            setShell(v, v369);
        end;

        local v370 = v:GetAttribute("ThornSwallowed") == true;

        if v370 ~= (u4[v] ~= nil) then
            hide(v, v370);
        end;

        local v371 = v:GetAttribute("ThornRootMark") == true;

        if v371 and (not u5[v] and v366) then
            rootUp(v, v366);
        elseif not v371 and (u5[v] and (u5[v].Tracks.RiseHold and (u5[v].Tracks.RiseHold.IsPlaying and not u5[v].Releasing))) then
            u5[v].Releasing = true;
            local u372 = u5[v];
            GameSpeed.Delay(2, function() -- Line: 1177
                -- upvalues: u5 (ref), v (copy), u372 (copy), playRoot (ref), rootBurst (ref), sounds (ref), GameSpeed (ref)
                if u5[v] == u372 then
                    playRoot(u372, "Withdraw", 0.1);
                    rootBurst(u372, 0.5);
                    sounds("ThornseerRoot", "Withdraw", u372.Root);
                    local v373 = v;
                    local u374 = u5[v373];

                    if not u374 then
                        return;
                    end;

                    u5[v373] = nil;
                    GameSpeed.Delay(1.1, function() -- Line: 997
                        -- upvalues: u374 (copy)
                        if u374.Rig then
                            u374.Rig:Destroy();
                        end;
                    end);
                end;
            end);
        end;
    end;
end;

task.spawn(function() -- Line: 1189
    -- upvalues: RunService (copy), scan (copy)
    local u375 = 0;
    RunService.Heartbeat:Connect(function(p376) -- Line: 1191
        -- upvalues: u375 (ref), scan (ref)
        u375 = u375 + p376;

        if u375 < 0.2 then
            return;
        end;

        u375 = 0;
        local success, result = pcall(scan);

        if not success then
            warn("[ThornFX]", result);
        end;
    end);
end);

return v1;
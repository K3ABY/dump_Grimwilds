-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(96, 184, 158);
local Color3_fromRGB_ret2 = Color3.fromRGB(176, 244, 220);
local Color3_fromRGB_ret3 = Color3.fromRGB(214, 232, 222);
local Color3_fromRGB_ret4 = Color3.fromRGB(112, 90, 64);
local Color3_fromRGB_ret5 = Color3.fromRGB(150, 128, 98);
local Color3_fromRGB_ret6 = Color3.fromRGB(236, 206, 92);
local Color3_fromRGB_ret7 = Color3.fromRGB(196, 214, 104);
local Color3_fromRGB_ret8 = Color3.fromRGB(46, 58, 50);
local v1 = {
    SkillHooks = {}
};

local function kit(p2) -- Line: 21
    -- upvalues: FX (copy)
    local Murk = FX:FindFirstChild("Murk");

    if Murk then
        Murk = Murk:FindFirstChild(p2);
    end;

    return Murk;
end;

local function ignoreFolder() -- Line: 26
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function animate(u3, u4, u5) -- Line: 30
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u6 = GameSpeed.Clock();
    local u7 = nil;
    u7 = RunService.Heartbeat:Connect(function() -- Line: 33
        -- upvalues: GameSpeed (ref), u6 (copy), u3 (copy), u4 (copy), u7 (ref), u5 (copy)
        local v8 = (GameSpeed.Clock() - u6) / u3;
        local math_clamp_ret = math.clamp(v8, 0, 1);
        local v9 = u4(math_clamp_ret);

        if math_clamp_ret >= 1 or v9 == false then
            u7:Disconnect();

            if u5 then
                u5();
            end;
        end;
    end);

    return u7;
end;

local function find(p10, p11) -- Line: 46
    if p10 then
        p10 = p10:FindFirstChild(p11, true);
    end;

    return p10;
end;

local function posOf(p12) -- Line: 50
    if not p12 then
        return nil;
    end;

    if p12:IsA("Attachment") then
        return p12.WorldPosition;
    end;

    return p12.Position;
end;

local function rootOf(p13) -- Line: 60
    if p13 then
        p13 = p13:FindFirstChild("HumanoidRootPart");
    end;

    return p13;
end;

local function scaleOf(u14) -- Line: 64
    local success, result = pcall(function() -- Line: 65
        -- upvalues: u14 (copy)
        return u14:GetScale();
    end);

    return success and result and result or 1;
end;

local function groundBelow(p15, p16) -- Line: 71
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local table_clone_ret = table.clone(p16 or {});

    for _, v in { "Enemies", "Players", "Allies", "IgnoreFolder" } do
        local v17 = workspace:FindFirstChild(v);

        if v17 then
            table.insert(table_clone_ret, v17);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
    RaycastParams_new_ret.IgnoreWater = true;
    local v18 = workspace:Raycast(p15 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);

    return v18 and v18.Position.Y or p15.Y - 3;
end;

local function surfaceAt(p19, p20) -- Line: 87
    -- upvalues: groundBelow (copy)
    local v21 = groundBelow(p19, p20);
    local Map = workspace:FindFirstChild("Map");

    for _, v in ipairs(Map and Map:GetChildren() or {}) do
        local Attribute = v:GetAttribute("WaterY");

        if type(Attribute) == "number" then
            local v22 = v:GetPivot().Y + Attribute;

            if v21 < v22 then
                return v22, true;
            end;
        end;
    end;

    return v21 + 0.05, false;
end;

local function point(p23, p24) -- Line: 102
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p23;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p24 or 3));

    return Attachment;
end;

local function scaled(p25, p26) -- Line: 110
    local v27 = {};

    for _, v in ipairs(p25.Keypoints) do
        table.insert(v27, NumberSequenceKeypoint.new(v.Time, v.Value * p26, v.Envelope * p26));
    end;

    return NumberSequence.new(v27);
end;

local function speedFactor() -- Line: 118
    -- upvalues: GameSpeed (copy)
    local v28 = GameSpeed.Time(1);

    return 1 / math.max(v28, 0.01);
end;

local function fire(p29, p30, p31) -- Line: 122
    -- upvalues: FX (copy), GameSpeed (copy), scaled (copy)
    local Murk = FX:FindFirstChild("Murk");

    if Murk then
        Murk = Murk:FindFirstChild(p29);
    end;

    if not (Murk and (p30 and p30.Parent)) then
        return nil;
    end;

    local v32 = p31 or {};
    local v33 = Murk:Clone();
    local v34 = GameSpeed.Time(1);
    local v35 = 1 / math.max(v34, 0.01);
    local v36 = (v32.Scale or 1) * 2.4;

    if not v33:IsA("ParticleEmitter") then
        v33.Parent = p30;

        return v33;
    end;

    v33.Size = scaled(v33.Size, v36);
    local Life = v32.Life;

    if Life then
        v33.Lifetime = NumberRange.new(GameSpeed.Time(Life));
    else
        v33.Lifetime = NumberRange.new(GameSpeed.Time(v33.Lifetime.Min), GameSpeed.Time(v33.Lifetime.Max));
    end;

    local v37 = v32.Speed or 1;
    v33.Speed = NumberRange.new(v33.Speed.Min * v36 * v35 * v37, v33.Speed.Max * v36 * v35 * v37);
    v33.Acceleration = v33.Acceleration * v36 * v35 * v35;

    if v33.RotSpeed.Max ~= 0 then
        v33.RotSpeed = NumberRange.new(v33.RotSpeed.Min * v35, v33.RotSpeed.Max * v35);
    end;

    if v33.FlipbookLayout ~= Enum.ParticleFlipbookLayout.None and v33.FlipbookMode == Enum.ParticleFlipbookMode.OneShot then
        v33.FlipbookFramerate = NumberRange.new(1);
    end;

    if v32.Colour then
        v33.Color = ColorSequence.new(v32.Colour);
    end;

    if v32.Spread then
        v33.SpreadAngle = Vector2.new(v32.Spread, v32.Spread);
    end;

    if v32.Direction then
        v33.EmissionDirection = v32.Direction;
    end;

    v33:SetAttribute("SpeedScaled", true);
    v33.Parent = p30;

    if not v32.Rate then
        v33:Emit(v32.Count or 1);

        return v33;
    end;

    v33.Rate = v32.Rate * v35;
    v33.Enabled = true;

    return v33;
end;

local function light(p38, p39, p40, p41, p42) -- Line: 171
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p39;
    PointLight.Brightness = p40;
    PointLight.Range = p41;
    PointLight.Shadows = false;
    PointLight.Parent = p38;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p42 or 0.5), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(PointLight, GameSpeed.Time((p42 or 0.5) + 0.1));

    return PointLight;
end;

function v1.MurkCrownAt(p43, p44, p45, p46) -- Line: 183
    -- upvalues: surfaceAt (copy), GameSpeed (copy), fire (copy)
    local v47 = p46 or {};
    local v48 = v47.Y or surfaceAt(p44, v47.Ignore);
    local v49 = p45 or 1;
    local Vector3_new_ret = Vector3.new(p44.X, v48 + 2.58 * v49 * 2.4, p44.Z);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Vector3_new_ret;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
    fire("Crown", Attachment, {
        Scale = v49,
        Colour = v47.Colour,
        Life = v47.Life
    });

    return Attachment, v48;
end;

function v1.MurkSplash(p50, p51, p52, p53) -- Line: 192
    -- upvalues: surfaceAt (copy), GameSpeed (copy), fire (copy), light (copy)
    local u54 = p53 or {};
    local u55 = p52 or 1;
    local v56, v57 = surfaceAt(p51, u54.Ignore);

    if u54.Y then
        v56 = u54.Y;
        v57 = true;
    end;

    local Vector3_new_ret = Vector3.new(p51.X, v56 + 0.06, p51.Z);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Vector3_new_ret;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2.5));

    if v57 then
        p50:MurkCrownAt(p51, u55 * (u54.CrownScale or 1), {
            Y = v56,
            Colour = u54.Colour
        });
        fire("Foam", Attachment, {
            Scale = u55 * 0.9,
            Colour = u54.FoamColour
        });
    end;

    local v58 = {
        Scale = math.sqrt(u55)
    };
    local v59 = math.sqrt(u55) * 14 * (u54.Drops or 1);
    v58.Count = math.floor(v59);
    v58.Colour = u54.DropColour or u54.Colour;
    v58.Speed = u54.Speed and (u54.Speed / 12 or 1) or 1;
    v58.Spread = u54.Spread;
    fire("Drop", Attachment, v58);
    fire("Mist", Attachment, {
        Count = 2,
        Scale = u55 * 0.4,
        Colour = u54.Colour
    });

    if v57 and u54.Second ~= false then
        GameSpeed.Delay(0.22, function() -- Line: 207
            -- upvalues: fire (ref), Attachment (copy), u55 (ref), u54 (ref)
            fire("Foam", Attachment, {
                Life = 1.1,
                Scale = u55 * 1.25,
                Colour = u54.FoamColour
            });
        end);
    end;

    if u54.Light then
        light(Attachment, u54.Light, 2.2, 10 * u55, 0.5);
    end;

    return Attachment;
end;

function v1.MurkBubbles(p60, p61, p62, p63) -- Line: 217
    -- upvalues: surfaceAt (copy), GameSpeed (copy), fire (copy)
    local v64;

    if p61 then
        v64 = p61:FindFirstChild("Skull", true);
    else
        v64 = p61;
    end;

    if v64 then
        local v65 = surfaceAt(v64.Position, { p61 });
        local Vector3_new_ret = Vector3.new(v64.Position.X, v65 + 0.05, v64.Position.Z);
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Vector3_new_ret;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(p62 + 2 or 3));
        local u66 = fire("Bubble", Attachment, {
            Rate = 14,
            Spread = 40,
            Scale = p63 or 1
        });
        GameSpeed.Delay(p62, function() -- Line: 225
            -- upvalues: u66 (copy)
            if u66 then
                u66.Enabled = false;
            end;
        end);

        return Attachment;
    end;
end;

local function heroes() -- Line: 233
    local Players2 = workspace:FindFirstChild("Players");
    local v67 = {};

    for _, v in ipairs(Players2 and Players2:GetChildren() or {}) do
        if v:IsA("Model") then
            local v68;

            if v then
                v68 = v:FindFirstChild("HumanoidRootPart");
            else
                v68 = v;
            end;

            if v68 then
                table.insert(v67, v);
            end;
        end;
    end;

    return v67;
end;

local function feet(p69) -- Line: 244
    if p69 then
        p69 = p69:FindFirstChild("HumanoidRootPart");
    end;

    if p69 then
        return Vector3.new(p69.Position.X, p69.Position.Y - 2.6, p69.Position.Z);
    end;

    return nil;
end;

local function wetTowards(p70, p71, p72, p73) -- Line: 254
    -- upvalues: surfaceAt (copy)
    local Vector3_new_ret = Vector3.new(p71.X - p70.X, 0, p71.Z - p70.Z);
    local v74 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);

    for i = 0, p73 or 14, 1.5 do
        local v75 = p70 + v74 * i;
        local v76, v77 = surfaceAt(v75, p72);

        if v77 then
            return Vector3.new(v75.X, v76, v75.Z);
        end;

        local _ = i;
    end;

    return nil;
end;

function v1.MurkBiteSplash(u78, u79, u80, u81) -- Line: 267
    -- upvalues: GameSpeed (copy), fire (copy), light (copy), Color3_fromRGB_ret2 (copy), wetTowards (copy)
    local u82;

    if u79 then
        u82 = u79:FindFirstChild("Mouth", true);
    else
        u82 = u79;
    end;

    local u83;

    if u79 then
        u83 = u79:FindFirstChild("HumanoidRootPart");
    else
        u83 = u79;
    end;

    local u84;

    if u80 then
        u84 = u80:FindFirstChild("Torso");

        if not u84 then
            if u80 then
                u84 = u80:FindFirstChild("HumanoidRootPart");
            else
                u84 = u80;
            end;
        end;
    else
        u84 = u80;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u84 then
        local Position = u84.Position;
        local v85 = Position + (workspace_CurrentCamera and ((workspace_CurrentCamera.CFrame.Position - Position).Unit or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0)) * 1.5;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v85;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
        local v86 = fire("Jaw", Attachment, {
            Scale = u81
        });

        if v86 then
            v86.ZOffset = 3;
        end;
    end;

    GameSpeed.Delay(0.19, function() -- Line: 281
        -- upvalues: u82 (copy), u84 (copy), GameSpeed (ref), fire (ref), u81 (copy), light (ref), Color3_fromRGB_ret2 (ref), workspace_CurrentCamera (copy), u83 (copy), wetTowards (ref), u79 (copy), u80 (copy), u78 (copy)
        local v87 = u82;
        local v88;

        if v87 then
            if v87:IsA("Attachment") then
                v88 = v87.WorldPosition;
            else
                v88 = v87.Position;
            end;
        else
            v88 = nil;
        end;

        if u84 and u84.Parent then
            local Position = u84.Position;
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Position;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
            fire("Drop", Attachment, {
                Spread = 70,
                Scale = u81 * 0.8,
                Count = math.floor(10 * u81)
            });
            light(Attachment, Color3_fromRGB_ret2, 1.6, 8 * u81, 0.3);
        end;

        local v89 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position;
        local v90 = u83 and (v89 and (u83.Position + v89) / 2) or u83 and u83.Position;

        if v88 then
            if v90 then
                v90 = wetTowards(v88, v90, { u79, u80 }, 16 * u81);
            end;
        else
            v90 = v88;
        end;

        if v90 then
            u78:MurkSplash(v90, u81, {
                Second = false,
                Y = v90.Y
            });
        end;

        local v91 = u80;

        if v91 then
            local v92 = u80;

            if v92 then
                v92 = v92:FindFirstChild("HumanoidRootPart");
            end;

            if v92 then
                v91 = Vector3.new(v92.Position.X, v92.Position.Y - 2.6, v92.Position.Z);
            else
                v91 = nil;
            end;
        end;

        if v91 then
            u78:MurkSplash(v91, u81 * 0.6, {
                Second = false,
                Drops = 0.7,
                Ignore = { u79, u80 }
            });
        end;
    end);
end;

function v1.SkillHooks.MurkwyrmCrush(u93, u94, u95) -- Line: 301
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.53, function() -- Line: 302
        -- upvalues: u95 (copy), u93 (copy), u94 (copy)
        if u95 and u95.Parent then
            u93:MurkBiteSplash(u94, u95, 1.4);
        end;
    end);
end;

function v1.SkillHooks.SnapjawSnap(u96, u97, u98) -- Line: 309
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.37000000000000005, function() -- Line: 310
        -- upvalues: u98 (copy), u96 (copy), u97 (copy)
        if u98 and u98.Parent then
            u96:MurkBiteSplash(u97, u98, 0.95);
        end;
    end);
end;

function v1.SkillHooks.WyrmDragUnder(u99, u100, u101) -- Line: 317
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.43, function() -- Line: 318
        -- upvalues: u101 (copy), u99 (copy), u100 (copy)
        if u101 and u101.Parent then
            u99:MurkBiteSplash(u100, u101, 1.15);
        end;
    end);
end;

function v1.MurkSheet(p102, p103, p104, p105) -- Line: 325
    -- upvalues: surfaceAt (copy), GameSpeed (copy), fire (copy)
    local v106 = p103:Lerp(p104, p105 or 0.62);
    local v107 = surfaceAt(v106);
    local v108 = (Vector3.new(p104.X, 0, p104.Z) - Vector3.new(p103.X, 0, p103.Z)).Magnitude * 0.7;
    local v109 = math.clamp(v108, 14, 36) / 2 / 14.399999999999999;
    local Vector3_new_ret = Vector3.new(v106.X, v107 + v109 * 3.7199999999999998 * 2.4, v106.Z);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Vector3_new_ret;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
    fire("Sheet", Attachment, {
        Scale = v109
    });

    return Attachment;
end;

function v1.SkillHooks.MurkwyrmTailLash(u110, u111, u112) -- Line: 335
    -- upvalues: GameSpeed (copy)
    local u113;

    if u111 then
        u113 = u111:FindFirstChild("HumanoidRootPart");
    else
        u113 = u111;
    end;

    if not u113 then
        return;
    end;

    GameSpeed.Delay(0.36, function() -- Line: 340
        -- upvalues: u113 (copy), u111 (copy), u112 (copy), u110 (copy), GameSpeed (ref)
        if not u113.Parent then
            return;
        end;

        local v114 = u111;

        if v114 then
            v114 = v114:FindFirstChild("Tail3", true);
        end;

        local v115 = v114 or u113;
        local v116 = u112 and u112;

        if v116 then
            v116 = v116:FindFirstChild("HumanoidRootPart");
        end;

        local u117 = v116 and v116.Position or u113.Position + u113.CFrame.LookVector * 20;
        u110:MurkSheet(v115.Position:Lerp(u113.Position, 0.5), u117, 0.8);
        local Position = v115.Position;

        for i = 0, 3 do
            GameSpeed.Delay(i * 0.07, function() -- Line: 350
                -- upvalues: i (copy), Position (copy), u117 (copy), u110 (ref), u111 (ref)
                local v118 = i / 3;
                u110:MurkSplash(Position:Lerp(u117, v118 * 0.4 + 0.45), v118 * 0.2 + 0.7, {
                    Second = false,
                    Drops = 0.6,
                    Ignore = { u111 }
                });
            end);
            local _ = i;
        end;
    end);
    GameSpeed.Delay(0.78, function() -- Line: 357
        -- upvalues: u112 (copy), u110 (copy), u111 (copy)
        for _, v in ipairs(u112 and { u112 } or {}) do
            local v119;

            if v then
                v119 = v:FindFirstChild("HumanoidRootPart");
            else
                v119 = v;
            end;

            local v120;

            if v119 then
                v120 = Vector3.new(v119.Position.X, v119.Position.Y - 2.6, v119.Position.Z);
            else
                v120 = nil;
            end;

            if v120 then
                u110:MurkSplash(v120, 1.1, {
                    Drops = 1.3,
                    Ignore = { u111, v }
                });
            end;
        end;
    end);
end;

function v1.SkillHooks.MurkwyrmCall(p121, u122) -- Line: 367
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), surfaceAt (copy), fire (copy), light (copy), Color3_fromRGB_ret (copy)
    local u123;

    if u122 then
        u123 = u122:FindFirstChild("HumanoidRootPart");
    else
        u123 = u122;
    end;

    local u124;

    if u122 then
        u124 = u122:FindFirstChild("Skull", true);
    else
        u124 = u122;
    end;

    if not (u123 and u124) then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u122 (copy)
        return u122:GetScale();
    end);
    local u125 = success and result and result or 1;
    local u126;

    if u122 then
        u126 = u122:FindFirstChild("Skull_Eye", true);
    else
        u126 = u122;
    end;

    GameSpeed.Delay(0.55, function() -- Line: 375
        -- upvalues: u123 (copy), Color3_fromRGB_ret2 (ref), u125 (copy), u124 (copy), TweenService (ref), GameSpeed (ref), u126 (copy), surfaceAt (ref), u122 (copy), fire (ref), light (ref), Color3_fromRGB_ret (ref)
        if not u123.Parent then
            return;
        end;

        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret2;
        PointLight.Brightness = 0;
        PointLight.Range = 14 * u125;
        PointLight.Shadows = false;
        PointLight.Parent = u124;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.3), {
            Brightness = 3
        }):Play();
        GameSpeed.Delay(1.1, function() -- Line: 386
            -- upvalues: TweenService (ref), PointLight (copy), GameSpeed (ref)
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.5), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.6));
        end);

        if u126 and u126:IsA("BasePart") then
            local Color = u126.Color;
            u126.Color = Color3_fromRGB_ret2;
            GameSpeed.Delay(1.4, function() -- Line: 393
                -- upvalues: u126 (ref), TweenService (ref), GameSpeed (ref), Color (copy)
                if u126.Parent then
                    TweenService:Create(u126, GameSpeed.TweenInfo(0.4), {
                        Color = Color
                    }):Play();
                end;
            end);
        end;

        local v127 = surfaceAt(u123.Position, { u122 });
        local v128 = u123.Position + u123.CFrame.LookVector * 4 * u125;
        local Vector3_new_ret = Vector3.new(v128.X, v127 + 0.08, v128.Z);
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Vector3_new_ret;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(3));

        for i = 0, 2 do
            GameSpeed.Delay(i * 0.35, function() -- Line: 403
                -- upvalues: fire (ref), Attachment (copy)
                fire("DeepRing", Attachment, {
                    Scale = 1.3
                });
            end);
            local _ = i;
        end;

        light(Attachment, Color3_fromRGB_ret, 2.5, 22 * u125, 1.6);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(10 * u125, 0.1, 10 * u125);
        Part.CFrame = CFrame.new(v128.X, v127 + 0.1, v128.Z);
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        game.Debris:AddItem(Part, GameSpeed.Time(3));
        local u129 = fire("Mote", Part, {
            Scale = 0.8,
            Rate = 26
        });

        if u129 then
            u129.Shape = Enum.ParticleEmitterShape.Box;
            u129.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
            u129.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
        end;

        local u130 = fire("Bubble", Part, {
            Scale = 1,
            Rate = 18
        });

        if u130 then
            u130.Shape = Enum.ParticleEmitterShape.Box;
        end;

        GameSpeed.Delay(1.1, function() -- Line: 428
            -- upvalues: u129 (copy), u130 (copy)
            if u129 then
                u129.Enabled = false;
            end;

            if u130 then
                u130.Enabled = false;
            end;
        end);
    end);
end;

function v1.SkillHooks.MurkwyrmFlood(u131, u132) -- Line: 439
    -- upvalues: GameSpeed (copy), fire (copy), Color3_fromRGB_ret (copy), heroes (copy)
    local u133;

    if u132 then
        u133 = u132:FindFirstChild("HumanoidRootPart");
    else
        u133 = u132;
    end;

    if not u133 then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u132 (copy)
        return u132:GetScale();
    end);
    local u134 = success and result and result or 1;
    GameSpeed.Delay(0.25, function() -- Line: 445
        -- upvalues: u132 (copy), GameSpeed (ref), fire (ref)
        local v135 = u132;

        if v135 then
            v135 = v135:FindFirstChild("Skull", true);
        end;

        if v135 then
            local Position = v135.Position;
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Position;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2));
            local u136 = fire("Drop", Attachment, {
                Scale = 0.6,
                Rate = 30,
                Spread = 80,
                Speed = 0.3
            });
            GameSpeed.Delay(0.6, function() -- Line: 450
                -- upvalues: u136 (copy)
                if u136 then
                    u136.Enabled = false;
                end;
            end);
        end;
    end);
    GameSpeed.Delay(0.96, function() -- Line: 457
        -- upvalues: u133 (copy), u132 (copy), u134 (copy), u131 (copy), Color3_fromRGB_ret (ref), heroes (ref), GameSpeed (ref)
        if not u133.Parent then
            return;
        end;

        local v137 = u132;
        local v138 = v137 and v137:FindFirstChild("Mouth", true);
        local v139;

        if v138 then
            if v138:IsA("Attachment") then
                v139 = v138.WorldPosition;
            else
                v139 = v138.Position;
            end;
        else
            v139 = nil;
        end;

        local u140 = v139 or u133.Position + u133.CFrame.LookVector * 10 * u134;
        u131:MurkSplash(u140, 2.2, {
            Drops = 1.8,
            Ignore = { u132 },
            Light = Color3_fromRGB_ret
        });
        u131:MurkSplash(u133.Position + u133.CFrame.RightVector * 4 * u134, 1.3, {
            Second = false,
            Ignore = { u132 }
        });
        u131:MurkSplash(u133.Position - u133.CFrame.RightVector * 4 * u134, 1.3, {
            Second = false,
            Ignore = { u132 }
        });
        local u141 = heroes();
        local v142 = Vector3.new(0, 0, 0);

        for _, v in ipairs(u141) do
            local v143;

            if v then
                v143 = v:FindFirstChild("HumanoidRootPart");
            else
                v143 = v;
            end;

            v142 = v142 + v143.Position;
        end;

        if #u141 > 0 then
            local u144 = v142 / #u141;
            GameSpeed.Delay(0.12, function() -- Line: 472
                -- upvalues: u131 (ref), u140 (copy), u144 (ref)
                u131:MurkSheet(u140, u144);
            end);
        end;

        GameSpeed.Delay(0.42, function() -- Line: 476
            -- upvalues: u141 (copy), u131 (ref), u132 (ref)
            for _, v in ipairs(u141) do
                local v145;

                if v then
                    v145 = v:FindFirstChild("HumanoidRootPart");
                else
                    v145 = v;
                end;

                local v146;

                if v145 then
                    v146 = Vector3.new(v145.Position.X, v145.Position.Y - 2.6, v145.Position.Z);
                else
                    v146 = nil;
                end;

                if v146 then
                    u131:MurkSplash(v146, 1.3, {
                        Drops = 1.2,
                        Ignore = { u132, v }
                    });
                end;
            end;
        end);
    end);
end;

function v1.SkillHooks.MirejawSpit(p147, u148, u149) -- Line: 487
    -- upvalues: GameSpeed (copy), light (copy), Color3_fromRGB_ret7 (copy), fire (copy), RunService (copy)
    if u148 then
        u148 = u148:FindFirstChild("Mouth", true);
    end;

    if u149 then
        local Torso = u149:FindFirstChild("Torso");

        if Torso then
            u149 = Torso;
        elseif u149 then
            u149 = u149:FindFirstChild("HumanoidRootPart");
        end;
    end;

    if not (u148 and u149) then
        return;
    end;

    GameSpeed.Delay(0.46, function() -- Line: 493
        -- upvalues: u148 (copy), u149 (copy), GameSpeed (ref), light (ref), Color3_fromRGB_ret7 (ref), fire (ref), RunService (ref)
        if not (u148.Parent and u149.Parent) then
            return;
        end;

        local v150 = u148;
        local u151;

        if v150 then
            if v150:IsA("Attachment") then
                u151 = v150.WorldPosition;
            else
                u151 = v150.Position;
            end;
        else
            u151 = nil;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = u151;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
        light(Attachment, Color3_fromRGB_ret7, 1.6, 6, 0.3);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = CFrame.new(u151);
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local u152 = fire("Glob", Part, {
            Life = 0.3
        });
        local u153 = fire("GlobDrip", Part, {
            Rate = 50
        });

        local function u155(p154) -- Line: 512
            -- upvalues: u149 (ref), u151 (copy), Part (copy)
            Part.CFrame = CFrame.new(u151:Lerp(u149.Parent and u149.Position or u151, p154) + Vector3.new(0, 7.2 * p154 * (1 - p154), 0));
        end;

        local function u156() -- Line: 515
            -- upvalues: u153 (copy), u152 (copy), Part (copy), GameSpeed (ref), u149 (ref), fire (ref)
            if u153 then
                u153.Enabled = false;
            end;

            if u152 then
                u152:Clear();
            end;

            game.Debris:AddItem(Part, GameSpeed.Time(0.6));

            if u149.Parent then
                local Position = u149.Position;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.WorldPosition = Position;
                Attachment2.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5));
                fire("Splat", Attachment2, {
                    Scale = 1.6
                });
                fire("GlobDrip", Attachment2, {
                    Scale = 1.4,
                    Count = 10,
                    Speed = 2
                });
            end;
        end;

        local u157 = GameSpeed.Clock();
        local u158 = nil;
        local u159 = 0.16;
        u158 = RunService.Heartbeat:Connect(function() -- Line: 33
            -- upvalues: GameSpeed (ref), u157 (copy), u159 (copy), u155 (copy), u158 (ref), u156 (copy)
            local v160 = (GameSpeed.Clock() - u157) / u159;
            local math_clamp_ret = math.clamp(v160, 0, 1);
            local v161 = u155(math_clamp_ret);

            if math_clamp_ret >= 1 or v161 == false then
                u158:Disconnect();

                if u156 then
                    u156();
                end;
            end;
        end);
    end);
end;

function v1.SkillHooks.MirejawChurn(u162, u163) -- Line: 532
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), heroes (copy), Color3_fromRGB_ret5 (copy)
    local u164;

    if u163 then
        u164 = u163:FindFirstChild("Skull", true);
    else
        u164 = u163;
    end;

    if not u164 then
        return;
    end;

    for i, v in ipairs({ 0.45, 0.62, 0.8 }) do
        GameSpeed.Delay(v, function() -- Line: 538
            -- upvalues: u164 (copy), i (copy), u162 (copy), u163 (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref)
            if not u164.Parent then
                return;
            end;

            u162:MurkSplash(u164.Position + u164.CFrame.RightVector * (i == 2 and 1.6 or (i == 3 and -1.6 or 0)), 0.95, {
                Drops = 0.8,
                Ignore = { u163 },
                Second = i == 1,
                Colour = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret4, 0.25)
            });
        end);
    end;

    GameSpeed.Delay(0.86, function() -- Line: 547
        -- upvalues: heroes (ref), u162 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret4 (ref)
        for _, v in ipairs((heroes())) do
            local v165;

            if v then
                v165 = v:FindFirstChild("HumanoidRootPart");
            else
                v165 = v;
            end;

            local v166;

            if v165 then
                v166 = Vector3.new(v165.Position.X, v165.Position.Y - 2.6, v165.Position.Z);
            else
                v166 = nil;
            end;

            if v166 then
                u162:MurkSplash(v166, 0.75, {
                    Second = false,
                    Ignore = { v },
                    Colour = Color3_fromRGB_ret5,
                    DropColour = Color3_fromRGB_ret4,
                    FoamColour = Color3_fromRGB_ret5
                });
            end;
        end;
    end);
end;

function v1.SkillHooks.MirejawGulp(u167, u168, p169, p170) -- Line: 557
    -- upvalues: GameSpeed (copy), fire (copy), Color3_fromRGB_ret7 (copy), light (copy), RunService (copy)
    if p170 ~= "Feed" then
        local u171;

        if u168 then
            u171 = u168:FindFirstChild("Skull", true);
        else
            u171 = u168;
        end;

        GameSpeed.Delay(0.3, function() -- Line: 560
            -- upvalues: u171 (copy), u167 (copy), u168 (copy)
            if u171 and u171.Parent then
                u167:MurkSplash(u171.Position, 0.6, {
                    Second = false,
                    Drops = 0.6,
                    Ignore = { u168 }
                });
            end;
        end);

        return;
    end;

    local v172;

    if u168 then
        v172 = u168:FindFirstChild("Mouth", true);
    else
        v172 = u168;
    end;

    local u173;

    if p169 and p169 then
        u173 = p169:FindFirstChild("Skull", true);
    else
        u173 = p169;
    end;

    if not (v172 and (u173 and v172:IsA("Attachment"))) then
        return;
    end;

    if p169 == u168 then
        local Position = u173.Position;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Position;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2));
        fire("Mote", Attachment, {
            Scale = 0.6,
            Count = 12,
            Spread = 180,
            Colour = Color3_fromRGB_ret7
        });
        light(Attachment, Color3_fromRGB_ret7, 2, 8, 0.6);

        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = u173;
    local u174 = fire("SapBeam", Attachment);

    if u174 then
        u174.Attachment0 = v172;
        u174.Attachment1 = Attachment;
        u174.Transparency = NumberSequence.new(1);
    end;

    local function u177(p175) -- Line: 587
        -- upvalues: u174 (copy)
        local v176 = math.clamp(p175 / 0.15, 0, 1) * math.clamp((1 - p175) / 0.3, 0, 1);

        if u174 then
            u174.Transparency = NumberSequence.new(1 - v176 * 0.85);
        end;
    end;

    local function u178() -- Line: 592
        -- upvalues: Attachment (copy)
        Attachment:Destroy();
    end;

    local u179 = GameSpeed.Clock();
    local u180 = nil;
    local u181 = 1;
    u180 = RunService.Heartbeat:Connect(function() -- Line: 33
        -- upvalues: GameSpeed (ref), u179 (copy), u181 (copy), u177 (copy), u180 (ref), u178 (copy)
        local v182 = (GameSpeed.Clock() - u179) / u181;
        local math_clamp_ret = math.clamp(v182, 0, 1);
        local v183 = u177(math_clamp_ret);

        if math_clamp_ret >= 1 or v183 == false then
            u180:Disconnect();

            if u178 then
                u178();
            end;
        end;
    end);
    GameSpeed.Delay(0.35, function() -- Line: 595
        -- upvalues: u173 (copy), GameSpeed (ref), fire (ref), Color3_fromRGB_ret7 (ref), light (ref)
        if u173.Parent then
            local Position = u173.Position;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = Position;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(2));
            fire("Mote", Attachment2, {
                Scale = 0.8,
                Count = 16,
                Spread = 180,
                Colour = Color3_fromRGB_ret7
            });
            light(Attachment2, Color3_fromRGB_ret7, 2.4, 9, 0.7);
        end;
    end);
    local v184;

    if v172 then
        if v172:IsA("Attachment") then
            v184 = v172.WorldPosition;
        else
            v184 = v172.Position;
        end;
    else
        v184 = nil;
    end;

    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = v184;
    Attachment2.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment2, GameSpeed.Time(2));
    fire("GlobDrip", Attachment2, {
        Count = 6,
        Speed = 0.4
    });
end;

function v1.SkillHooks.SnapjawEyes(p185, u186) -- Line: 606
    -- upvalues: GameSpeed (copy), fire (copy), light (copy), Color3_fromRGB_ret6 (copy), surfaceAt (copy)
    local u187;

    if u186 then
        u187 = u186:FindFirstChild("Skull", true);
    else
        u187 = u186;
    end;

    local u188;

    if u186 then
        u188 = u186:FindFirstChild("Skull_Eye", true);
    else
        u188 = u186;
    end;

    GameSpeed.Delay(0.35, function() -- Line: 609
        -- upvalues: u187 (copy), GameSpeed (ref), fire (ref), light (ref), Color3_fromRGB_ret6 (ref), surfaceAt (ref), u186 (copy)
        if u187 and u187.Parent then
            local v189 = u187.Position + Vector3.new(0, 0.6, 0);
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v189;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2));
            fire("Eyes", Attachment, {
                Scale = 1.4
            });
            light(Attachment, Color3_fromRGB_ret6, 2, 8, 0.6);
            local v190 = surfaceAt(u187.Position, { u186 });
            local Vector3_new_ret = Vector3.new(u187.Position.X, v190 + 0.06, u187.Position.Z);
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = Vector3_new_ret;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(2));
            fire("Foam", Attachment2, {
                Scale = 0.6
            });
        end;
    end);

    if u188 and u188:IsA("BasePart") then
        local Color = u188.Color;
        local Material = u188.Material;
        u188.Color = Color3_fromRGB_ret6;
        u188.Material = Enum.Material.Neon;
        GameSpeed.Delay(1.3, function() -- Line: 624
            -- upvalues: u188 (copy), Color (copy), Material (copy)
            if u188.Parent then
                u188.Color = Color;
                u188.Material = Material;
            end;
        end);
    end;
end;

function v1.MurkWatchedChanged(p191, u192) -- Line: 633
    -- upvalues: surfaceAt (copy), FX (copy), Color3_fromRGB_ret6 (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret3 (copy), RunService (copy), TweenService (copy)
    p191.MurkWatchedFX = p191.MurkWatchedFX or {};
    local v193;

    if u192:GetAttribute("Watched") == nil then
        v193 = false;
    else
        v193 = u192:GetAttribute("Watched") ~= false;
    end;

    local v194 = p191.MurkWatchedFX[u192];

    if not v193 or v194 then
        if not v193 and v194 then
            p191.MurkWatchedFX[u192] = nil;
            v194.Connection:Disconnect();
            local WatchEyes = v194.Holder:FindFirstChild("WatchEyes");
            local v195 = WatchEyes and WatchEyes:FindFirstChild("Glint");

            if v195 then
                TweenService:Create(v195, TweenInfo.new(0.3), {
                    ImageTransparency = 1
                }):Play();
            end;

            game.Debris:AddItem(v194.Holder, 0.4);

            for _, child in ipairs(v194.Ripples:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;

            game.Debris:AddItem(v194.Ripples, 1.5);
        end;

        return;
    end;

    local u196;

    if u192 then
        u196 = u192:FindFirstChild("HumanoidRootPart");
    else
        u196 = u192;
    end;

    if not u196 then
        return;
    end;

    local v197 = u196.CFrame.LookVector * Vector3.new(1, 0, 1);
    local u198 = v197.Magnitude > 0.01 and v197.Unit or Vector3.new(0, 0, 1);
    local u199 = 4.2;
    local u200 = surfaceAt(u196.Position + u198 * u199, { u192 });
    local Vector3_new_ret = Vector3.new(-u198.Z, 0, u198.X);

    local function wetAt(p201) -- Line: 647
        -- upvalues: Vector3_new_ret (copy), u198 (ref), surfaceAt (ref), u196 (copy), u192 (copy)
        for _, v in ipairs({
            Vector3.new(0, 0, 0),
            Vector3_new_ret * 0.7,
            -Vector3_new_ret * 0.7,
            u198 * 0.6
        }) do
            local _, v202 = surfaceAt(u196.Position + u198 * p201 + v, { u192 });

            if not v202 then
                return false;
            end;
        end;

        return true;
    end;

    for i = 4, 24 do
        local v203, v204 = surfaceAt(u196.Position + u198 * i, { u192 });

        if v204 and wetAt(i) then
            u199 = i + 1.5;
            u200 = v203;
            break;
        end;

        local _ = i;
    end;

    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local Murk = FX:FindFirstChild("Murk");

    if Murk then
        Murk = Murk:FindFirstChild("WatchEyes");
    end;

    if Murk then
        Murk = Murk:Clone();
    end;

    local u205;

    if Murk then
        u205 = Murk:FindFirstChild("Glint");
    else
        u205 = Murk;
    end;

    if Murk then
        Murk.Adornee = Part;
        Murk.Parent = Part;
        u205.ImageTransparency = 1;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret6;
    PointLight.Brightness = 0.9;
    PointLight.Range = 5;
    PointLight.Shadows = false;
    PointLight.Parent = Part;
    local Position = u196.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(9999));
    fire("Foam", Attachment, {
        Scale = 0.35,
        Rate = 0.9,
        Life = 1.4,
        Colour = Color3_fromRGB_ret6:Lerp(Color3_fromRGB_ret3, 0.6)
    });
    fire("Bubble", Attachment, {
        Scale = 0.6,
        Rate = 1.5,
        Spread = 30
    });
    local os_clock_ret = os.clock();
    local v212 = RunService.Heartbeat:Connect(function() -- Line: 689
        -- upvalues: u196 (copy), os_clock_ret (copy), u199 (ref), Part (copy), u200 (ref), u205 (copy), Attachment (copy)
        if not u196.Parent then
            return;
        end;

        local v206 = u196.CFrame.LookVector * Vector3.new(1, 0, 1);
        local v207 = v206.Magnitude > 0.01 and v206.Unit or Vector3.new(0, 0, 1);
        local v208 = os.clock() - os_clock_ret;
        local v209 = v208 % 3.2 > 3.05 and 1 or 0;
        local v210 = u196.Position + v207 * u199;
        Part.CFrame = CFrame.new(v210.X, u200 + 0.18 + math.sin(v208 * 2) * 0.03, v210.Z);

        if u205 then
            local v211 = 1 - math.clamp(v208 / 0.6, 0, 1);
            u205.ImageTransparency = math.max(v209, v211) * 0.95;
        end;

        Attachment.WorldPosition = Vector3.new(v210.X, u200 + 0.05, v210.Z);
    end);
    p191.MurkWatchedFX[u192] = {
        Holder = Part,
        Connection = v212,
        Ripples = Attachment
    };
end;

local function holderOf(p213) -- Line: 723
    local Attribute = p213:GetAttribute("HeldBy");
    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return nil;
    end;

    local v214 = type(Attribute) == "string" and Enemies:FindFirstChild(Attribute, true);

    if v214 then
        return v214;
    end;

    for _, descendant in ipairs(Enemies:GetDescendants()) do
        if descendant:IsA("Model") and descendant:GetAttribute("Holding") then
            return descendant;
        end;
    end;
end;

local function waterLevel(p215, p216) -- Line: 742
    -- upvalues: surfaceAt (copy)
    local Map = workspace:FindFirstChild("Map");

    for _, v in ipairs(Map and Map:GetChildren() or {}) do
        local Attribute = v:GetAttribute("WaterY");

        if type(Attribute) == "number" then
            return v:GetPivot().Y + Attribute;
        end;
    end;

    return surfaceAt(p215, p216);
end;

function v1.MurkHeldChanged(p217, u218) -- Line: 757
    -- upvalues: surfaceAt (copy), GameSpeed (copy), fire (copy), holderOf (copy), FX (copy), RunService (copy), waterLevel (copy)
    p217.MurkHeldFX = p217.MurkHeldFX or {};
    local v219;

    if u218:GetAttribute("Held") == nil then
        v219 = false;
    else
        v219 = u218:GetAttribute("Held") ~= false;
    end;

    local v220 = p217.MurkHeldFX[u218];

    if not v219 or v220 then
        if not v219 and v220 then
            p217.MurkHeldFX[u218] = nil;

            if v220.Follow then
                v220.Follow:Disconnect();
            end;

            if v220.Track then
                v220.Track:Stop(0.2);
            end;

            for _, child in ipairs(v220.At:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;

            game.Debris:AddItem(v220.At, 1.2);
        end;

        return;
    end;

    local u221;

    if u218 then
        u221 = u218:FindFirstChild("HumanoidRootPart");
    else
        u221 = u218;
    end;

    if not u221 then
        return;
    end;

    local u222 = surfaceAt(u221.Position, { u218 });
    local Vector3_new_ret = Vector3.new(u221.Position.X, u222 + 0.05, u221.Position.Z);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Vector3_new_ret;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(9999));
    fire("Foam", Attachment, {
        Scale = 0.55,
        Rate = 3,
        Life = 0.9
    });
    fire("Bubble", Attachment, {
        Scale = 0.6,
        Rate = 16,
        Spread = 45
    });
    fire("Mist", Attachment, {
        Scale = 0.4,
        Rate = 2
    });
    local v223 = {
        At = Attachment
    };
    p217.MurkHeldFX[u218] = v223;
    local u224 = holderOf(u218);
    local u225;

    if u224 and u224 then
        u225 = u224:FindFirstChild("Mouth", true);
    else
        u225 = u224;
    end;

    local v226 = nil;
    local u227 = u218:FindFirstChildOfClass("Humanoid");

    if u227 then
        u227 = u227:FindFirstChildOfClass("Animator");
    end;

    local Murk = FX:FindFirstChild("Murk");
    local u228 = Murk and Murk:FindFirstChild("HeldAnim");

    if u227 and u228 then
        local success, result = pcall(function() -- Line: 780
            -- upvalues: u227 (copy), u228 (copy)
            return u227:LoadAnimation(u228);
        end);

        if success and result then
            v226 = result;
            v226.Priority = Enum.AnimationPriority.Action4;
            v226.Looped = true;
            v226:Play(0.15);
            v226:AdjustSpeed(GameSpeed.Rate and GameSpeed.Rate(1) or 1);
        end;
    end;

    v223.Track = v226;
    local u229 = nil;
    local u230 = nil;
    local u231 = 0;
    v223.Follow = RunService.RenderStepped:Connect(function(p232) -- Line: 795
        -- upvalues: u221 (copy), u225 (copy), u229 (ref), waterLevel (ref), u218 (copy), u224 (copy), u230 (ref), u231 (ref), Attachment (copy), u222 (copy)
        if not u221.Parent then
            return;
        end;

        local v233 = u225 and u225.Parent and u225.WorldCFrame;

        if v233 then
            if not u229 then
                local Position = v233.Position;
                local v234 = waterLevel(Position, { u218, u224 });
                u230 = v234;
                local math_clamp_ret = math.clamp(Position.Y - 1.3, v234 - 0.6 - 0.4, v234 - 0.6 + 0.25);
                local HumanoidRootPart = u224:FindFirstChild("HumanoidRootPart");
                local v235 = HumanoidRootPart and ((HumanoidRootPart.Position - Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 1)) or Vector3.new(0, 0, 1);
                local v236 = v235.Magnitude > 0.01 and v235.Unit or Vector3.new(0, 0, 1);
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local v237 = workspace_CurrentCamera and ((workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                local v238 = v237.Magnitude > 0.01 and v237.Unit or -v236;
                local v239 = Vector3.new(Position.X, math_clamp_ret, Position.Z) + v238 * 1.8;
                u229 = v233:ToObjectSpace(CFrame.lookAt(v239, v239 + v236));
            end;

            u231 = math.min(1, u231 + p232 / 0.2);
            local v240 = v233 * u229;
            local Position = v240.Position;
            local X = Position.X;
            local math_clamp_ret = math.clamp(v233.Position.Y - 1.3, u230 - 0.6 - 0.4, u230 - 0.6 + 0.25);
            local Vector3_new_ret2 = Vector3.new(X, math_clamp_ret, Position.Z);
            local v241 = CFrame.new(Vector3_new_ret2) * v240.Rotation;
            u221.CFrame = u231 >= 1 and v241 and v241 or u221.CFrame:Lerp(v241, u231);
        end;

        Attachment.WorldPosition = Vector3.new(u221.Position.X, u222 + 0.05, u221.Position.Z);
    end);
end;

function v1.MurkMiredChanged(p242, p243) -- Line: 841
    -- upvalues: fire (copy), Color3_fromRGB_ret4 (copy), TweenService (copy)
    p242.MurkMiredFX = p242.MurkMiredFX or {};
    local v244;

    if p243:GetAttribute("Mired") == nil then
        v244 = false;
    else
        v244 = p243:GetAttribute("Mired") ~= false;
    end;

    local v245 = p242.MurkMiredFX[p243];

    if not v244 or v245 then
        if not v244 and v245 then
            p242.MurkMiredFX[p243] = nil;

            for _, v in ipairs(v245) do
                if v:IsA("BasePart") then
                    TweenService:Create(v, TweenInfo.new(0.4), {
                        Transparency = 1
                    }):Play();
                    game.Debris:AddItem(v, 0.5);
                else
                    for _, child in ipairs(v:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = false;
                        end;
                    end;

                    game.Debris:AddItem(v, 1);
                end;
            end;
        end;

        return;
    end;

    local v246 = {};

    for _, v in ipairs({ "Left Leg", "Right Leg" }) do
        local v247 = p243:FindFirstChild(v);

        if v247 then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "MiredAt";
            Attachment.Position = Vector3.new(0, -v247.Size.Y * 0.25, 0);
            Attachment.Parent = v247;
            fire("Drop", Attachment, {
                Scale = 0.25,
                Rate = 3,
                Speed = 0.05,
                Spread = 10,
                Colour = Color3_fromRGB_ret4,
                Direction = Enum.NormalId.Bottom
            });
            table.insert(v246, Attachment);
            local Part = Instance.new("Part");
            Part.Name = "MiredCake";
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Massless = true;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Concrete;
            Part.Color = Color3.fromRGB(104, 84, 60);
            Part.Size = v247.Size * Vector3.new(1.12, 0.55, 1.12);
            Part.CFrame = v247.CFrame * CFrame.new(0, -v247.Size.Y * 0.26, 0);
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = v247;
            WeldConstraint.Part1 = Part;
            WeldConstraint.Parent = Part;
            Part.Parent = p243;
            table.insert(v246, Part);
        end;
    end;

    p242.MurkMiredFX[p243] = v246;
end;

function v1.SkillHooks.MurkDrag(p248, p249, p250, p251) -- Line: 894
    -- upvalues: GameSpeed (copy), fire (copy)
    if not p250 then
        return;
    end;

    local v252;

    if p250 then
        v252 = p250:FindFirstChild("HumanoidRootPart");
    else
        v252 = p250;
    end;

    local v253;

    if v252 then
        v253 = Vector3.new(v252.Position.X, v252.Position.Y - 2.6, v252.Position.Z);
    else
        v253 = nil;
    end;

    if not v253 then
        return;
    end;

    if p251 == "Under" then
        p248:MurkSplash(v253, 1.3, {
            Ignore = { p249, p250 }
        });
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v253;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2));
        fire("Bubble", Attachment, {
            Scale = 0.8,
            Count = 14,
            Spread = 50
        });

        if p248.MireWrap then
            p248:MireWrap(p250);
        end;
    else
        if p251 == "Struggle" then
            p248:MurkSplash(v253, 0.85, {
                Second = false,
                Ignore = { p249, p250 }
            });

            return;
        end;

        if p251 == "Spat" or p251 == "Free" then
            p248:MurkSplash(v253, 1.5, {
                Drops = 1.3,
                Ignore = { p249, p250 }
            });
        end;
    end;
end;

function v1.SkillHooks.WyrmDeathRoll(u254, u255, u256) -- Line: 916
    -- upvalues: GameSpeed (copy), surfaceAt (copy), fire (copy)
    local u257;

    if u255 then
        u257 = u255:FindFirstChild("Mouth", true);
    else
        u257 = u255;
    end;

    if not u257 then
        return;
    end;

    GameSpeed.Delay(0.15, function() -- Line: 921
        -- upvalues: u257 (copy), surfaceAt (ref), u255 (copy), u256 (copy), GameSpeed (ref), fire (ref), u254 (copy)
        local v258 = u257;
        local u259;

        if v258 then
            if v258:IsA("Attachment") then
                u259 = v258.WorldPosition;
            else
                u259 = v258.Position;
            end;
        else
            u259 = nil;
        end;

        if not u259 then
            return;
        end;

        local u260 = surfaceAt(u259, { u255, u256 });
        local Vector3_new_ret = Vector3.new(u259.X, u260 + 0.05, u259.Z);
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Vector3_new_ret;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(3));
        fire("Foam", Attachment, {
            Scale = 0.9,
            Rate = 5,
            Life = 0.9
        });
        fire("Bubble", Attachment, {
            Scale = 0.7,
            Rate = 22,
            Spread = 60
        });
        fire("Mist", Attachment, {
            Scale = 0.8,
            Rate = 5
        });
        local v261 = u255;

        if v261 then
            v261 = v261:FindFirstChild("HumanoidRootPart");
        end;

        local u262;

        if v261 then
            local v263 = u255;

            if v263 then
                v263 = v263:FindFirstChild("HumanoidRootPart");
            end;

            u262 = v263.CFrame.RightVector or Vector3.new(1, 0, 0);
        else
            u262 = Vector3.new(1, 0, 0);
        end;

        for i = 0, 3 do
            GameSpeed.Delay(i * 0.2, function() -- Line: 933
                -- upvalues: i (copy), u254 (ref), u259 (copy), u262 (copy), u260 (copy)
                u254:MurkCrownAt(u259 + u262 * (i % 2 == 0 and 1 or -1) * 1.8, 0.75, {
                    Y = u260
                });
            end);
            local _ = i;
        end;

        GameSpeed.Delay(0.9, function() -- Line: 938
            -- upvalues: Attachment (copy)
            for _, child in ipairs(Attachment:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;
        end);
    end);
    GameSpeed.Delay(0.88, function() -- Line: 946
        -- upvalues: u256 (copy), u254 (copy), u255 (copy)
        if u256 and u256.Parent then
            local v264 = u256;

            if v264 then
                v264 = v264:FindFirstChild("HumanoidRootPart");
            end;

            local v265;

            if v264 then
                v265 = Vector3.new(v264.Position.X, v264.Position.Y - 2.6, v264.Position.Z);
            else
                v265 = nil;
            end;

            u254:MurkSplash(v265, 1.5, {
                Drops = 1.4,
                Ignore = { u255, u256 }
            });
        end;
    end);
end;

function v1.SkillHooks.MurkHead(u266, u267, p268, p269) -- Line: 953
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret (copy), fire (copy)
    local u270;

    if u267 then
        u270 = u267:FindFirstChild("Skull", true);
    else
        u270 = u267;
    end;

    if not u270 then
        return;
    end;

    if p269 ~= "Sink" then
        if p269 == "Surface" then
            u266:MurkBubbles(u267, 0.5, 0.9);
            GameSpeed.Delay(0.45, function() -- Line: 971
                -- upvalues: u270 (copy), u266 (copy), u267 (copy), Color3_fromRGB_ret (ref), GameSpeed (ref), fire (ref)
                if u270.Parent then
                    u266:MurkSplash(u270.Position, 1.6, {
                        Drops = 1.4,
                        Ignore = { u267 },
                        Light = Color3_fromRGB_ret
                    });
                    local v271 = u270.Position + Vector3.new(0, 1, 0);
                    local Attachment = Instance.new("Attachment");
                    Attachment.WorldPosition = v271;
                    Attachment.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
                    fire("Drop", Attachment, {
                        Scale = 0.8,
                        Count = 22,
                        Spread = 180,
                        Speed = 0.15,
                        Direction = Enum.NormalId.Bottom
                    });
                end;
            end);
        end;

        return;
    end;

    GameSpeed.Delay(0.5, function() -- Line: 959
        -- upvalues: u270 (copy), u266 (copy), u267 (copy)
        if u270.Parent then
            u266:MurkSplash(u270.Position, 1.4, {
                Drops = 1.2,
                Ignore = { u267 }
            });
        end;
    end);
    GameSpeed.Delay(0.9, function() -- Line: 964
        -- upvalues: u267 (copy), u266 (copy)
        if u267.Parent then
            u266:MurkBubbles(u267, 1.4, 0.8);
        end;
    end);
end;

local function setEyes(p272, p273) -- Line: 981
    -- upvalues: TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret8 (copy)
    for _, descendant in ipairs(p272:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Name:find("Eye") then
            if p273 then
                if descendant:GetAttribute("MurkEyeColour") == nil then
                    descendant:SetAttribute("MurkEyeColour", descendant.Color);
                    descendant:SetAttribute("MurkEyeMaterial", descendant.Material.Name);
                end;

                TweenService:Create(descendant, GameSpeed.TweenInfo(0.5), {
                    Color = Color3_fromRGB_ret8
                }):Play();
                descendant.Material = Enum.Material.SmoothPlastic;
            else
                local Attribute = descendant:GetAttribute("MurkEyeColour");
                local Attribute2 = descendant:GetAttribute("MurkEyeMaterial");

                if Attribute then
                    TweenService:Create(descendant, GameSpeed.TweenInfo(0.4), {
                        Color = Attribute
                    }):Play();
                    descendant.Material = Enum.Material[Attribute2] or descendant.Material;
                    descendant:SetAttribute("MurkEyeColour", nil);
                    descendant:SetAttribute("MurkEyeMaterial", nil);
                end;
            end;
        end;
    end;
end;

function v1.SkillHooks.MurkwyrmStagger(u274, u275, p276, p277) -- Line: 1005
    -- upvalues: GameSpeed (copy), fire (copy), light (copy), Color3_fromRGB_ret2 (copy), setEyes (copy), surfaceAt (copy)
    local u278;

    if u275 then
        u278 = u275:FindFirstChild("HumanoidRootPart");
    else
        u278 = u275;
    end;

    local u279;

    if u275 then
        u279 = u275:FindFirstChild("Skull", true);
    else
        u279 = u275;
    end;

    if not (u278 and u279) then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u275 (copy)
        return u275:GetScale();
    end);
    local u280 = success and result and result or 1;

    if p277 == "Fall" then
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new(0, 0.4 * u280, 0);
        Attachment.Parent = u279;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2));
        local v281 = fire("Crack", Attachment, {
            Scale = 1
        });

        if v281 then
            v281.LockedToPart = true;
        end;

        GameSpeed.Delay(0.36, function() -- Line: 1021
            -- upvalues: u279 (copy), Attachment (copy), GameSpeed (ref), fire (ref), light (ref), Color3_fromRGB_ret2 (ref), u280 (copy)
            if not u279.Parent then
                return;
            end;

            local v282 = Attachment;
            local v283;

            if v282 then
                if v282:IsA("Attachment") then
                    v283 = v282.WorldPosition;
                else
                    v283 = v282.Position;
                end;
            else
                v283 = nil;
            end;

            local v284 = v283 or u279.Position;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = v284;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(2));
            fire("Shard", Attachment2, {
                Scale = 0.8,
                Count = 26,
                Spread = 110
            });
            light(Attachment2, Color3_fromRGB_ret2, 4, 16 * u280, 0.45);
        end);
        GameSpeed.Delay(0.5, function() -- Line: 1029
            -- upvalues: u279 (copy), u274 (copy), u275 (copy), u278 (copy)
            if u279.Parent then
                u274:MurkSplash(u279.Position, 2.2, {
                    Drops = 1.6,
                    Ignore = { u275 }
                });
                u274:MurkSplash(u278.Position, 1.5, {
                    Second = false,
                    Ignore = { u275 }
                });
            end;
        end);
        u274.MurkDazed = u274.MurkDazed or {};

        if not u274.MurkDazed[u275] then
            GameSpeed.Delay(0.4, function() -- Line: 1037
                -- upvalues: u275 (copy), setEyes (ref)
                if u275.Parent and u275:GetAttribute("Staggered") then
                    setEyes(u275, true);
                end;
            end);
            local v285 = surfaceAt(u279.Position, { u275 });
            local Vector3_new_ret = Vector3.new(u279.Position.X, v285 + 0.05, u279.Position.Z);
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = Vector3_new_ret;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(9999));
            u274.MurkDazed[u275] = {
                Drip = Attachment2,
                Skull = u279,
                Y = v285
            };
            GameSpeed.Delay(0.9, function() -- Line: 1045
                -- upvalues: Attachment2 (copy), fire (ref)
                if Attachment2.Parent then
                    fire("Bubble", Attachment2, {
                        Scale = 0.8,
                        Rate = 9,
                        Spread = 35
                    });
                    fire("Foam", Attachment2, {
                        Scale = 0.45,
                        Rate = 0.7,
                        Life = 1.6
                    });
                end;
            end);
        end;
    elseif p277 == "Recover" then
        local v286 = u274.MurkDazed and u274.MurkDazed[u275];

        if v286 then
            u274.MurkDazed[u275] = nil;
            v286.Drip:Destroy();
        end;

        setEyes(u275, false);
        GameSpeed.Delay(0.5, function() -- Line: 1059
            -- upvalues: u279 (copy), GameSpeed (ref), fire (ref)
            if u279.Parent then
                local Position = u279.Position;
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(2));
                fire("Drop", Attachment, {
                    Scale = 0.6,
                    Count = 30,
                    Spread = 90
                });
                fire("Mist", Attachment, {
                    Scale = 0.6,
                    Count = 4
                });
            end;
        end);
    end;
end;

function v1.SkillHooks.MurkHurt(p287, p288) -- Line: 1069
    -- upvalues: GameSpeed (copy), fire (copy), surfaceAt (copy)
    local v289;

    if p288 then
        v289 = p288:FindFirstChild("Skull", true);
    else
        v289 = p288;
    end;

    if v289 then
        local Position = v289.Position;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Position;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
        fire("Drop", Attachment, {
            Scale = 0.7,
            Count = 9,
            Spread = 70
        });
        local v290 = surfaceAt(v289.Position, { p288 });

        if v289.Position.Y - v290 < 4 then
            local Vector3_new_ret = Vector3.new(v289.Position.X, v290 + 0.06, v289.Position.Z);
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = Vector3_new_ret;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5));
            fire("Foam", Attachment2, {
                Scale = 0.5
            });
        end;
    end;
end;

function v1.MurkWatchHero(u291, u292) -- Line: 1082
    u291.MurkWatchedHeroes = u291.MurkWatchedHeroes or {};

    if u291.MurkWatchedHeroes[u292] then
        return;
    end;

    u291.MurkWatchedHeroes[u292] = true;

    for _, v in ipairs({ "Watched", "Held", "Mired" }) do
        u292:GetAttributeChangedSignal(v):Connect(function() -- Line: 1089
            -- upvalues: u291 (copy), v (copy), u292 (copy)
            u291["Murk" .. v .. "Changed"](u291, u292);
        end);

        if u292:GetAttribute(v) then
            u291["Murk" .. v .. "Changed"](u291, u292);
        end;
    end;

    u292.AncestryChanged:Connect(function() -- Line: 1096
        -- upvalues: u292 (copy), u291 (copy)
        if not u292.Parent then
            u291.MurkWatchedHeroes[u292] = nil;

            for _, v in ipairs({ "MurkWatchedFX", "MurkHeldFX" }) do
                local v293 = u291[v] and u291[v][u292];

                if v293 then
                    u291[v][u292] = nil;

                    if v293.Connection then
                        v293.Connection:Disconnect();
                    end;

                    if v293.Follow then
                        v293.Follow:Disconnect();
                    end;

                    if v293.Track then
                        v293.Track:Stop(0);
                    end;

                    if v293.Holder then
                        v293.Holder:Destroy();
                    end;

                    if v293.At then
                        v293.At:Destroy();
                    end;

                    if v293.Ripples then
                        v293.Ripples:Destroy();
                    end;
                end;
            end;
        end;
    end);
end;

function v1.MurkWatch(u294) -- Line: 1127
    -- upvalues: Players (copy), RunService (copy), setEyes (copy)
    task.spawn(function() -- Line: 1128
        -- upvalues: u294 (copy)
        local Players2 = workspace:WaitForChild("Players", 30);

        if Players2 then
            Players2.ChildAdded:Connect(function(p295) -- Line: 1131
                -- upvalues: u294 (ref)
                if p295:IsA("Model") then
                    u294:MurkWatchHero(p295);
                end;
            end);

            for _, child in ipairs(Players2:GetChildren()) do
                if child:IsA("Model") then
                    u294:MurkWatchHero(child);
                end;
            end;
        end;
    end);
    Players.PlayerAdded:Connect(function(p296) -- Line: 1143, Name: hookPlayer
        -- upvalues: u294 (copy)
        p296.CharacterAdded:Connect(function(p297) -- Line: 1144
            -- upvalues: u294 (ref)
            u294:MurkWatchHero(p297);
        end);

        if p296.Character then
            u294:MurkWatchHero(p296.Character);
        end;
    end);

    for _, v in ipairs(Players:GetPlayers()) do
        v.CharacterAdded:Connect(function(p298) -- Line: 1144
            -- upvalues: u294 (copy)
            u294:MurkWatchHero(p298);
        end);

        if v.Character then
            u294:MurkWatchHero(v.Character);
        end;
    end;

    RunService.Heartbeat:Connect(function() -- Line: 1155
        -- upvalues: u294 (copy), setEyes (ref)
        if u294.MurkDazed then
            for i, v in pairs(u294.MurkDazed) do
                if i.Parent and i:GetAttribute("Staggered") then
                    if v.Skull and v.Skull.Parent then
                        local Position = v.Skull.Position;
                        v.Drip.WorldPosition = Vector3.new(Position.X, v.Y + 0.05, Position.Z);
                    end;
                else
                    u294.MurkDazed[i] = nil;

                    if v.Drip then
                        v.Drip:Destroy();
                    end;

                    if i.Parent then
                        setEyes(i, false);
                    end;
                end;
            end;
        end;
    end);
end;

return v1;
-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = { "Left Arm", "Right Arm", "Far Left Arm", "Far Right Arm" };
local u2 = {
    ["Far Left Arm"] = true,
    ["Far Right Arm"] = true
};
local Color3_fromRGB_ret = Color3.fromRGB(150, 236, 206);
local Color3_fromRGB_ret2 = Color3.fromRGB(200, 240, 225);
local v3 = {
    SkillHooks = {}
};

local function kit(p4) -- Line: 19
    -- upvalues: FX (copy)
    local Gloom = FX:FindFirstChild("Gloom");

    if Gloom then
        Gloom = Gloom:FindFirstChild(p4);
    end;

    return Gloom;
end;

local function heldAnim() -- Line: 24
    -- upvalues: FX (copy)
    local Murk = FX:FindFirstChild("Murk");

    if Murk then
        Murk = Murk:FindFirstChild("HeldAnim");
    end;

    return Murk;
end;

local function find(p5, p6) -- Line: 29
    if p5 then
        p5 = p5:FindFirstChild(p6, true);
    end;

    return p5;
end;

local function posOf(p7) -- Line: 33
    if not p7 then
        return nil;
    end;

    if p7:IsA("Attachment") then
        return p7.WorldPosition;
    end;

    return p7.Position;
end;

local function rootOf(p8) -- Line: 43
    if p8 then
        p8 = p8:FindFirstChild("HumanoidRootPart");
    end;

    return p8;
end;

local function mapParams() -- Line: 47
    local RaycastParams_new_ret = RaycastParams.new();
    local Map = workspace:FindFirstChild("Map");

    if Map then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { Map };

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v9 = {};

    for _, v in { "Enemies", "Players", "Allies", "IgnoreFolder" } do
        local v10 = workspace:FindFirstChild(v);

        if v10 then
            table.insert(v9, v10);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v9;

    return RaycastParams_new_ret;
end;

local function groundBelow(p11) -- Line: 67
    -- upvalues: mapParams (copy)
    local v12 = workspace:Raycast(p11 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));

    return v12 and v12.Position.Y or p11.Y - 3;
end;

local u13 = {};

local function roofGrid(p14) -- Line: 74
    -- upvalues: u13 (copy)
    local Attribute = p14:GetAttribute("RoofData");

    if type(Attribute) ~= "string" then
        return nil;
    end;

    local v15;

    if u13.Map == p14 then
        v15 = u13.Grid;
    else
        v15 = false;
    end;

    if v15 then
        return v15;
    end;

    local v16 = {};

    for i in string.gmatch(Attribute, "[^,]+") do
        local v17 = tonumber(i) or -1;
        table.insert(v16, v17);
    end;

    local v18 = {
        Values = v16,
        Cell = p14:GetAttribute("RoofCell") or 3,
        X0 = p14:GetAttribute("RoofX0") or 0,
        Z0 = p14:GetAttribute("RoofZ0") or 0,
        Cols = p14:GetAttribute("RoofCols") or 1,
        Rows = p14:GetAttribute("RoofRows") or 1
    };
    u13.Map = p14;
    u13.Grid = v18;

    return v18;
end;

local function roofMap() -- Line: 100
    local Map = workspace:FindFirstChild("Map");

    if not Map then
        return nil;
    end;

    if Map:GetAttribute("RoofData") then
        return Map;
    end;

    for _, child in ipairs(Map:GetChildren()) do
        if child:IsA("Model") and child:GetAttribute("RoofData") then
            return child;
        end;
    end;

    return nil;
end;

local function roofAbove(p19) -- Line: 116
    -- upvalues: roofMap (copy), roofGrid (copy), mapParams (copy)
    local v20 = roofMap();
    local v21;

    if v20 then
        v21 = roofGrid(v20);
    else
        v21 = v20;
    end;

    if v21 then
        local Pivot = v20:GetPivot();
        local v22 = Pivot:PointToObjectSpace(p19);
        local math_round_ret = math.round((v22.X - v21.X0) / v21.Cell);
        local math_clamp_ret = math.clamp(math_round_ret, 0, v21.Cols - 1);
        local math_round_ret2 = math.round((v22.Z - v21.Z0) / v21.Cell);
        local math_clamp_ret2 = math.clamp(math_round_ret2, 0, v21.Rows - 1);
        local v23 = v21.Values[math_clamp_ret2 * v21.Cols + math_clamp_ret + 1];

        if v23 and v22.Y < v23 then
            return Pivot:PointToWorldSpace((Vector3.new(v22.X, v23, v22.Z))).Y;
        end;
    end;

    local v24 = workspace:Raycast(p19, Vector3.new(0, 40, 0), (mapParams()));

    return v24 and v24.Position.Y or p19.Y + 19;
end;

local function feetOf(p25) -- Line: 133
    -- upvalues: mapParams (copy)
    if p25 then
        p25 = p25:FindFirstChild("HumanoidRootPart");
    end;

    if not p25 then
        return nil;
    end;

    local Position = p25.Position;
    local X = Position.X;
    local v26 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));

    return Vector3.new(X, v26 and v26.Position.Y or Position.Y - 3, Position.Z);
end;

local function headOf(p27) -- Line: 142
    if p27 then
        local Head = p27:FindFirstChild("Head");

        if Head then
            p27 = Head;
        elseif p27 then
            p27 = p27:FindFirstChild("HumanoidRootPart");
        end;
    end;

    return p27;
end;

local function roofOver(p28) -- Line: 146
    -- upvalues: roofAbove (copy)
    if p28 then
        local Head = p28:FindFirstChild("Head");

        if Head then
            p28 = Head;
        elseif p28 then
            p28 = p28:FindFirstChild("HumanoidRootPart");
        end;
    end;

    if not p28 then
        return nil;
    end;

    local Position = p28.Position;
    local X = Position.X;
    local v29 = roofAbove(Position + Vector3.new(0, 1, 0));

    return Vector3.new(X, v29, Position.Z);
end;

local function towardCamera(p30, p31) -- Line: 155
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return p30;
    end;

    local v32 = (workspace_CurrentCamera.CFrame.Position - p30) * Vector3.new(1, 0, 1);

    if v32.Magnitude < 0.01 then
        return p30;
    end;

    return p30 + v32.Unit * p31;
end;

local function point(p33, p34) -- Line: 167
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p33;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p34 or 3));

    return Attachment;
end;

local function scaled(p35, p36) -- Line: 175
    local v37 = {};

    for _, v in ipairs(p35.Keypoints) do
        table.insert(v37, NumberSequenceKeypoint.new(v.Time, v.Value * p36, v.Envelope * p36));
    end;

    return NumberSequence.new(v37);
end;

local function speedFactor() -- Line: 183
    -- upvalues: GameSpeed (copy)
    local v38 = GameSpeed.Time(1);

    return 1 / math.max(v38, 0.01);
end;

local function fire(p39, p40, p41) -- Line: 187
    -- upvalues: FX (copy), GameSpeed (copy), scaled (copy)
    local Gloom = FX:FindFirstChild("Gloom");

    if Gloom then
        Gloom = Gloom:FindFirstChild(p39);
    end;

    if not (Gloom and (p40 and (p40.Parent and Gloom:IsA("ParticleEmitter")))) then
        return nil;
    end;

    local v42 = p41 or {};
    local u43 = Gloom:Clone();
    local v44 = GameSpeed.Time(1);
    local v45 = 1 / math.max(v44, 0.01);
    u43.Size = scaled(u43.Size, (v42.Scale or 1) * 1.25);

    if v42.Life then
        u43.Lifetime = NumberRange.new(GameSpeed.Time(v42.Life));
    else
        u43.Lifetime = NumberRange.new(GameSpeed.Time(u43.Lifetime.Min), GameSpeed.Time(u43.Lifetime.Max));
    end;

    if v42.Velocity then
        u43.Speed = NumberRange.new(v42.Velocity[1] * v45, v42.Velocity[2] * v45);
    else
        u43.Speed = NumberRange.new(u43.Speed.Min * v45, u43.Speed.Max * v45);
    end;

    u43.Acceleration = u43.Acceleration * v45 * v45;

    if u43.RotSpeed.Max ~= 0 then
        u43.RotSpeed = NumberRange.new(u43.RotSpeed.Min * v45, u43.RotSpeed.Max * v45);
    end;

    if u43.FlipbookLayout ~= Enum.ParticleFlipbookLayout.None and u43.FlipbookMode == Enum.ParticleFlipbookMode.OneShot then
        u43.FlipbookFramerate = NumberRange.new(1);
    end;

    if v42.Colour then
        u43.Color = ColorSequence.new(v42.Colour);
    end;

    if v42.Spread then
        u43.SpreadAngle = Vector2.new(v42.Spread, v42.Spread);
    end;

    if v42.Direction then
        u43.EmissionDirection = v42.Direction;
    end;

    if v42.Fade then
        u43.Transparency = NumberSequence.new(v42.Fade);
    end;

    if v42.Locked then
        u43.LockedToPart = true;
    end;

    u43:SetAttribute("SpeedScaled", true);
    u43.Parent = p40;
    local Max = u43.Lifetime.Max;

    if v42.Rate then
        u43.Rate = v42.Rate * v45;
        u43.Enabled = true;

        if v42.For then
            GameSpeed.Delay(v42.For, function() -- Line: 236
                -- upvalues: u43 (copy)
                u43.Enabled = false;
            end);
            game.Debris:AddItem(u43, GameSpeed.Time(v42.For) + Max + 0.5);

            return u43;
        end;
    else
        u43:Emit(v42.Count or 1);
        game.Debris:AddItem(u43, Max + 0.5);
    end;

    return u43;
end;

local function light(p46, p47, p48, p49, p50) -- Line: 248
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if not (p46 and p46.Parent) then
        return nil;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = p47;
    PointLight.Brightness = p48;
    PointLight.Range = p49;
    PointLight.Shadows = false;
    PointLight.Parent = p46;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p50 or 0.5), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(PointLight, GameSpeed.Time((p50 or 0.5) + 0.1));

    return PointLight;
end;

local function sizeOf(p51) -- Line: 263
    -- upvalues: FX (copy)
    local Gloom = FX:FindFirstChild("Gloom");

    if Gloom then
        Gloom = Gloom:FindFirstChild(p51);
    end;

    return Gloom and Gloom.Size.Keypoints[1].Value or 1;
end;

local function hangDust(p52, p53, p54, p55) -- Line: 268
    -- upvalues: FX (copy), GameSpeed (copy), fire (copy)
    local Gloom = FX:FindFirstChild("Gloom");

    if Gloom then
        Gloom = Gloom:FindFirstChild("DustFall");
    end;

    local v56 = p52 - Vector3.new(0, (Gloom and Gloom.Size.Keypoints[1].Value or 1) * p53, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v56;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time((p55 or 2.8) + 1 or 3));
    fire("DustFall", Attachment, {
        Scale = p53,
        Fade = p54,
        Life = p55
    });

    return Attachment;
end;

local function roofHit(p57, p58) -- Line: 275
    -- upvalues: FX (copy), GameSpeed (copy), fire (copy)
    local Gloom = FX:FindFirstChild("Gloom");

    if Gloom then
        Gloom = Gloom:FindFirstChild("RoofHit");
    end;

    local v59 = p57 - Vector3.new(0, (Gloom and Gloom.Size.Keypoints[1].Value or 1) * p58 * 0.6, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v59;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
    fire("RoofHit", Attachment, {
        Scale = p58
    });

    return Attachment;
end;

local function rubbleRain(p60, p61, p62, p63, p64) -- Line: 282
    -- upvalues: GameSpeed (copy), fire (copy)
    for i = 1, 3 do
        local v65 = (math.random() - 0.5) * 2 * p62;
        local v66 = (math.random() - 0.5) * p62;
        local v67 = p60 + Vector3.new(v65, -0.4, v66);
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v67;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time((p63 or 0) + 2 or 3));
        local math_round_ret = math.round(p61 / 3);
        local math_max_ret = math.max(1, math_round_ret);
        local v68;

        if p63 and p63 > 0 then
            fire("Rubble", Attachment, {
                Scale = p64 or 1,
                Rate = math_max_ret / p63,
                For = p63
            });
            v68 = i;
        else
            fire("Rubble", Attachment, {
                Scale = p64 or 1,
                Count = math_max_ret
            });
            v68 = i;
        end;
    end;
end;

local function rubbleBurst(p69, p70, p71, p72) -- Line: 295
    -- upvalues: GameSpeed (copy), fire (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p69 + Vector3.new(0, 0.6, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
    fire("Rubble", Attachment, {
        Spread = 80,
        Scale = p71 or 1,
        Count = p70,
        Direction = Enum.NormalId.Top,
        Velocity = p72 or { 12, 27 }
    });
end;

local function dustBurst(p73, p74) -- Line: 300
    -- upvalues: GameSpeed (copy), fire (copy)
    local v75 = p73 + Vector3.new(0, 1.1 * p74, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v75;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
    fire("DustBurst", Attachment, {
        Scale = p74
    });

    return Attachment;
end;

local function dustRing(p76, p77) -- Line: 306
    -- upvalues: FX (copy), GameSpeed (copy), fire (copy)
    local Gloom = FX:FindFirstChild("Gloom");

    if Gloom then
        Gloom = Gloom:FindFirstChild("DustRing");
    end;

    local v78 = p76 + Vector3.new(0, (Gloom and Gloom.Size.Keypoints[1].Value or 1) * p77 * 0.6 - 0.2, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v78;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
    fire("DustRing", Attachment, {
        Scale = p77
    });

    return Attachment;
end;

local function grit(p79, p80, p81) -- Line: 313
    -- upvalues: GameSpeed (copy), fire (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p79 + Vector3.new(0, 0.3, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
    fire("Grit", Attachment, {
        Scale = p81 or 1,
        Count = p80
    });

    return Attachment;
end;

local function cracks(p82, p83) -- Line: 319
    -- upvalues: GameSpeed (copy), fire (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p82 + Vector3.new(0, 0.08, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(3));
    fire("Cracks", Attachment, {
        Scale = p83
    });

    return Attachment;
end;

local function heroes() -- Line: 325
    local Players2 = workspace:FindFirstChild("Players");
    local v84 = {};

    for _, v in ipairs(Players2 and Players2:GetChildren() or {}) do
        if v:IsA("Model") then
            local v85;

            if v then
                v85 = v:FindFirstChild("HumanoidRootPart");
            else
                v85 = v;
            end;

            if v85 then
                table.insert(v84, v);
            end;
        end;
    end;

    return v84;
end;

local function baseName(p86) -- Line: 336
    return string.gsub(p86.Name, "%d+$", "");
end;

local function arms() -- Line: 340
    -- upvalues: u1 (copy)
    local v87 = {};
    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return v87;
    end;

    for _, child in ipairs(Enemies:GetChildren()) do
        if child:IsA("Model") and table.find(u1, (string.gsub(child.Name, "%d+$", ""))) then
            table.insert(v87, child);
        end;
    end;

    return v87;
end;

function v3.GloomShake(p88, p89, p90) -- Line: 354
    -- upvalues: GameSpeed (copy)
    if p88.CameraShake then
        p88:CameraShake(p89, GameSpeed.Time(p90));
    end;
end;

function v3.GloomRake(p91, p92, u93, p94) -- Line: 360
    -- upvalues: GameSpeed (copy), fire (copy), mapParams (copy), light (copy), Color3_fromRGB_ret2 (copy)
    GameSpeed.Delay(p94 - 0.22, function() -- Line: 361
        -- upvalues: u93 (copy), GameSpeed (ref), fire (ref)
        local v95 = u93;

        if v95 then
            v95 = v95:FindFirstChild("HumanoidRootPart");
        end;

        if not v95 then
            return;
        end;

        local v96 = v95.Position + Vector3.new(0, 0.4, 0);
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            local v97 = (workspace_CurrentCamera.CFrame.Position - v96) * Vector3.new(1, 0, 1);

            if v97.Magnitude >= 0.01 then
                v96 = v96 + v97.Unit * 1.2;
            end;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v96;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
        fire("HookRake", Attachment);
    end);
    GameSpeed.Delay(p94, function() -- Line: 369
        -- upvalues: u93 (copy), mapParams (ref), light (ref), GameSpeed (ref), Color3_fromRGB_ret2 (ref), fire (ref)
        local v98 = u93;

        if v98 then
            v98 = v98:FindFirstChild("HumanoidRootPart");
        end;

        local v99 = u93;

        if v99 then
            v99 = v99:FindFirstChild("HumanoidRootPart");
        end;

        local u100;

        if v99 then
            local Position = v99.Position;
            local X = Position.X;
            local v101 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            u100 = Vector3.new(X, v101 and v101.Position.Y or Position.Y - 3, Position.Z);
        else
            u100 = nil;
        end;

        if not (v98 and u100) then
            return;
        end;

        local Position = v98.Position;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Position;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1));
        light(Attachment, Color3_fromRGB_ret2, 2, 10, 0.3);
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v102;

        if workspace_CurrentCamera then
            local v103 = (workspace_CurrentCamera.CFrame.Position - u100) * Vector3.new(1, 0, 1);

            if v103.Magnitude < 0.01 then
                v102 = u100;
            else
                v102 = u100 + v103.Unit * 0.8;
            end;
        else
            v102 = u100;
        end;

        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = v102 + Vector3.new(0, 0.3, 0);
        Attachment2.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5));
        fire("Grit", Attachment2, {
            Scale = 1,
            Count = 14
        });
        GameSpeed.Delay(0.05, function() -- Line: 377
            -- upvalues: u100 (copy), GameSpeed (ref), fire (ref)
            local v104 = u100;
            local workspace_CurrentCamera2 = workspace.CurrentCamera;

            if workspace_CurrentCamera2 then
                local v105 = (workspace_CurrentCamera2.CFrame.Position - v104) * Vector3.new(1, 0, 1);

                if v105.Magnitude >= 0.01 then
                    v104 = v104 + v105.Unit * 0.6;
                end;
            end;

            local Attachment3 = Instance.new("Attachment");
            Attachment3.WorldPosition = v104 + Vector3.new(0, 0.66, 0);
            Attachment3.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment3, GameSpeed.Time(2));
            fire("DustBurst", Attachment3, {
                Scale = 0.6
            });
        end);
    end);
end;

function v3.SkillHooks.GloomhangHook(p106, p107, p108) -- Line: 383
    p106:GloomRake(p107, p108, 0.6);
end;

function v3.SkillHooks.GloomhangLowHook(p109, p110, p111) -- Line: 387
    p109:GloomRake(p110, p111, 0.62);
end;

function v3.SkillHooks.GloomhangSweep(p112, p113, u114) -- Line: 391
    -- upvalues: GameSpeed (copy), fire (copy), mapParams (copy), dustRing (copy)
    GameSpeed.Delay(0.41999999999999993, function() -- Line: 393
        -- upvalues: u114 (copy), fire (ref), GameSpeed (ref)
        local v115 = u114;

        if v115 then
            v115 = v115:FindFirstChild("HumanoidRootPart");
        end;

        if v115 then
            local v116 = v115.Position + Vector3.new(0, -0.6, 0);
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v117 = (workspace_CurrentCamera.CFrame.Position - v116) * Vector3.new(1, 0, 1);

                if v117.Magnitude >= 0.01 then
                    v116 = v116 + v117.Unit * 1.5;
                end;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v116;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
            fire("SweepArc", Attachment);
        end;
    end);
    GameSpeed.Delay(0.6, function() -- Line: 399
        -- upvalues: u114 (copy), mapParams (ref), GameSpeed (ref), fire (ref)
        local v118 = u114;

        if v118 then
            v118 = v118:FindFirstChild("HumanoidRootPart");
        end;

        local v119;

        if v118 then
            local Position = v118.Position;
            local X = Position.X;
            local v120 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            v119 = Vector3.new(X, v120 and v120.Position.Y or Position.Y - 3, Position.Z);
        else
            v119 = nil;
        end;

        if v119 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v119 + Vector3.new(0, 0.3, 0);
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
            fire("Grit", Attachment, {
                Scale = 1,
                Count = 14
            });
        end;
    end);
    GameSpeed.Delay(0.62, function() -- Line: 405
        -- upvalues: u114 (copy), mapParams (ref), dustRing (ref)
        local v121 = u114;

        if v121 then
            v121 = v121:FindFirstChild("HumanoidRootPart");
        end;

        local v122;

        if v121 then
            local Position = v121.Position;
            local X = Position.X;
            local v123 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            v122 = Vector3.new(X, v123 and v123.Position.Y or Position.Y - 3, Position.Z);
        else
            v122 = nil;
        end;

        if v122 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v124 = (workspace_CurrentCamera.CFrame.Position - v122) * Vector3.new(1, 0, 1);

                if v124.Magnitude >= 0.01 then
                    v122 = v122 + v124.Unit * 0.5;
                end;
            end;

            dustRing(v122, 1);
        end;
    end);
end;

function v3.SkillHooks.GloomHoist(u125, p126, u127, p128) -- Line: 413
    -- upvalues: fire (copy), GameSpeed (copy), mapParams (copy)
    if p128 == "Catch" then
        if p126 then
            p126 = p126:FindFirstChild("HookBelly", true);
        end;

        if p126 then
            local v129;

            if p126 then
                if p126:IsA("Attachment") then
                    v129 = p126.WorldPosition;
                else
                    v129 = p126.Position;
                end;
            else
                v129 = nil;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v129;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.2));
            fire("HookRake", Attachment, {
                Scale = 0.65
            });
        end;

        if u127 then
            u127 = u127:FindFirstChild("HumanoidRootPart");
        end;

        local v130;

        if u127 then
            local Position = u127.Position;
            local X = Position.X;
            local v131 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            v130 = Vector3.new(X, v131 and v131.Position.Y or Position.Y - 3, Position.Z);
        else
            v130 = nil;
        end;

        if v130 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v130 + Vector3.new(0, 0.935, 0);
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2));
            fire("DustBurst", Attachment, {
                Scale = 0.85
            });
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = v130 + Vector3.new(0, 0.3, 0);
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5));
            fire("Grit", Attachment2, {
                Scale = 1,
                Count = 10
            });
        end;
    else
        if p128 == "Drop" then
            GameSpeed.Delay(0.32, function() -- Line: 425
                -- upvalues: u127 (copy), mapParams (ref), GameSpeed (ref), fire (ref), u125 (copy)
                local v132 = u127;

                if v132 then
                    v132 = v132:FindFirstChild("HumanoidRootPart");
                end;

                local v133;

                if v132 then
                    local Position = v132.Position;
                    local X = Position.X;
                    local v134 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                    v133 = Vector3.new(X, v134 and v134.Position.Y or Position.Y - 3, Position.Z);
                else
                    v133 = nil;
                end;

                if v133 then
                    local Attachment = Instance.new("Attachment");
                    Attachment.WorldPosition = v133 + Vector3.new(0, 0.935, 0);
                    Attachment.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
                    fire("DustBurst", Attachment, {
                        Scale = 0.85
                    });
                    local Attachment2 = Instance.new("Attachment");
                    Attachment2.WorldPosition = v133 + Vector3.new(0, 0.3, 0);
                    Attachment2.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5));
                    fire("Grit", Attachment2, {
                        Scale = 1,
                        Count = 10
                    });
                    u125:GloomShake(0.3, 0.25);
                end;
            end);

            return;
        end;

        if p128 == "Free" then
            GameSpeed.Delay(0.5, function() -- Line: 434
                -- upvalues: u127 (copy), mapParams (ref), GameSpeed (ref), fire (ref)
                local v135 = u127;

                if v135 then
                    v135 = v135:FindFirstChild("HumanoidRootPart");
                end;

                local v136;

                if v135 then
                    local Position = v135.Position;
                    local X = Position.X;
                    local v137 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                    v136 = Vector3.new(X, v137 and v137.Position.Y or Position.Y - 3, Position.Z);
                else
                    v136 = nil;
                end;

                if v136 then
                    local Attachment = Instance.new("Attachment");
                    Attachment.WorldPosition = v136 + Vector3.new(0, 0.55, 0);
                    Attachment.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
                    fire("DustBurst", Attachment, {
                        Scale = 0.5
                    });
                end;
            end);
        end;
    end;
end;

function v3.SkillHooks.GloomhangDrip(p138, p139, u140) -- Line: 443
    -- upvalues: roofAbove (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret (copy), TweenService (copy), light (copy)
    if u140 then
        local Head = u140:FindFirstChild("Head");

        if Head then
            u140 = Head;
        elseif u140 then
            u140 = u140:FindFirstChild("HumanoidRootPart");
        end;
    end;

    if not u140 then
        return;
    end;

    local v141 = roofAbove(u140.Position + Vector3.new(0, 1, 0));
    local Vector3_new_ret = Vector3.new(u140.Position.X, v141 - 0.6, u140.Position.Z);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Vector3_new_ret;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
    fire("Bead", Attachment);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Brightness = 0;
    PointLight.Range = 7;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.3), {
        Brightness = 1.4
    }):Play();

    if p139 then
        p139 = p139:FindFirstChild("Mouth", true);
    end;

    if p139 then
        fire("Drip", p139, {
            Rate = 2.5,
            For = 1.2,
            Scale = 1.3
        });
    end;

    GameSpeed.Delay(0.36, function() -- Line: 464
        -- upvalues: TweenService (ref), PointLight (copy), GameSpeed (ref), u140 (copy), Vector3_new_ret (copy), fire (ref), Attachment (copy)
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.2), {
            Brightness = 0
        }):Play();
        local math_max_ret = math.max(1, Vector3_new_ret.Y - (u140.Parent and u140.Position.Y + 0.6 or Vector3_new_ret.Y - 12));
        fire("Drop", Attachment, {
            Life = 0.26,
            Velocity = { math_max_ret / 0.26, math_max_ret / 0.26 }
        });
    end);
    GameSpeed.Delay(0.62, function() -- Line: 470
        -- upvalues: u140 (copy), GameSpeed (ref), fire (ref), light (ref), Color3_fromRGB_ret (ref)
        if not u140.Parent then
            return;
        end;

        local v142 = u140.Position + Vector3.new(0, 0.3, 0);
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            local v143 = (workspace_CurrentCamera.CFrame.Position - v142) * Vector3.new(1, 0, 1);

            if v143.Magnitude >= 0.01 then
                v142 = v142 + v143.Unit * 0.6;
            end;
        end;

        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = v142;
        Attachment2.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5));
        fire("IchorSplat", Attachment2);
        fire("Spray", Attachment2, {
            Count = 8
        });
        light(Attachment2, Color3_fromRGB_ret, 1.6, 8, 0.4);
    end);
end;

function v3.SkillHooks.GloomhangEye(p144, u145) -- Line: 481
    -- upvalues: GameSpeed (copy), fire (copy), light (copy), Color3_fromRGB_ret (copy), heroes (copy)
    GameSpeed.Delay(0.28, function() -- Line: 483
        -- upvalues: u145 (copy), fire (ref), GameSpeed (ref), light (ref), Color3_fromRGB_ret (ref)
        local u146 = u145;

        if u146 then
            u146 = u146:FindFirstChild("EyeFront", true);
        end;

        if u146 then
            fire("EyeFlare", u146, {
                Locked = true
            });
            GameSpeed.Delay(0.1, function() -- Line: 487
                -- upvalues: light (ref), u146 (copy), Color3_fromRGB_ret (ref)
                light(u146, Color3_fromRGB_ret, 3, 20, 0.8);
            end);
        end;
    end);
    GameSpeed.Delay(0.68, function() -- Line: 492
        -- upvalues: heroes (ref), light (ref), GameSpeed (ref), Color3_fromRGB_ret (ref)
        for _, v in ipairs((heroes())) do
            local v147;

            if v then
                v147 = v:FindFirstChild("Head");

                if not v147 then
                    if v then
                        v147 = v:FindFirstChild("HumanoidRootPart");
                    else
                        v147 = v;
                    end;
                end;
            else
                v147 = v;
            end;

            if v147 and v:GetAttribute("GloomSeen") then
                local Position = v147.Position;
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(1));
                light(Attachment, Color3_fromRGB_ret, 1.4, 6, 0.5);
            end;
        end;
    end);
end;

function v3.SkillHooks.GloomhangRattle(u148, u149) -- Line: 502
    -- upvalues: GameSpeed (copy), arms (copy), roofAbove (copy), roofHit (copy), u2 (copy), heroes (copy), hangDust (copy), rubbleRain (copy), mapParams (copy), fire (copy)
    for _, v in ipairs({ 0.9, 1.5 }) do
        GameSpeed.Delay(v - 0.05, function() -- Line: 505
            -- upvalues: arms (ref), roofAbove (ref), roofHit (ref), u2 (ref), u148 (copy), v (copy)
            for _, v2 in ipairs((arms())) do
                local v150;

                if v2 then
                    v150 = v2:FindFirstChild("Base", true);
                else
                    v150 = v2;
                end;

                if v150 and not v2:GetAttribute("Holding") then
                    local v151;

                    if v150 then
                        if v150:IsA("Attachment") then
                            v151 = v150.WorldPosition;
                        else
                            v151 = v150.Position;
                        end;
                    else
                        v151 = nil;
                    end;

                    local v152 = roofAbove(v151 - Vector3.new(0, 3, 0));
                    roofHit(Vector3.new(v151.X, v152, v151.Z), u2[string.gsub(v2.Name, "%d+$", "")] and 0.75 or 1);
                end;
            end;

            u148:GloomShake(v < 1 and 0.5 or 0.6, 0.32);
        end);
    end;

    GameSpeed.Delay(0.9800000000000001, function() -- Line: 517
        -- upvalues: heroes (ref), roofAbove (ref), hangDust (ref), rubbleRain (ref), u149 (copy)
        local v153 = {};

        for _, v in ipairs((heroes())) do
            if not v:GetAttribute("HoistedBy") then
                local v154;

                if v then
                    v154 = v:FindFirstChild("Head");

                    if not v154 then
                        if v then
                            v154 = v:FindFirstChild("HumanoidRootPart");
                        else
                            v154 = v;
                        end;
                    end;
                else
                    v154 = v;
                end;

                local v155;

                if v154 then
                    local Position = v154.Position;
                    local X = Position.X;
                    local v156 = roofAbove(Position + Vector3.new(0, 1, 0));
                    v155 = Vector3.new(X, v156, Position.Z);
                else
                    v155 = nil;
                end;

                if v155 then
                    table.insert(v153, v155);
                    hangDust(v155, 1, 0.55, 2);
                    rubbleRain(v155, 16, 1.4, 0, 1);
                end;
            end;
        end;

        local v157 = u149;

        if v157 then
            v157 = v157:FindFirstChild("RoofPoint", true);
        end;

        if v157 and #v153 > 0 then
            local v158;

            if v157 then
                if v157:IsA("Attachment") then
                    v158 = v157.WorldPosition;
                else
                    v158 = v157.Position;
                end;
            else
                v158 = nil;
            end;

            for _, v in ipairs(v153) do
                local v159 = v158:Lerp(v, 0.5);
                local v160 = roofAbove((Vector3.new(v159.X, v.Y - 4, v159.Z)));
                local Vector3_new_ret = Vector3.new(v159.X, v160, v159.Z);
                hangDust(Vector3_new_ret, 0.95, 0.6, 2);
                rubbleRain(Vector3_new_ret, 8, 3, 0.5, 0.8);
            end;
        end;
    end);
    GameSpeed.Delay(1.58, function() -- Line: 541
        -- upvalues: heroes (ref), mapParams (ref), GameSpeed (ref), fire (ref), u148 (copy)
        for _, v in ipairs((heroes())) do
            if not v:GetAttribute("HoistedBy") then
                local v161;

                if v then
                    v161 = v:FindFirstChild("HumanoidRootPart");
                else
                    v161 = v;
                end;

                local v162;

                if v161 then
                    local Position = v161.Position;
                    local X = Position.X;
                    local v163 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                    v162 = Vector3.new(X, v163 and v163.Position.Y or Position.Y - 3, Position.Z);
                else
                    v162 = nil;
                end;

                if v162 then
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local v164;

                    if workspace_CurrentCamera then
                        local v165 = (workspace_CurrentCamera.CFrame.Position - v162) * Vector3.new(1, 0, 1);

                        if v165.Magnitude < 0.01 then
                            v164 = v162;
                        else
                            v164 = v162 + v165.Unit * 0.4;
                        end;
                    else
                        v164 = v162;
                    end;

                    local Attachment = Instance.new("Attachment");
                    Attachment.WorldPosition = v164 + Vector3.new(0, 1.1, 0);
                    Attachment.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment, GameSpeed.Time(2));
                    fire("DustBurst", Attachment, {
                        Scale = 1
                    });
                    local Attachment2 = Instance.new("Attachment");
                    Attachment2.WorldPosition = v162 + Vector3.new(0, 0.3, 0);
                    Attachment2.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5));
                    fire("Grit", Attachment2, {
                        Scale = 1,
                        Count = 12
                    });
                end;
            end;
        end;

        u148:GloomShake(0.35, 0.4);
    end);
end;

function v3.SkillHooks.GloomGroan(p166, p167) -- Line: 555
    -- upvalues: heroes (copy), roofAbove (copy), arms (copy), GameSpeed (copy), hangDust (copy), rubbleRain (copy)
    local u168 = {};

    local function add(p169) -- Line: 557
        -- upvalues: u168 (copy)
        if not p169 then
            return;
        end;

        for _, v in ipairs(u168) do
            if (Vector3.new(v.X, 0, v.Z) - Vector3.new(p169.X, 0, p169.Z)).Magnitude < 7 then
                return;
            end;
        end;

        table.insert(u168, p169);
    end;

    for _, v in ipairs((heroes())) do
        local v170;

        if v then
            v170 = v:FindFirstChild("Head");

            if not v170 then
                if v then
                    v170 = v:FindFirstChild("HumanoidRootPart");
                else
                    v170 = v;
                end;
            end;
        else
            v170 = v;
        end;

        local v171;

        if v170 then
            local Position = v170.Position;
            local X = Position.X;
            local v172 = roofAbove(Position + Vector3.new(0, 1, 0));
            v171 = Vector3.new(X, v172, Position.Z);
        else
            v171 = nil;
        end;

        add(v171);
    end;

    if p167 then
        p167 = p167:FindFirstChild("RoofPoint", true);
    end;

    if p167 then
        local v173;

        if p167 then
            if p167:IsA("Attachment") then
                v173 = p167.WorldPosition;
            else
                v173 = p167.Position;
            end;
        else
            v173 = nil;
        end;

        local X = v173.X;
        local v174 = roofAbove(v173 - Vector3.new(0, 3, 0));
        add((Vector3.new(X, v174, v173.Z)));
    end;

    for _, v in ipairs((arms())) do
        local v175;

        if v then
            v175 = v:FindFirstChild("Shoulder", true);
        else
            v175 = v;
        end;

        if v175 then
            local v176;

            if v175 then
                if v175:IsA("Attachment") then
                    v176 = v175.WorldPosition;
                else
                    v176 = v175.Position;
                end;
            else
                v176 = nil;
            end;

            local X = v176.X;
            local v177 = roofAbove(v176);
            add((Vector3.new(X, v177, v176.Z)));
        end;
    end;

    for i, v in ipairs(u168) do
        if i > 6 then
            break;
        end;

        GameSpeed.Delay(math.random() * 0.45, function() -- Line: 587
            -- upvalues: hangDust (ref), v (copy), rubbleRain (ref)
            hangDust(v, 1, 0.66);
            rubbleRain(v, 4, 3, 2.6, 0.6);
        end);
    end;

    p166:GloomShake(0.15, 0.6);
end;

function v3.SkillHooks.GloomDust(p178, p179) -- Line: 595
    -- upvalues: roofAbove (copy), hangDust (copy), rubbleRain (copy), GameSpeed (copy)
    local v180;

    if p179 then
        v180 = p179:FindFirstChild("Base", true);
    else
        v180 = p179;
    end;

    if v180 then
        p179 = v180;
    elseif p179 then
        p179 = p179:FindFirstChild("Shoulder", true);
    end;

    if not p179 then
        return;
    end;

    local v181;

    if p179 then
        if p179:IsA("Attachment") then
            v181 = p179.WorldPosition;
        else
            v181 = p179.Position;
        end;
    else
        v181 = nil;
    end;

    local X = v181.X;
    local v182 = roofAbove(v181 - Vector3.new(0, 3, 0));
    local Vector3_new_ret = Vector3.new(X, v182, v181.Z);
    hangDust(Vector3_new_ret, 0.55, 0.42, 3);
    rubbleRain(Vector3_new_ret, 5, 0.8, 2.8, 0.55);
    GameSpeed.Delay(1, function() -- Line: 604
        -- upvalues: hangDust (ref), Vector3_new_ret (copy)
        hangDust(Vector3_new_ret + Vector3.new(0.8, 0, 0), 0.45, 0.5, 3);
    end);
end;

function v3.SkillHooks.GloomhangFall(u183, u184) -- Line: 609
    -- upvalues: roofAbove (copy), roofHit (copy), rubbleRain (copy), GameSpeed (copy), hangDust (copy), mapParams (copy), fire (copy), dustRing (copy), rubbleBurst (copy), light (copy), Color3_fromRGB_ret (copy), heroes (copy)
    local v185;

    if u184 then
        v185 = u184:FindFirstChild("RoofPoint", true);
    else
        v185 = u184;
    end;

    if v185 then
        local v186;

        if v185 then
            if v185:IsA("Attachment") then
                v186 = v185.WorldPosition;
            else
                v186 = v185.Position;
            end;
        else
            v186 = nil;
        end;

        local X = v186.X;
        local v187 = roofAbove(v186 - Vector3.new(0, 3, 0));
        local Vector3_new_ret = Vector3.new(X, v187, v186.Z);
        roofHit(Vector3_new_ret, 1.2);
        rubbleRain(Vector3_new_ret, 10, 2, 0.5, 1);
        GameSpeed.Delay(0.05, function() -- Line: 616
            -- upvalues: hangDust (ref), Vector3_new_ret (copy)
            hangDust(Vector3_new_ret, 1.05, 0.45, 1.6);
        end);
    end;

    GameSpeed.Delay(0.8, function() -- Line: 620
        -- upvalues: u184 (copy), mapParams (ref), u183 (copy), GameSpeed (ref), fire (ref), dustRing (ref), rubbleBurst (ref), light (ref), Color3_fromRGB_ret (ref), heroes (ref)
        local v188 = u184;

        if v188 then
            v188 = v188:FindFirstChild("Mouth", true);
        end;

        if not v188 then
            v188 = u184;

            if v188 then
                v188 = v188:FindFirstChild("HumanoidRootPart");
            end;
        end;

        if not v188 then
            return;
        end;

        local v189;

        if v188 then
            if v188:IsA("Attachment") then
                v189 = v188.WorldPosition;
            else
                v189 = v188.Position;
            end;
        else
            v189 = nil;
        end;

        local X = v189.X;
        local v190 = workspace:Raycast(v189 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
        local Vector3_new_ret = Vector3.new(X, v190 and v190.Position.Y or v189.Y - 3, v189.Z);
        u183:GloomShake(0.9, 0.5);
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Vector3_new_ret + Vector3.new(0, 0.08, 0);
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(3));
        fire("Cracks", Attachment, {
            Scale = 1.3
        });
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v191;

        if workspace_CurrentCamera then
            local v192 = (workspace_CurrentCamera.CFrame.Position - Vector3_new_ret) * Vector3.new(1, 0, 1);

            if v192.Magnitude < 0.01 then
                v191 = Vector3_new_ret;
            else
                v191 = Vector3_new_ret + v192.Unit * 1;
            end;
        else
            v191 = Vector3_new_ret;
        end;

        dustRing(v191, 1.5);
        GameSpeed.Delay(0.02, function() -- Line: 630
            -- upvalues: Vector3_new_ret (copy), GameSpeed (ref), fire (ref)
            local v193 = Vector3_new_ret;
            local workspace_CurrentCamera2 = workspace.CurrentCamera;

            if workspace_CurrentCamera2 then
                local v194 = (workspace_CurrentCamera2.CFrame.Position - v193) * Vector3.new(1, 0, 1);

                if v194.Magnitude >= 0.01 then
                    v193 = v193 + v194.Unit * 1.5;
                end;
            end;

            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = v193 + Vector3.new(0, 2.09, 0);
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(2));
            fire("DustBurst", Attachment2, {
                Scale = 1.9
            });
        end);
        rubbleBurst(Vector3_new_ret, 12, 1);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = Vector3_new_ret + Vector3.new(0, 2, 0);
        Attachment2.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(1));
        light(Attachment2, Color3_fromRGB_ret, 1.2, 18, 0.6);
        GameSpeed.Delay(0.12, function() -- Line: 635
            -- upvalues: heroes (ref), mapParams (ref), GameSpeed (ref), fire (ref)
            for _, v in ipairs((heroes())) do
                local v195;

                if v then
                    v195 = v:FindFirstChild("HumanoidRootPart");
                else
                    v195 = v;
                end;

                local v196;

                if v195 then
                    local Position = v195.Position;
                    local X2 = Position.X;
                    local v197 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                    v196 = Vector3.new(X2, v197 and v197.Position.Y or Position.Y - 3, Position.Z);
                else
                    v196 = nil;
                end;

                if v196 then
                    local Attachment3 = Instance.new("Attachment");
                    Attachment3.WorldPosition = v196 + Vector3.new(0, 0.77, 0);
                    Attachment3.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment3, GameSpeed.Time(2));
                    fire("DustBurst", Attachment3, {
                        Scale = 0.7
                    });
                end;
            end;
        end);
    end);
end;

function v3.SkillHooks.GloomhangClimb(u198, u199) -- Line: 646
    -- upvalues: GameSpeed (copy), roofAbove (copy), roofHit (copy), hangDust (copy), rubbleRain (copy)
    GameSpeed.Delay(1, function() -- Line: 647
        -- upvalues: u199 (copy), roofAbove (ref), u198 (copy), roofHit (ref), hangDust (ref), rubbleRain (ref)
        local v200 = u199;

        if v200 then
            v200 = v200:FindFirstChild("RoofPoint", true);
        end;

        if not v200 then
            return;
        end;

        local v201;

        if v200 then
            if v200:IsA("Attachment") then
                v201 = v200.WorldPosition;
            else
                v201 = v200.Position;
            end;
        else
            v201 = nil;
        end;

        local X = v201.X;
        local v202 = roofAbove(v201 - Vector3.new(0, 3, 0));
        local Vector3_new_ret = Vector3.new(X, v202, v201.Z);
        u198:GloomShake(0.4, 0.3);
        roofHit(Vector3_new_ret, 1.35);
        hangDust(Vector3_new_ret, 1, 0.5, 1.6);
        rubbleRain(Vector3_new_ret, 8, 2, 0.4, 0.9);
    end);
end;

function v3.GloomSlam(u203, u204, p205, u206, u207) -- Line: 661
    -- upvalues: GameSpeed (copy), mapParams (copy), fire (copy), dustRing (copy), rubbleBurst (copy)
    GameSpeed.Delay(p205, function() -- Line: 662
        -- upvalues: u204 (copy), mapParams (ref), u203 (copy), u207 (copy), u206 (copy), GameSpeed (ref), fire (ref), dustRing (ref), rubbleBurst (ref)
        local v208 = u204;

        if v208 then
            v208 = v208:FindFirstChild("HumanoidRootPart");
        end;

        local u209;

        if v208 then
            local Position = v208.Position;
            local X = Position.X;
            local v210 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            u209 = Vector3.new(X, v210 and v210.Position.Y or Position.Y - 3, Position.Z);
        else
            u209 = nil;
        end;

        if not u209 then
            return;
        end;

        u203:GloomShake(u207, 0.45);
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = u209 + Vector3.new(0, 0.08, 0);
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(3));
        fire("Cracks", Attachment, {
            Scale = u206
        });
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v211;

        if workspace_CurrentCamera then
            local v212 = (workspace_CurrentCamera.CFrame.Position - u209) * Vector3.new(1, 0, 1);

            if v212.Magnitude < 0.01 then
                v211 = u209;
            else
                v211 = u209 + v212.Unit * 0.8;
            end;
        else
            v211 = u209;
        end;

        dustRing(v211, 1.2 * u206);
        GameSpeed.Delay(0.02, function() -- Line: 670
            -- upvalues: u209 (copy), u206 (ref), GameSpeed (ref), fire (ref)
            local v213 = u209;
            local workspace_CurrentCamera2 = workspace.CurrentCamera;

            if workspace_CurrentCamera2 then
                local v214 = (workspace_CurrentCamera2.CFrame.Position - v213) * Vector3.new(1, 0, 1);

                if v214.Magnitude >= 0.01 then
                    v213 = v213 + v214.Unit * 1;
                end;
            end;

            local v215 = 1.3 * u206;
            local v216 = v213 + Vector3.new(0, 1.1 * v215, 0);
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = v216;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(2));
            fire("DustBurst", Attachment2, {
                Scale = v215
            });
        end);
        rubbleBurst(u209, math.round(10 * u206), u206);
    end);
end;

function v3.SkillHooks.GloomhangCrash(p217, p218, p219) -- Line: 677
    p217:GloomSlam(p219, 0.75, 1, 0.8);
end;

function v3.SkillHooks.GloomhangLurch(p220, p221, p222) -- Line: 681
    p220:GloomSlam(p222, 0.75, 0.75, 0.55);
end;

local function holderOf(p223) -- Line: 685
    local Attribute = p223:GetAttribute("HoistedBy");
    local Enemies = workspace:FindFirstChild("Enemies");

    if type(Attribute) == "string" and Enemies then
        return Enemies:FindFirstChild(Attribute, true);
    end;

    return nil;
end;

local function stopEntry(p224) -- Line: 694
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if p224.Follow then
        p224.Follow:Disconnect();
    end;

    if p224.Track then
        p224.Track:Stop(0.2);
    end;

    if p224.Drip then
        p224.Drip.Enabled = false;
        game.Debris:AddItem(p224.Drip, 1.5);
    end;

    if p224.Glow then
        local Glow = p224.Glow;
        TweenService:Create(Glow, GameSpeed.TweenInfo(0.3), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(Glow, 0.5);
    end;
end;

function v3.GloomHoistChanged(p225, p226) -- Line: 712
    -- upvalues: stopEntry (copy), FX (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret (copy), TweenService (copy), RunService (copy)
    p225.GloomHoistFX = p225.GloomHoistFX or {};
    local Attribute = p226:GetAttribute("HoistedBy");
    local Enemies = workspace:FindFirstChild("Enemies");
    local v227;

    if type(Attribute) == "string" and Enemies then
        v227 = Enemies:FindFirstChild(Attribute, true);
    else
        v227 = nil;
    end;

    local v228 = p225.GloomHoistFX[p226];

    if v228 and v228.Holder ~= v227 then
        p225.GloomHoistFX[p226] = nil;
        stopEntry(v228);
        v228 = nil;
    end;

    if not v227 or v228 then
        return;
    end;

    local HumanoidRootPart = p226:FindFirstChild("HumanoidRootPart");
    local HookBelly = v227:FindFirstChild("HookBelly", true);
    local HumanoidRootPart2 = v227:FindFirstChild("HumanoidRootPart");

    if not (HumanoidRootPart and (HookBelly and HumanoidRootPart2)) then
        return;
    end;

    local v229 = {
        Holder = v227
    };
    local u230 = p226:FindFirstChildOfClass("Humanoid");

    if u230 then
        u230 = u230:FindFirstChildOfClass("Animator");
    end;

    local Murk = FX:FindFirstChild("Murk");

    if Murk then
        Murk = Murk:FindFirstChild("HeldAnim");
    end;

    if u230 and Murk then
        local success, result = pcall(function() -- Line: 735
            -- upvalues: u230 (copy), Murk (copy)
            return u230:LoadAnimation(Murk);
        end);

        if success and result then
            result.Priority = Enum.AnimationPriority.Action4;
            result.Looped = true;
            result:Play(0.15);
            result:AdjustSpeed(GameSpeed.Rate and GameSpeed.Rate(1) or 1);
            v229.Track = result;
        end;
    end;

    v229.Drip = fire("Drip", HookBelly, {
        Rate = 2.7
    });
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Brightness = 0;
    PointLight.Range = 6;
    PointLight.Shadows = false;
    PointLight.Parent = HumanoidRootPart;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.4), {
        Brightness = 0.6
    }):Play();
    v229.Glow = PointLight;
    local u231 = 0;
    v229.Follow = RunService.RenderStepped:Connect(function(p232) -- Line: 756
        -- upvalues: HumanoidRootPart (copy), HookBelly (copy), HumanoidRootPart2 (copy), u231 (ref)
        if not (HumanoidRootPart.Parent and (HookBelly.Parent and HumanoidRootPart2.Parent)) then
            return;
        end;

        local WorldPosition = HookBelly.WorldPosition;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v233 = workspace_CurrentCamera and ((workspace_CurrentCamera.CFrame.Position - WorldPosition) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

        if v233.Magnitude < 0.01 then
            v233 = -HumanoidRootPart2.CFrame.LookVector * Vector3.new(1, 0, 1);
        end;

        local Unit = v233.Unit;
        local v234 = WorldPosition - Vector3.new(0, 1.9, 0) + Unit * 0.6;
        local CFrame_lookAt_ret = CFrame.lookAt(v234, v234 + Unit);
        u231 = math.min(1, u231 + p232 / 0.25);
        HumanoidRootPart.CFrame = u231 >= 1 and CFrame_lookAt_ret and CFrame_lookAt_ret or HumanoidRootPart.CFrame:Lerp(CFrame_lookAt_ret, u231);
    end);
    p225.GloomHoistFX[p226] = v229;
end;

local function dropMark(p235) -- Line: 775
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if p235.Pulse then
        p235.Pulse:Disconnect();
    end;

    local Gui = p235.Gui;
    local v236;

    if Gui then
        v236 = Gui:FindFirstChild("Mark");
    else
        v236 = Gui;
    end;

    if v236 then
        TweenService:Create(v236, GameSpeed.TweenInfo(0.25), {
            ImageTransparency = 1
        }):Play();
    end;

    if Gui then
        game.Debris:AddItem(Gui, GameSpeed.Time(0.3));
    end;
end;

function v3.GloomSeenChanged(p237, p238) -- Line: 789
    -- upvalues: FX (copy), RunService (copy), GameSpeed (copy), dropMark (copy)
    p237.GloomMarks = p237.GloomMarks or {};
    local Attribute = p238:GetAttribute("GloomSeen");
    local v239 = p237.GloomMarks[p238];

    if not Attribute or v239 then
        if not Attribute and v239 then
            p237.GloomMarks[p238] = nil;
            dropMark(v239);
        end;

        return;
    end;

    local Gloom = FX:FindFirstChild("Gloom");

    if Gloom then
        Gloom = Gloom:FindFirstChild("EyeMark");
    end;

    local Head = p238:FindFirstChild("Head");

    if not (Gloom and Head) then
        return;
    end;

    local v240 = Gloom:Clone();
    v240.Adornee = Head;
    v240.Parent = Head;
    local Mark = v240:FindFirstChild("Mark");
    local os_clock_ret = os.clock();
    local v245 = {
        Gui = v240,
        Pulse = RunService.Heartbeat:Connect(function() -- Line: 805
            -- upvalues: Mark (copy), os_clock_ret (copy), GameSpeed (ref)
            if not (Mark and Mark.Parent) then
                return;
            end;

            local v241 = os.clock() - os_clock_ret;
            local v242 = v241 / GameSpeed.Time(0.25);
            local math_clamp_ret = math.clamp(v242, 0, 1);
            local v243 = GameSpeed.Time(1);
            local v244 = v241 * 9 / math.max(v243, 0.01);
            Mark.ImageTransparency = 1 - math_clamp_ret * (1 - (math.sin(v244) * 0.12 + 0.12));
        end)
    };
    p237.GloomMarks[p238] = v245;
end;

function v3.GloomWatchHero(u246, u247) -- Line: 821
    -- upvalues: dropMark (copy), stopEntry (copy)
    u246.GloomWatchedHeroes = u246.GloomWatchedHeroes or {};

    if u246.GloomWatchedHeroes[u247] then
        return;
    end;

    u246.GloomWatchedHeroes[u247] = true;
    u247:GetAttributeChangedSignal("HoistedBy"):Connect(function() -- Line: 827
        -- upvalues: u246 (copy), u247 (copy)
        u246:GloomHoistChanged(u247);
    end);

    if u247:GetAttribute("HoistedBy") then
        u246:GloomHoistChanged(u247);
    end;

    u247:GetAttributeChangedSignal("GloomSeen"):Connect(function() -- Line: 833
        -- upvalues: u246 (copy), u247 (copy)
        u246:GloomSeenChanged(u247);
    end);

    if u247:GetAttribute("GloomSeen") then
        u246:GloomSeenChanged(u247);
    end;

    local v248 = u247:FindFirstChildOfClass("Humanoid");

    if v248 then
        v248.Died:Connect(function() -- Line: 841
            -- upvalues: u246 (copy), u247 (copy), dropMark (ref)
            local v249 = u246.GloomMarks and u246.GloomMarks[u247];

            if v249 then
                u246.GloomMarks[u247] = nil;
                dropMark(v249);
            end;
        end);
    end;

    u247.AncestryChanged:Connect(function() -- Line: 849
        -- upvalues: u247 (copy), u246 (copy), stopEntry (ref), dropMark (ref)
        if not u247.Parent then
            u246.GloomWatchedHeroes[u247] = nil;
            local v250 = u246.GloomHoistFX and u246.GloomHoistFX[u247];

            if v250 then
                u246.GloomHoistFX[u247] = nil;
                stopEntry(v250);
            end;

            local v251 = u246.GloomMarks and u246.GloomMarks[u247];

            if v251 then
                u246.GloomMarks[u247] = nil;
                dropMark(v251);
            end;
        end;
    end);
end;

function v3.GloomWatch(u252) -- Line: 866
    -- upvalues: Players (copy)
    task.spawn(function() -- Line: 867
        -- upvalues: u252 (copy)
        local Players2 = workspace:WaitForChild("Players", 30);

        if Players2 then
            Players2.ChildAdded:Connect(function(p253) -- Line: 870
                -- upvalues: u252 (ref)
                if p253:IsA("Model") then
                    u252:GloomWatchHero(p253);
                end;
            end);

            for _, child in ipairs(Players2:GetChildren()) do
                if child:IsA("Model") then
                    u252:GloomWatchHero(child);
                end;
            end;
        end;
    end);
    Players.PlayerAdded:Connect(function(p254) -- Line: 882, Name: hookPlayer
        -- upvalues: u252 (copy)
        p254.CharacterAdded:Connect(function(p255) -- Line: 883
            -- upvalues: u252 (ref)
            u252:GloomWatchHero(p255);
        end);

        if p254.Character then
            u252:GloomWatchHero(p254.Character);
        end;
    end);

    for _, v in ipairs(Players:GetPlayers()) do
        v.CharacterAdded:Connect(function(p256) -- Line: 883
            -- upvalues: u252 (copy)
            u252:GloomWatchHero(p256);
        end);

        if v.Character then
            u252:GloomWatchHero(v.Character);
        end;
    end;
end;

return v3;
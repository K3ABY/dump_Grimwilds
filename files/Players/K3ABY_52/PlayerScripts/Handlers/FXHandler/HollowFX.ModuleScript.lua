-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(26, 64, 54);
local Color3_fromRGB_ret2 = Color3.fromRGB(78, 162, 138);
local v1 = {
    SkillHooks = {}
};

local function kit(p2) -- Line: 20
    -- upvalues: FX (copy)
    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild(p2);
    end;

    return Hollow;
end;

local function ignoreFolder() -- Line: 25
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function heartbeat(p3) -- Line: 29
    local v4 = p3 % 1;
    local math_exp_ret = math.exp(-((v4 - 0.05) / 0.06) ^ 2);
    local v5 = math.exp(-((v4 - 0.3) / 0.07) ^ 2) * 0.7;

    return math.max(math_exp_ret, v5);
end;

local function animate(u6, u7, u8) -- Line: 34
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u9 = GameSpeed.Clock();
    local u10 = nil;
    u10 = RunService.Heartbeat:Connect(function() -- Line: 37
        -- upvalues: GameSpeed (ref), u9 (copy), u6 (copy), u7 (copy), u10 (ref), u8 (copy)
        local v11 = (GameSpeed.Clock() - u9) / u6;
        local math_clamp_ret = math.clamp(v11, 0, 1);
        local v12 = u7(math_clamp_ret);

        if math_clamp_ret >= 1 or v12 == false then
            u10:Disconnect();

            if u8 then
                u8();
            end;
        end;
    end);

    return u10;
end;

local function bareCopy(p13) -- Line: 50
    -- upvalues: FX (copy)
    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild(p13);
    end;

    if not Hollow then
        return nil;
    end;

    local v14 = Hollow:Clone();
    v14.Anchored = true;
    v14.CanCollide = false;
    v14.CanQuery = false;
    v14.CanTouch = false;

    return v14;
end;

function v1.HollowGround(p15, p16, p17) -- Line: 63
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local table_clone_ret = table.clone(p17 or {});

    for _, v in { "Enemies", "Players", "IgnoreFolder" } do
        local v18 = workspace:FindFirstChild(v);

        if v18 then
            table.insert(table_clone_ret, v18);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
    local v19 = workspace:Raycast(p16 + Vector3.new(0, 2, 0), Vector3.new(0, -14, 0), RaycastParams_new_ret);

    return v19 and v19.Position or p16 - Vector3.new(0, 3, 0);
end;

function v1.LureEntry(p20, p21) -- Line: 78
    -- upvalues: FX (copy)
    p20.Lures = p20.Lures or {};
    local v22 = p20.Lures[p21];

    if v22 then
        return v22;
    end;

    local LureBulb = p21:FindFirstChild("LureBulb");
    local v23;

    if LureBulb then
        v23 = LureBulb:FindFirstChild("LureGlow");
    else
        v23 = LureBulb;
    end;

    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild("LureLight");
    end;

    local Hollow2 = FX:FindFirstChild("Hollow");

    if Hollow2 then
        Hollow2 = Hollow2:FindFirstChild("LureIdle");
    end;

    if not (LureBulb and (v23 and (Hollow and Hollow2))) then
        return nil;
    end;

    local v24 = Hollow:Clone();
    v24.Parent = LureBulb;
    local v25 = Hollow2:Clone();
    v25.Enabled = true;
    v25.Parent = v23;
    local v26 = {};

    for _, child in ipairs(p21:GetChildren()) do
        if child:IsA("BasePart") and (child.Name:find("^LureBulb") and child.Material == Enum.Material.Neon) then
            table.insert(v26, {
                Part = child,
                Color = child.Color
            });
        end;
    end;

    local v27 = {
        Lit = true,
        Boost = 0,
        Hold = 0,
        Model = p21,
        Bulb = LureBulb,
        Glow = v23,
        Light = v24,
        Idle = v25,
        Neon = v26
    };
    p20.Lures[p21] = v27;

    return v27;
end;

function v1.LureNeon(p28, p29, p30) -- Line: 106
    for _, v in ipairs(p29.Neon) do
        if v.Part.Parent then
            v.Part.Material = p30 and Enum.Material.Neon or Enum.Material.SmoothPlastic;
            v.Part.Color = p30 and v.Color or v.Color:Lerp(Color3.fromRGB(40, 48, 46), 0.75);
        end;
    end;
end;

function v1.LureSet(u31, p32, u33, u34) -- Line: 115
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u35 = u31:LureEntry(p32);

    if not u35 then
        return;
    end;

    u35.Token = (u35.Token or 0) + 1;
    local Token = u35.Token;

    local function settle() -- Line: 122
        -- upvalues: u35 (copy), Token (copy), u33 (copy), u31 (copy)
        if u35.Token ~= Token then
            return;
        end;

        u35.Lit = u33;
        u35.Flicker = nil;
        u35.Idle.Enabled = u33;
        u31:LureNeon(u35, u33);

        if not u33 then
            u35.Light.Brightness = 0;
        end;
    end;

    if u34 and u34 > 0 then
        u35.Flicker = true;
        local u36 = -1;

        local function u39(p37) -- Line: 137
            -- upvalues: u35 (copy), Token (copy), u34 (copy), u36 (ref), u33 (copy), u31 (copy)
            if u35.Token ~= Token then
                return false;
            end;

            local math_floor_ret = math.floor(p37 * u34 * 22);

            if math_floor_ret ~= u36 then
                u36 = math_floor_ret;
                local v38 = math.random() > (u33 and 0.25 or 0.35 + p37 * 0.5);
                u35.Light.Brightness = v38 and (0.8 * (u33 and 1 or 1 - p37) or 0) or 0;
                u31:LureNeon(u35, v38);
            end;
        end;

        local u40 = GameSpeed.Clock();
        local u41 = nil;
        u41 = RunService.Heartbeat:Connect(function() -- Line: 37
            -- upvalues: GameSpeed (ref), u40 (copy), u34 (copy), u39 (copy), u41 (ref), settle (copy)
            local v42 = (GameSpeed.Clock() - u40) / u34;
            local math_clamp_ret = math.clamp(v42, 0, 1);
            local v43 = u39(math_clamp_ret);

            if math_clamp_ret >= 1 or v43 == false then
                u41:Disconnect();

                if settle then
                    settle();
                end;
            end;
        end);

        return;
    end;

    if u35.Token ~= Token then
        return;
    end;

    u35.Lit = u33;
    u35.Flicker = nil;
    u35.Idle.Enabled = u33;
    u31:LureNeon(u35, u33);

    if not u33 then
        u35.Light.Brightness = 0;
    end;
end;

function v1.LureBoost(p44, p45, p46, u47, u48, u49) -- Line: 154
    -- upvalues: GameSpeed (copy)
    local u50 = p44:LureEntry(p45);

    if not u50 then
        return;
    end;

    GameSpeed.Delay(p46, function() -- Line: 159
        -- upvalues: u50 (copy), u47 (copy), GameSpeed (ref), u48 (copy), u49 (copy)
        u50.Boost = u47;
        u50.BoostStart = GameSpeed.Clock();
        u50.BoostHold = u48;
        u50.BoostFall = u49;
    end);
end;

function v1.LureThread(p51, p52, p53) -- Line: 167
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local v54 = p51:LureEntry(p52);

    if p53 then
        p53 = p53:FindFirstChild("Head");
    end;

    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild("LureThread");
    end;

    if not (v54 and (p53 and Hollow)) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "LureThreadTip";
    Attachment.Parent = p53;
    local u55 = Hollow:Clone();
    u55.Attachment0 = v54.Glow;
    u55.Attachment1 = Attachment;
    u55.Parent = v54.Bulb;

    local function u58(p56) -- Line: 181
        -- upvalues: u55 (copy)
        local v57 = p56 < 0.15 and 1 - p56 / 0.15 or math.max(0, (p56 - 0.55) / 0.45);
        u55.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, (math.min(1, 0.4 + v57))),
            NumberSequenceKeypoint.new(0.1, v57),
            NumberSequenceKeypoint.new(0.9, v57),
            NumberSequenceKeypoint.new(1, (math.min(1, 0.4 + v57)))
        });
    end;

    local function u59() -- Line: 189
        -- upvalues: u55 (copy), Attachment (copy)
        u55:Destroy();
        Attachment:Destroy();
    end;

    local u60 = GameSpeed.Clock();
    local u61 = nil;
    local u62 = 0.65;
    u61 = RunService.Heartbeat:Connect(function() -- Line: 37
        -- upvalues: GameSpeed (ref), u60 (copy), u62 (copy), u58 (copy), u61 (ref), u59 (copy)
        local v63 = (GameSpeed.Clock() - u60) / u62;
        local math_clamp_ret = math.clamp(v63, 0, 1);
        local v64 = u58(math_clamp_ret);

        if math_clamp_ret >= 1 or v64 == false then
            u61:Disconnect();

            if u59 then
                u59();
            end;
        end;
    end);
end;

function v1.HollowTrail(p65, p66, p67, p68, p69, p70, u71) -- Line: 195
    -- upvalues: FX (copy), GameSpeed (copy)
    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild(p67);
    end;

    if not (p66 and Hollow) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = p68;
    Attachment.Parent = p66;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = p69;
    Attachment2.Parent = p66;
    local u72 = Hollow:Clone();
    u72.Attachment0 = Attachment;
    u72.Attachment1 = Attachment2;
    u72.Parent = p66;
    GameSpeed.Delay(p70, function() -- Line: 210
        -- upvalues: u72 (copy), GameSpeed (ref), u71 (copy), Attachment (copy), Attachment2 (copy)
        u72.Enabled = true;
        GameSpeed.Delay(u71, function() -- Line: 212
            -- upvalues: u72 (ref), GameSpeed (ref), Attachment (ref), Attachment2 (ref)
            u72.Enabled = false;
            GameSpeed.Delay(0.5, function() -- Line: 214
                -- upvalues: u72 (ref), Attachment (ref), Attachment2 (ref)
                u72:Destroy();
                Attachment:Destroy();
                Attachment2:Destroy();
            end);
        end);
    end);
end;

function v1.LuredMarker(u73, u74, p75) -- Line: 223
    -- upvalues: FX (copy), TweenService (copy), GameSpeed (copy), RunService (copy)
    u73.Markers = u73.Markers or {};
    local v76 = u73.Markers[u74];

    if not p75 then
        if v76 then
            u73.Markers[u74] = nil;
            v76.Connection:Disconnect();
            local Part = v76.Part;
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Part.Position;
            Attachment.Parent = workspace.Terrain;
            local Orbit = Part:FindFirstChild("Orbit");

            if Orbit then
                local v77 = Orbit:Clone();
                v77.Shape = Enum.ParticleEmitterShape.Box;
                v77.Acceleration = Vector3.new(0, -9, 0);
                v77.Speed = NumberRange.new(1, 2.5);
                v77.SpreadAngle = Vector2.new(180, 180);
                v77.Parent = Attachment;
                v77:Emit(9);
            end;

            game.Debris:AddItem(Attachment, 2);
            TweenService:Create(Part, GameSpeed.TweenInfo(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = Vector3.new(0, 0, 0),
                Transparency = 1
            }):Play();
            game.Debris:AddItem(Part, 0.3);
        end;

        return;
    end;

    if v76 then
        return;
    end;

    local Hollow = FX:FindFirstChild("Hollow");
    local v78 = Hollow and Hollow:FindFirstChild("LuredMarker");
    local Head = u74:FindFirstChild("Head");

    if not (v78 and Head) then
        return;
    end;

    local u79 = v78:Clone();
    u79.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u80 = {
        Part = u79,
        Head = Head,
        Start = os.clock()
    };
    u73.Markers[u74] = u80;
    u79.Size = Vector3.new(0, 0, 0);
    local v81 = GameSpeed.TweenInfo(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    local v82 = {};
    local Hollow2 = FX:FindFirstChild("Hollow");

    if Hollow2 then
        Hollow2 = Hollow2:FindFirstChild("LuredMarker");
    end;

    v82.Size = Hollow2.Size;
    TweenService:Create(u79, v81, v82):Play();
    u80.Connection = RunService.RenderStepped:Connect(function() -- Line: 241
        -- upvalues: Head (copy), u79 (ref), u80 (copy), u73 (copy), u74 (copy)
        if not (Head.Parent and u79.Parent) then
            u80.Connection:Disconnect();
            u79:Destroy();
            u73.Markers[u74] = nil;

            return;
        end;

        local v83 = os.clock() - u80.Start;
        local CFrame_new = CFrame.new;
        local Position = Head.Position;
        local v84 = math.sin(v83 * 1.7) * 0.08;
        local v85 = math.sin(v83 * 3.1) * 0.12 + 1.25;
        u79.CFrame = CFrame_new(Position + Vector3.new(v84, v85, 0));
    end);
end;

function v1.GroundCrack(p86, u87, u88, u89, u90, u91, u92) -- Line: 274
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild("GroundCrack");
    end;

    if not Hollow then
        return;
    end;

    local Vector3_new_ret = Vector3.new(u88.X - u87.X, 0, u88.Z - u87.Z);

    if Vector3_new_ret.Magnitude < 0.5 then
        return;
    end;

    local u93 = Vector3_new_ret.Unit:Cross(Vector3.new(0, 1, 0));
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = workspace.Terrain;
    Attachment.WorldCFrame = CFrame.fromMatrix(u87, u93, Vector3.new(0, 1, 0));
    Attachment2.WorldCFrame = CFrame.fromMatrix(u87, u93, Vector3.new(0, 1, 0));
    local u94 = Hollow:Clone();
    u94.Attachment0 = Attachment;
    u94.Attachment1 = Attachment2;
    u94.Transparency = NumberSequence.new(1);
    u94.Parent = workspace.Terrain;
    local Hollow2 = FX:FindFirstChild("Hollow");

    if Hollow2 then
        Hollow2 = Hollow2:FindFirstChild("Delver2");
    end;

    if Hollow2 then
        Hollow2 = Hollow2:FindFirstChild("RootSeam");
    end;

    local u95, u96, u97;

    if Hollow2 then
        u95 = Instance.new("Attachment");
        u95.Parent = workspace.Terrain;
        u96 = Instance.new("Attachment");
        u96.Parent = workspace.Terrain;
        u95.WorldCFrame = CFrame.fromMatrix(u87 + Vector3.new(0, 0.04, 0), u93, Vector3.new(0, 1, 0));
        u96.WorldCFrame = CFrame.fromMatrix(u87 + Vector3.new(0, 0.04, 0), u93, Vector3.new(0, 1, 0));
        u97 = Hollow2:Clone();
        u97.Attachment0 = u95;
        u97.Attachment1 = u96;
        u97.Enabled = false;
        u97.Parent = workspace.Terrain;
    else
        u95 = nil;
        u96 = nil;
        u97 = nil;
    end;

    GameSpeed.Delay(u89, function() -- Line: 313
        -- upvalues: u94 (copy), u97 (ref), u90 (copy), Attachment2 (copy), u87 (copy), u88 (copy), u93 (copy), u96 (ref), GameSpeed (ref), RunService (ref), u91 (copy), u89 (copy), u92 (copy), Attachment (copy), u95 (ref)
        u94.Transparency = NumberSequence.new(0);

        if u97 then
            u97.Enabled = true;
        end;

        local u98 = u90;

        local function u102(p99) -- Line: 318
            -- upvalues: Attachment2 (ref), u87 (ref), u88 (ref), u93 (ref), u96 (ref), u97 (ref), GameSpeed (ref)
            local v100 = 1 - (1 - p99) ^ 2;
            Attachment2.WorldCFrame = CFrame.fromMatrix(u87:Lerp(u88, v100), u93, Vector3.new(0, 1, 0));

            if u96 then
                u96.WorldCFrame = CFrame.fromMatrix(u87:Lerp(u88, v100) + Vector3.new(0, 0.04, 0), u93, Vector3.new(0, 1, 0));
                local v101 = GameSpeed.Clock() * 40;
                u97.Brightness = math.sin(v101) * 0.4 + 2;
            end;
        end;

        local u103 = GameSpeed.Clock();
        local u104 = nil;
        local u105 = nil;
        u104 = RunService.Heartbeat:Connect(function() -- Line: 37
            -- upvalues: GameSpeed (ref), u103 (copy), u98 (copy), u102 (copy), u104 (ref), u105 (copy)
            local v106 = (GameSpeed.Clock() - u103) / u98;
            local math_clamp_ret = math.clamp(v106, 0, 1);
            local v107 = u102(math_clamp_ret);

            if math_clamp_ret >= 1 or v107 == false then
                u104:Disconnect();

                if u105 then
                    u105();
                end;
            end;
        end);
        GameSpeed.Delay(u91 - u89, function() -- Line: 326
            -- upvalues: u92 (ref), u94 (ref), u97 (ref), Attachment (ref), Attachment2 (ref), u95 (ref), u96 (ref), GameSpeed (ref), RunService (ref)
            local u108 = u92;

            local function u110(p109) -- Line: 327
                -- upvalues: u94 (ref), u97 (ref)
                u94.Transparency = NumberSequence.new(p109);

                if u97 then
                    u97.Brightness = 2 * (1 - p109);
                end;
            end;

            local function u111() -- Line: 332
                -- upvalues: u94 (ref), Attachment (ref), Attachment2 (ref), u97 (ref), u95 (ref), u96 (ref)
                u94:Destroy();
                Attachment:Destroy();
                Attachment2:Destroy();

                if u97 then
                    u97:Destroy();
                    u95:Destroy();
                    u96:Destroy();
                end;
            end;

            local u112 = GameSpeed.Clock();
            local u113 = nil;
            u113 = RunService.Heartbeat:Connect(function() -- Line: 37
                -- upvalues: GameSpeed (ref), u112 (copy), u108 (copy), u110 (copy), u113 (ref), u111 (copy)
                local v114 = (GameSpeed.Clock() - u112) / u108;
                local math_clamp_ret = math.clamp(v114, 0, 1);
                local v115 = u110(math_clamp_ret);

                if math_clamp_ret >= 1 or v115 == false then
                    u113:Disconnect();

                    if u111 then
                        u111();
                    end;
                end;
            end);
        end);
    end);
end;

function v1.BurstRoots(p116, p117, u118) -- Line: 346
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local v119;

    if p117 then
        v119 = p117:FindFirstChild("HumanoidRootPart");
    else
        v119 = p117;
    end;

    if not v119 then
        return;
    end;

    local v120 = p116:HollowGround(v119.Position, { p117 });
    local v121 = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);
    local CFrame_lookAt_ret = CFrame.lookAt(v120, v120 + (v121.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v121).Unit);
    local u122 = {};

    for _, v in ipairs({ "BurstDirt", "BurstRootBark", "BurstRootVein" }) do
        local Hollow = FX:FindFirstChild("Hollow");
        local v123 = Hollow and Hollow:FindFirstChild(v);
        local v124;

        if v123 then
            v124 = v123:Clone();
            v124.Anchored = true;
            v124.CanCollide = false;
            v124.CanQuery = false;
            v124.CanTouch = false;
        else
            v124 = nil;
        end;

        if v124 then
            local v125 = (v124:GetAttribute("Offset") or Vector3.new(0, 0, 0)) * u118;
            v124.Size = v124.Size * u118;
            v124.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            table.insert(u122, {
                Part = v124,
                Offset = v125,
                Sinks = v ~= "BurstDirt"
            });
        end;
    end;

    local u126 = 4.4 * u118;

    local function place(p127, p128) -- Line: 368
        -- upvalues: u122 (copy), u126 (copy), u118 (copy), CFrame_lookAt_ret (copy)
        for _, v in ipairs(u122) do
            v.Part.CFrame = CFrame_lookAt_ret * CFrame.new(v.Offset - Vector3.new(0, v.Sinks and u126 * (1 - p127) + u126 * p128 or 0.6 * u118 * p128, 0));
        end;
    end;

    place(0, 0);

    local function u130(p129) -- Line: 375
        -- upvalues: place (copy)
        place(1 - (1 - p129) ^ 3, 0);
    end;

    local function u139() -- Line: 377
        -- upvalues: GameSpeed (ref), place (copy), u122 (copy), RunService (ref)
        GameSpeed.Delay(0.6, function() -- Line: 378
            -- upvalues: place (ref), u122 (ref), GameSpeed (ref), RunService (ref)
            local function u132(p131) -- Line: 379
                -- upvalues: place (ref)
                place(1, p131 * p131);
            end;

            local function u133() -- Line: 381
                -- upvalues: u122 (ref)
                for _, v in ipairs(u122) do
                    v.Part:Destroy();
                end;
            end;

            local u134 = GameSpeed.Clock();
            local u135 = nil;
            local u136 = 0.35;
            u135 = RunService.Heartbeat:Connect(function() -- Line: 37
                -- upvalues: GameSpeed (ref), u134 (copy), u136 (copy), u132 (copy), u135 (ref), u133 (copy)
                local v137 = (GameSpeed.Clock() - u134) / u136;
                local math_clamp_ret = math.clamp(v137, 0, 1);
                local v138 = u132(math_clamp_ret);

                if math_clamp_ret >= 1 or v138 == false then
                    u135:Disconnect();

                    if u133 then
                        u133();
                    end;
                end;
            end);
        end);
    end;

    local u140 = GameSpeed.Clock();
    local u141 = nil;
    local u142 = 0.12;
    u141 = RunService.Heartbeat:Connect(function() -- Line: 37
        -- upvalues: GameSpeed (ref), u140 (copy), u142 (copy), u130 (copy), u141 (ref), u139 (copy)
        local v143 = (GameSpeed.Clock() - u140) / u142;
        local math_clamp_ret = math.clamp(v143, 0, 1);
        local v144 = u130(math_clamp_ret);

        if math_clamp_ret >= 1 or v144 == false then
            u141:Disconnect();

            if u139 then
                u139();
            end;
        end;
    end);
end;

local u145 = {
    DelverGear_HCap = 1,
    DelverGear_TCap = 0.6
};

function v1.CocoonBase(p146, p147) -- Line: 394
    local HumanoidRootPart = p147:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return nil;
    end;

    local v148 = p146:HollowGround(HumanoidRootPart.Position, { p147 });
    local v149 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);

    return CFrame.lookAt(v148, v148 + (v149.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v149).Unit) * CFrame.new(0, 0, -1.05) * CFrame.Angles(0, 3.141592653589793, 0);
end;

function v1.CocoonForm(u150, u151, p152) -- Line: 407
    -- upvalues: GameSpeed (copy), FX (copy), RunService (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    u150.Cocoons = u150.Cocoons or {};

    if u150.Cocoons[u151] then
        return;
    end;

    local v153 = u150:CocoonBase(u151);

    if not v153 then
        return;
    end;

    local HumanoidRootPart = u151:FindFirstChild("HumanoidRootPart");
    local u154 = {
        Scale = 1,
        Model = u151,
        Base = v153,
        Parts = {},
        Start = GameSpeed.Clock(),
        Grow = p152
    };
    local v155;

    if HumanoidRootPart then
        v155 = HumanoidRootPart.CFrame;
    else
        v155 = HumanoidRootPart;
    end;

    u154.RootAt = v155;

    for _, v in ipairs({ "CocoonCore", "CocoonBase", "CocoonTop" }) do
        local Hollow = FX:FindFirstChild("Hollow");

        if Hollow then
            Hollow = Hollow:FindFirstChild(v);
        end;

        local v156;

        if Hollow then
            v156 = Hollow:Clone();
            v156.Anchored = true;
            v156.CanCollide = false;
            v156.CanQuery = false;
            v156.CanTouch = false;
        else
            v156 = nil;
        end;

        if v156 then
            u154.Parts[v] = {
                Part = v156,
                Offset = (v156:GetAttribute("Offset") or Vector3.new(0, 0, 0)) * 1.15,
                Size = v156.Size * 1.15
            };
            v156.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        end;
    end;

    local CocoonCore = u154.Parts.CocoonCore;

    if CocoonCore then
        local Hollow = FX:FindFirstChild("Hollow");

        if Hollow then
            Hollow = Hollow:FindFirstChild("LureLight");
        end;

        local v157 = Hollow:Clone();
        v157.Range = 14;
        v157.Parent = CocoonCore.Part;
        u154.Light = v157;
    end;

    local v158 = u154.Parts.CocoonTop or CocoonCore;
    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild("DelverSpore");
    end;

    if v158 and Hollow then
        local v159 = Hollow:Clone();
        v159.Name = "CocoonSeep";
        v159.Rate = 1.2;
        v159.Shape = Enum.ParticleEmitterShape.Box;
        v159.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
        v159.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
        v159.Enabled = true;
        v159.Parent = v158.Part;
        u154.Seep = v159;
        u154.LastBeat = 0;
    end;

    u150.Cocoons[u151] = u154;

    local function u161(p160) -- Line: 447
        -- upvalues: u154 (copy)
        u154.Scale = p160;

        for _, v in pairs(u154.Parts) do
            v.Part.Size = v.Size * math.max(0.05, p160);
            v.Part.CFrame = u154.Base * CFrame.new(v.Offset * Vector3.new(1, p160, 1) * math.max(0.05, p160 ^ 0.35));
        end;
    end;

    u161(p152 and 0.02 or 1);
    u154.Connection = RunService.Heartbeat:Connect(function() -- Line: 455
        -- upvalues: u151 (copy), u150 (copy), GameSpeed (ref), u154 (copy), HumanoidRootPart (copy), u161 (copy), CocoonCore (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
        if not u151.Parent then
            u150:CocoonEnd(u151, false);

            return;
        end;

        local v162 = GameSpeed.Clock() - u154.Start;
        local v163 = false;

        if HumanoidRootPart and (HumanoidRootPart.Parent and u154.RootAt) then
            local CFrame2 = HumanoidRootPart.CFrame;

            if (CFrame2.Position - u154.RootAt.Position).Magnitude > 0.02 or CFrame2.LookVector:Dot(u154.RootAt.LookVector) < 0.9999 then
                u154.RootAt = CFrame2;
                u154.Base = u150:CocoonBase(u151) or u154.Base;
                v163 = true;
            end;
        end;

        if v163 and not u154.Grow then
            u161(u154.Scale);
        end;

        if u154.Grow then
            local v164 = (v162 - GameSpeed.Time(1)) / GameSpeed.Time(0.4);
            local math_clamp_ret = math.clamp(v164, 0, 1);
            u161(math_clamp_ret < 1 and ((1 - (1 - math_clamp_ret) ^ 3) * 0.98 + 0.02 or 1) or 1);

            if math_clamp_ret >= 1 then
                u154.Grow = false;
            end;
        end;

        local v165 = v162 % 1;
        local math_exp_ret = math.exp(-((v165 - 0.05) / 0.06) ^ 2);
        local v166 = math.exp(-((v165 - 0.3) / 0.07) ^ 2) * 0.7;
        local math_max_ret = math.max(math_exp_ret, v166);

        if u154.Seep and not u154.Grow then
            if math_max_ret > 0.8 and u154.LastBeat <= 0.8 then
                u154.Seep:Emit(2);
            end;

            u154.LastBeat = math_max_ret;
        end;

        if CocoonCore then
            CocoonCore.Part.Color = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, math_max_ret);
        end;

        if u154.Light then
            u154.Light.Brightness = 0.6 + 1.2 * math_max_ret;
        end;
    end);
end;

function v1.CocoonEnd(p167, p168, p169) -- Line: 496
    -- upvalues: TweenService (copy), GameSpeed (copy), RunService (copy), FX (copy)
    local v170 = p167.Cocoons and p167.Cocoons[p168];

    if not v170 then
        return;
    end;

    p167.Cocoons[p168] = nil;
    v170.Connection:Disconnect();
    local CocoonTop = v170.Parts.CocoonTop;
    local CocoonCore = v170.Parts.CocoonCore;
    local CocoonBase = v170.Parts.CocoonBase;
    local v171 = v170.Base * CFrame.new(0, 2.9899999999999998, 0);

    if v170.Seep then
        v170.Seep.Enabled = false;
        v170.Seep.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        game.Debris:AddItem(v170.Seep, 5);
    end;

    if CocoonTop then
        CocoonTop.Part:Destroy();
    end;

    if v170.Light then
        v170.Light.Brightness = p169 and 4 or 0;
        TweenService:Create(v170.Light, GameSpeed.TweenInfo(0.6), {
            Brightness = 0
        }):Play();
    end;

    if CocoonCore then
        if not p169 then
            CocoonCore.Part.Material = Enum.Material.SmoothPlastic;
            CocoonCore.Part.Color = Color3.fromRGB(24, 30, 28);
        end;

        TweenService:Create(CocoonCore.Part, GameSpeed.TweenInfo(p169 and 0.3 or 0.5), {
            Transparency = 1
        }):Play();
        game.Debris:AddItem(CocoonCore.Part, 1);
    end;

    if CocoonBase then
        local CFrame2 = CocoonBase.Part.CFrame;

        local function u173(p172) -- Line: 529
            -- upvalues: CocoonBase (copy), CFrame2 (copy)
            CocoonBase.Part.CFrame = CFrame2 - Vector3.new(0, 3.2 * p172 * p172, 0);
            CocoonBase.Part.Transparency = math.max(0, (p172 - 0.5) * 2);
        end;

        local function u174() -- Line: 532
            -- upvalues: CocoonBase (copy)
            CocoonBase.Part:Destroy();
        end;

        local u175 = GameSpeed.Clock();
        local u176 = nil;
        local u177 = 0.9;
        u176 = RunService.Heartbeat:Connect(function() -- Line: 37
            -- upvalues: GameSpeed (ref), u175 (copy), u177 (copy), u173 (copy), u176 (ref), u174 (copy)
            local v178 = (GameSpeed.Clock() - u175) / u177;
            local math_clamp_ret = math.clamp(v178, 0, 1);
            local v179 = u173(math_clamp_ret);

            if math_clamp_ret >= 1 or v179 == false then
                u176:Disconnect();

                if u174 then
                    u174();
                end;
            end;
        end);
    end;

    local v180 = { "CocoonShardA", "CocoonShardB", "CocoonShardC" };
    local u181 = {};

    for i = 1, 12 do
        local v182 = v180[(i - 1) % 3 + 1];
        local Hollow = FX:FindFirstChild("Hollow");

        if Hollow then
            Hollow = Hollow:FindFirstChild(v182);
        end;

        local v183;

        if Hollow then
            v183 = Hollow:Clone();
            v183.Anchored = true;
            v183.CanCollide = false;
            v183.CanQuery = false;
            v183.CanTouch = false;
        else
            v183 = nil;
        end;

        local v184;

        if v183 then
            local v185 = math.random() * 3.141592653589793 * 2;
            local math_cos_ret = math.cos(v185);
            local math_sin_ret = math.sin(v185);
            local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
            local CFrame_new = CFrame.new;
            local v186 = math.random() * 1.2;
            v183.CFrame = v171 * CFrame_new(Vector3_new_ret * 1.2 + Vector3.new(0, v186, 0)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);

            if not p169 then
                v183.Color = v183.Color:Lerp(Color3.fromRGB(30, 26, 22), 0.4);
            end;

            v183.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local v187 = {
                Part = v183,
                Start = v183.CFrame
            };
            local v188 = Vector3_new_ret * (6 + math.random() * 6);
            local v189 = 9 + math.random() * 7;
            v187.Velocity = v188 + Vector3.new(0, v189, 0);
            local v190 = math.random() - 0.5;
            local v191 = math.random() - 0.5;
            local v192 = math.random() - 0.5;
            v187.Spin = Vector3.new(v190, v191, v192) * 14;
            table.insert(u181, v187);
            v184 = i;
        else
            v184 = i;
        end;
    end;

    local function u196(p193) -- Line: 551
        -- upvalues: u181 (copy)
        local v194 = p193 * 1.1;

        for _, v in ipairs(u181) do
            local v195 = v.Velocity * v194 + Vector3.new(0, -32 * v194 * v194, 0);
            v.Part.CFrame = (v.Start + v195) * CFrame.Angles(v.Spin.X * v194, v.Spin.Y * v194, v.Spin.Z * v194);
            v.Part.Transparency = math.max(0, (p193 - 0.6) / 0.4);
        end;
    end;

    local function u197() -- Line: 558
        -- upvalues: u181 (copy)
        for _, v in ipairs(u181) do
            v.Part:Destroy();
        end;
    end;

    local u198 = GameSpeed.Clock();
    local u199 = nil;
    local u200 = 1.1;
    u199 = RunService.Heartbeat:Connect(function() -- Line: 37
        -- upvalues: GameSpeed (ref), u198 (copy), u200 (copy), u196 (copy), u199 (ref), u197 (copy)
        local v201 = (GameSpeed.Clock() - u198) / u200;
        local math_clamp_ret = math.clamp(v201, 0, 1);
        local v202 = u196(math_clamp_ret);

        if math_clamp_ret >= 1 or v202 == false then
            u199:Disconnect();

            if u197 then
                u197();
            end;
        end;
    end);
end;

function v1.HollowWatchEnemy(u203, u204) -- Line: 565
    -- upvalues: FX (copy), u145 (copy)
    if not u204:IsA("Model") then
        return;
    end;

    task.defer(function() -- Line: 569
        -- upvalues: u204 (copy), u203 (copy), FX (ref), u145 (ref)
        if u204:FindFirstChild("LureBulb") then
            u203:LureEntry(u204);
        end;

        local Head = u204:FindFirstChild("Head");

        if u204:FindFirstChild("DelverGear_HRoot") and not u204:FindFirstChild("DelverSpore", true) then
            local Hollow = FX:FindFirstChild("Hollow");

            if Hollow then
                Hollow = Hollow:FindFirstChild("DelverSpore");
            end;

            for i, v in pairs(u145) do
                local v205 = u204:FindFirstChild(i);

                if Hollow and v205 then
                    local v206 = Hollow:Clone();
                    v206.Rate = v206.Rate * v;
                    v206.Enabled = true;
                    v206.Parent = v205;
                end;
            end;
        elseif u204:FindFirstChild("HeadRoots_Root") and (Head and not Head:FindFirstChild("DelverSpore", true)) then
            local Hollow = FX:FindFirstChild("Hollow");

            if Hollow then
                Hollow = Hollow:FindFirstChild("DelverSpore");
            end;

            local v207 = Head:FindFirstChild("SporeAttachment") or Head:FindFirstChild("HairAttachment");

            if Hollow and v207 then
                local v208 = Hollow:Clone();
                v208.Enabled = true;
                v208.Parent = v207;
            end;
        end;

        local function cocoonChanged() -- Line: 594
            -- upvalues: u204 (ref), u203 (ref)
            if u204:GetAttribute("Cocooned") then
                u203:CocoonForm(u204, true);

                return;
            end;

            local Attribute = u204:GetAttribute("Health");
            u203:CocoonEnd(u204, Attribute == nil and true or Attribute > 0);
        end;

        u204:GetAttributeChangedSignal("Cocooned"):Connect(cocoonChanged);

        if u204:GetAttribute("Cocooned") then
            u203:CocoonForm(u204, false);
        end;
    end);
end;

function v1.HollowWatchHero(u209, u210) -- Line: 609
    if not u210:IsA("Model") then
        return;
    end;

    u210:GetAttributeChangedSignal("Lured"):Connect(function() -- Line: 613, Name: changed
        -- upvalues: u209 (copy), u210 (copy)
        u209:LuredMarker(u210, u210:GetAttribute("Lured") == true);
    end);

    if u210:GetAttribute("Lured") then
        u209:LuredMarker(u210, u210:GetAttribute("Lured") == true);
    end;
end;

function v1.HollowWatch(u211) -- Line: 622
    -- upvalues: RunService (copy), GameSpeed (copy)
    task.spawn(function() -- Line: 623
        -- upvalues: u211 (copy)
        local Enemies = workspace:WaitForChild("Enemies");
        Enemies.ChildAdded:Connect(function(p212) -- Line: 625
            -- upvalues: u211 (ref)
            u211:HollowWatchEnemy(p212);
        end);

        for _, child in ipairs(Enemies:GetChildren()) do
            u211:HollowWatchEnemy(child);
        end;
    end);
    task.spawn(function() -- Line: 632
        -- upvalues: u211 (copy)
        local Players = workspace:WaitForChild("Players");
        Players.ChildAdded:Connect(function(p213) -- Line: 634
            -- upvalues: u211 (ref)
            u211:HollowWatchHero(p213);
        end);

        for _, child in ipairs(Players:GetChildren()) do
            u211:HollowWatchHero(child);
        end;
    end);
    RunService.Heartbeat:Connect(function() -- Line: 641
        -- upvalues: u211 (copy), GameSpeed (ref)
        if not u211.Lures then
            return;
        end;

        local os_clock_ret = os.clock();

        for i, v in pairs(u211.Lures) do
            if i.Parent then
                if v.Lit and not v.Flicker then
                    local v214;

                    if v.Boost > 0 and v.BoostStart then
                        local v215 = GameSpeed.Clock() - v.BoostStart;
                        local v216 = GameSpeed.Time(v.BoostHold);
                        local v217 = GameSpeed.Time(v.BoostFall);
                        v214 = v215 < v216 and v.Boost or v.Boost * math.max(0, 1 - (v215 - v216) / v217);

                        if v216 + v217 < v215 then
                            v.Boost = 0;
                        end;
                    else
                        v214 = 0;
                    end;

                    v.Light.Brightness = (math.sin(os_clock_ret * 3.14) * 0.15 + 0.85) * 0.8 + v214;
                    v.Light.Range = v214 * 2 + 10;
                end;
            else
                u211.Lures[i] = nil;
            end;
        end;
    end);
end;

function v1.SkillHooks.LurecrawlerLure(u218, u219, u220) -- Line: 666
    -- upvalues: GameSpeed (copy)
    local v221 = u218:LureEntry(u219);

    if v221 and not v221.Lit then
        u218:LureSet(u219, true, 0.25);
    end;

    u218:LureBoost(u219, 0.3, 1, 0.55, 0.01);
    u218:LureBoost(u219, 0.85, 3.2, 0.15, 0.6);
    GameSpeed.Delay(0.86, function() -- Line: 673
        -- upvalues: u218 (copy), u219 (copy), u220 (copy)
        u218:LureThread(u219, u220);
    end);
end;

function v1.SkillHooks.LurecrawlerDrop(p222, p223) -- Line: 678
    p222:HollowTrail(p223:FindFirstChild("LureBulb"), "LureTrail", Vector3.new(0, 0.16, 0), Vector3.new(0, -0.16, 0), 0.38, 0.42);
end;

function v1.SkillHooks.LurecrawlerSnuff(p224, p225) -- Line: 683
    p224:LureSet(p225, false, 0.22);
end;

function v1.SkillHooks.LurecrawlerHurt(u226, u227, p228, p229) -- Line: 687
    -- upvalues: GameSpeed (copy)
    local v230 = u226:LureEntry(u227);

    if not v230 then
        return;
    end;

    if p229 == "Death" then
        GameSpeed.Delay(0.4, function() -- Line: 693
            -- upvalues: u226 (copy), u227 (copy)
            u226:LureSet(u227, false, 0.65);
        end);

        return;
    end;

    if v230.Lit then
        u226:LureSet(u227, true, 0.2);
    end;
end;

local function delverKit(p231) -- Line: 704
    -- upvalues: FX (copy)
    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild("Delver2");
    end;

    if Hollow then
        Hollow = Hollow:FindFirstChild(p231);
    end;

    return Hollow;
end;

local AnimationData = require(game.ReplicatedStorage.Data.AnimationData);

local function clipClock(p232, u233, p234) -- Line: 711
    -- upvalues: GameSpeed (copy), AnimationData (copy)
    local u235 = GameSpeed.Clock();
    local u236;

    if p232 then
        u236 = p232:FindFirstChild("Animations");
    else
        u236 = p232;
    end;

    if u236 then
        u236 = u236:FindFirstChild(u233);
    end;

    if u236 then
        u236 = u236.AnimationId;
    end;

    if not u236 and (p234 and AnimationData[p234]) then
        u236 = "rbxassetid://" .. tostring(AnimationData[p234]);
    end;

    local v237;

    if p232 then
        v237 = p232:FindFirstChildOfClass("Humanoid");
    else
        v237 = p232;
    end;

    if v237 then
        v237 = v237:FindFirstChildOfClass("Animator");
    end;

    if p232 then
        p232 = p232:FindFirstChildOfClass("AnimationController");
    end;

    if v237 then
        p232 = v237;
    elseif p232 then
        p232 = p232:FindFirstChildOfClass("Animator");
    end;

    local u238 = p232;
    local u239 = {
        Frame = 1,
        Clock = u235
    };

    return function() -- Line: 724
        -- upvalues: GameSpeed (ref), u236 (ref), u238 (ref), u239 (copy), u233 (copy), u235 (copy)
        local v240 = GameSpeed.Clock();

        if u236 and (u238 and not u239.Track) then
            local v241 = nil;

            for _, v in ipairs(u238:GetPlayingAnimationTracks()) do
                if v.Animation and (v.Animation.AnimationId == u236 or v.Animation.Name == u233) and (not v241 or v.TimePosition < v241.TimePosition) then
                    v241 = v;
                end;
            end;

            u239.Track = v241;
        end;

        local Track = u239.Track;

        if Track and (Track.IsPlaying and Track.Length > 0) then
            u239.Frame = math.max(u239.Frame, 1 + Track.TimePosition * 60);
            u239.Clock = v240;

            return u239.Frame;
        end;

        if not (u236 and (u238 and (not Track and v240 - u235 < 0.75))) then
            return u239.Frame + (v240 - u239.Clock) * 60;
        end;

        u239.Clock = v240;

        return 1;
    end;
end;

local function frameScheduler(u242, u243) -- Line: 749
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u244 = {};
    local u245 = nil;
    local u246 = GameSpeed.Clock();

    return function(p247, p248) -- Line: 753
        -- upvalues: u244 (copy), u245 (ref), RunService (ref), u242 (copy), u243 (copy), GameSpeed (ref), u246 (copy)
        table.insert(u244, {
            Frame = p247,
            Fn = p248
        });
        table.sort(u244, function(p249, p250) -- Line: 755
            return p249.Frame < p250.Frame;
        end);

        if not u245 then
            u245 = RunService.Heartbeat:Connect(function() -- Line: 757
                -- upvalues: u242 (ref), u244 (ref), u243 (ref), GameSpeed (ref), u246 (ref), u245 (ref)
                local v251 = u242();

                while u244[1] and u244[1].Frame <= v251 do
                    local table_remove_ret = table.remove(u244, 1);
                    task.spawn(function() -- Line: 761
                        -- upvalues: table_remove_ret (copy), u243 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[HollowFX] " .. u243, result);
                        end;
                    end);
                end;

                if not u244[1] or GameSpeed.Clock() - u246 > 10 then
                    u245:Disconnect();
                end;
            end);
        end;
    end;
end;

function v1.DelverBurst(p252, p253, p254, p255) -- Line: 776
    -- upvalues: FX (copy)
    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild("Delver2");
    end;

    if Hollow then
        Hollow = Hollow:FindFirstChild(p253);
    end;

    if not Hollow then
        return nil;
    end;

    local v256 = Hollow:Clone();
    v256.Parent = workspace.Terrain;
    v256.WorldPosition = p254;

    for _, descendant in ipairs(v256:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v257 = descendant:GetAttribute("Count") or 0;

            if v257 > 0 then
                descendant:Emit(v257);
            end;
        end;
    end;

    game.Debris:AddItem(v256, p255 or 2.5);

    return v256;
end;

function v1.DelverCrack(p258, p259, p260) -- Line: 796
    -- upvalues: FX (copy), GameSpeed (copy), TweenService (copy)
    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild("Delver2");
    end;

    if Hollow then
        Hollow = Hollow:FindFirstChild("Crack");
    end;

    if not Hollow then
        return;
    end;

    local v261 = Hollow:Clone();
    local v262 = p260 or 1;
    v261.Size = Vector3.new(Hollow.Size.X * v262, Hollow.Size.Y, Hollow.Size.Z * v262);
    v261.CFrame = CFrame.new(p259 + Vector3.new(0, 0.03, 0)) * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0);
    v261.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local Decal = v261:FindFirstChild("Decal");
    GameSpeed.Delay(0.7, function() -- Line: 807
        -- upvalues: Decal (copy), TweenService (ref), GameSpeed (ref)
        if Decal then
            TweenService:Create(Decal, GameSpeed.TweenInfo(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Transparency = 1
            }):Play();
        end;
    end);
    game.Debris:AddItem(v261, 2.2);
end;

function v1.DelverGround(p263, p264, p265) -- Line: 815
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local table_clone_ret = table.clone(p265 or {});

    for _, v in { "Enemies", "Players", "IgnoreFolder" } do
        local v266 = workspace:FindFirstChild(v);

        if v266 then
            table.insert(table_clone_ret, v266);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
    local v267 = workspace:Raycast(p264 + Vector3.new(0, 3, 0), Vector3.new(0, -12, 0), RaycastParams_new_ret);

    return v267 and v267.Position or nil;
end;

function v1.SkillHooks.DelverPickSwing(u268, u269, p270) -- Line: 830
    -- upvalues: FX (copy), clipClock (copy), GameSpeed (copy), RunService (copy)
    local RightGrip = u269:FindFirstChild("RightGrip");
    local u271;

    if RightGrip then
        u271 = RightGrip:FindFirstChild("PickTip");
    else
        u271 = RightGrip;
    end;

    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild("Delver2");
    end;

    if Hollow then
        Hollow = Hollow:FindFirstChild("PickArc");
    end;

    if not (u271 and Hollow) then
        return;
    end;

    local PickSocket = RightGrip:FindFirstChild("PickSocket");

    if not PickSocket then
        PickSocket = Instance.new("Attachment");
        PickSocket.Name = "PickSocket";
        PickSocket.Position = Vector3.new(0, -0.2, -1.95);
        PickSocket.Parent = RightGrip;
    end;

    local u272 = Hollow:Clone();
    u272.Attachment0 = u271;
    u272.Attachment1 = PickSocket;
    u272.Parent = RightGrip;
    local u273 = clipClock(u269, "PickSwing", "DelverPickSwing");
    local u274 = {};
    local u275 = nil;
    local u276 = GameSpeed.Clock();
    local u277 = "DelverPickSwing";

    local function v283(p278, p279) -- Line: 753
        -- upvalues: u274 (copy), u275 (ref), RunService (ref), u273 (copy), u277 (copy), GameSpeed (ref), u276 (copy)
        table.insert(u274, {
            Frame = p278,
            Fn = p279
        });
        table.sort(u274, function(p280, p281) -- Line: 755
            return p280.Frame < p281.Frame;
        end);

        if not u275 then
            u275 = RunService.Heartbeat:Connect(function() -- Line: 757
                -- upvalues: u273 (ref), u274 (ref), u277 (ref), GameSpeed (ref), u276 (ref), u275 (ref)
                local v282 = u273();

                while u274[1] and u274[1].Frame <= v282 do
                    local table_remove_ret = table.remove(u274, 1);
                    task.spawn(function() -- Line: 761
                        -- upvalues: table_remove_ret (copy), u277 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[HollowFX] " .. u277, result);
                        end;
                    end);
                end;

                if not u274[1] or GameSpeed.Clock() - u276 > 10 then
                    u275:Disconnect();
                end;
            end);
        end;
    end;

    v283(29, function() -- Line: 849
        -- upvalues: u272 (copy)
        u272.Enabled = true;
    end);
    v283(40, function() -- Line: 852
        -- upvalues: u272 (copy)
        u272.Enabled = false;
        game.Debris:AddItem(u272, 0.6);
    end);
    v283(38, function() -- Line: 856
        -- upvalues: u268 (copy), u271 (copy), u269 (copy)
        local v284 = u268:DelverGround(u271.WorldPosition, { u269 }) or u268:HollowGround(u271.WorldPosition, { u269 });
        u268:DelverBurst("Bite", v284 + Vector3.new(0, 1.95, 0), 2.2);
        u268:DelverCrack(v284, 1);

        if u268.CameraShake then
            u268:CameraShake(0.14, 0.18);
        end;
    end);
    v283(64, function() -- Line: 864
        -- upvalues: u268 (copy), u271 (copy), u269 (copy)
        local v285 = u268:DelverGround(u271.WorldPosition, { u269 });

        if v285 then
            u268:DelverBurst("Pop", v285 + Vector3.new(0, 0.3, 0), 1.6);
        end;
    end);
end;

function v1.SkillHooks.DelverPinPry(u286, p287, u288, p289) -- Line: 872
    -- upvalues: clipClock (copy), GameSpeed (copy), RunService (copy), TweenService (copy)
    local RightGrip = p287:FindFirstChild("RightGrip");

    if RightGrip then
        RightGrip = RightGrip:FindFirstChild("PickTip");
    end;

    local u290;

    if u288 then
        u290 = u288:FindFirstChild("HumanoidRootPart");
    else
        u290 = u288;
    end;

    if p289 ~= "Pin" then
        if p289 == "Pry" and u290 then
            local u291 = clipClock(p287, "PinPry", "DelverPinPry");
            local u292 = {};
            local u293 = nil;
            local u294 = GameSpeed.Clock();
            local u295 = "DelverPinPry";
            (function(p296, p297) -- Line: 753
                -- upvalues: u292 (copy), u293 (ref), RunService (ref), u291 (copy), u295 (copy), GameSpeed (ref), u294 (copy)
                table.insert(u292, {
                    Frame = p296,
                    Fn = p297
                });
                table.sort(u292, function(p298, p299) -- Line: 755
                    return p298.Frame < p299.Frame;
                end);

                if not u293 then
                    u293 = RunService.Heartbeat:Connect(function() -- Line: 757
                        -- upvalues: u291 (ref), u292 (ref), u295 (ref), GameSpeed (ref), u294 (ref), u293 (ref)
                        local v300 = u291();

                        while u292[1] and u292[1].Frame <= v300 do
                            local table_remove_ret = table.remove(u292, 1);
                            task.spawn(function() -- Line: 761
                                -- upvalues: table_remove_ret (copy), u295 (ref)
                                local success, result = pcall(table_remove_ret.Fn);

                                if not success then
                                    warn("[HollowFX] " .. u295, result);
                                end;
                            end);
                        end;

                        if not u292[1] or GameSpeed.Clock() - u294 > 10 then
                            u293:Disconnect();
                        end;
                    end);
                end;
            end)(76, function() -- Line: 886
                -- upvalues: u286 (copy), u290 (copy), u288 (copy), TweenService (ref), GameSpeed (ref)
                local v301 = u286:DelverGround(u290.Position, { u288 }) or u286:HollowGround(u290.Position, { u288 });
                local v302 = u286:DelverBurst("Pry", v301 + Vector3.new(0, 0.4, 0), 2.2);

                if v302 then
                    v302 = v302:FindFirstChild("Glow");
                end;

                if v302 then
                    v302.Brightness = 3;
                    TweenService:Create(v302, GameSpeed.TweenInfo(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();
                end;

                u286:DelverCrack(v301, 0.8);

                if u286.CameraShake then
                    u286:CameraShake(0.16, 0.22);
                end;
            end);
        end;

        return;
    end;

    local u303 = clipClock(p287, "PinPry", "DelverPinPry");
    local u304 = {};
    local u305 = nil;
    local u306 = GameSpeed.Clock();
    local u307 = "DelverPinPry";
    (function(p308, p309) -- Line: 753
        -- upvalues: u304 (copy), u305 (ref), RunService (ref), u303 (copy), u307 (copy), GameSpeed (ref), u306 (copy)
        table.insert(u304, {
            Frame = p308,
            Fn = p309
        });
        table.sort(u304, function(p310, p311) -- Line: 755
            return p310.Frame < p311.Frame;
        end);

        if not u305 then
            u305 = RunService.Heartbeat:Connect(function() -- Line: 757
                -- upvalues: u303 (ref), u304 (ref), u307 (ref), GameSpeed (ref), u306 (ref), u305 (ref)
                local v312 = u303();

                while u304[1] and u304[1].Frame <= v312 do
                    local table_remove_ret = table.remove(u304, 1);
                    task.spawn(function() -- Line: 761
                        -- upvalues: table_remove_ret (copy), u307 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[HollowFX] " .. u307, result);
                        end;
                    end);
                end;

                if not u304[1] or GameSpeed.Clock() - u306 > 10 then
                    u305:Disconnect();
                end;
            end);
        end;
    end)(41.980000000000004, function() -- Line: 878
        -- upvalues: RightGrip (copy), u290 (copy), u286 (copy)
        local v313 = RightGrip and RightGrip.WorldPosition or u290 and u290.Position;

        if v313 then
            u286:DelverBurst("Pin", v313, 2);
        end;
    end);
end;

function v1.SkillHooks.DelverGraveDirt(u314, u315, u316, p317) -- Line: 902
    -- upvalues: clipClock (copy), GameSpeed (copy), RunService (copy), FX (copy)
    local u318 = u315:FindFirstChild("Left Arm");

    if p317 ~= "Scoop" then
        if p317 == "Throw" then
            if u316 then
                u316 = u316:FindFirstChild("Head");
            end;

            local Hollow = FX:FindFirstChild("Hollow");
            local u319 = Hollow and Hollow:FindFirstChild("Delver2");

            if u319 then
                u319 = u319:FindFirstChild("Clump");
            end;

            if not (u318 and (u316 and u319)) then
                return;
            end;

            local u320 = false;
            local u321 = clipClock(u315, "GraveDirt", "DelverGraveDirt");
            local u322 = {};
            local u323 = nil;
            local u324 = GameSpeed.Clock();
            local u325 = "DelverGraveDirt";
            (function(p326, p327) -- Line: 753
                -- upvalues: u322 (copy), u323 (ref), RunService (ref), u321 (copy), u325 (copy), GameSpeed (ref), u324 (copy)
                table.insert(u322, {
                    Frame = p326,
                    Fn = p327
                });
                table.sort(u322, function(p328, p329) -- Line: 755
                    return p328.Frame < p329.Frame;
                end);

                if not u323 then
                    u323 = RunService.Heartbeat:Connect(function() -- Line: 757
                        -- upvalues: u321 (ref), u322 (ref), u325 (ref), GameSpeed (ref), u324 (ref), u323 (ref)
                        local v330 = u321();

                        while u322[1] and u322[1].Frame <= v330 do
                            local table_remove_ret = table.remove(u322, 1);
                            task.spawn(function() -- Line: 761
                                -- upvalues: table_remove_ret (copy), u325 (ref)
                                local success, result = pcall(table_remove_ret.Fn);

                                if not success then
                                    warn("[HollowFX] " .. u325, result);
                                end;
                            end);
                        end;

                        if not u322[1] or GameSpeed.Clock() - u324 > 10 then
                            u323:Disconnect();
                        end;
                    end);
                end;
            end)(40, function() -- Line: 921
                -- upvalues: u320 (ref)
                u320 = true;
            end);
            local v331 = GameSpeed.Clock();

            while not u320 and GameSpeed.Clock() - v331 < 0.6 do
                task.wait();
            end;

            local Position = (u318.CFrame * CFrame.new(0, -1, 0)).Position;
            local u332 = u319:Clone();
            u332.CFrame = CFrame.new(Position);
            u332.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local Trail = u332:FindFirstChild("Trail");

            if Trail then
                for _, child in ipairs(Trail:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = true;
                    end;
                end;
            end;

            local function u335(p333) -- Line: 941
                -- upvalues: u316 (copy), Position (copy), u332 (copy), u319 (copy)
                local v334 = Position:Lerp(u316.Parent and u316.Position or Position, p333) + Vector3.new(0, 6.4 * p333 * (1 - p333), 0);
                u332.CFrame = CFrame.new(v334) * CFrame.Angles(p333 * 9, p333 * 5, 0);
                u332.Size = u319.Size * (1 - 0.25 * p333);
            end;

            local function u336() -- Line: 946
                -- upvalues: Trail (copy), u332 (copy), u316 (copy), u314 (copy)
                if Trail then
                    for _, child in ipairs(Trail:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = false;
                        end;
                    end;
                end;

                u332.Transparency = 1;
                game.Debris:AddItem(u332, 0.8);

                if u316.Parent then
                    u314:DelverBurst("Blind", u316.Position + Vector3.new(0, 0.1, 0), 2.2);
                end;
            end;

            local u337 = GameSpeed.Clock();
            local u338 = nil;
            local u339 = 0.28;
            u338 = RunService.Heartbeat:Connect(function() -- Line: 37
                -- upvalues: GameSpeed (ref), u337 (copy), u339 (copy), u335 (copy), u338 (ref), u336 (copy)
                local v340 = (GameSpeed.Clock() - u337) / u339;
                local math_clamp_ret = math.clamp(v340, 0, 1);
                local v341 = u335(math_clamp_ret);

                if math_clamp_ret >= 1 or v341 == false then
                    u338:Disconnect();

                    if u336 then
                        u336();
                    end;
                end;
            end);
        end;

        return;
    end;

    local u342 = clipClock(u315, "GraveDirt", "DelverGraveDirt");
    local u343 = {};
    local u344 = nil;
    local u345 = GameSpeed.Clock();
    local u346 = "DelverGraveDirt";
    (function(p347, p348) -- Line: 753
        -- upvalues: u343 (copy), u344 (ref), RunService (ref), u342 (copy), u346 (copy), GameSpeed (ref), u345 (copy)
        table.insert(u343, {
            Frame = p347,
            Fn = p348
        });
        table.sort(u343, function(p349, p350) -- Line: 755
            return p349.Frame < p350.Frame;
        end);

        if not u344 then
            u344 = RunService.Heartbeat:Connect(function() -- Line: 757
                -- upvalues: u342 (ref), u343 (ref), u346 (ref), GameSpeed (ref), u345 (ref), u344 (ref)
                local v351 = u342();

                while u343[1] and u343[1].Frame <= v351 do
                    local table_remove_ret = table.remove(u343, 1);
                    task.spawn(function() -- Line: 761
                        -- upvalues: table_remove_ret (copy), u346 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[HollowFX] " .. u346, result);
                        end;
                    end);
                end;

                if not u343[1] or GameSpeed.Clock() - u345 > 10 then
                    u344:Disconnect();
                end;
            end);
        end;
    end)(20.8, function() -- Line: 906
        -- upvalues: u318 (copy), u314 (copy), u315 (copy)
        local v352 = u318 and (u318.CFrame * CFrame.new(0, -1, 0)).Position;

        if v352 then
            v352 = u314:DelverGround(v352, { u315 });
        end;

        if v352 then
            u314:DelverBurst("Scoop", v352 + Vector3.new(0, 0.2, 0), 1.5);
        end;
    end);
end;

function v1.SkillHooks.DelverRootLash(p353, p354, p355, p356) -- Line: 963
    if p356 == "Slam" then
        local HumanoidRootPart = p354:FindFirstChild("HumanoidRootPart");
        local v357;

        if p355 then
            v357 = p355:FindFirstChild("HumanoidRootPart");
        else
            v357 = p355;
        end;

        if HumanoidRootPart and v357 then
            p353:GroundCrack(p353:HollowGround((HumanoidRootPart.CFrame * CFrame.new(-0.5, 0, -1.9)).Position, { p354 }) + Vector3.new(0, 0.06, 0), p353:HollowGround(v357.Position, { p355 }) + Vector3.new(0, 0.06, 0), 0.55, 0.38, 1.4, 0.45);
        end;
    elseif p356 == "Burst" then
        p353:BurstRoots(p355, 1);
        local v358;

        if p355 then
            v358 = p355:FindFirstChild("HumanoidRootPart");
        else
            v358 = p355;
        end;

        if v358 then
            v358 = p353:DelverGround(v358.Position, { p355 });
        end;

        if v358 then
            p353:DelverBurst("LashBurst", v358 + Vector3.new(0, 2.25, 0), 2.4);
            p353:DelverCrack(v358, 1.2);
        end;
    elseif p356 == "Splash" then
        p353:BurstRoots(p355, 0.8);
    end;
end;

function v1.SkillHooks.DelverRewoven(p359, p360) -- Line: 985
    -- upvalues: GameSpeed (copy)
    local v361 = p359.Cocoons and p359.Cocoons[p360];

    if v361 then
        v361.Start = GameSpeed.Clock();
        v361.Grow = true;
    end;
end;

function v1.SkillHooks.SiltGaffHook(u362, p363, u364) -- Line: 993
    -- upvalues: FX (copy), clipClock (copy), GameSpeed (copy), RunService (copy)
    local RightGrip = p363:FindFirstChild("RightGrip");
    local u365;

    if RightGrip then
        u365 = RightGrip:FindFirstChild("PickTip");
    else
        u365 = RightGrip;
    end;

    local Hollow = FX:FindFirstChild("Hollow");

    if Hollow then
        Hollow = Hollow:FindFirstChild("Delver2");
    end;

    if Hollow then
        Hollow = Hollow:FindFirstChild("PickArc");
    end;

    if not (u365 and Hollow) then
        return;
    end;

    local GaffSocket = RightGrip:FindFirstChild("GaffSocket");

    if not GaffSocket then
        GaffSocket = Instance.new("Attachment");
        GaffSocket.Name = "GaffSocket";
        GaffSocket.Position = Vector3.new(0, 0, -2.3);
        GaffSocket.Parent = RightGrip;
    end;

    local u366 = Hollow:Clone();
    u366.Attachment0 = u365;
    u366.Attachment1 = GaffSocket;
    u366.Parent = RightGrip;
    local u367 = clipClock(p363, "GaffHook", "SiltGaffHook");
    local u368 = {};
    local u369 = nil;
    local u370 = GameSpeed.Clock();
    local u371 = "SiltGaffHook";

    local function v377(p372, p373) -- Line: 753
        -- upvalues: u368 (copy), u369 (ref), RunService (ref), u367 (copy), u371 (copy), GameSpeed (ref), u370 (copy)
        table.insert(u368, {
            Frame = p372,
            Fn = p373
        });
        table.sort(u368, function(p374, p375) -- Line: 755
            return p374.Frame < p375.Frame;
        end);

        if not u369 then
            u369 = RunService.Heartbeat:Connect(function() -- Line: 757
                -- upvalues: u367 (ref), u368 (ref), u371 (ref), GameSpeed (ref), u370 (ref), u369 (ref)
                local v376 = u367();

                while u368[1] and u368[1].Frame <= v376 do
                    local table_remove_ret = table.remove(u368, 1);
                    task.spawn(function() -- Line: 761
                        -- upvalues: table_remove_ret (copy), u371 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[HollowFX] " .. u371, result);
                        end;
                    end);
                end;

                if not u368[1] or GameSpeed.Clock() - u370 > 10 then
                    u369:Disconnect();
                end;
            end);
        end;
    end;

    v377(30, function() -- Line: 1012
        -- upvalues: u366 (copy)
        u366.Enabled = true;
    end);
    v377(40, function() -- Line: 1015
        -- upvalues: u366 (copy)
        u366.Enabled = false;
        game.Debris:AddItem(u366, 0.6);
    end);
    v377(38, function() -- Line: 1019
        -- upvalues: u362 (copy), u365 (copy)
        u362:DelverBurst("Pin", u365.WorldPosition, 2);

        if u362.CameraShake then
            u362:CameraShake(0.1, 0.14);
        end;
    end);
    v377(53, function() -- Line: 1025
        -- upvalues: u364 (copy), u362 (copy)
        local v378 = u364 and u364:FindFirstChild("HumanoidRootPart");

        if v378 then
            u362:DelverBurst("Pop", v378.Position - Vector3.new(0, 2.6, 0), 1.6);
        end;
    end);
end;

function v1.SkillHooks.SiltSpikeThrust(u379, p380, u381, p382) -- Line: 1033
    -- upvalues: clipClock (copy), GameSpeed (copy), RunService (copy), TweenService (copy)
    local RightGrip = p380:FindFirstChild("RightGrip");

    if RightGrip then
        RightGrip = RightGrip:FindFirstChild("PickTip");
    end;

    if u381 then
        u381 = u381:FindFirstChild("HumanoidRootPart");
    end;

    if p382 ~= "Pin" then
        if p382 == "Pry" and u381 then
            local u383 = clipClock(p380, "SpikeThrust", "SiltSpikeThrust");
            local u384 = {};
            local u385 = nil;
            local u386 = GameSpeed.Clock();
            local u387 = "SiltSpikeThrust";
            (function(p388, p389) -- Line: 753
                -- upvalues: u384 (copy), u385 (ref), RunService (ref), u383 (copy), u387 (copy), GameSpeed (ref), u386 (copy)
                table.insert(u384, {
                    Frame = p388,
                    Fn = p389
                });
                table.sort(u384, function(p390, p391) -- Line: 755
                    return p390.Frame < p391.Frame;
                end);

                if not u385 then
                    u385 = RunService.Heartbeat:Connect(function() -- Line: 757
                        -- upvalues: u383 (ref), u384 (ref), u387 (ref), GameSpeed (ref), u386 (ref), u385 (ref)
                        local v392 = u383();

                        while u384[1] and u384[1].Frame <= v392 do
                            local table_remove_ret = table.remove(u384, 1);
                            task.spawn(function() -- Line: 761
                                -- upvalues: table_remove_ret (copy), u387 (ref)
                                local success, result = pcall(table_remove_ret.Fn);

                                if not success then
                                    warn("[HollowFX] " .. u387, result);
                                end;
                            end);
                        end;

                        if not u384[1] or GameSpeed.Clock() - u386 > 10 then
                            u385:Disconnect();
                        end;
                    end);
                end;
            end)(75, function() -- Line: 1047
                -- upvalues: RightGrip (copy), u381 (copy), u379 (copy), TweenService (ref), GameSpeed (ref)
                local v393 = u379:DelverBurst("Pry", RightGrip and RightGrip.WorldPosition or u381.Position, 2.2);

                if v393 then
                    v393 = v393:FindFirstChild("Glow");
                end;

                if v393 then
                    v393.Brightness = 3;
                    TweenService:Create(v393, GameSpeed.TweenInfo(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();
                end;

                if u379.CameraShake then
                    u379:CameraShake(0.14, 0.2);
                end;
            end);
        end;

        return;
    end;

    local u394 = clipClock(p380, "SpikeThrust", "SiltSpikeThrust");
    local u395 = {};
    local u396 = nil;
    local u397 = GameSpeed.Clock();
    local u398 = "SiltSpikeThrust";
    (function(p399, p400) -- Line: 753
        -- upvalues: u395 (copy), u396 (ref), RunService (ref), u394 (copy), u398 (copy), GameSpeed (ref), u397 (copy)
        table.insert(u395, {
            Frame = p399,
            Fn = p400
        });
        table.sort(u395, function(p401, p402) -- Line: 755
            return p401.Frame < p402.Frame;
        end);

        if not u396 then
            u396 = RunService.Heartbeat:Connect(function() -- Line: 757
                -- upvalues: u394 (ref), u395 (ref), u398 (ref), GameSpeed (ref), u397 (ref), u396 (ref)
                local v403 = u394();

                while u395[1] and u395[1].Frame <= v403 do
                    local table_remove_ret = table.remove(u395, 1);
                    task.spawn(function() -- Line: 761
                        -- upvalues: table_remove_ret (copy), u398 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[HollowFX] " .. u398, result);
                        end;
                    end);
                end;

                if not u395[1] or GameSpeed.Clock() - u397 > 10 then
                    u396:Disconnect();
                end;
            end);
        end;
    end)(41, function() -- Line: 1039
        -- upvalues: RightGrip (copy), u381 (copy), u379 (copy)
        local v404 = RightGrip and RightGrip.WorldPosition or u381 and u381.Position;

        if v404 then
            u379:DelverBurst("Pin", v404, 2);
        end;
    end);
end;

return v1;
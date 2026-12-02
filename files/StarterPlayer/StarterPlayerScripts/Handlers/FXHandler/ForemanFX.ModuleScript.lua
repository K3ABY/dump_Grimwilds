-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(150, 236, 206);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 220, 140);
local Color3_fromRGB_ret3 = Color3.fromRGB(112, 82, 54);
local u1 = {
    Brace = Color3.fromRGB(236, 196, 140),
    Lamp = Color3.fromRGB(255, 226, 150),
    Shift = Color3.fromRGB(200, 226, 214)
};
local u2 = {
    Iron = { 0.285, 0.55 },
    Gold = { 0.288, 0.55 },
    Root = { 0.282, 0.56 }
};
local u3 = {
    SkillHooks = {}
};

local function kit(p4) -- Line: 26
    -- upvalues: FX (copy)
    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild(p4);
    end;

    return Foreman;
end;

local function sound(p5) -- Line: 31
    -- upvalues: FX (copy)
    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild("Sounds");
    end;

    if Foreman then
        Foreman = Foreman:FindFirstChild(p5);
    end;

    return Foreman;
end;

local function ignoreFolder() -- Line: 36
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function animate(u6, u7, u8) -- Line: 40
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u9 = GameSpeed.Clock();
    local u10 = nil;
    u10 = RunService.Heartbeat:Connect(function() -- Line: 43
        -- upvalues: u6 (copy), GameSpeed (ref), u9 (copy), u7 (copy), u10 (ref), u8 (copy)
        local v11;

        if u6 > 0 then
            local v12 = (GameSpeed.Clock() - u9) / u6;
            v11 = math.clamp(v12, 0, 1) or 1;
        else
            v11 = 1;
        end;

        local v13 = u7(v11);

        if v11 >= 1 or v13 == false then
            u10:Disconnect();

            if u8 then
                u8();
            end;
        end;
    end);

    return u10;
end;

local function bodyOf(p14) -- Line: 56
    if p14 then
        p14 = p14:FindFirstChild("Torso") or (p14:FindFirstChild("MainBody") or p14:FindFirstChild("HumanoidRootPart"));
    end;

    return p14;
end;

local function rootOf(p15) -- Line: 60
    if p15 then
        p15 = p15:FindFirstChild("HumanoidRootPart");
    end;

    return p15;
end;

local function scaleOf(u16) -- Line: 64
    local success, result = pcall(function() -- Line: 65
        -- upvalues: u16 (copy)
        return u16:GetScale();
    end);

    return success and result and result or 1;
end;

local function alive(...) -- Line: 71
    for _, v in ipairs({ ... }) do
        if not (v and v.Parent) then
            return false;
        end;
    end;

    return true;
end;

local function isBoss(p17) -- Line: 80
    local v18 = p17:IsA("Model") and (p17:GetAttribute("Name") == "The Rootbound Foreman" and true or p17.Name:find("^The Rootbound Foreman") ~= nil);

    return v18;
end;

local function bossChar() -- Line: 84
    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        local v19 = v:IsA("Model") and (v:GetAttribute("Name") == "The Rootbound Foreman" and true or v.Name:find("^The Rootbound Foreman") ~= nil);

        if v19 then
            return v;
        end;
    end;
end;

local function heroChars() -- Line: 93
    local Players = workspace:FindFirstChild("Players");
    local v20 = {};

    for _, v in ipairs(Players and Players:GetChildren() or {}) do
        if v:IsA("Model") then
            local v21;

            if v then
                v21 = v:FindFirstChild("HumanoidRootPart");
            else
                v21 = v;
            end;

            if v21 then
                table.insert(v20, v);
            end;
        end;
    end;

    return v20;
end;

local function bezier3(p22, p23, p24, p25, p26) -- Line: 104
    local v27 = 1 - p26;

    return p22 * v27 * v27 * v27 + p23 * 3 * v27 * v27 * p26 + p24 * 3 * v27 * p26 * p26 + p25 * p26 * p26 * p26;
end;

local function bezier2(p28, p29, p30, p31) -- Line: 109
    local v32 = 1 - p31;

    return p28 * v32 * v32 + p29 * 2 * v32 * p31 + p30 * p31 * p31;
end;

local function facing(p33) -- Line: 114
    return CFrame.lookAt(p33, p33 + workspace.CurrentCamera.CFrame.LookVector * -1);
end;

function u3.ForemanGround(p34, p35, p36) -- Line: 119
    if p34.HollowGround then
        return p34:HollowGround(p35, p36);
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p36 or {};
    local v37 = workspace:Raycast(p35 + Vector3.new(0, 2, 0), Vector3.new(0, -14, 0), RaycastParams_new_ret);

    return v37 and v37.Position or p35 - Vector3.new(0, 3, 0);
end;

function u3.ForemanFeet(p38, p39) -- Line: 130
    local v40;

    if p39 then
        v40 = p39:FindFirstChild("HumanoidRootPart");
    else
        v40 = p39;
    end;

    if v40 then
        return p38:ForemanGround(v40.Position, { p39 }) + Vector3.new(0, 0.08, 0);
    end;

    return nil;
end;

function u3.ForemanPlace(p41, p42, p43, p44, p45) -- Line: 138
    -- upvalues: FX (copy), GameSpeed (copy)
    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild(p42);
    end;

    if not Foreman then
        return nil;
    end;

    local v46 = Foreman:Clone();

    for _, descendant in ipairs(v46:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v47;

            if p44 and p44 ~= 1 then
                v47 = descendant;
                local v48 = {};

                for _, v in ipairs(descendant.Size.Keypoints) do
                    table.insert(v48, NumberSequenceKeypoint.new(v.Time, v.Value * p44, v.Envelope * p44));
                end;

                v47.Size = NumberSequence.new(v48);
                v47.Speed = NumberRange.new(v47.Speed.Min * p44, v47.Speed.Max * p44);
                v47.Acceleration = v47.Acceleration * p44;
            else
                v47 = descendant;
            end;

            if p45 then
                v47.Color = ColorSequence.new(p45);
            end;
        end;
    end;

    v46.Parent = workspace.Terrain;
    v46.WorldCFrame = p43;
    p41:TriggerEmitters(v46);
    game.Debris:AddItem(v46, GameSpeed.Time(v46:GetAttribute("Lifetime") or 2));

    return v46;
end;

function u3.ForemanSound(p49, p50, p51, p52) -- Line: 167
    -- upvalues: FX (copy)
    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild("Sounds");
    end;

    if Foreman then
        Foreman = Foreman:FindFirstChild(p50);
    end;

    if Foreman and p51 then
        p49:PlayOnBeat(Foreman, p51, p52 or 0);
    end;
end;

function u3.ForemanLater(p53, p54, p55) -- Line: 174
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(p54, p55);
end;

function u3.ForemanSlash(p56, p57, u58, p59) -- Line: 178
    -- upvalues: FX (copy), u2 (copy)
    local v60;

    if u58 then
        v60 = u58:FindFirstChild("Torso") or (u58:FindFirstChild("MainBody") or u58:FindFirstChild("HumanoidRootPart"));
    else
        v60 = u58;
    end;

    local v61 = "Slash" .. p57;
    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild(v61);
    end;

    if not (v60 and Foreman) then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v62 = u2[p57];
    local success, result = pcall(function() -- Line: 65
        -- upvalues: u58 (copy)
        return u58:GetScale();
    end);
    local v63 = success and result and result or 1;
    local Slash = Foreman:FindFirstChild("Slash");
    local v64 = (Slash and (Slash.Size.Keypoints[1].Value or 4.2) or 4.2) * 2 * v63;
    local v65 = Slash and Slash.ZOffset or 0;
    local v66 = (p56:ForemanHitPoint(u58, p59) or v60.Position) + workspace_CurrentCamera.CFrame.LookVector * -1.2;
    local Magnitude = (workspace_CurrentCamera.CFrame.Position - v66).Magnitude;
    local v67 = Magnitude / math.max(Magnitude - v65, 1);
    local v68 = v66 + workspace_CurrentCamera.CFrame.RightVector * (0.5 - v62[1]) * v64 + workspace_CurrentCamera.CFrame.UpVector * (v62[2] - 0.5) * v64;
    p56:ForemanPlace("Slash" .. p57, CFrame.lookAt(v68, v68 + workspace.CurrentCamera.CFrame.LookVector * -1), v63 / v67);
end;

function u3.ForemanHitPoint(p69, p70, p71) -- Line: 197
    if p70 then
        p70 = p70:FindFirstChild("Torso") or (p70:FindFirstChild("MainBody") or p70:FindFirstChild("HumanoidRootPart"));
    end;

    if not p70 then
        return nil;
    end;

    if p71 then
        p71 = p71:FindFirstChild("HumanoidRootPart");
    end;

    if p71 then
        p71 = (p71.Position - p70.Position) * Vector3.new(1, 0, 1);
    end;

    return p70.Position + (p71 and (p71.Magnitude > 0.1 and p71.Unit) or workspace.CurrentCamera.CFrame.LookVector * -1) * 1;
end;

function u3.ForemanDome(u72, u73, p74, u75, p76) -- Line: 208
    -- upvalues: Color3_fromRGB_ret2 (copy), GameSpeed (copy), RunService (copy)
    local v77;

    if u73 then
        v77 = u73:FindFirstChild("HumanoidRootPart");
    else
        v77 = u73;
    end;

    if not v77 then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u73 (copy)
        return u73:GetScale();
    end);
    local u78 = success and result and result or 1;
    local Part = Instance.new("Part");
    Part.Name = "ForemanBraceDome";
    Part.Shape = Enum.PartType.Ball;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.ForceField;
    Part.Color = p76 or Color3_fromRGB_ret2;
    Part.Size = Vector3.new(7.5, 7.5, 7.5) * u78;
    Part.Transparency = 1;
    Part.CFrame = CFrame.new(v77.Position + Vector3.new(0, 0.6 * u78, 0));
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    u72:ForemanLater(p74, function() -- Line: 228
        -- upvalues: Part (copy), u78 (copy), GameSpeed (ref), RunService (ref), u72 (copy), u75 (copy)
        local function u80(p79) -- Line: 229
            -- upvalues: Part (ref), u78 (ref)
            Part.Transparency = 1 - 0.75 * p79;
            Part.Size = Vector3.new(1, 1, 1) * (6 + 1.5 * p79) * u78;
        end;

        local u81 = GameSpeed.Clock();
        local u82 = nil;
        local u83 = 0.12;
        local u84 = nil;
        u82 = RunService.Heartbeat:Connect(function() -- Line: 43
            -- upvalues: u83 (copy), GameSpeed (ref), u81 (copy), u80 (copy), u82 (ref), u84 (copy)
            local v85;

            if u83 > 0 then
                local v86 = (GameSpeed.Clock() - u81) / u83;
                v85 = math.clamp(v86, 0, 1) or 1;
            else
                v85 = 1;
            end;

            local v87 = u80(v85);

            if v85 >= 1 or v87 == false then
                u82:Disconnect();

                if u84 then
                    u84();
                end;
            end;
        end);
        u72:ForemanLater(u75, function() -- Line: 233
            -- upvalues: Part (ref), GameSpeed (ref), RunService (ref)
            local function u89(p88) -- Line: 234
                -- upvalues: Part (ref)
                Part.Transparency = 0.25 + 0.75 * p88;
            end;

            local function u90() -- Line: 236
                -- upvalues: Part (ref)
                Part:Destroy();
            end;

            local u91 = GameSpeed.Clock();
            local u92 = nil;
            local u93 = 0.3;
            u92 = RunService.Heartbeat:Connect(function() -- Line: 43
                -- upvalues: u93 (copy), GameSpeed (ref), u91 (copy), u89 (copy), u92 (ref), u90 (copy)
                local v94;

                if u93 > 0 then
                    local v95 = (GameSpeed.Clock() - u91) / u93;
                    v94 = math.clamp(v95, 0, 1) or 1;
                else
                    v94 = 1;
                end;

                local v96 = u89(v94);

                if v94 >= 1 or v96 == false then
                    u92:Disconnect();

                    if u90 then
                        u90();
                    end;
                end;
            end);
        end);
    end);
    game.Debris:AddItem(Part, GameSpeed.Time(p74 + u75 + 1));
end;

function u3.ForemanCone(p97, p98, p99, p100) -- Line: 244
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild("LampCone");
    end;

    if not (Foreman and p98) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "ForemanConeFrom";
    Attachment.Parent = p98;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "ForemanConeTo";
    Attachment2.Parent = workspace.Terrain;
    Attachment2.WorldPosition = p99;
    local u101 = Foreman:Clone();
    u101.Attachment0 = Attachment;
    u101.Attachment1 = Attachment2;
    local Transparency = u101.Transparency;
    u101.Transparency = NumberSequence.new(1);
    u101.Parent = Attachment;

    local function fade(p102) -- Line: 262
        -- upvalues: Transparency (copy), u101 (copy)
        local v103 = {};

        for _, v in ipairs(Transparency.Keypoints) do
            table.insert(v103, NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * p102));
        end;

        u101.Transparency = NumberSequence.new(v103);
    end;

    local u104 = GameSpeed.Clock();
    local u105 = nil;
    local u106 = 0.12;
    local u107 = nil;
    u105 = RunService.Heartbeat:Connect(function() -- Line: 43
        -- upvalues: u106 (copy), GameSpeed (ref), u104 (copy), fade (copy), u105 (ref), u107 (copy)
        local v108;

        if u106 > 0 then
            local v109 = (GameSpeed.Clock() - u104) / u106;
            v108 = math.clamp(v109, 0, 1) or 1;
        else
            v108 = 1;
        end;

        local v110 = fade(v108);

        if v108 >= 1 or v110 == false then
            u105:Disconnect();

            if u107 then
                u107();
            end;
        end;
    end);
    p97:ForemanLater(p100, function() -- Line: 270
        -- upvalues: u101 (copy), fade (copy), Attachment (copy), Attachment2 (copy), GameSpeed (ref), RunService (ref)
        local function u112(p111) -- Line: 271
            -- upvalues: u101 (ref), fade (ref)
            if u101.Parent then
                fade(1 - p111);
            end;
        end;

        local function u113() -- Line: 275
            -- upvalues: Attachment (ref), Attachment2 (ref)
            Attachment:Destroy();
            Attachment2:Destroy();
        end;

        local u114 = GameSpeed.Clock();
        local u115 = nil;
        local u116 = 0.3;
        u115 = RunService.Heartbeat:Connect(function() -- Line: 43
            -- upvalues: u116 (copy), GameSpeed (ref), u114 (copy), u112 (copy), u115 (ref), u113 (copy)
            local v117;

            if u116 > 0 then
                local v118 = (GameSpeed.Clock() - u114) / u116;
                v117 = math.clamp(v118, 0, 1) or 1;
            else
                v117 = 1;
            end;

            local v119 = u112(v117);

            if v117 >= 1 or v119 == false then
                u115:Disconnect();

                if u113 then
                    u113();
                end;
            end;
        end);
    end);
end;

function u3.ForemanCracks(p120, p121, p122, p123, p124, p125) -- Line: 282
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild("TealCrack");
    end;

    if not Foreman then
        return;
    end;

    for i = 1, p122 do
        local v126 = i / p122 * 3.141592653589793 * 2 + math.random() * 0.6;
        local v127 = p123 * (0.6 + math.random() * 0.5);
        local _ = i;
        local v128 = p121;
        local v129 = { p121 };

        for i2 = 1, 3 do
            v126 = v126 + (math.random() - 0.5) * 0.7;
            local math_cos_ret = math.cos(v126);
            local math_sin_ret = math.sin(v126);
            p121 = p121 + Vector3.new(math_cos_ret, 0, math_sin_ret) * (v127 / 3);
            table.insert(v129, p121);
            local _ = i2;
        end;

        p121 = v128;

        for i2 = 1, #v129 - 1 do
            local u130 = v129[i2];
            local u131 = v129[i2 + 1];
            local u132 = (u131 - u130).Unit:Cross(Vector3.new(0, 1, 0));
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = workspace.Terrain;
            Attachment.WorldCFrame = CFrame.fromMatrix(u130, u132, Vector3.new(0, 1, 0));
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Parent = workspace.Terrain;
            Attachment2.WorldCFrame = CFrame.fromMatrix(u130, u132, Vector3.new(0, 1, 0));
            local u133 = Foreman:Clone();
            u133.Attachment0 = Attachment;
            u133.Attachment1 = Attachment2;
            u133.Width0 = u133.Width0 * (1 - (i2 - 1) * 0.3);
            u133.Width1 = u133.Width1 * (1 - i2 * 0.3);

            if p124 then
                u133.Color = ColorSequence.new(p124);
            end;

            u133.Parent = workspace.Terrain;
            p120:ForemanLater((i2 - 1) * 0.06, function() -- Line: 317
                -- upvalues: Attachment2 (copy), u130 (copy), u131 (copy), u132 (copy), GameSpeed (ref), RunService (ref)
                local function u135(p134) -- Line: 318
                    -- upvalues: Attachment2 (ref), u130 (ref), u131 (ref), u132 (ref)
                    Attachment2.WorldCFrame = CFrame.fromMatrix(u130:Lerp(u131, p134), u132, Vector3.new(0, 1, 0));
                end;

                local u136 = GameSpeed.Clock();
                local u137 = nil;
                local u138 = 0.08;
                local u139 = nil;
                u137 = RunService.Heartbeat:Connect(function() -- Line: 43
                    -- upvalues: u138 (copy), GameSpeed (ref), u136 (copy), u135 (copy), u137 (ref), u139 (copy)
                    local v140;

                    if u138 > 0 then
                        local v141 = (GameSpeed.Clock() - u136) / u138;
                        v140 = math.clamp(v141, 0, 1) or 1;
                    else
                        v140 = 1;
                    end;

                    local v142 = u135(v140);

                    if v140 >= 1 or v142 == false then
                        u137:Disconnect();

                        if u139 then
                            u139();
                        end;
                    end;
                end);
            end);
            p120:ForemanLater(p125, function() -- Line: 322
                -- upvalues: u133 (copy), Attachment (copy), Attachment2 (copy), GameSpeed (ref), RunService (ref)
                local function u144(p143) -- Line: 323
                    -- upvalues: u133 (ref)
                    u133.Transparency = NumberSequence.new(p143);
                end;

                local function u145() -- Line: 325
                    -- upvalues: u133 (ref), Attachment (ref), Attachment2 (ref)
                    u133:Destroy();
                    Attachment:Destroy();
                    Attachment2:Destroy();
                end;

                local u146 = GameSpeed.Clock();
                local u147 = nil;
                local u148 = 0.5;
                u147 = RunService.Heartbeat:Connect(function() -- Line: 43
                    -- upvalues: u148 (copy), GameSpeed (ref), u146 (copy), u144 (copy), u147 (ref), u145 (copy)
                    local v149;

                    if u148 > 0 then
                        local v150 = (GameSpeed.Clock() - u146) / u148;
                        v149 = math.clamp(v150, 0, 1) or 1;
                    else
                        v149 = 1;
                    end;

                    local v151 = u144(v149);

                    if v149 >= 1 or v151 == false then
                        u147:Disconnect();

                        if u145 then
                            u145();
                        end;
                    end;
                end);
            end);
            local _ = i2;
            v128 = p121;
            p121 = v128;
        end;
    end;
end;

function u3.ForemanTravel(p152, p153, p154, u155, u156, u157, u158) -- Line: 335
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild(p153);
    end;

    if not Foreman then
        return;
    end;

    local u159 = Foreman:Clone();
    u159.Parent = workspace.Terrain;
    local u160 = p154();

    if not u160 then
        u159:Destroy();

        return;
    end;

    u159.WorldPosition = u160;

    for _, child in ipairs(u159:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Enabled = true;
        end;
    end;

    local function u166(p161) -- Line: 353
        -- upvalues: u155 (copy), u160 (copy), u157 (copy), u159 (copy)
        local v162 = u155();

        if not v162 then
            return false;
        end;

        local v163 = p161 * p161 * (3 - 2 * p161);
        local v164 = (u160 + v162) / 2 + Vector3.new(0, u157 or 0, 0);
        local v165 = 1 - v163;
        u159.WorldPosition = u160 * v165 * v165 + v164 * 2 * v165 * v163 + v162 * v163 * v163;
    end;

    local function u167() -- Line: 361
        -- upvalues: u159 (copy), u158 (copy)
        for _, child in ipairs(u159:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = false;
            end;
        end;

        game.Debris:AddItem(u159, 1);

        if u158 then
            u158();
        end;
    end;

    local u168 = GameSpeed.Clock();
    local u169 = nil;
    u169 = RunService.Heartbeat:Connect(function() -- Line: 43
        -- upvalues: u156 (copy), GameSpeed (ref), u168 (copy), u166 (copy), u169 (ref), u167 (copy)
        local v170;

        if u156 > 0 then
            local v171 = (GameSpeed.Clock() - u168) / u156;
            v170 = math.clamp(v171, 0, 1) or 1;
        else
            v170 = 1;
        end;

        local v172 = u166(v170);

        if v170 >= 1 or v172 == false then
            u169:Disconnect();

            if u167 then
                u167();
            end;
        end;
    end);
end;

function u3.ForemanTether(p173, u174) -- Line: 374
    if u174 then
        u174 = u174:FindFirstChild("HeartTether", true);
    end;

    if not (u174 and (u174:IsA("Beam") and (u174.Attachment0 and u174.Attachment1))) then
        return nil;
    end;

    local Attachment0 = u174.Attachment0;
    local Attachment1 = u174.Attachment1;

    return function(p175) -- Line: 380
        -- upvalues: Attachment0 (copy), Attachment1 (copy), u174 (copy)
        if not (Attachment0.Parent and Attachment1.Parent) then
            return nil;
        end;

        local WorldPosition = Attachment0.WorldPosition;
        local WorldPosition2 = Attachment1.WorldPosition;
        local v176 = 1 - p175;

        return WorldPosition * v176 * v176 * v176 + (WorldPosition + Attachment0.WorldAxis * u174.CurveSize0) * 3 * v176 * v176 * p175 + (WorldPosition2 - Attachment1.WorldAxis * u174.CurveSize1) * 3 * v176 * p175 * p175 + WorldPosition2 * p175 * p175 * p175;
    end;
end;

function u3.ForemanTimber(u177, u178, u179, u180) -- Line: 391
    -- upvalues: Color3_fromRGB_ret3 (copy), GameSpeed (copy), RunService (copy)
    local v181;

    if u178 then
        v181 = u178:FindFirstChild("HumanoidRootPart");
    else
        v181 = u178;
    end;

    if not v181 then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u178 (copy)
        return u178:GetScale();
    end);
    local v182 = success and result and result or 1;
    local v183 = u177:ForemanFeet(u178) or v181.Position - Vector3.new(0, 3, 0);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v184 = workspace_CurrentCamera.CFrame.RightVector * Vector3.new(1, 0, 1);
    local v185 = v184.Magnitude > 0.1 and v184.Unit or Vector3.new(1, 0, 0);

    for i = 1, 2 do
        local Part = Instance.new("Part");
        Part.Name = "ForemanTimber";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Material = Enum.Material.WoodPlanks;
        Part.Color = Color3_fromRGB_ret3:Lerp(Color3.new(0, 0, 0), i * 0.12);
        Part.Size = Vector3.new(0.75, 0.75, 5.4) * v182;
        local u186 = v183 + v185 * ((i == 1 and -1 or 1) * 0.9 * v182) + Vector3.new(0, 0.4 * v182, 0);
        local u187 = u186 + Vector3.new(0, 11 * v182 + i * 1.6, 0);
        local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v185 + workspace_CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1) * 0.4);
        local CFrame_Angles_ret = CFrame.Angles(i == 1 and 0.35 or -0.5, 0, 0);
        Part.CFrame = CFrame.new(u187) * CFrame_lookAt_ret.Rotation * CFrame.Angles(0.9 * (i == 1 and 1 or -1), 0, 0);
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local u188 = (i - 1) * 0.06;
        u177:ForemanLater(u188, function() -- Line: 420
            -- upvalues: u179 (copy), u188 (copy), Part (copy), u187 (copy), u186 (copy), CFrame_lookAt_ret (copy), i (copy), CFrame_Angles_ret (copy), GameSpeed (ref), RunService (ref), u177 (copy), u180 (copy)
            local u189 = u179 - u188;

            local function u191(p190) -- Line: 421
                -- upvalues: Part (ref), u187 (ref), u186 (ref), CFrame_lookAt_ret (ref), i (ref), CFrame_Angles_ret (ref)
                Part.CFrame = CFrame.new(u187:Lerp(u186, p190 * p190)) * CFrame_lookAt_ret.Rotation * CFrame.Angles(0.9 * (1 - p190) * (i == 1 and 1 or -1), 0, 0) * CFrame_Angles_ret:Lerp(CFrame.identity, 1 - p190);
            end;

            local function u210() -- Line: 424
                -- upvalues: Part (ref), i (ref), GameSpeed (ref), RunService (ref), u177 (ref), u180 (ref)
                local CFrame2 = Part.CFrame;

                local function u193(p192) -- Line: 426
                    -- upvalues: Part (ref), CFrame2 (copy), i (ref)
                    Part.CFrame = CFrame2 * CFrame.Angles(0, 0, (i == 1 and 1 or -1) * 0.4 * math.sin(p192 * 3.141592653589793 * 0.5));
                end;

                local u194 = GameSpeed.Clock();
                local u195 = nil;
                local u196 = 0.35;
                local u197 = nil;
                u195 = RunService.Heartbeat:Connect(function() -- Line: 43
                    -- upvalues: u196 (copy), GameSpeed (ref), u194 (copy), u193 (copy), u195 (ref), u197 (copy)
                    local v198;

                    if u196 > 0 then
                        local v199 = (GameSpeed.Clock() - u194) / u196;
                        v198 = math.clamp(v199, 0, 1) or 1;
                    else
                        v198 = 1;
                    end;

                    local v200 = u193(v198);

                    if v198 >= 1 or v200 == false then
                        u195:Disconnect();

                        if u197 then
                            u197();
                        end;
                    end;
                end);
                u177:ForemanLater(u180, function() -- Line: 429
                    -- upvalues: Part (ref), GameSpeed (ref), RunService (ref)
                    local function u202(p201) -- Line: 430
                        -- upvalues: Part (ref)
                        Part.Transparency = p201;
                    end;

                    local function u203() -- Line: 432
                        -- upvalues: Part (ref)
                        Part:Destroy();
                    end;

                    local u204 = GameSpeed.Clock();
                    local u205 = nil;
                    local u206 = 0.5;
                    u205 = RunService.Heartbeat:Connect(function() -- Line: 43
                        -- upvalues: u206 (copy), GameSpeed (ref), u204 (copy), u202 (copy), u205 (ref), u203 (copy)
                        local v207;

                        if u206 > 0 then
                            local v208 = (GameSpeed.Clock() - u204) / u206;
                            v207 = math.clamp(v208, 0, 1) or 1;
                        else
                            v207 = 1;
                        end;

                        local v209 = u202(v207);

                        if v207 >= 1 or v209 == false then
                            u205:Disconnect();

                            if u203 then
                                u203();
                            end;
                        end;
                    end);
                end);
            end;

            local u211 = GameSpeed.Clock();
            local u212 = nil;
            u212 = RunService.Heartbeat:Connect(function() -- Line: 43
                -- upvalues: u189 (copy), GameSpeed (ref), u211 (copy), u191 (copy), u212 (ref), u210 (copy)
                local v213;

                if u189 > 0 then
                    local v214 = (GameSpeed.Clock() - u211) / u189;
                    v213 = math.clamp(v214, 0, 1) or 1;
                else
                    v213 = 1;
                end;

                local v215 = u191(v213);

                if v213 >= 1 or v215 == false then
                    u212:Disconnect();

                    if u210 then
                        u210();
                    end;
                end;
            end);
        end);
        game.Debris:AddItem(Part, GameSpeed.Time(u179 + u180 + 2));
        local _ = i;
    end;
end;

function u3.ForemanShake(p216, p217, p218) -- Line: 442
    if p216.CameraShake then
        p216:CameraShake(p217, p218);
    end;
end;

function u3.ForemanSpotlit(p219, p220) -- Line: 448
    -- upvalues: FX (copy)
    p219.ForemanLit = p219.ForemanLit or {};
    local v221;

    if p220:GetAttribute("Spotlit") == nil then
        v221 = false;
    else
        v221 = p220:GetAttribute("Spotlit") ~= false;
    end;

    local v222 = p219.ForemanLit[p220];

    if not v221 or v222 then
        if not v221 and v222 then
            p219.ForemanLit[p220] = nil;

            for _, v in ipairs(v222.Attachments) do
                for _, child in ipairs(v:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false;
                    end;
                end;

                game.Debris:AddItem(v, 1.5);
            end;
        end;

        return;
    end;

    local Head = p220:FindFirstChild("Head");
    local v223;

    if p220 then
        v223 = p220:FindFirstChild("HumanoidRootPart");
    else
        v223 = p220;
    end;

    if not (Head and v223) then
        return;
    end;

    local v224 = {};
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "ForemanHaloAt";
    Attachment.Position = Vector3.new(0, 1.05, 0);
    Attachment.Parent = Head;
    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild("SpotlitHalo");
    end;

    for _, v in ipairs(Foreman and Foreman:GetChildren() or {}) do
        local v225 = v:Clone();
        v225.Enabled = true;
        v225.Parent = Attachment;
    end;

    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "ForemanHaloFloor";
    Attachment2.Position = Vector3.new(0, -(v223.Size.Y / 2 + 1.9), 0);
    Attachment2.Parent = v223;
    local Foreman2 = FX:FindFirstChild("Foreman");

    if Foreman2 then
        Foreman2 = Foreman2:FindFirstChild("SpotlitFloor");
    end;

    for _, v in ipairs(Foreman2 and Foreman2:GetChildren() or {}) do
        local v226 = v:Clone();
        v226.Enabled = true;
        v226.Parent = Attachment2;
    end;

    v224.Attachments = { Attachment, Attachment2 };
    p219.ForemanLit[p220] = v224;
end;

function u3.ForemanWatchHero(u227, u228) -- Line: 494
    if not u228:IsA("Model") then
        return;
    end;

    u228:GetAttributeChangedSignal("Spotlit"):Connect(function() -- Line: 498
        -- upvalues: u227 (copy), u228 (copy)
        u227:ForemanSpotlit(u228);
    end);

    if u228:GetAttribute("Spotlit") then
        u227:ForemanSpotlit(u228);
    end;
end;

function u3.ForemanWatch(u229) -- Line: 506
    -- upvalues: u3 (copy)
    if u229.SkillHooks then
        for i, v in pairs(u3.SkillHooks) do
            u229.SkillHooks[i] = v;
        end;
    end;

    task.spawn(function() -- Line: 512
        -- upvalues: u229 (copy)
        local Players = workspace:WaitForChild("Players");
        Players.ChildAdded:Connect(function(u230) -- Line: 514
            -- upvalues: u229 (ref)
            task.defer(function() -- Line: 515
                -- upvalues: u229 (ref), u230 (copy)
                u229:ForemanWatchHero(u230);
            end);
        end);

        for _, child in ipairs(Players:GetChildren()) do
            u229:ForemanWatchHero(child);
        end;
    end);
end;

function u3.SkillHooks.ForemanPick(u231, u232, u233) -- Line: 525
    -- upvalues: alive (copy)
    local v234;

    if u232 then
        v234 = u232:FindFirstChild("HumanoidRootPart");
    else
        v234 = u232;
    end;

    u231:ForemanSound("PickWhoosh", v234, 0.513);
    u231:ForemanLater(0.453, function() -- Line: 528
        -- upvalues: alive (ref), u233 (copy), u231 (copy), u232 (copy)
        if alive(u233) then
            u231:ForemanSlash("Iron", u233, u232);
        end;
    end);
    u231:ForemanLater(0.633, function() -- Line: 533
        -- upvalues: alive (ref), u233 (copy), u231 (copy), u232 (copy)
        local v235 = alive(u233) and u231:ForemanHitPoint(u233, u232);

        if v235 then
            local CFrame_lookAt_ret = CFrame.lookAt(v235, v235 + workspace.CurrentCamera.CFrame.LookVector * -1);
            local u236 = u233;
            local success, result = pcall(function() -- Line: 65
                -- upvalues: u236 (copy)
                return u236:GetScale();
            end);
            u231:ForemanPlace("PickHit", CFrame_lookAt_ret, success and result and result or 1);
            local v237 = u233;

            if v237 then
                v237 = v237:FindFirstChild("Torso") or (v237:FindFirstChild("MainBody") or v237:FindFirstChild("HumanoidRootPart"));
            end;

            u231:ForemanSound("PickBite", v237, 0);
            u231:ForemanShake(0.14, 0.15);
        end;
    end);
end;

local function lampStrike(u238, u239, u240, u241) -- Line: 543
    -- upvalues: alive (copy)
    local v242;

    if u239 then
        v242 = u239:FindFirstChild("HumanoidRootPart");
    else
        v242 = u239;
    end;

    u238:ForemanSound("PickWhoosh", v242, 0.513);
    u238:ForemanLater(0.453, function() -- Line: 546
        -- upvalues: alive (ref), u240 (copy), u238 (copy), u239 (copy)
        if alive(u240) then
            u238:ForemanSlash("Gold", u240, u239);
        end;
    end);
    u238:ForemanLater(0.633, function() -- Line: 551
        -- upvalues: alive (ref), u240 (copy), u238 (copy), u239 (copy), u241 (copy)
        local v243 = alive(u240) and u238:ForemanHitPoint(u240, u239);

        if v243 then
            local CFrame_lookAt_ret = CFrame.lookAt(v243, v243 + workspace.CurrentCamera.CFrame.LookVector * -1);
            local u244 = u240;
            local success, result = pcall(function() -- Line: 65
                -- upvalues: u244 (copy)
                return u244:GetScale();
            end);
            u238:ForemanPlace("LampFlash", CFrame_lookAt_ret, success and result and result or 1);
            local v245 = u240;

            if v245 then
                v245 = v245:FindFirstChild("Torso") or (v245:FindFirstChild("MainBody") or v245:FindFirstChild("HumanoidRootPart"));
            end;

            u238:ForemanSound("LampLock", v245, 0);
            local v246 = u240;

            if v246 then
                v246 = v246:FindFirstChild("Torso") or (v246:FindFirstChild("MainBody") or v246:FindFirstChild("HumanoidRootPart"));
            end;

            u238:ForemanSound("PickBite", v246, 0);
            u238:ForemanShake(u241 and 0.16 or 0.24, 0.2);
        end;
    end);
end;

function u3.SkillHooks.ForemanLampStrike(p247, p248, u249, p250) -- Line: 562
    -- upvalues: lampStrike (copy)
    local v251;

    if p248 then
        v251 = p248:FindFirstChild("HLamp", true);
    else
        v251 = p248;
    end;

    local v252;

    if u249 then
        v252 = p247:ForemanFeet(u249);
    else
        v252 = u249;
    end;

    if v251 and v252 then
        p247:ForemanCone(v251, v252, 0.9);
        local CFrame_new_ret = CFrame.new(v252);
        local success, result = pcall(function() -- Line: 65
            -- upvalues: u249 (copy)
            return u249:GetScale();
        end);
        p247:ForemanPlace("LampRing", CFrame_new_ret, success and result and result or 1);
        local v253;

        if p248 then
            v253 = p248:FindFirstChild("HumanoidRootPart");
        else
            v253 = p248;
        end;

        p247:ForemanSound("LampFlare", v253, 0);
    end;

    if p250 ~= "Covered" then
        lampStrike(p247, p248, u249, nil);
    end;
end;

function u3.SkillHooks.ForemanLampCover(p254, p255, p256) -- Line: 575
    -- upvalues: Color3_fromRGB_ret2 (copy), bossChar (copy), lampStrike (copy)
    local v257;

    if p255 then
        v257 = p255:FindFirstChild("Torso") or (p255:FindFirstChild("MainBody") or p255:FindFirstChild("HumanoidRootPart"));
    else
        v257 = p255;
    end;

    if p256 then
        p256 = p256:FindFirstChild("Torso") or (p256:FindFirstChild("MainBody") or p256:FindFirstChild("HumanoidRootPart"));
    end;

    if v257 and (p256 and p254.ForemanTie) then
        p254:ForemanTie(v257, p256);
    end;

    p254:ForemanDome(p255, 0.42, 0.55, Color3_fromRGB_ret2);
    local v258;

    if p255 then
        v258 = p255:FindFirstChild("HumanoidRootPart");
    else
        v258 = p255;
    end;

    p254:ForemanSound("BraceRing", v258, 0.42);
    local v259 = bossChar();

    if v259 then
        lampStrike(p254, v259, p255, p255);
    end;
end;

function u3.ForemanTie(u260, p261, p262) -- Line: 588
    -- upvalues: Color3_fromRGB_ret2 (copy), GameSpeed (copy), RunService (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = p261;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = p262;
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.Color = ColorSequence.new(Color3_fromRGB_ret2);
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.Width0 = 0.25;
    Beam.Width1 = 0.25;
    Beam.FaceCamera = true;
    Beam.CurveSize0 = 3;
    Beam.CurveSize1 = -3;
    Beam.Segments = 16;
    Beam.Transparency = NumberSequence.new(1);
    Beam.Parent = Attachment;
    u260:ForemanLater(0.3, function() -- Line: 607
        -- upvalues: Beam (copy), GameSpeed (ref), RunService (ref), u260 (copy), Attachment (copy), Attachment2 (copy)
        local function u264(p263) -- Line: 608
            -- upvalues: Beam (ref)
            Beam.Transparency = NumberSequence.new(1 - 0.8 * p263);
        end;

        local u265 = GameSpeed.Clock();
        local u266 = nil;
        local u267 = 0.1;
        local u268 = nil;
        u266 = RunService.Heartbeat:Connect(function() -- Line: 43
            -- upvalues: u267 (copy), GameSpeed (ref), u265 (copy), u264 (copy), u266 (ref), u268 (copy)
            local v269;

            if u267 > 0 then
                local v270 = (GameSpeed.Clock() - u265) / u267;
                v269 = math.clamp(v270, 0, 1) or 1;
            else
                v269 = 1;
            end;

            local v271 = u264(v269);

            if v269 >= 1 or v271 == false then
                u266:Disconnect();

                if u268 then
                    u268();
                end;
            end;
        end);
        u260:ForemanLater(0.6, function() -- Line: 611
            -- upvalues: Beam (ref), Attachment (ref), Attachment2 (ref), GameSpeed (ref), RunService (ref)
            local function u273(p272) -- Line: 612
                -- upvalues: Beam (ref)
                Beam.Transparency = NumberSequence.new(0.2 + 0.8 * p272);
            end;

            local function u274() -- Line: 614
                -- upvalues: Attachment (ref), Attachment2 (ref)
                Attachment:Destroy();
                Attachment2:Destroy();
            end;

            local u275 = GameSpeed.Clock();
            local u276 = nil;
            local u277 = 0.3;
            u276 = RunService.Heartbeat:Connect(function() -- Line: 43
                -- upvalues: u277 (copy), GameSpeed (ref), u275 (copy), u273 (copy), u276 (ref), u274 (copy)
                local v278;

                if u277 > 0 then
                    local v279 = (GameSpeed.Clock() - u275) / u277;
                    v278 = math.clamp(v279, 0, 1) or 1;
                else
                    v278 = 1;
                end;

                local v280 = u273(v278);

                if v278 >= 1 or v280 == false then
                    u276:Disconnect();

                    if u274 then
                        u274();
                    end;
                end;
            end);
        end);
    end);
end;

function u3.SkillHooks.ForemanCaveIn(p281, u282, p283, p284) -- Line: 622
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local v285;

    if u282 then
        v285 = u282:FindFirstChild("Head");
    else
        v285 = u282;
    end;

    if not v285 then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u282 (copy)
        return u282:GetScale();
    end);
    local v286 = success and result and result or 1;
    p281:ForemanPlace("DustFall", CFrame.new(v285.Position + Vector3.new(0, 5 * v286, 0)), v286);
    local v287;

    if u282 then
        v287 = u282:FindFirstChild("HumanoidRootPart");
    else
        v287 = u282;
    end;

    p281:ForemanSound("DustTrickle", v287, 0);

    if p284 == "Braced" then
        p281:ForemanDome(u282, 0.25, 0.55, Color3_fromRGB_ret2);

        if u282 then
            u282 = u282:FindFirstChild("HumanoidRootPart");
        end;

        p281:ForemanSound("BraceRing", u282, 0.3);
    end;
end;

function u3.SkillHooks.ForemanMaul(u288, u289, u290) -- Line: 636
    -- upvalues: FX (copy), GameSpeed (copy), alive (copy), Color3_fromRGB_ret (copy)
    local v291;

    if u289 then
        v291 = u289:FindFirstChild("Right Arm");
    else
        v291 = u289;
    end;

    if v291 then
        local Foreman = FX:FindFirstChild("Foreman");

        if Foreman then
            Foreman = Foreman:FindFirstChild("MaulWindup");
        end;

        if Foreman then
            local v292 = Foreman:Clone();
            v292.Parent = v291;
            v292.Position = Vector3.new(0, -v291.Size.Y / 2, 0);
            u288:TriggerEmitters(v292);
            game.Debris:AddItem(v292, GameSpeed.Time(1.4));
        end;
    end;

    local v293;

    if u289 then
        v293 = u289:FindFirstChild("HumanoidRootPart");
    else
        v293 = u289;
    end;

    u288:ForemanSound("MaulCreak", v293, 0.05);
    u288:ForemanSound("MaulWhoosh", v293, 0.533);
    u288:ForemanLater(0.453, function() -- Line: 651
        -- upvalues: alive (ref), u290 (copy), u288 (copy), u289 (copy)
        if alive(u290) then
            u288:ForemanSlash("Root", u290, u289);
        end;
    end);
    u288:ForemanLater(0.633, function() -- Line: 656
        -- upvalues: alive (ref), u290 (copy), u288 (copy), Color3_fromRGB_ret (ref)
        local v294 = alive(u290) and u288:ForemanFeet(u290);

        if not v294 then
            return;
        end;

        local u295 = u290;
        local success, result = pcall(function() -- Line: 65
            -- upvalues: u295 (copy)
            return u295:GetScale();
        end);
        local v296 = success and result and result or 1;
        u288:ForemanPlace("MaulImpact", CFrame.new(v294), v296);
        u288:ForemanCracks(v294 + Vector3.new(0, 0.04, 0), 7, 5.5 * v296, Color3_fromRGB_ret, 0.9);
        local v297 = u290;

        if v297 then
            v297 = v297:FindFirstChild("HumanoidRootPart");
        end;

        u288:ForemanSound("MaulBoom", v297, 0);
        local v298 = u290;

        if v298 then
            v298 = v298:FindFirstChild("HumanoidRootPart");
        end;

        u288:ForemanSound("MaulCrack", v298, 0);
        u288:ForemanShake(0.42, 0.32);
    end);
end;

function u3.SkillHooks.ForemanSurge(u299, u300, u301, p302) -- Line: 670
    -- upvalues: heroChars (copy)
    if p302 == "Hit" then
        local v303;

        if u301 then
            v303 = u301:FindFirstChild("Torso") or (u301:FindFirstChild("MainBody") or u301:FindFirstChild("HumanoidRootPart"));
        else
            v303 = u301;
        end;

        if v303 then
            local Position = v303.Position;
            local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + workspace.CurrentCamera.CFrame.LookVector * -1);
            local success, result = pcall(function() -- Line: 65
                -- upvalues: u301 (copy)
                return u301:GetScale();
            end);
            u299:ForemanPlace("SapSplash", CFrame_lookAt_ret, success and result and result or 1);
            u299:ForemanSound("SapSplat", v303, 0);
        end;

        return;
    end;

    if p302 then
        p302 = string.match(p302, "%d+");
    end;

    local u304 = 1 + 0.22 * (tonumber(p302) or 0);
    local v305;

    if u300 then
        v305 = u300:FindFirstChild("HumanoidRootPart");
    else
        v305 = u300;
    end;

    local u306 = u299:ForemanFeet(u300);
    local v307 = heroChars();

    if not (v305 and (u306 and #v307 > 0)) then
        return;
    end;

    local v308 = -1;
    local v309 = nil;

    for _, v in ipairs(v307) do
        local v310;

        if v then
            v310 = v:FindFirstChild("HumanoidRootPart");
        else
            v310 = v;
        end;

        local Magnitude = (v310.Position - v305.Position).Magnitude;

        if v308 < Magnitude then
            v309 = v;
            v308 = Magnitude;
        end;
    end;

    local v311 = u299:ForemanFeet(v309);

    if not v311 then
        return;
    end;

    local v312 = (v311 - u306) * Vector3.new(1, 0, 1);
    local u313 = v312.Magnitude + 3;
    local u314 = v312.Magnitude > 0.1 and v312.Unit or Vector3.new(1, 0, 0);
    u299:ForemanSound("SurgeRush", v305, 0.4);

    for i = 0, 7 do
        local u315 = i / 7;
        u299:ForemanLater(u315 * 0.4300000000000001 + 0.42, function() -- Line: 707
            -- upvalues: u306 (copy), u314 (ref), u313 (copy), u315 (copy), u299 (copy), u300 (copy), u304 (copy)
            local v316 = u299:ForemanGround(u306 + u314 * (1.5 + u313 * u315), { u300 }) + Vector3.new(0, 1.3 * u304, 0);
            u299:ForemanPlace("SurgeCrest", CFrame.lookAt(v316, v316 + workspace.CurrentCamera.CFrame.LookVector * -1), u304 * (math.sin(u315 * 3.141592653589793) * 0.3 + 0.85));
        end);
        local _ = i;
    end;
end;

function u3.SkillHooks.ForemanUndertow(u317, p318, u319, p320) -- Line: 715
    local u321;

    if u319 then
        u321 = u317:ForemanFeet(u319);
    else
        u321 = u319;
    end;

    if not u321 then
        return;
    end;

    local u322 = p320 == "Dragged";
    local success, result = pcall(function() -- Line: 65
        -- upvalues: u319 (copy)
        return u319:GetScale();
    end);
    local u323 = (success and result and result or 1) * (u322 and 1.4 or 1);
    local v324;

    if u319 then
        v324 = u319:FindFirstChild("HumanoidRootPart");
    else
        v324 = u319;
    end;

    u317:ForemanLater(0.25, function() -- Line: 723
        -- upvalues: u317 (copy), u321 (copy), u323 (copy)
        u317:ForemanPlace("SapPool", CFrame.new(u321), u323);
    end);
    u317:ForemanSound("UndertowGrab", v324, 0.45);
    u317:ForemanSound("RootCoil", v324, 0.55);
    u317:ForemanSound("UndertowPull", v324, 0.8);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v325 = u322 and 2 or 1;

    for i = 1, v325 do
        local u326 = workspace_CurrentCamera.CFrame.RightVector * ((i - (v325 + 1) / 2) * 1.6);
        u317:ForemanLater((i - 1) * 0.06 + 0.42, function() -- Line: 733
            -- upvalues: u317 (copy), u321 (copy), u326 (copy), u319 (copy)
            local u327 = u319;
            local success2, result2 = pcall(function() -- Line: 65
                -- upvalues: u327 (copy)
                return u327:GetScale();
            end);
            local v328 = u321 + u326 + Vector3.new(0, 1.7 * (success2 and result2 and result2 or 1), 0);
            local CFrame_lookAt_ret = CFrame.lookAt(v328, v328 + workspace.CurrentCamera.CFrame.LookVector * -1);
            local u329 = u319;
            local success3, result3 = pcall(function() -- Line: 65
                -- upvalues: u329 (copy)
                return u329:GetScale();
            end);
            u317:ForemanPlace("RootGrasp", CFrame_lookAt_ret, success3 and result3 and result3 or 1);
        end);
        local _ = i;
    end;

    u317:ForemanLater(0.8, function() -- Line: 737
        -- upvalues: u317 (copy), u321 (copy), u323 (copy), u322 (copy)
        local v330 = u321 + Vector3.new(0, 1, 0);
        u317:ForemanPlace("SapSplash", CFrame.lookAt(v330, v330 + workspace.CurrentCamera.CFrame.LookVector * -1), u323);
        u317:ForemanShake(u322 and 0.3 or 0.15, 0.2);
    end);
end;

function u3.SkillHooks.ForemanOrder(u331, u332, p333, u334) -- Line: 743
    -- upvalues: u1 (copy), Color3_fromRGB_ret2 (copy)
    local u335;

    if u332 then
        u335 = u332:FindFirstChild("Head");
    else
        u335 = u332;
    end;

    if not u335 then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u332 (copy)
        return u332:GetScale();
    end);
    local u336 = success and result and result or 1;
    local HLamp = u332:FindFirstChild("HLamp", true);
    local u337 = HLamp and HLamp.Position or u335.Position + Vector3.new(0, 0.8 * u336, 0);
    u331:ForemanLater(0.3, function() -- Line: 751
        -- upvalues: u335 (copy), u331 (copy), u337 (copy), u336 (copy), u1 (ref), u334 (copy), Color3_fromRGB_ret2 (ref)
        if u335.Parent then
            local v338 = u337 + workspace.CurrentCamera.CFrame.LookVector * -1;
            u331:ForemanPlace("OrderCall", CFrame.lookAt(v338, v338 + workspace.CurrentCamera.CFrame.LookVector * -1), u336 * 0.8, u1[u334] or Color3_fromRGB_ret2);
        end;
    end);
    u331:ForemanSound("Whistle", u335, 0.3);
end;

function u3.SkillHooks.ForemanShift(p339, u340) -- Line: 759
    local v341;

    if u340 then
        v341 = u340:FindFirstChild("Torso") or (u340:FindFirstChild("MainBody") or u340:FindFirstChild("HumanoidRootPart"));
    else
        v341 = u340;
    end;

    local v342 = p339:ForemanFeet(u340);

    if not (v341 and v342) then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u340 (copy)
        return u340:GetScale();
    end);
    local v343 = success and result and result or 1;
    local Position = v341.Position;
    p339:ForemanPlace("RootBurst", CFrame.lookAt(Position, Position + workspace.CurrentCamera.CFrame.LookVector * -1), v343);
    p339:ForemanPlace("WakeFloor", CFrame.new(v342), v343 * 0.7);
    p339:ForemanSound("CocoonTear", v341, 0);
    p339:ForemanShake(0.12, 0.2);
end;

function u3.SkillHooks.ForemanCocoon(u344, p345, u346) -- Line: 772
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    if p345 then
        p345 = p345:FindFirstChild("Torso") or (p345:FindFirstChild("MainBody") or p345:FindFirstChild("HumanoidRootPart"));
    end;

    local u347;

    if u346 then
        u347 = u346:FindFirstChild("Torso") or (u346:FindFirstChild("MainBody") or u346:FindFirstChild("HumanoidRootPart"));
    else
        u347 = u346;
    end;

    local Foreman = FX:FindFirstChild("Foreman");

    if Foreman then
        Foreman = Foreman:FindFirstChild("RootWhip");
    end;

    if not (p345 and (u347 and Foreman)) then
        return;
    end;

    u344:ForemanSound("RootWhip", p345, 0.05);

    for i = 1, 2 do
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "ForemanWhipFrom";
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = p345.Position + Vector3.new(0, (i - 1.5) * 0.8, 0);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Name = "ForemanWhipTo";
        Attachment2.Parent = workspace.Terrain;
        Attachment2.WorldPosition = Attachment.WorldPosition;
        Attachment.WorldAxis = Vector3.new(0, 1, 0);
        Attachment2.WorldAxis = Vector3.new(0, 1, 0);
        local u348 = Foreman:Clone();
        u348.Attachment0 = Attachment;
        u348.Attachment1 = Attachment2;
        u348.CurveSize0 = i == 1 and 2.2 or -1.6;
        u348.CurveSize1 = i == 1 and 1.2 or -0.9;
        u348.Width0 = u348.Width0 * (i == 1 and 1.2 or 0.9);
        u348.Parent = workspace.Terrain;
        local u349 = u347.Position + Vector3.new(0, (i - 1.5) * 0.6, 0);
        u344:ForemanLater((i - 1) * 0.05, function() -- Line: 798
            -- upvalues: Attachment2 (copy), Attachment (copy), u349 (copy), u344 (copy), u348 (copy), GameSpeed (ref), RunService (ref)
            local function u351(p350) -- Line: 799
                -- upvalues: Attachment2 (ref), Attachment (ref), u349 (ref)
                Attachment2.WorldPosition = Attachment.WorldPosition:Lerp(u349, 1 - (1 - p350) ^ 3);
            end;

            local function u361() -- Line: 801
                -- upvalues: u344 (ref), Attachment2 (ref), u349 (ref), Attachment (ref), u348 (ref), GameSpeed (ref), RunService (ref)
                u344:ForemanLater(0.22, function() -- Line: 802
                    -- upvalues: Attachment2 (ref), u349 (ref), Attachment (ref), u348 (ref), GameSpeed (ref), RunService (ref)
                    local function u353(p352) -- Line: 803
                        -- upvalues: Attachment2 (ref), u349 (ref), Attachment (ref), u348 (ref)
                        Attachment2.WorldPosition = u349:Lerp(Attachment.WorldPosition, p352);
                        u348.Transparency = NumberSequence.new(p352);
                    end;

                    local function u354() -- Line: 806
                        -- upvalues: Attachment (ref), Attachment2 (ref)
                        Attachment:Destroy();
                        Attachment2:Destroy();
                    end;

                    local u355 = GameSpeed.Clock();
                    local u356 = nil;
                    local u357 = 0.2;
                    u356 = RunService.Heartbeat:Connect(function() -- Line: 43
                        -- upvalues: u357 (copy), GameSpeed (ref), u355 (copy), u353 (copy), u356 (ref), u354 (copy)
                        local v358;

                        if u357 > 0 then
                            local v359 = (GameSpeed.Clock() - u355) / u357;
                            v358 = math.clamp(v359, 0, 1) or 1;
                        else
                            v358 = 1;
                        end;

                        local v360 = u353(v358);

                        if v358 >= 1 or v360 == false then
                            u356:Disconnect();

                            if u354 then
                                u354();
                            end;
                        end;
                    end);
                end);
            end;

            local u362 = GameSpeed.Clock();
            local u363 = nil;
            local u364 = 0.18;
            u363 = RunService.Heartbeat:Connect(function() -- Line: 43
                -- upvalues: u364 (copy), GameSpeed (ref), u362 (copy), u351 (copy), u363 (ref), u361 (copy)
                local v365;

                if u364 > 0 then
                    local v366 = (GameSpeed.Clock() - u362) / u364;
                    v365 = math.clamp(v366, 0, 1) or 1;
                else
                    v365 = 1;
                end;

                local v367 = u351(v365);

                if v365 >= 1 or v367 == false then
                    u363:Disconnect();

                    if u361 then
                        u361();
                    end;
                end;
            end);
        end);
        local _ = i;
    end;

    u344:ForemanLater(0.2, function() -- Line: 814
        -- upvalues: u347 (copy), u344 (copy), u346 (copy)
        if u347.Parent then
            local Position = u347.Position;
            local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + workspace.CurrentCamera.CFrame.LookVector * -1);
            local u368 = u346;
            local success, result = pcall(function() -- Line: 65
                -- upvalues: u368 (copy)
                return u368:GetScale();
            end);
            u344:ForemanPlace("PickHit", CFrame_lookAt_ret, (success and result and result or 1) * 0.8);
            u344:ForemanShake(0.1, 0.15);
        end;
    end);
end;

function u3.SkillHooks.ForemanBulb(u369, u370, u371, p372) -- Line: 822
    -- upvalues: Color3_fromRGB_ret (copy), bossChar (copy), heroChars (copy)
    if p372 ~= "Grow" then
        if p372 == "Burst" or p372 == "Gate" then
            local v373;

            if u370 then
                v373 = u370:FindFirstChild("Torso") or (u370:FindFirstChild("MainBody") or u370:FindFirstChild("HumanoidRootPart"));
            else
                v373 = u370;
            end;

            if v373 then
                local Position = v373.Position;
                local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + workspace.CurrentCamera.CFrame.LookVector * -1);
                local success, result = pcall(function() -- Line: 65
                    -- upvalues: u370 (copy)
                    return u370:GetScale();
                end);
                u369:ForemanPlace("SapBurst", CFrame_lookAt_ret, success and result and result or 1);
            end;

            if p372 == "Gate" then
                u369:ForemanLater(0.35, function() -- Line: 853
                    -- upvalues: heroChars (ref), u369 (copy)
                    for _, v in ipairs((heroChars())) do
                        local v374;

                        if v then
                            v374 = v:FindFirstChild("Torso") or (v:FindFirstChild("MainBody") or v:FindFirstChild("HumanoidRootPart"));
                        else
                            v374 = v;
                        end;

                        if v374 then
                            local CFrame_new_ret = CFrame.new(v374.Position - Vector3.new(0, 1.2, 0));
                            local success, result = pcall(function() -- Line: 65
                                -- upvalues: v (copy)
                                return v:GetScale();
                            end);
                            u369:ForemanPlace("HealMotes", CFrame_new_ret, success and result and result or 1);
                        end;
                    end;
                end);

                return;
            end;
        elseif p372 == "Soak" then
            if u370 then
                u370 = u370:FindFirstChild("Torso") or (u370:FindFirstChild("MainBody") or u370:FindFirstChild("HumanoidRootPart"));
            end;

            if u370 then
                u370 = u370.Position;
            end;

            if not (u370 and u371) then
                return;
            end;

            for i = 1, 3 do
                u369:ForemanLater(i * 0.05 + 0.08, function() -- Line: 869
                    -- upvalues: u369 (copy), u370 (copy), u371 (copy), i (copy)
                    u369:ForemanTravel("MoteHead", function() -- Line: 870
                        -- upvalues: u370 (ref)
                        return u370;
                    end, function() -- Line: 872
                        -- upvalues: u371 (ref)
                        local v375 = u371;

                        if v375 then
                            v375 = v375:FindFirstChild("Torso") or (v375:FindFirstChild("MainBody") or v375:FindFirstChild("HumanoidRootPart"));
                        end;

                        if v375 then
                            v375 = v375.Position;
                        end;

                        return v375;
                    end, 0.42, 3.5, i == 1 and (function() -- Line: 875
                        -- upvalues: u371 (ref), u369 (ref)
                        local v376 = u371;

                        if v376 then
                            v376 = v376:FindFirstChild("Torso") or (v376:FindFirstChild("MainBody") or v376:FindFirstChild("HumanoidRootPart"));
                        end;

                        if v376 then
                            local Position = v376.Position;
                            local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + workspace.CurrentCamera.CFrame.LookVector * -1);
                            local u377 = u371;
                            local success, result = pcall(function() -- Line: 65
                                -- upvalues: u377 (copy)
                                return u377:GetScale();
                            end);
                            u369:ForemanPlace("SapSplash", CFrame_lookAt_ret, success and result and result or 1);
                            u369:ForemanSound("SapSplat", v376, 0);
                        end;
                    end or nil) or nil);
                end);
                local _ = i;
            end;
        end;

        return;
    end;

    local v378 = u369:ForemanFeet(u370);

    if not v378 then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u370 (copy)
        return u370:GetScale();
    end);
    local v379 = success and result and result or 1;
    u369:ForemanPlace("BulbGrow", CFrame.new(v378), v379);
    u369:ForemanCracks(v378 + Vector3.new(0, 0.04, 0), 5, 2.6 * v379, Color3_fromRGB_ret, 1.2);
    local v380;

    if u370 then
        v380 = u370:FindFirstChild("HumanoidRootPart");
    else
        v380 = u370;
    end;

    u369:ForemanSound("BulbSwell", v380, 0);
    local u381 = bossChar();
    u369:ForemanLater(0.9, function() -- Line: 833
        -- upvalues: u369 (copy), u370 (copy), u381 (copy)
        u369:ForemanTravel("MoteHead", function() -- Line: 834
            -- upvalues: u370 (ref)
            local v382 = u370;

            if v382 then
                v382 = v382:FindFirstChild("Torso") or (v382:FindFirstChild("MainBody") or v382:FindFirstChild("HumanoidRootPart"));
            end;

            if v382 then
                v382 = v382.Position;
            end;

            return v382;
        end, function() -- Line: 837
            -- upvalues: u381 (ref)
            local v383 = u381 and u381;

            if v383 then
                v383 = v383:FindFirstChild("Torso") or (v383:FindFirstChild("MainBody") or v383:FindFirstChild("HumanoidRootPart"));
            end;

            if v383 then
                v383 = v383.Position;
            end;

            return v383;
        end, 0.55, 1.2, function() -- Line: 840
            -- upvalues: u381 (ref), u369 (ref)
            local v384 = u381 and u381;

            if v384 then
                v384 = v384:FindFirstChild("Torso") or (v384:FindFirstChild("MainBody") or v384:FindFirstChild("HumanoidRootPart"));
            end;

            if v384 then
                local Position = v384.Position;
                local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + workspace.CurrentCamera.CFrame.LookVector * -1);
                local u385 = u381;
                local success2, result2 = pcall(function() -- Line: 65
                    -- upvalues: u385 (copy)
                    return u385:GetScale();
                end);
                u369:ForemanPlace("TealSwell", CFrame_lookAt_ret, (success2 and result2 and result2 or 1) * 0.7);
            end;
        end);
    end);
end;

local u386 = { {
        Prefix = "TW",
        Start = 0.5,
        Length = 0.5,
        Sound = "RootCoil"
    }, {
        Prefix = "RAW",
        Start = 0.7,
        Length = 0.45,
        Sound = "CocoonTear"
    }, {
        Prefix = "HW",
        Start = 0.9,
        Length = 0.4,
        Sound = "RootWhip"
    } };

local function growEase(p387) -- Line: 894
    local v388 = p387 - 1;

    return 1 + 2.4 * v388 * v388 * v388 + 1.4 * v388 * v388;
end;

local function growAnchor(p389) -- Line: 901
    local v390 = p389.Size / 2;

    if p389.Name == "Torso" then
        return p389.CFrame * Vector3.new(0, v390.Y * 0.6, v390.Z);
    end;

    if p389.Name == "Head" then
        return p389.CFrame * Vector3.new(v390.X * 0.6, -v390.Y, 0);
    end;

    return p389.CFrame * Vector3.new(0, v390.Y, 0);
end;

local function closestInBox(p391, p392, p393) -- Line: 911
    local v394 = p391:PointToObjectSpace(p393);
    local v395 = p392 / 2;
    local math_clamp_ret = math.clamp(v394.X, -v395.X, v395.X);
    local math_clamp_ret2 = math.clamp(v394.Y, -v395.Y, v395.Y);
    local math_clamp_ret3 = math.clamp(v394.Z, -v395.Z, v395.Z);

    return Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
end;

function u3.ForemanGrowRoots(u396, u397) -- Line: 917
    -- upvalues: u386 (copy), growAnchor (copy), GameSpeed (copy), RunService (copy)
    if not u397 then
        return;
    end;

    local u398 = {};

    for _, child in ipairs(u397:GetChildren()) do
        if child:IsA("BasePart") and child:GetAttribute("Phase") == "Woken" then
            local v399 = child:FindFirstChildWhichIsA("WeldConstraint");

            if v399 then
                v399 = v399.Part0 ~= child and v399.Part0 or v399.Part1;
            end;

            local v400 = child;
            local v401 = nil;

            for _, v in ipairs(u386) do
                if string.sub(v400.Name, 1, #v.Prefix) == v.Prefix then
                    v401 = v;
                    break;
                end;
            end;

            if v399 and v401 then
                local v402 = v400:Clone();

                for _, child2 in ipairs(v402:GetChildren()) do
                    child2:Destroy();
                end;

                v402.Anchored = true;
                v402.CanCollide = false;
                v402.CanQuery = false;
                v402.CanTouch = false;
                v402.Transparency = 1;
                v402.Name = "ForemanGrow";
                local v403 = v399.CFrame:ToObjectSpace(v400.CFrame);
                local Size = v400.Size;
                local v404 = v400.CFrame:PointToObjectSpace((growAnchor(v399)));
                local v405 = Size / 2;
                local math_clamp_ret = math.clamp(v404.X, -v405.X, v405.X);
                local math_clamp_ret2 = math.clamp(v404.Y, -v405.Y, v405.Y);
                local math_clamp_ret3 = math.clamp(v404.Z, -v405.Z, v405.Z);
                local Vector3_new_ret = Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
                local v406 = {
                    Part = v400,
                    Clone = v402,
                    Body = v399,
                    Rel = v403,
                    Base = Vector3_new_ret,
                    Full = v400.Size,
                    Shown = v400:GetAttribute("ShownTransparency") or 0,
                    Start = v401.Start + #u398 % 4 * 0.04,
                    Length = v401.Length
                };
                table.insert(u398, v406);
            end;
        end;
    end;

    if #u398 == 0 then
        return;
    end;

    local v407 = workspace:FindFirstChild("IgnoreFolder") or workspace;

    for _, v in ipairs(u398) do
        v.Clone.Size = v.Full * 0.02;
        v.Clone.Parent = v407;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u397 (copy)
        return u397:GetScale();
    end);
    local u408 = success and result or 1;

    for _, v in ipairs(u386) do
        u396:ForemanLater(v.Start, function() -- Line: 961
            -- upvalues: u398 (copy), v (copy), u396 (copy), u408 (copy)
            local v409 = nil;

            for _, v2 in ipairs(u398) do
                if string.sub(v2.Part.Name, 1, #v.Prefix) == v.Prefix and v2.Body.Parent then
                    v409 = v2;
                    break;
                end;
            end;

            if not v409 then
                return;
            end;

            local v410 = v409.Body.CFrame * v409.Rel * v409.Base;
            u396:ForemanPlace("RootBurst", CFrame.lookAt(v410, v410 + workspace.CurrentCamera.CFrame.LookVector * -1), u408 * 0.55);
            u396:ForemanPlace("SapSplash", CFrame.lookAt(v410, v410 + workspace.CurrentCamera.CFrame.LookVector * -1), u408 * 0.6);
            u396:ForemanSound(v.Sound, v409.Body, 0);
        end);
    end;

    local u411 = GameSpeed.Clock();
    local u412 = nil;
    u412 = RunService.Heartbeat:Connect(function() -- Line: 980
        -- upvalues: GameSpeed (ref), u411 (copy), u398 (copy), u412 (ref)
        local v413 = GameSpeed.Clock() - u411;
        local v414 = false;

        for _, v in ipairs(u398) do
            if v.Clone.Parent then
                local Part = v.Part;

                if Part.Parent and (v.Body.Parent and (v413 <= 3 and (v.Start + v.Length >= v413 or Part.Transparency > v.Shown + 0.05))) then
                    v414 = true;
                    local math_clamp_ret = math.clamp((v413 - v.Start) / v.Length, 0, 1);
                    local v415;

                    if math_clamp_ret > 0 then
                        local v416 = math_clamp_ret - 1;
                        v415 = math.max(1 + 2.4 * v416 * v416 * v416 + 1.4 * v416 * v416, 0.02) or 0.02;
                    else
                        v415 = 0.02;
                    end;

                    v.Clone.Transparency = math_clamp_ret > 0 and (v.Shown or 1) or 1;
                    v.Clone.Size = v.Full * v415;
                    v.Clone.CFrame = v.Body.CFrame * v.Rel * CFrame.new(v.Base * (1 - v415));
                else
                    v.Clone:Destroy();
                end;
            end;
        end;

        if not v414 then
            u412:Disconnect();
        end;
    end);
end;

function u3.SkillHooks.ForemanTether(u417, u418, p419, p420) -- Line: 1005
    -- upvalues: u3 (copy), FX (copy), GameSpeed (copy), RunService (copy)
    if p420 == "Mend" and (u418 and u418.Name:find("^Sap Bulb")) then
        u3.SkillHooks.ForemanBulb(u417, u418, nil, "Grow");

        return;
    end;

    local u421 = u417:ForemanTether(u418);
    local u422;

    if u418 then
        u422 = u418:FindFirstChild("Torso") or (u418:FindFirstChild("MainBody") or u418:FindFirstChild("HumanoidRootPart"));
    else
        u422 = u418;
    end;

    if p420 == "Snap" then
        local v423 = u421 and u421(0.22);

        if v423 then
            u422 = v423;
        elseif u422 then
            u422 = u422.Position + Vector3.new(0, 2, 0);
        end;

        if u422 then
            local CFrame_lookAt_ret = CFrame.lookAt(u422, u422 + workspace.CurrentCamera.CFrame.LookVector * -1);
            local success, result = pcall(function() -- Line: 65
                -- upvalues: u418 (copy)
                return u418:GetScale();
            end);
            u417:ForemanPlace("TetherSnap", CFrame_lookAt_ret, (success and result and result or 1) * 1.4);
            u417:ForemanShake(0.16, 0.18);
        end;
    else
        if p420 == "Mend" then
            if not u421 then
                if u422 then
                    local Position = u422.Position;
                    local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + workspace.CurrentCamera.CFrame.LookVector * -1);
                    local success, result = pcall(function() -- Line: 65
                        -- upvalues: u418 (copy)
                        return u418:GetScale();
                    end);
                    u417:ForemanPlace("TealSwell", CFrame_lookAt_ret, (success and result and result or 1) * 0.7);
                end;

                return;
            end;

            for i = 0, 5 do
                u417:ForemanLater(i * 0.09, function() -- Line: 1026
                    -- upvalues: u417 (copy), u421 (copy)
                    u417:ForemanTravel("MoteHead", function() -- Line: 1028
                        -- upvalues: u421 (ref)
                        return u421(1);
                    end, function() -- Line: 1030
                        -- upvalues: u421 (ref)
                        return u421(0.02);
                    end, 0.85, 0, nil);
                end);
                local _ = i;
            end;

            u417:ForemanLater(0.9, function() -- Line: 1035
                -- upvalues: u422 (copy), u417 (copy), u418 (copy)
                if u422 and u422.Parent then
                    local Position = u422.Position;
                    local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + workspace.CurrentCamera.CFrame.LookVector * -1);
                    local u424 = u418;
                    local success, result = pcall(function() -- Line: 65
                        -- upvalues: u424 (copy)
                        return u424:GetScale();
                    end);
                    u417:ForemanPlace("TealSwell", CFrame_lookAt_ret, (success and result and result or 1) * 0.7);
                end;
            end);

            return;
        end;

        if p420 == "Wake" then
            u417:ForemanGrowRoots(u418);
            local v425;

            if u421 then
                v425 = u421(1);
            else
                v425 = u421;
            end;

            if v425 then
                u417:ForemanPlace("HeartFlare", CFrame.lookAt(v425, v425 + workspace.CurrentCamera.CFrame.LookVector * -1), 1);
            end;

            if u421 then
                local Foreman = FX:FindFirstChild("Foreman");

                if Foreman then
                    Foreman = Foreman:FindFirstChild("GoldHead");
                end;

                if Foreman then
                    local Foreman2 = FX:FindFirstChild("Foreman");

                    if Foreman2 then
                        Foreman2 = Foreman2:FindFirstChild("GoldHead");
                    end;

                    Foreman = Foreman2:Clone();
                end;

                if Foreman then
                    Foreman.Parent = workspace.Terrain;

                    for _, child in ipairs(Foreman:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = true;
                            child.Size = NumberSequence.new(child.Size.Keypoints[1].Value * 2.2, 0);
                        end;
                    end;

                    u417:ForemanLater(0.2, function() -- Line: 1056
                        -- upvalues: u421 (copy), Foreman (copy), GameSpeed (ref), RunService (ref)
                        local function u428(p426) -- Line: 1057
                            -- upvalues: u421 (ref), Foreman (ref)
                            local v427 = u421(1 - p426);

                            if not v427 then
                                return false;
                            end;

                            Foreman.WorldPosition = v427;
                        end;

                        local function u429() -- Line: 1063
                            -- upvalues: Foreman (ref)
                            for _, child in ipairs(Foreman:GetChildren()) do
                                if child:IsA("ParticleEmitter") then
                                    child.Enabled = false;
                                end;
                            end;

                            game.Debris:AddItem(Foreman, 1);
                        end;

                        local u430 = GameSpeed.Clock();
                        local u431 = nil;
                        local u432 = 0.42;
                        u431 = RunService.Heartbeat:Connect(function() -- Line: 43
                            -- upvalues: u432 (copy), GameSpeed (ref), u430 (copy), u428 (copy), u431 (ref), u429 (copy)
                            local v433;

                            if u432 > 0 then
                                local v434 = (GameSpeed.Clock() - u430) / u432;
                                v433 = math.clamp(v434, 0, 1) or 1;
                            else
                                v433 = 1;
                            end;

                            local v435 = u428(v433);

                            if v433 >= 1 or v435 == false then
                                u431:Disconnect();

                                if u429 then
                                    u429();
                                end;
                            end;
                        end);
                    end);
                end;
            end;

            u417:ForemanLater(0.62, function() -- Line: 1074
                -- upvalues: u417 (copy), u418 (copy), u422 (copy)
                local v436 = u417:ForemanFeet(u418);

                if v436 then
                    local CFrame_new_ret = CFrame.new(v436);
                    local u437 = u418;
                    local success, result = pcall(function() -- Line: 65
                        -- upvalues: u437 (copy)
                        return u437:GetScale();
                    end);
                    u417:ForemanPlace("WakeFloor", CFrame_new_ret, success and result and result or 1);
                end;

                if u422 and u422.Parent then
                    local Position = u422.Position;
                    local CFrame_lookAt_ret = CFrame.lookAt(Position, Position + workspace.CurrentCamera.CFrame.LookVector * -1);
                    local u438 = u418;
                    local success, result = pcall(function() -- Line: 65
                        -- upvalues: u438 (copy)
                        return u438:GetScale();
                    end);
                    u417:ForemanPlace("TealSwell", CFrame_lookAt_ret, success and result and result or 1);
                end;

                u417:ForemanShake(0.3, 0.3);
            end);
        end;
    end;
end;

function u3.SkillHooks.ForemanLampMark(u439, p440, u441) -- Line: 1087
    if p440 then
        p440 = p440:FindFirstChild("HLamp", true);
    end;

    local u442;

    if u441 then
        u442 = u439:ForemanFeet(u441);
    else
        u442 = u441;
    end;

    if not (p440 and u442) then
        return;
    end;

    u439:ForemanCone(p440, u442, 1.3);
    u439:ForemanLater(0.15, function() -- Line: 1094
        -- upvalues: u439 (copy), u442 (copy), u441 (copy)
        local CFrame_new_ret = CFrame.new(u442);
        local u443 = u441;
        local success, result = pcall(function() -- Line: 65
            -- upvalues: u443 (copy)
            return u443:GetScale();
        end);
        u439:ForemanPlace("LampRing", CFrame_new_ret, success and result and result or 1);
    end);
end;

function u3.SkillHooks.ForemanShoring(u444, u445, p446, p447) -- Line: 1099
    -- upvalues: alive (copy)
    local v448 = u445 and u445:FindFirstChild("Head");

    if not v448 then
        if u445 then
            v448 = u445:FindFirstChild("Torso") or (u445:FindFirstChild("MainBody") or u445:FindFirstChild("HumanoidRootPart"));
        else
            v448 = u445;
        end;
    end;

    if not v448 then
        return;
    end;

    local success, result = pcall(function() -- Line: 65
        -- upvalues: u445 (copy)
        return u445:GetScale();
    end);
    local u449 = success and result and result or 1;
    local v450 = p447 == "Quick" and 0.35 or 0.7;

    if p447 ~= "Quick" then
        u444:ForemanPlace("DustFall", CFrame.new(v448.Position + Vector3.new(0, 5 * u449, 0)), u449);
        local v451;

        if u445 then
            v451 = u445:FindFirstChild("HumanoidRootPart");
        else
            v451 = u445;
        end;

        u444:ForemanSound("DustTrickle", v451, 0);
    end;

    if p447 == "Clear" then
        return;
    end;

    u444:ForemanTimber(u445, v450, 0.9);
    u444:ForemanLater(v450, function() -- Line: 1114
        -- upvalues: alive (ref), u445 (copy), u444 (copy), u449 (copy)
        local v452 = alive(u445) and u444:ForemanFeet(u445);

        if v452 then
            u444:ForemanPlace("DustImpact", CFrame.new(v452 + Vector3.new(0, 0.6, 0)), u449);
            local v453 = u445;

            if v453 then
                v453 = v453:FindFirstChild("HumanoidRootPart");
            end;

            u444:ForemanSound("TimberCrash", v453, 0);
            local v454 = u445;

            if v454 then
                v454 = v454:FindFirstChild("HumanoidRootPart");
            end;

            u444:ForemanSound("TimberSplinter", v454, 0.02);
            u444:ForemanShake(0.3, 0.25);
        end;
    end);
end;

return u3;
-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local v1 = {};
local u2 = {};

local function rootOf(p3) -- Line: 15
    if p3 then
        p3 = p3:FindFirstChild("HumanoidRootPart");
    end;

    return p3;
end;

local function stageFolder(p4) -- Line: 19
    -- upvalues: FX (copy)
    local Berserker = FX.Skills:FindFirstChild("Berserker");

    if Berserker then
        Berserker = Berserker:FindFirstChild(p4);
    end;

    return Berserker;
end;

local function rageScale(p5) -- Line: 24
    return math.clamp((p5 or 0) / 100, 0, 1.5) * 0.8 + 0.6;
end;

local function scaleSequence(p6, p7) -- Line: 28
    local v8 = {};

    for _, v in ipairs(p6.Keypoints) do
        table.insert(v8, NumberSequenceKeypoint.new(v.Time, v.Value * p7, v.Envelope * p7));
    end;

    return NumberSequence.new(v8);
end;

local function scaledTemplate(p9, p10, p11) -- Line: 36
    -- upvalues: scaleSequence (copy)
    if not (p10 and p9:GetAttribute("RageScaled") or p11 and p9:GetAttribute("RageRate")) then
        return p9, false;
    end;

    local v12 = p9:Clone();
    local v13 = p10 and (1 + (p10 - 1) * 0.3 or 1) or 1;

    for _, descendant in ipairs(v12:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            if p10 and v12:GetAttribute("RageScaled") then
                local Attribute = descendant:GetAttribute("EmitCount");

                if Attribute and Attribute > 1 then
                    local math_round_ret = math.round(Attribute * p10);
                    descendant:SetAttribute("EmitCount", (math.max(1, math_round_ret)));
                end;

                if descendant:GetAttribute("Grow") then
                    descendant.Size = scaleSequence(descendant.Size, v13);
                end;
            end;

            if p11 and v12:GetAttribute("RageRate") then
                descendant.Rate = descendant.Rate * math.clamp(p11 / 100, 0.15, 1.5);
            end;
        elseif descendant:IsA("Light") and (p10 and v12:GetAttribute("RageScaled")) then
            descendant.Brightness = descendant.Brightness * v13;
            descendant.Range = descendant.Range * v13;
        end;
    end;

    return v12, true;
end;

function v1.BerserkerPlay(u14, p15, u16, u17, u18, u19) -- Line: 64
    -- upvalues: FX (copy), GameSpeed (copy), scaledTemplate (copy)
    local Berserker = FX.Skills:FindFirstChild("Berserker");

    if Berserker then
        Berserker = Berserker:FindFirstChild(p15);
    end;

    local v20;

    if u16 then
        v20 = u16:FindFirstChild("HumanoidRootPart");
    else
        v20 = u16;
    end;

    if not (Berserker and v20) then
        return;
    end;

    local u21 = { u16 };

    if u17 then
        table.insert(u21, u17);
    end;

    for _, child in ipairs(Berserker:GetChildren()) do
        if child:IsA("Attachment") or child:IsA("BasePart") then
            GameSpeed.Delay(child:GetAttribute("Delay") or 0, function() -- Line: 74
                -- upvalues: scaledTemplate (ref), child (copy), u18 (copy), u19 (copy), u14 (copy), u16 (copy), u17 (copy), u21 (copy)
                local v22, v23 = scaledTemplate(child, u18, u19);
                u14:PlaySkillPart(v22, u16, u17, u21);

                if v23 then
                    v22:Destroy();
                end;
            end);
        elseif child:IsA("Sound") then
            u14:PlayOnBeat(child, v20, child:GetAttribute("Delay") or 0);
        elseif child:IsA("Trail") then
            u14:BerserkerTrail(child, u16);
        end;
    end;
end;

function v1.BerserkerSkill(p24, p25, p26, p27, p28) -- Line: 89
    p24:WatchRage(p26);
    local v29;

    if p28 then
        v29 = math.clamp((p28 or 0) / 100, 0, 1.5) * 0.8 + 0.6 or nil;
    else
        v29 = nil;
    end;

    p24:BerserkerPlay(p25, p26, p27, v29, p28);
end;

function v1.BerserkerBloodrage(p30, p31, p32, p33) -- Line: 95
    p30:WatchRage(p31);
    p30:BerserkerPlay(p33 or "Bloodrage", p31);
end;

function v1.BerserkerBloodthirst(p34, p35, p36, p37, p38) -- Line: 100
    p34:WatchRage(p35);
    p34:BerserkerPlay(p38 or "Bloodthirst", p35, p36);
end;

function v1.BerserkerWrathfall(p39, p40, p41, p42, p43) -- Line: 105
    p39:WatchRage(p40);
    p39:BerserkerPlay("Wrathfall", p40, p41, math.clamp((p43 or 50 or 0) / 100, 0, 1.5) * 0.8 + 0.6);
end;

function v1.FaultlineErupt(p44, p45) -- Line: 110
    p44:BerserkerPlay("Faultline", p45);
end;

local function groundPoint(p46, p47, p48) -- Line: 114
    return p46:GroundCFrame(p47, p48).Position;
end;

local Color3_fromRGB_ret = Color3.fromRGB(70, 14, 10);

local function bezier(p49, p50, p51, p52) -- Line: 126
    local v53 = 1 - p52;

    return p49 * (v53 * v53) + p50 * (2 * v53 * p52) + p51 * (p52 * p52);
end;

local function groundAt(p54, p55) -- Line: 131
    local v56 = workspace:Raycast(p54 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), p55);

    if v56 then
        return Vector3.new(p54.X, v56.Position.Y + 0.08, p54.Z), v56.Normal;
    end;

    return p54, Vector3.new(0, 1, 0);
end;

local function flatCFrame(p57, p58, p59) -- Line: 139
    local v60 = p58 - p59 * p58:Dot(p59);

    if v60.Magnitude < 0.01 then
        v60 = p58;
    end;

    return CFrame.lookAt(p57, p57 + v60.Unit, p59);
end;

local function fissureParams(p61) -- Line: 147
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local table_clone_ret = table.clone(p61);

    for _, v in { "Enemies", "Players", "IgnoreFolder" } do
        local v62 = workspace:FindFirstChild(v);

        if v62 then
            table.insert(table_clone_ret, v62);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;

    return RaycastParams_new_ret;
end;

local function effectsFolder() -- Line: 161
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function pickRock(p63) -- Line: 165
    -- upvalues: FX (copy), Random_new_ret (copy)
    local Berserker = FX.Skills:FindFirstChild("Berserker");

    if Berserker then
        Berserker = Berserker:FindFirstChild("RockKit");
    end;

    if not Berserker then
        return nil;
    end;

    local v64 = {};

    for _, child in ipairs(Berserker:GetChildren()) do
        if child:IsA("Model") and string.sub(child.Name, 1, #p63) == p63 then
            table.insert(v64, child);
        end;
    end;

    if #v64 == 0 then
        return nil;
    end;

    return v64[Random_new_ret:NextInteger(1, #v64)];
end;

local function rockScale(p65) -- Line: 178
    return p65 and 1 + (p65 - 1) * 0.35 or 1;
end;

function v1.RiseRock(p66, p67, u68, p69, p70, p71) -- Line: 182
    -- upvalues: TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret (copy)
    local u72 = p67:Clone();

    if p71 and math.abs(p71 - 1) > 0.01 then
        u72:ScaleTo(p71);
    end;

    u72:PivotTo(u68);
    u72.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = u68;
    CFrameValue.Changed:Connect(function(p73) -- Line: 191
        -- upvalues: u72 (copy)
        if u72.Parent then
            u72:PivotTo(p73);
        end;
    end);
    TweenService:Create(CFrameValue, GameSpeed.TweenInfo(0.11, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Value = p69
    }):Play();
    GameSpeed.Delay(0.11 + p70, function() -- Line: 197
        -- upvalues: u72 (copy), TweenService (ref), CFrameValue (copy), GameSpeed (ref), u68 (copy), Color3_fromRGB_ret (ref)
        if not u72.Parent then
            return;
        end;

        TweenService:Create(CFrameValue, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Value = u68
        }):Play();
        local Glow = u72:FindFirstChild("Glow");

        if Glow then
            TweenService:Create(Glow, GameSpeed.TweenInfo(0.36000000000000004), {
                Color = Color3_fromRGB_ret
            }):Play();
        end;
    end);
    local v74 = GameSpeed.Time(0.11 + p70 + 0.45) + 0.3;
    game.Debris:AddItem(u72, v74);
    game.Debris:AddItem(CFrameValue, v74);

    return u72;
end;

function v1.FissureSlab(p75, p76, p77, p78, p79, p80) -- Line: 211
    -- upvalues: pickRock (copy), Random_new_ret (copy)
    local v81 = pickRock("RockSlab");

    if not v81 then
        return;
    end;

    local v82 = p77:Cross(p78).Unit * p79;
    local v83 = p76 + v82 * Random_new_ret:NextNumber(0.12, 0.3);
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(v83, -v82, p78);
    local CFrame_Angles = CFrame.Angles;
    local v84 = Random_new_ret:NextNumber(-14, 14);
    local v85 = CFrame_fromMatrix_ret * CFrame_Angles(0, math.rad(v84), 0);
    local v86 = v85 * CFrame.new(0, -1.1, 0);
    local v87 = v85 * CFrame.new(0, Random_new_ret:NextNumber(0.1, 0.3), 0);
    local CFrame_Angles2 = CFrame.Angles;
    local v88 = Random_new_ret:NextNumber(18, 36);
    p75:RiseRock(v81, v86, v87 * CFrame_Angles2(0, 0, (math.rad(v88))), Random_new_ret:NextNumber(0.5, 0.8), (p80 and 1 + (p80 - 1) * 0.35 or 1) * Random_new_ret:NextNumber(0.65, 1));
end;

function v1.FissureChunk(p89, p90, p91, p92, p93) -- Line: 222
    -- upvalues: pickRock (copy), Random_new_ret (copy)
    local v94 = pickRock("RockChunk");

    if not v94 then
        return;
    end;

    local v95 = p90 + p91:Cross(p92).Unit * (Random_new_ret:NextNumber() < 0.5 and -1 or 1) * Random_new_ret:NextNumber(0.6, 1.4) + p91 * Random_new_ret:NextNumber(-0.4, 0.4);
    local CFrame_Angles_ret = CFrame.Angles(Random_new_ret:NextNumber(0, 6.283185307179586), Random_new_ret:NextNumber(0, 6.283185307179586), Random_new_ret:NextNumber(0, 6.283185307179586));
    local CFrame_new_ret = CFrame.new(v95);
    p89:RiseRock(v94, CFrame_new_ret * CFrame.new(0, -0.6, 0) * CFrame_Angles_ret, CFrame_new_ret * CFrame.new(0, Random_new_ret:NextNumber(0.05, 0.25), 0) * CFrame_Angles_ret, Random_new_ret:NextNumber(0.4, 0.7), (p93 and 1 + (p93 - 1) * 0.35 or 1) * Random_new_ret:NextNumber(0.7, 1.2));
end;

function v1.FissureSeam(p96, p97, p98, p99) -- Line: 232
    -- upvalues: FX (copy), Random_new_ret (copy), GameSpeed (copy), TweenService (copy), Color3_fromRGB_ret (copy)
    local Berserker = FX.Skills:FindFirstChild("Berserker");

    if Berserker then
        Berserker = Berserker:FindFirstChild("RockKit");
    end;

    if Berserker then
        Berserker = Berserker:FindFirstChild("Seam");
    end;

    local Magnitude = (p98 - p97).Magnitude;

    if not Berserker or Magnitude < 0.05 then
        return;
    end;

    local u100 = Berserker:Clone();
    local v101 = Berserker.Size.X * Random_new_ret:NextNumber(0.8, 1.3);
    u100.Size = Vector3.new(v101, Berserker.Size.Y, Magnitude + 0.12);
    local v102 = (p97 + p98) / 2 + p99 * 0.03;
    u100.CFrame = CFrame.lookAt(v102, v102 + (p98 - p97), p99);
    u100.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    GameSpeed.Delay(0.5, function() -- Line: 242
        -- upvalues: u100 (copy), TweenService (ref), GameSpeed (ref), Color3_fromRGB_ret (ref)
        if u100.Parent then
            TweenService:Create(u100, GameSpeed.TweenInfo(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Transparency = 1,
                Color = Color3_fromRGB_ret
            }):Play();
        end;
    end);
    game.Debris:AddItem(u100, GameSpeed.Time(1.6) + 0.3);
end;

function v1.FissureSegment(p103, p104, p105, p106, p107) -- Line: 250
    -- upvalues: flatCFrame (copy), Random_new_ret (copy)
    local v108 = p103:PlaceEffect(p104, workspace.Terrain, flatCFrame(p105, p106, p107));
    local Attribute = p104:GetAttribute("Spin");

    if Attribute then
        local v109 = Attribute + Random_new_ret:NextNumber(-8, 8);

        for _, child in ipairs(v108:GetChildren()) do
            if child:IsA("ParticleEmitter") and child:GetAttribute("Align") then
                child.Rotation = NumberRange.new(v109);
            end;
        end;
    end;

    p103:TriggerEmitters(v108);
end;

function v1.FissureFork(u110, u111, p112, u113, p114, p115, p116, p117) -- Line: 264
    -- upvalues: GameSpeed (copy)
    local math_floor_ret = math.floor(p114 / 1.1);
    local math_max_ret = math.max(1, math_floor_ret);
    local v118 = workspace:Raycast(p112 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), p116);
    local u119;

    if v118 then
        u119 = Vector3.new(p112.X, v118.Position.Y + 0.08, p112.Z);
        local _ = v118.Normal;
    else
        u119 = p112;
    end;

    for i = 1, math_max_ret do
        local v120 = i / math_max_ret * p114;
        local u121 = p112 + u113 * v120;
        local v122 = workspace:Raycast(u121 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), p116);
        local u123;

        if v122 then
            u121 = Vector3.new(u121.X, v122.Position.Y + 0.08, u121.Z);
            u123 = v122.Normal;
        else
            u123 = Vector3.new(0, 1, 0);
        end;

        GameSpeed.Delay(p117 + v120 / p115, function() -- Line: 272
            -- upvalues: u110 (copy), u111 (copy), u121 (copy), u113 (copy), u123 (copy), u119 (copy)
            u110:FissureSegment(u111, u121, u113, u123);
            u110:FissureSeam(u119, u121, u123);
        end);
        u119 = u121;
        local _ = i;
    end;
end;

function v1.FissureHead(p124, p125, u126, u127, u128, u129, p130) -- Line: 279
    -- upvalues: RunService (copy), GameSpeed (copy), TweenService (copy)
    local u131 = p125:Clone();
    u131.Parent = workspace.Terrain;
    local v132 = u126(0);
    local v133 = workspace:Raycast(v132 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), u129);

    if v133 then
        v132 = Vector3.new(v132.X, v133.Position.Y + 0.08, v132.Z);
        local _ = v133.Normal;
    end;

    u131.WorldPosition = v132;

    for _, descendant in ipairs(u131:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Rate = descendant.Rate * (p130 or 1);
            descendant.Enabled = true;
        end;
    end;

    local u134 = 0;
    local u135 = nil;
    u135 = RunService.Heartbeat:Connect(function(p136) -- Line: 291
        -- upvalues: u131 (copy), u135 (ref), u134 (ref), GameSpeed (ref), u128 (copy), u126 (copy), u127 (copy), u129 (copy), TweenService (ref)
        if not u131.Parent then
            u135:Disconnect();

            return;
        end;

        u134 = u134 + p136 * GameSpeed.Get();
        local math_clamp_ret = math.clamp(u134 / u128, 0, 1);
        local v137 = u126(u127 * math_clamp_ret);
        local v138 = workspace:Raycast(v137 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), u129);

        if v138 then
            v137 = Vector3.new(v137.X, v138.Position.Y + 0.08, v137.Z);
            local _ = v138.Normal;
        end;

        u131.WorldPosition = v137;

        if math_clamp_ret >= 1 then
            u135:Disconnect();

            for _, descendant in ipairs(u131:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                elseif descendant:IsA("Light") then
                    TweenService:Create(descendant, GameSpeed.TweenInfo(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();
                end;
            end;

            game.Debris:AddItem(u131, 1.2);
        end;
    end);
end;

function v1.FissureBranch(u139, p140, u141, p142, p143, p144, u145, p146) -- Line: 313
    -- upvalues: Random_new_ret (copy), GameSpeed (copy)
    local v147 = (p142 - u141) * Vector3.new(1, 0, 1);
    local Magnitude = v147.Magnitude;
    local Segment = p140:FindFirstChild("Segment");

    if Magnitude < 0.5 or not Segment then
        return;
    end;

    local v148 = v147.Unit:Cross(Vector3.new(0, 1, 0));
    local v149 = u141:Lerp(p142, Random_new_ret:NextNumber(0.4, 0.55)) + v148 * (p146 * Magnitude * Random_new_ret:NextNumber(0.06, 0.13));
    local u150 = {};
    local v151 = 0;
    local u152 = {};

    for i = 0, 32 do
        local v153 = i / 32;
        local v154 = 1 - v153;
        local v155 = u141 * (v154 * v154) + v149 * (2 * v154 * v153) + p142 * (v153 * v153);

        if i > 0 then
            v151 = v151 + (v155 - u150[i]).Magnitude;
        end;

        u150[i + 1] = v155;
        u152[i + 1] = v151;
        local _ = i;
    end;

    local v156 = v151 / p143;
    local math_floor_ret = math.floor(v151 / 1.4);
    local math_max_ret = math.max(1, math_floor_ret);

    local function sample(p157) -- Line: 331
        -- upvalues: u150 (copy), u152 (copy)
        for i = 2, #u150 do
            if p157 <= u152[i] then
                local v158 = u152[i] - u152[i - 1];

                return u150[i - 1]:Lerp(u150[i], v158 > 0 and ((p157 - u152[i - 1]) / v158 or 0) or 0), (u150[i] - u150[i - 1]).Unit;
            end;

            local _ = i;
        end;

        return u150[#u150], (u150[#u150] - u150[#u150 - 1]).Unit;
    end;

    for i = 1, math_max_ret do
        local v159 = i / math_max_ret * v151;
        local u160, u161 = sample(v159);

        if i < math_max_ret then
            u160 = u160 + u161:Cross(Vector3.new(0, 1, 0)) * Random_new_ret:NextNumber(-0.35, 0.35);
        end;

        local v162 = workspace:Raycast(u160 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), p144);
        local u163;

        if v162 then
            u160 = Vector3.new(u160.X, v162.Position.Y + 0.08, u160.Z);
            u163 = v162.Normal;
        else
            u163 = Vector3.new(0, 1, 0);
        end;

        local u164 = {};

        if i > 1 and i < math_max_ret then
            local v165 = Random_new_ret:NextNumber();
            u164 = v165 < 0.22 and { 1, -1 } or (v165 < 0.8 and { i % 2 == 0 and 1 or -1 } or u164);
        end;

        local u166;

        if i < math_max_ret then
            u166 = Random_new_ret:NextNumber() < 0.3;
        else
            u166 = false;
        end;

        GameSpeed.Delay(v159 / v156, function() -- Line: 363
            -- upvalues: u139 (copy), Segment (copy), u160 (copy), u161 (copy), u163 (copy), u141 (copy), u164 (ref), u145 (copy), u166 (copy)
            u139:FissureSegment(Segment, u160, u161, u163);
            u139:FissureSeam(u141, u160, u163);

            for _, v in ipairs(u164) do
                u139:FissureSlab(u160, u161, u163, v, u145);
            end;

            if u166 then
                u139:FissureChunk(u160, u161, u163, u145);
            end;
        end);
        u141 = u160;
        local _ = i;
    end;

    local Fork = p140:FindFirstChild("Fork");

    if Fork and v151 > 8 then
        for i = 1, Random_new_ret:NextInteger(1, 2) do
            local v167 = v151 * Random_new_ret:NextNumber(0.3, 0.75);
            local v168, v169 = sample(v167);
            local v170 = Random_new_ret:NextNumber(25, 45);
            local math_rad_ret = math.rad(v170);
            local v171 = Random_new_ret:NextNumber() < 0.5 and -1 or 1;
            u139:FissureFork(Fork, v168, CFrame.fromAxisAngle(Vector3.new(0, 1, 0), math_rad_ret * v171):VectorToWorldSpace(v169), Random_new_ret:NextNumber(2.5, 4.5), v156, p144, v167 / v156);
            local _ = i;
        end;
    end;

    local Head = p140:FindFirstChild("Head");

    if Head then
        u139:FissureHead(Head, sample, v151, p143, p144, u145);
    end;
end;

function v1.FissureCrater(p172, p173, p174, p175) -- Line: 390
    -- upvalues: Random_new_ret (copy)
    local v176 = Random_new_ret:NextNumber(0, 6.283185307179586);

    for i = 1, 4 do
        local v177 = v176 + i / 4 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.25, 0.25);
        local math_cos_ret = math.cos(v177);
        local math_sin_ret = math.sin(v177);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local v178 = p173 + Vector3_new_ret * Random_new_ret:NextNumber(0.3, 0.5);
        local v179 = workspace:Raycast(v178 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), p174);
        local v180;

        if v179 then
            v178 = Vector3.new(v178.X, v179.Position.Y + 0.08, v178.Z);
            v180 = v179.Normal;
        else
            v180 = Vector3.new(0, 1, 0);
        end;

        p172:FissureSlab(v178, v180:Cross(Vector3_new_ret).Unit, v180, 1, p175);
        local _ = i;
    end;
end;

function v1.FissureSpikes(u181, p182, p183, p184, p185) -- Line: 401
    -- upvalues: Random_new_ret (copy), pickRock (copy), GameSpeed (copy)
    local Position = u181:GroundCFrame(p182, p183).Position;
    local Parent = p182.Parent;
    local v186 = Parent and (Parent:IsA("Model") and Parent:GetExtentsSize()) or Vector3.new(2, 5, 2);
    local v187 = math.max(v186.X, v186.Z) * 0.6;
    local math_clamp_ret = math.clamp(v187, 1.5, 4.5);
    local v188 = Random_new_ret:NextInteger(4, 5);
    local v189 = Random_new_ret:NextNumber(0, 6.283185307179586);

    for i = 1, v188 do
        local u190 = pickRock("RockSpike");

        if not u190 then
            return;
        end;

        local v191 = v189 + i / v188 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.3, 0.3);
        local math_cos_ret = math.cos(v191);
        local math_sin_ret = math.sin(v191);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local v192 = Position + Vector3_new_ret * math_clamp_ret * Random_new_ret:NextNumber(0.85, 1.15);
        local v193 = workspace:Raycast(v192 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), p184);
        local v194;

        if v193 then
            v192 = Vector3.new(v192.X, v193.Position.Y + 0.08, v192.Z);
            v194 = v193.Normal;
        else
            v194 = Vector3.new(0, 1, 0);
        end;

        local CFrame_lookAt_ret = CFrame.lookAt(v192, v192 + Vector3_new_ret, v194);
        local u195 = (p185 and (1 + (p185 - 1) * 0.35 or 1) or 1) * Random_new_ret:NextNumber(0.7, 1.05);
        local CFrame_Angles = CFrame.Angles;
        local v196 = Random_new_ret:NextNumber(14, 30);
        local u197 = CFrame_lookAt_ret * CFrame_Angles(-math.rad(v196), 0, 0) * CFrame.Angles(0, Random_new_ret:NextNumber(0, 6.283185307179586), 0);
        local u198 = u197 * CFrame.new(0, -(u190:GetExtentsSize().Y * u195 + 0.3), 0);
        GameSpeed.Delay(Random_new_ret:NextNumber(0, 0.06), function() -- Line: 418
            -- upvalues: u181 (copy), u190 (copy), u198 (copy), u197 (copy), Random_new_ret (ref), u195 (copy)
            u181:RiseRock(u190, u198, u197, Random_new_ret:NextNumber(0.6, 0.85), u195);
        end);
        local _ = i;
    end;
end;

function v1.BerserkerEarthsplitter(u199, u200, p201, p202, p203, p204) -- Line: 424
    -- upvalues: FX (copy), fissureParams (copy), GameSpeed (copy)
    local v205;

    if u200 then
        v205 = u200:FindFirstChild("HumanoidRootPart");
    else
        v205 = u200;
    end;

    local Berserker = FX.Skills:FindFirstChild("Berserker");

    if Berserker then
        Berserker = Berserker:FindFirstChild("Rift");
    end;

    if not Berserker then
        Berserker = FX.Skills:FindFirstChild("Berserker");

        if Berserker then
            Berserker = Berserker:FindFirstChild("Wave");
        end;
    end;

    if not (v205 and (p203 and Berserker)) then
        return;
    end;

    local u206 = p204 and math.clamp((p204 or 0) / 100, 0, 1.5) * 0.8 + 0.6 or nil;
    local u207 = { u200 };
    local v208 = p202 or 40;

    for _, v in ipairs(p201 or {}) do
        table.insert(u207, v);
    end;

    local u209 = fissureParams(u207);
    local v210 = workspace:Raycast(p203 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), u209);
    local v211;

    if v210 then
        v211 = Vector3.new(p203.X, v210.Position.Y + 0.08, p203.Z);
        local _ = v210.Normal;
    else
        v211 = p203;
    end;

    local RightVector = v205.CFrame.RightVector;
    u199:PlaySkillSound(Berserker:FindFirstChild("BerserkerFissureRun"), v205);
    u199:FissureCrater(v211, u209, u206);

    for i, v in ipairs(p201 or {}) do
        local u212;

        if v then
            u212 = v:FindFirstChild("HumanoidRootPart");
        else
            u212 = v;
        end;

        if u212 then
            local Position = u199:GroundCFrame(u212, u207).Position;
            local math_max_ret = math.max(((u212.Position - p203) * Vector3.new(1, 0, 1)).Magnitude / v208, 0.05);
            local v213 = (Position - v211):Dot(RightVector);
            u199:FissureBranch(Berserker, v211, Position, math_max_ret, u209, u206, math.abs(v213) > 1.5 and math.sign(v213) or (i % 2 == 0 and 1 or -1));
            GameSpeed.Delay(math_max_ret, function() -- Line: 448
                -- upvalues: u212 (copy), u200 (copy), Berserker (copy), u199 (copy), v (copy), u207 (copy), u209 (copy), u206 (copy)
                if not (u212.Parent and u200.Parent) then
                    return;
                end;

                for _, child in ipairs(Berserker:GetChildren()) do
                    if child:GetAttribute("Arrive") then
                        u199:PlaySkillPart(child, v, nil, u207);
                    end;
                end;

                u199:FissureSpikes(u212, u207, u209, u206);
                u199:PlaySkillSound(Berserker:FindFirstChild("BerserkerFissureBurst"), u212);
            end);
        end;
    end;
end;

local u214 = Enum.RenderPriority.Camera.Value + 5;
local u215 = 0;

local function hideCharacter(u216, p217) -- Line: 465
    -- upvalues: u215 (ref), RunService (copy), u214 (copy)
    for _, descendant in ipairs(u216:GetDescendants()) do
        if (descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or (descendant:IsA("Beam") or descendant:IsA("Light")))) and descendant.Enabled then
            p217[descendant] = true;
            descendant.Enabled = false;
        end;
    end;

    local function apply() -- Line: 474
        -- upvalues: u216 (copy)
        for _, descendant in ipairs(u216:GetDescendants()) do
            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                descendant.LocalTransparencyModifier = 1;
            end;
        end;
    end;

    apply();
    u215 = u215 + 1;
    local v218 = "WrathHide" .. u215;
    RunService:BindToRenderStep(v218, u214, apply);

    return v218;
end;

local function showCharacter(p219, p220, p221) -- Line: 488
    -- upvalues: RunService (copy)
    if p221 then
        pcall(RunService.UnbindFromRenderStep, RunService, p221);
    end;

    for _, descendant in ipairs(p219:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 0;
        end;
    end;

    for i in pairs(p220) do
        if i.Parent then
            i.Enabled = true;
        end;
    end;

    table.clear(p220);
end;

local function setEmitters(p222, p223) -- Line: 505
    for _, descendant in ipairs(p222:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant.Parent.Name ~= "Charge" then
            descendant.Enabled = p223;
        end;
    end;
end;

function v1.RageBurst(p224, p225, p226) -- Line: 513
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if not p225 then
        return;
    end;

    local v227 = p224:PlaceEffect(p225, workspace.Terrain, CFrame.new(p226));
    p224:TriggerEmitters(v227);

    for _, descendant in ipairs(v227:GetDescendants()) do
        if descendant:IsA("Light") and descendant:GetAttribute("Fade") then
            TweenService:Create(descendant, GameSpeed.TweenInfo(descendant:GetAttribute("Fade"), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
        end;
    end;
end;

function v1.WrathFlash(p228) -- Line: 524
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Lighting = game:GetService("Lighting");
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "WrathFlash";
    ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 222, 222);
    ColorCorrectionEffect.Brightness = 0.04;
    ColorCorrectionEffect.Contrast = 0.2;
    ColorCorrectionEffect.Saturation = 0.1;
    ColorCorrectionEffect.Parent = Lighting;
    TweenService:Create(ColorCorrectionEffect, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0,
        Contrast = 0,
        Saturation = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play();
    game.Debris:AddItem(ColorCorrectionEffect, GameSpeed.Time(0.45) + 0.1);
end;

function v1.WrathCrater(u229, p230, p231, p232, p233, p234) -- Line: 537
    -- upvalues: fissureParams (copy), Random_new_ret (copy), pickRock (copy), GameSpeed (copy), FX (copy)
    local v235 = fissureParams({ p230, p231 });
    local v236 = p232:PointToWorldSpace(p233 or Vector3.new(0, 0, -4.4));
    local v237 = workspace:Raycast(v236 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), v235);

    if v237 then
        v236 = Vector3.new(v236.X, v237.Position.Y + 0.08, v236.Z);
        local _ = v237.Normal;
    end;

    local v238 = (p234 or 1) * 1.6;
    u229:WrathFlash();
    local v239 = Random_new_ret:NextNumber(0, 6.283185307179586);

    for i = 1, 9 do
        local v240 = v239 + i / 9 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.2, 0.2);
        local math_cos_ret = math.cos(v240);
        local math_sin_ret = math.sin(v240);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local v241 = v236 + Vector3_new_ret * Random_new_ret:NextNumber(0.9, 1.6);
        local v242 = workspace:Raycast(v241 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), v235);
        local v243;

        if v242 then
            v241 = Vector3.new(v241.X, v242.Position.Y + 0.08, v241.Z);
            v243 = v242.Normal;
        else
            v243 = Vector3.new(0, 1, 0);
        end;

        u229:FissureSlab(v241, v243:Cross(Vector3_new_ret).Unit, v243, 1, v238);
        local _ = i;
    end;

    local v244 = Random_new_ret:NextInteger(7, 8);
    local v245 = Random_new_ret:NextNumber(0, 6.283185307179586);

    for i = 1, v244 do
        local u246 = pickRock("RockSpike");

        if not u246 then
            break;
        end;

        local v247 = v245 + i / v244 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.25, 0.25);
        local math_cos_ret = math.cos(v247);
        local math_sin_ret = math.sin(v247);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local v248 = Random_new_ret:NextNumber(4.2, 5.6);
        local v249 = v236 + Vector3_new_ret * v248;
        local v250 = workspace:Raycast(v249 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), v235);
        local v251;

        if v250 then
            v249 = Vector3.new(v249.X, v250.Position.Y + 0.08, v249.Z);
            v251 = v250.Normal;
        else
            v251 = Vector3.new(0, 1, 0);
        end;

        local CFrame_lookAt_ret = CFrame.lookAt(v249, v249 + Vector3_new_ret, v251);
        local u252 = (p234 and (1 + (p234 - 1) * 0.35 or 1) or 1) * Random_new_ret:NextNumber(1.25, 1.75);
        local CFrame_Angles = CFrame.Angles;
        local v253 = Random_new_ret:NextNumber(18, 34);
        local u254 = CFrame_lookAt_ret * CFrame_Angles(-math.rad(v253), 0, 0) * CFrame.Angles(0, Random_new_ret:NextNumber(0, 6.283185307179586), 0);
        local u255 = u254 * CFrame.new(0, -(u246:GetExtentsSize().Y * u252 + 0.4), 0);
        GameSpeed.Delay(0.04 + v248 * 0.012 + Random_new_ret:NextNumber(0, 0.04), function() -- Line: 564
            -- upvalues: u229 (copy), u246 (copy), u255 (copy), u254 (copy), Random_new_ret (ref), u252 (copy)
            u229:RiseRock(u246, u255, u254, Random_new_ret:NextNumber(0.9, 1.2), u252);
        end);
        local _ = i;
    end;

    local Berserker = FX.Skills:FindFirstChild("Berserker");

    if Berserker then
        Berserker = Berserker:FindFirstChild("Rift");
    end;

    if Berserker then
        local v256 = Random_new_ret:NextNumber(0, 6.283185307179586);

        for i = 1, 6 do
            local v257 = v256 + i / 6 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.3, 0.3);
            local math_cos_ret = math.cos(v257);
            local math_sin_ret = math.sin(v257);
            local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
            local v258 = Random_new_ret:NextNumber(6, 9.5);
            local v259 = v236 + Vector3_new_ret * v258;
            local v260 = workspace:Raycast(v259 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0), v235);

            if v260 then
                v259 = Vector3.new(v259.X, v260.Position.Y + 0.08, v259.Z);
                local _ = v260.Normal;
            end;

            u229:FissureBranch(Berserker, v236, v259, v258 / 55, v235, p234, Random_new_ret:NextNumber() < 0.5 and -1 or 1);
            local _ = i;
        end;
    end;
end;

local function stageClient() -- Line: 584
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

function v1.WrathLift(p261, p262, p263) -- Line: 597
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Parent = script.Parent.Parent;

    if Parent then
        Parent = Parent:FindFirstChild("ClientHandler");
    end;

    local v264;

    if Parent then
        local v265;
        v265, v264 = pcall(require, Parent);

        if not (v265 and (type(v264) == "table" and v264.State == "Game")) then
            v264 = nil;
        end;
    else
        v264 = nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (v264 and (p262 and (p262.Top and (p262.Bottom and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable)))) then
        return nil;
    end;

    local CFrame2 = workspace_CurrentCamera.CFrame;
    local v266 = CFrame2.LookVector * Vector3.new(1, 0, 1);
    local v267 = CFrame2.Position - (v266.Magnitude > 0.01 and v266.Unit or Vector3.new(0, 0, -1)) * 7 + Vector3.new(0, 1, 0);
    local CFrame_lookAt_ret = CFrame.lookAt(v267, v267 + ((p262.Top - v267).Unit + (p262.Bottom - v267).Unit).Unit);

    if v264.StageTween then
        v264.StageTween:Cancel();
    end;

    local v268 = TweenService:Create(workspace_CurrentCamera, GameSpeed.TweenInfo(p263, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = CFrame_lookAt_ret
    });
    v264.StageTween = v268;
    v268:Play();

    return v268;
end;

function v1.WrathSettle(p269, p270, p271) -- Line: 620
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if not p270 then
        return;
    end;

    local Parent = script.Parent.Parent;

    if Parent then
        Parent = Parent:FindFirstChild("ClientHandler");
    end;

    local v272;

    if Parent then
        local v273;
        v273, v272 = pcall(require, Parent);

        if not (v273 and (type(v272) == "table" and v272.State == "Game")) then
            v272 = nil;
        end;
    else
        v272 = nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (v272 and (v272.StageTween == p270 and (v272.StageCamera and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable))) then
        return;
    end;

    local v274 = TweenService:Create(workspace_CurrentCamera, GameSpeed.TweenInfo(p271, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        CFrame = v272.StageCamera
    });
    v272.StageTween = v274;
    v274:Play();
end;

function v1.BerserkerWrathfallRage(u275, u276, u277, u278, u279, u280) -- Line: 634
    -- upvalues: FX (copy), GameSpeed (copy), setEmitters (copy), showCharacter (copy), hideCharacter (copy), RunService (copy), Random_new_ret (copy)
    u275:WatchRage(u276);
    local u281;

    if u276 then
        u281 = u276:FindFirstChild("HumanoidRootPart");
    else
        u281 = u276;
    end;

    if not (u281 and (u278 and u280)) then
        return;
    end;

    local u282 = math.clamp((u279 or 50 or 0) / 100, 0, 1.5) * 0.8 + 0.6;
    u275:BerserkerPlay("WrathfallRage", u276, u277, u282, u279);
    local Berserker = FX.Skills:FindFirstChild("Berserker");

    if Berserker then
        Berserker = Berserker:FindFirstChild("RageBall");
    end;

    if not Berserker then
        return;
    end;

    local u283 = {};
    local u284 = nil;
    local u285 = nil;
    local u286 = false;
    local u287 = false;
    local u288 = false;
    local u289 = u278.SlamAnimation and tostring(u278.SlamAnimation);
    local u290 = u280.Position + Vector3.new(0, u278.Height or 22.5, 0);
    local v291 = u276:FindFirstChildOfClass("Humanoid");

    if v291 then
        v291 = v291:FindFirstChildOfClass("Animator");
    end;

    local u292 = nil;
    local u293 = nil;
    GameSpeed.Delay(math.max(0, (u278.Vanish or 0.9) - 0.2), function() -- Line: 654
        -- upvalues: u276 (copy), u293 (ref), u275 (copy), u290 (copy), u280 (copy)
        if u276.Parent then
            u293 = u275:WrathLift({
                Top = u290 + Vector3.new(0, 3, 0),
                Bottom = u280.Position - Vector3.new(0, 3, 0)
            }, 0.55);
        end;
    end);

    local function reveal() -- Line: 660
        -- upvalues: u287 (ref), u286 (ref), u292 (ref), u285 (ref), u290 (copy), setEmitters (ref), showCharacter (ref), u276 (copy), u283 (copy), u284 (ref), u275 (copy), u293 (ref), Berserker (copy), u278 (copy), GameSpeed (ref), u277 (copy), u282 (copy), u279 (copy), u280 (copy)
        if u287 or not u286 then
            return;
        end;

        u287 = true;

        if u292 then
            u292:Disconnect();
        end;

        local v294 = u285 and (u285.PrimaryPart and u285.PrimaryPart.Position) or u290;

        if u285 then
            setEmitters(u285, false);
            local Glow = u285.Core:FindFirstChild("Glow");

            if Glow then
                Glow.Enabled = false;
            end;

            local Streak = u285.Core:FindFirstChild("Streak");

            if Streak then
                Streak.Enabled = false;
            end;

            game.Debris:AddItem(u285, 0.8);
        end;

        showCharacter(u276, u283, u284);
        u275:WrathSettle(u293, 0.32);
        u275:RageBurst(Berserker:FindFirstChild("Pop"), v294);
        local v295 = u275:BodyPart(u276);
        local v296 = u278.Contact or 0.25;

        if v295 then
            local Streak = Berserker.Ball.Core:FindFirstChild("Streak");

            if Streak then
                local Attachment = Instance.new("Attachment");
                Attachment.Position = Vector3.new(0, 1.1, 0);
                Attachment.Parent = v295;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.Position = Vector3.new(0, -1.1, 0);
                Attachment2.Parent = v295;
                local u297 = Streak:Clone();
                u297.Attachment0 = Attachment;
                u297.Attachment1 = Attachment2;
                u297.Enabled = true;
                u297.Parent = v295;
                GameSpeed.Delay(v296 + 0.02, function() -- Line: 698
                    -- upvalues: u297 (copy), Attachment (copy), Attachment2 (copy)
                    u297.Enabled = false;
                    game.Debris:AddItem(u297, u297.Lifetime + 0.1);
                    game.Debris:AddItem(Attachment, u297.Lifetime + 0.1);
                    game.Debris:AddItem(Attachment2, u297.Lifetime + 0.1);
                end);
            end;

            local DropFlame = Berserker:FindFirstChild("DropFlame");

            if DropFlame then
                local u298 = DropFlame:Clone();
                u298.Enabled = true;
                u298.Parent = v295;
                GameSpeed.Delay(v296, function() -- Line: 710
                    -- upvalues: u298 (copy)
                    u298.Enabled = false;
                    game.Debris:AddItem(u298, 0.5);
                end);
            end;
        end;

        u275:BerserkerPlay("WrathfallSlam", u276, u277, u282, u279);
        GameSpeed.Delay(v296, function() -- Line: 717
            -- upvalues: u276 (ref), u275 (ref), u277 (ref), u280 (ref), u278 (ref), u282 (ref)
            if u276.Parent then
                u275:WrathCrater(u276, u277, u280, u278.ContactOffset, u282);
            end;
        end);
    end;

    if v291 and u289 then
        u292 = v291.AnimationPlayed:Connect(function(p299) -- Line: 725
            -- upvalues: u289 (copy), u288 (ref), reveal (copy)
            if p299.Animation and string.find(p299.Animation.AnimationId, u289, 1, true) then
                u288 = true;
                reveal();
            end;
        end);
    end;

    GameSpeed.Delay(u278.Vanish or 0.9, function() -- Line: 733
        -- upvalues: u276 (copy), u275 (copy), u281 (copy), u284 (ref), hideCharacter (ref), u283 (copy), Berserker (copy), u285 (ref), setEmitters (ref), u278 (copy), u290 (copy), RunService (ref), u287 (ref), GameSpeed (ref), Random_new_ret (ref), u286 (ref), u288 (ref), reveal (copy)
        if not u276.Parent then
            return;
        end;

        local v300 = u275:BodyPart(u276);
        local u301 = v300 and v300.Position or u281.Position;
        u284 = hideCharacter(u276, u283);
        u275:RageBurst(Berserker:FindFirstChild("Form"), u301);
        u285 = Berserker.Ball:Clone();
        u285:PivotTo(CFrame.new(u301));
        u285.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        setEmitters(u285, true);
        local Streak = u285.Core:FindFirstChild("Streak");

        if Streak then
            Streak.Enabled = true;
        end;

        local Glow = u285.Core:FindFirstChild("Glow");
        local u302 = Glow and (Glow.Brightness or 5) or 5;
        local Pull = u285.Charge:FindFirstChild("Pull");
        local u303 = u278.Flight or 0.75;
        local u304 = u278.Hover or 0.18;
        local v305 = u301:Lerp(u290, 0.5);
        local X = v305.X;
        local v306 = math.max(u301.Y, u290.Y) + 7;
        local Vector3_new_ret = Vector3.new(X, v306, v305.Z);
        local u307 = 0;
        local u308 = nil;
        u308 = RunService.Heartbeat:Connect(function(p309) -- Line: 756
            -- upvalues: u287 (ref), u285 (ref), u308 (ref), u307 (ref), GameSpeed (ref), u303 (copy), u301 (copy), Vector3_new_ret (ref), u290 (ref), u304 (copy), Random_new_ret (ref), Pull (copy), Glow (copy), u302 (copy), u286 (ref), u288 (ref), reveal (ref)
            if u287 or not u285.Parent then
                u308:Disconnect();

                return;
            end;

            u307 = u307 + p309 * GameSpeed.Get();

            if u307 < u303 then
                local v310 = 1 - (1 - u307 / u303) ^ 2.2;
                local v311 = 1 - v310;
                u285:PivotTo(CFrame.new(u301 * (v311 * v311) + Vector3_new_ret * (2 * v311 * v310) + u290 * (v310 * v310)));

                return;
            end;

            local math_clamp_ret = math.clamp((u307 - u303) / u304, 0, 1);
            local v312 = Random_new_ret:NextNumber(-1, 1);
            local v313 = Random_new_ret:NextNumber(-1, 1);
            local v314 = Vector3.new(v312, v313, Random_new_ret:NextNumber(-1, 1)) * 0.12 * math_clamp_ret;
            u285:PivotTo(CFrame.new(u290 + v314));

            if Pull and not Pull.Enabled then
                Pull.Enabled = true;
            end;

            if Glow then
                Glow.Brightness = u302 + math_clamp_ret * 6;
            end;

            if u307 >= u303 + u304 then
                u286 = true;

                if u288 then
                    reveal();
                end;
            end;
        end);
        GameSpeed.Delay(u303 + u304 + 0.35, function() -- Line: 784
            -- upvalues: u286 (ref), reveal (ref)
            u286 = true;
            reveal();
        end);
    end);
end;

function v1.BerserkerBloodstorm(p315, p316, p317) -- Line: 791
    p315:WatchRage(p316);
    p315:BerserkerPlay("Bloodstorm", p316, p317);
end;

function v1.RageGain(p318, p319, p320, p321, p322) -- Line: 796
    p318:WatchRage(p319);

    if not (p320 and p321) then
        return;
    end;

    local v323 = p320 - p321;

    if p322 and (p322 <= p320 and v323 < p322) then
        p318:BerserkerPlay("RageFull", p319);

        return;
    end;

    if v323 < 50 and (p320 >= 50 and (not p322 or p322 > 50)) then
        p318:BerserkerPlay("RageSurge", p319);
    end;
end;

function v1.RageSpend(p324, p325) -- Line: 807
    p324:WatchRage(p325);
end;

local function curveValue(p326, p327, p328, p329, p330) -- Line: 811
    return p326 < p327 and 0 or p329 + (p330 - p329) * math.clamp((p326 - p327) / (p328 - p327), 0, 1);
end;

local function weaponOf(p331) -- Line: 818
    local Attribute = p331:GetAttribute("Weapon");

    if Attribute then
        Attribute = p331:FindFirstChild(Attribute);
    end;

    if Attribute then
        return Attribute;
    end;

    for _, child in ipairs(p331:GetChildren()) do
        if child:IsA("Model") and (child:FindFirstChild("Blade") and child.Blade:FindFirstChild("TrailAttach1")) then
            return child;
        end;
    end;
end;

function v1.BerserkerTrail(p332, u333, u334) -- Line: 831
    -- upvalues: GameSpeed (copy), weaponOf (copy)
    GameSpeed.Delay(u333:GetAttribute("Delay") or 0, function() -- Line: 832
        -- upvalues: u334 (copy), weaponOf (ref), u333 (copy), GameSpeed (ref)
        local v335 = u334 and u334.Parent and weaponOf(u334);

        if v335 then
            v335 = v335:FindFirstChild("Blade");
        end;

        if not (v335 and (v335:FindFirstChild("TrailAttach1") and v335:FindFirstChild("TrailAttach2"))) then
            return;
        end;

        local u336 = u333:Clone();
        u336.Attachment0 = v335.TrailAttach1;
        u336.Attachment1 = v335.TrailAttach2;
        u336.Enabled = true;
        u336.Parent = v335;
        GameSpeed.Delay(u333:GetAttribute("Duration") or 0.15, function() -- Line: 841
            -- upvalues: u336 (copy)
            u336.Enabled = false;
            game.Debris:AddItem(u336, u336.Lifetime + 0.1);
        end);
    end);
end;

local function attachPart(p337, p338, p339) -- Line: 848
    local v340 = p337:Clone();
    v340.Anchored = false;
    v340.Massless = true;
    v340.CanCollide = false;
    v340.CanQuery = false;
    v340.CanTouch = false;
    v340.CFrame = p338.CFrame * p339;
    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = p338;
    WeldConstraint.Part1 = v340;
    WeldConstraint.Parent = v340;
    v340.Parent = p338;

    return v340;
end;

local function setEnabled(p341, p342) -- Line: 864
    for _, descendant in ipairs(p341:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p342;
        end;
    end;
end;

local function easeTo(p343, p344) -- Line: 872
    -- upvalues: TweenService (copy), GameSpeed (copy)
    TweenService:Create(p343, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p344):Play();
end;

function v1.BuildRageGlow(p345, p346, p347) -- Line: 876
    -- upvalues: FX (copy), weaponOf (copy)
    local Berserker = FX.Skills:FindFirstChild("Berserker");

    if Berserker then
        Berserker = Berserker:FindFirstChild("Glow");
    end;

    local v348;

    if p346 then
        v348 = p346:FindFirstChild("HumanoidRootPart");
    else
        v348 = p346;
    end;

    local v349 = p345:BodyPart(p346);

    if not (Berserker and (v348 and v349)) then
        return;
    end;

    local u350 = {};

    local function track(p351, p352) -- Line: 882
        -- upvalues: u350 (copy)
        table.insert(u350, {
            Item = p351,
            Template = p352
        });
    end;

    local BodyEmbers = Berserker:FindFirstChild("BodyEmbers");

    if BodyEmbers then
        local v353 = BodyEmbers:Clone();
        v353.Rate = 0;
        v353.Enabled = true;
        v353.Parent = v349;
        table.insert(u350, {
            Item = v353,
            Template = BodyEmbers
        });
    end;

    local v354 = weaponOf(p346);
    local v355;

    if v354 then
        v355 = v354:FindFirstChild("Blade");
    else
        v355 = v354;
    end;

    local BladeMotes = Berserker:FindFirstChild("BladeMotes");

    if v355 and BladeMotes then
        local v356 = BladeMotes:Clone();
        v356.Rate = 0;
        v356.Enabled = true;
        v356.Parent = v355;
        table.insert(u350, {
            Item = v356,
            Template = BladeMotes
        });
    end;

    local HandFlames = Berserker:FindFirstChild("HandFlames");
    local v357;

    if v354 then
        v357 = v354:FindFirstChild("Main");
    else
        v357 = v354;
    end;

    if v357 and HandFlames then
        for _, child in ipairs(HandFlames:GetChildren()) do
            local v358 = child:IsA("Attachment") and v354:FindFirstChild(child:GetAttribute("Part") or "Grip");

            if v358 and v358:IsA("BasePart") then
                local v359 = child:Clone();
                v359.Parent = v358;
                v359.WorldPosition = v357.CFrame:PointToWorldSpace(child.Position);
                local v360 = child;

                for _, child2 in ipairs(v359:GetChildren()) do
                    local v361 = v360:FindFirstChild(child2.Name);

                    if child2:IsA("ParticleEmitter") and v361 then
                        child2.Rate = 0;
                        child2.Enabled = true;
                        table.insert(u350, {
                            Item = child2,
                            Template = v361
                        });
                    end;
                end;

                table.insert(u350, {
                    Item = v359,
                    Template = v360
                });
            end;
        end;
    end;

    local GlowLight = Berserker:FindFirstChild("GlowLight");

    if GlowLight then
        local v362 = GlowLight:Clone();
        v362.Brightness = 0;
        v362.Parent = v348;
        table.insert(u350, {
            Item = v362,
            Template = GlowLight
        });
    end;

    p347.Glow = u350;
end;

function v1.UpdateRageGlow(p363, p364, p365) -- Line: 934
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local v366 = p364:GetAttribute("Rage") or 0;
    local v367 = p364:GetAttribute("RageCap") or 100;
    local v368 = v366 / math.max(v367, 1) * 100;
    local v369 = p364:GetAttribute("Dead") and 0 or v368;

    for _, v in ipairs(p365.Glow or {}) do
        local Template = v.Template;
        local v370 = Template:GetAttribute("CurveLow") or 10;
        local v371 = Template:GetAttribute("CurveHigh") or 100;
        local v372 = Template:GetAttribute("From") or 0;
        local v373 = Template:GetAttribute("To") or 1;
        local v374 = v369 < v370 and 0 or v372 + (v373 - v372) * math.clamp((v369 - v370) / (v371 - v370), 0, 1);

        if v.Item.Parent and not v.Item:IsA("Attachment") then
            if v.Item:IsA("ParticleEmitter") then
                TweenService:Create(v.Item, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Rate = v374
                }):Play();
            else
                TweenService:Create(v.Item, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Brightness = v374
                }):Play();
            end;
        end;
    end;
end;

function v1.StartBloodAura(u375, u376, p377) -- Line: 955
    -- upvalues: FX (copy), setEnabled (copy), weaponOf (copy), RunService (copy), Random_new_ret (copy)
    if p377.Aura then
        return;
    end;

    local Berserker = FX.Skills:FindFirstChild("Berserker");

    if Berserker then
        Berserker = Berserker:FindFirstChild("Aura");
    end;

    local u378;

    if u376 then
        u378 = u376:FindFirstChild("HumanoidRootPart");
    else
        u378 = u376;
    end;

    local v379 = u375:BodyPart(u376);

    if not (Berserker and (u378 and v379)) then
        return;
    end;

    local v380 = {};

    for _, child in ipairs(Berserker:GetChildren()) do
        if child:IsA("BasePart") then
            local CFrame_new_ret = CFrame.new(0, child:GetAttribute("Height") or -2, 0);
            local v381 = child:Clone();
            v381.Anchored = false;
            v381.Massless = true;
            v381.CanCollide = false;
            v381.CanQuery = false;
            v381.CanTouch = false;
            v381.CFrame = u378.CFrame * CFrame_new_ret;
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = u378;
            WeldConstraint.Part1 = v381;
            WeldConstraint.Parent = v381;
            v381.Parent = u378;
            setEnabled(v381, true);
            table.insert(v380, v381);
        elseif child:IsA("Attachment") then
            local v382 = child:Clone();

            if child:GetAttribute("Grounded") then
                v382.Parent = workspace.Terrain;
                v382.WorldCFrame = u375:GroundCFrame(u378, { u376 });
                p377.Grounded = v382;
            else
                v382.CFrame = CFrame.new(0, child:GetAttribute("Height") or -2, 0);
                v382.Parent = u378;
            end;

            setEnabled(v382, true);
            table.insert(v380, v382);
        end;
    end;

    local AuraBody = Berserker:FindFirstChild("AuraBody");

    if AuraBody then
        for _, child in ipairs(AuraBody:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                local v383 = child:Clone();
                v383.Enabled = true;
                v383.Parent = v379;
                table.insert(v380, v383);
            end;
        end;
    end;

    local AuraLight = Berserker:FindFirstChild("AuraLight");
    local u384;

    if AuraLight then
        u384 = AuraLight:Clone();
        u384.Parent = u378;
        table.insert(v380, u384);
    else
        u384 = nil;
    end;

    local v385 = weaponOf(u376);

    if v385 then
        v385 = v385:FindFirstChild("Blade");
    end;

    local RageTrail = Berserker:FindFirstChild("RageTrail");

    if v385 and (RageTrail and (v385:FindFirstChild("TrailAttach1") and v385:FindFirstChild("TrailAttach2"))) then
        local v386 = RageTrail:Clone();
        v386.Attachment0 = v385.TrailAttach1;
        v386.Attachment1 = v385.TrailAttach2;
        v386.Enabled = true;
        v386.Parent = v385;
        table.insert(v380, v386);
    end;

    p377.Aura = v380;
    local Grounded = p377.Grounded;

    if Grounded then
        p377.Follow = RunService.Heartbeat:Connect(function() -- Line: 1013
            -- upvalues: Grounded (copy), u378 (copy), u375 (copy), u376 (copy)
            if Grounded.Parent and u378.Parent then
                Grounded.WorldCFrame = u375:GroundCFrame(u378, { u376 });
            end;
        end);
    end;

    if u384 then
        local Brightness = u384.Brightness;
        local u387 = AuraLight:GetAttribute("Flicker") or 0.25;
        local u388 = Random_new_ret:NextNumber(0, 100);
        p377.Flicker = RunService.Heartbeat:Connect(function() -- Line: 1023
            -- upvalues: u384 (ref), Brightness (copy), u388 (copy), u387 (copy)
            if u384.Parent then
                u384.Brightness = Brightness * (1 + math.noise(os.clock() * 6, u388) * u387 * 2);
            end;
        end);
    end;
end;

function v1.StopBloodAura(p389, p390) -- Line: 1031
    -- upvalues: setEnabled (copy), TweenService (copy), GameSpeed (copy)
    if p390.Flicker then
        p390.Flicker:Disconnect();
        p390.Flicker = nil;
    end;

    if p390.Follow then
        p390.Follow:Disconnect();
        p390.Follow = nil;
    end;

    p390.Grounded = nil;

    for _, v in ipairs(p390.Aura or {}) do
        if v:IsA("ParticleEmitter") then
            v.Enabled = false;
            game.Debris:AddItem(v, 1.6);
        elseif v:IsA("BasePart") or v:IsA("Attachment") then
            setEnabled(v, false);
            game.Debris:AddItem(v, 1.6);
        elseif v:IsA("Trail") then
            v.Enabled = false;
            game.Debris:AddItem(v, 0.5);
        elseif v:IsA("Light") then
            TweenService:Create(v, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(v, 0.55);
        else
            v:Destroy();
        end;
    end;

    p390.Aura = nil;
end;

function v1.WatchRage(u391, u392) -- Line: 1061
    -- upvalues: u2 (copy)
    if not (u392 and (u392.Parent and not u2[u392])) then
        return;
    end;

    if u392:GetAttribute("Rage") == nil and not u392:GetAttribute("Bloodraged") then
        return;
    end;

    local u393 = {
        Connections = {}
    };
    u2[u392] = u393;
    u391:BuildRageGlow(u392, u393);
    u391:UpdateRageGlow(u392, u393);

    local function refreshAura() -- Line: 1068
        -- upvalues: u392 (copy), u391 (copy), u393 (copy)
        if (u392:GetAttribute("Bloodraged") or u392:GetAttribute("BearWoken")) and not u392:GetAttribute("Dead") then
            u391:StartBloodAura(u392, u393);

            return;
        end;

        u391:StopBloodAura(u393);
    end;

    refreshAura();

    for _, v in ipairs({ "Rage", "RageCap", "Dead" }) do
        local Connections = u393.Connections;
        local AttributeChangedSignal = u392:GetAttributeChangedSignal(v);
        table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 1077
            -- upvalues: u391 (copy), u392 (copy), u393 (copy), refreshAura (copy)
            u391:UpdateRageGlow(u392, u393);
            refreshAura();
        end));
    end;

    local Connections = u393.Connections;
    local AttributeChangedSignal = u392:GetAttributeChangedSignal("Bloodraged");
    table.insert(Connections, AttributeChangedSignal:Connect(refreshAura));
    local Connections2 = u393.Connections;
    local AttributeChangedSignal2 = u392:GetAttributeChangedSignal("BearWoken");
    table.insert(Connections2, AttributeChangedSignal2:Connect(refreshAura));
    table.insert(u393.Connections, u392.AncestryChanged:Connect(function() -- Line: 1084
        -- upvalues: u392 (copy), u393 (copy), u391 (copy), u2 (ref)
        if u392.Parent then
            return;
        end;

        for _, v in ipairs(u393.Connections) do
            v:Disconnect();
        end;

        u391:StopBloodAura(u393);

        for _, v in ipairs(u393.Glow or {}) do
            v.Item:Destroy();
        end;

        u2[u392] = nil;
    end));
end;

return v1;
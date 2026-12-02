-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local script_KitsuneDoubles = require(script.KitsuneDoubles);
local u1 = {
    [3] = { "B", "A", "C" },
    [6] = { "C", "D", "B", "E", "A", "F" },
    [9] = { "E", "D", "F", "C", "G", "B", "H", "A", "I" }
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 120, 150);
local u2 = {
    Black = Color3.fromRGB(255, 60, 60),
    White = Color3.fromRGB(255, 100, 180),
    Celestial = Color3.fromRGB(150, 100, 255)
};
local v3 = {};
local u4 = {};
local u5 = {};
local u6 = nil;
local u7 = setmetatable({}, {
    __mode = "k"
});

local function rigOf(p8) -- Line: 39
    if not p8 then
        return nil;
    end;

    for _, child in p8:GetChildren() do
        if child:IsA("Model") and string.sub(child.Name, 1, 7) == "Tails (" then
            return child;
        end;
    end;

    return nil;
end;

local function tipsOf(p9) -- Line: 51
    local v10 = {};

    if not p9 then
        return v10;
    end;

    for _, descendant in p9:GetDescendants() do
        if descendant:IsA("Bone") and (descendant.Name == "Tip" and descendant.Parent) then
            v10[string.sub(descendant.Parent.Name, 1, 1)] = descendant;
        end;
    end;

    return v10;
end;

local function countTips(p11) -- Line: 64
    local v12 = 0;

    for _ in p11 do
        v12 = v12 + 1;
    end;

    return v12;
end;

local function stateOf(p13) -- Line: 72
    -- upvalues: u4 (copy), rigOf (copy), tipsOf (copy), u1 (copy)
    local v14 = u4[p13];
    local v15 = rigOf(p13);

    if not v14 or v14.Rig ~= v15 then
        local v16 = tipsOf(v15);
        local v17 = 0;
        v14 = {
            Blaze = false,
            Rig = v15,
            Tips = v16
        };

        for _ in v16 do
            v17 = v17 + 1;
        end;

        v14.Order = u1[v17] or u1[3];
        v14.Lit = {};
        u4[p13] = v14;
    end;

    return v14;
end;

local function hasEffect(p18, p19) -- Line: 83
    -- upvalues: HttpService (copy)
    if p18 then
        p18 = p18:GetAttribute("Effects");
    end;

    if type(p18) ~= "string" then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p18);

    if success then
        if type(result) == "table" then
            success = result[p19] ~= nil;
        else
            success = false;
        end;
    end;

    return success;
end;

local function flash(p20, p21, p22, p23, p24) -- Line: 92
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p20;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p21;
    PointLight.Range = p22;
    PointLight.Brightness = p23;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, GameSpeed.Time(p24) + 0.1);
end;

local function tipColour(p25) -- Line: 106
    -- upvalues: Color3_fromRGB_ret (copy)
    if p25 then
        p25 = p25:FindFirstChild("Glow");
    end;

    return p25 and p25.Color.Keypoints[1].Value or Color3_fromRGB_ret;
end;

local function tipTintOf(p26) -- Line: 111
    -- upvalues: stateOf (copy)
    if p26 then
        p26 = stateOf(p26);
    end;

    if p26 then
        for _, v in p26.Tips do
            local Glow = v:FindFirstChild("Glow");

            if Glow and Glow:IsA("ParticleEmitter") then
                return Glow.Color.Keypoints[1].Value;
            end;
        end;
    end;

    return nil;
end;

local function partyTint() -- Line: 124
    -- upvalues: tipTintOf (copy)
    local Players = workspace:FindFirstChild("Players");
    local v27 = nil;

    for _, v in Players and Players:GetChildren() or {} do
        local v28 = tipTintOf(v);

        if v28 then
            if v:GetAttribute("MoonVeil") then
                return v28;
            end;

            v27 = v27 or v28;
        end;
    end;

    return v27;
end;

local function colourOf(p29) -- Line: 139
    -- upvalues: tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy)
    local v30 = tipTintOf(p29);

    if v30 then
        return v30;
    end;

    local v31 = p29 and rigOf(p29) and p29:GetAttribute("RaceVariant");

    return v31 and u2[v31] or (partyTint() or Color3_fromRGB_ret);
end;

local function wispColour(p32, p33) -- Line: 148
    -- upvalues: tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy)
    if p33 then
        p33 = p33:FindFirstChild("Glow");
    end;

    local v34 = p33 and (p33:IsA("ParticleEmitter") and p33.Color.Keypoints[1].Value);

    if not v34 then
        local v35 = tipTintOf(p32);

        if v35 then
            return v35;
        end;

        local v36 = p32 and rigOf(p32) and p32:GetAttribute("RaceVariant");
        v34 = v36 and u2[v36] or (partyTint() or Color3_fromRGB_ret);
    end;

    return v34;
end;

local function setTip(p37, p38, p39, p40, p41) -- Line: 153
    local Glow = p37:FindFirstChild("Glow");
    local Fleck = p37:FindFirstChild("Fleck");
    local TipLight = p37:FindFirstChild("TipLight");

    if Glow then
        Glow.Rate = p39 and 10 or 4;
        Glow.Enabled = p38;

        if p40 then
            Glow:Emit(2);
        end;
    end;

    if Fleck then
        Fleck.Rate = p39 and 4 or 1.5;
        Fleck.Enabled = p38;

        if p40 then
            Fleck:Emit(3);
        end;
    end;

    if TipLight then
        TipLight.Enabled = p38 and p41;
        TipLight.Range = 3.5;
        TipLight.Brightness = p39 and 1.1 or 0.5;
    end;
end;

function v3.KitsuneRefresh(p42, p43) -- Line: 178
    -- upvalues: stateOf (copy), HttpService (copy), setTip (copy), flash (copy), Color3_fromRGB_ret (copy)
    if not (p43 and p43.Parent) then
        return;
    end;

    local v44 = stateOf(p43);

    if not v44.Rig then
        return;
    end;

    local v45 = p43:GetAttribute("Glow") or 0;

    if p43 then
        p43 = p43:GetAttribute("Effects");
    end;

    local v46;

    if type(p43) == "string" then
        local v47;
        v46, v47 = pcall(HttpService.JSONDecode, HttpService, p43);

        if v46 then
            if type(v47) == "table" then
                v46 = v47.NinefoldBlaze ~= nil;
            else
                v46 = false;
            end;
        end;
    else
        v46 = false;
    end;

    local v48 = v46 ~= v44.Blaze;
    v44.Blaze = v46;

    for i, v in v44.Order do
        local v49 = v44.Tips[v];

        if v49 then
            local v50 = i <= v45;
            local v51 = v44.Lit[v] == true;

            if v50 ~= v51 or v50 and v48 then
                v44.Lit[v] = v50;
                local v52;

                if v50 then
                    v52 = not v51;
                else
                    v52 = v50;
                end;

                setTip(v49, v50, v46, v52, i % 3 == 1);

                if v52 then
                    local WorldPosition = v49.WorldPosition;

                    if v49 then
                        v49 = v49:FindFirstChild("Glow");
                    end;

                    flash(WorldPosition, v49 and v49.Color.Keypoints[1].Value or Color3_fromRGB_ret, 3, 0.6, 0.3);
                end;
            end;
        end;
    end;
end;

local function bezier(p53, p54, p55, p56) -- Line: 207
    local v57 = 1 - p56;

    return p53 * v57 * v57 + p54 * 2 * v57 * p56 + p55 * p56 * p56;
end;

local function runFlights() -- Line: 212
    -- upvalues: u6 (ref), RunService (copy), u5 (copy), GameSpeed (copy), u7 (copy)
    if u6 then
        return;
    end;

    u6 = RunService.Heartbeat:Connect(function(p58) -- Line: 216
        -- upvalues: u5 (ref), u6 (ref), GameSpeed (ref), u7 (ref)
        if next(u5) == nil then
            u6:Disconnect();
            u6 = nil;

            return;
        end;

        local v59 = p58 * GameSpeed.Get();

        for i in u5 do
            i.Clock = i.Clock + v59;

            if i.Clock >= 0 then
                local v60;

                if i.Started then
                    v60 = i;
                else
                    i.Started = true;
                    i.Holder.WorldPosition = i.From;
                    local v61 = u7[i.Holder];

                    if v61 then
                        v61.WorldPosition = i.From + Vector3.new(0, 0.26, 0);
                    end;

                    v60 = i;

                    for _, child in i.Holder:GetChildren() do
                        if child:IsA("ParticleEmitter") or child:IsA("Trail") then
                            child.Enabled = true;
                        end;
                    end;
                end;

                local math_min_ret = math.min(1, v60.Clock / v60.Time);
                local v62 = v60.Goal();
                local WorldPosition = v60.Holder.WorldPosition;
                local v63;

                if v60.Path then
                    v63 = v60.Path(math_min_ret, v62);
                else
                    local v64 = math_min_ret * math_min_ret * (3 - math_min_ret * 2);
                    local v65 = 1 - v64;
                    v63 = v60.From * v65 * v65 + ((v60.From + v62) / 2 + Vector3.new(0, 2.4, 0) + v60.Side) * 2 * v65 * v64 + v62 * v64 * v64;
                end;

                local v66 = v63 - WorldPosition;

                if v66.Magnitude > 0.001 then
                    local v67 = -v66.Unit;
                    local Unit = v67:Cross(math.abs(v67.Y) < 0.95 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
                    v60.Holder.WorldCFrame = CFrame.fromMatrix(v63, Unit, v67, Unit:Cross(v67).Unit);
                    local v68 = u7[v60.Holder];

                    if v68 then
                        v68.WorldPosition = v63 + Unit * 0.26;
                    end;
                else
                    v60.Holder.WorldPosition = v63;
                end;

                if math_min_ret >= 1 then
                    u5[v60] = nil;
                    v60.Arrive(v62);
                end;
            end;
        end;
    end);
end;

local function bodyOf(p69) -- Line: 272
    if p69 then
        p69 = p69:FindFirstChild("Torso") or (p69:FindFirstChild("UpperTorso") or p69:FindFirstChild("HumanoidRootPart"));
    end;

    return p69;
end;

local function emitter(p70, p71, p72) -- Line: 276
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = p71;
    ParticleEmitter.Texture = "rbxassetid://4509687978";
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Enabled = false;

    for i, v in p72 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = p70;

    return ParticleEmitter;
end;

local function projectile(p73) -- Line: 290
    -- upvalues: u7 (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "FoxfireWisp";
    Attachment.Parent = workspace.Terrain;
    local v74 = p73:Lerp(Color3.new(1, 1, 1), 0.55);
    local v75 = {
        LockedToPart = true,
        Rate = 60,
        ZOffset = 1,
        Color = ColorSequence.new(Color3.new(1, 1, 1)),
        Lifetime = NumberRange.new(0.05, 0.08),
        Speed = NumberRange.new(0),
        Size = NumberSequence.new(0.3, 0.2),
        Transparency = NumberSequence.new(0, 0.3)
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "Core";
    ParticleEmitter.Texture = "rbxassetid://4509687978";
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Enabled = false;

    for i, v in v75 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    local v76 = {
        LockedToPart = true,
        Rate = 50,
        ZOffset = 0.5,
        Color = ColorSequence.new(p73),
        Lifetime = NumberRange.new(0.08, 0.12),
        Speed = NumberRange.new(0),
        Size = NumberSequence.new(0.8, 0.5),
        Transparency = NumberSequence.new(0.3, 0.85)
    };
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Name = "Head";
    ParticleEmitter2.Texture = "rbxassetid://4509687978";
    ParticleEmitter2.LightEmission = 1;
    ParticleEmitter2.LightInfluence = 0;
    ParticleEmitter2.Enabled = false;

    for i, v in v76 do
        ParticleEmitter2[i] = v;
    end;

    ParticleEmitter2.Parent = Attachment;
    local v77 = {
        Rate = 40,
        Color = ColorSequence.new(v74, p73),
        Lifetime = NumberRange.new(0.12, 0.2),
        Speed = NumberRange.new(0.4, 1),
        SpreadAngle = Vector2.new(25, 25),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 0) }),
        Transparency = NumberSequence.new(0.25, 1)
    };
    local ParticleEmitter3 = Instance.new("ParticleEmitter");
    ParticleEmitter3.Name = "Wake";
    ParticleEmitter3.Texture = "rbxassetid://4509687978";
    ParticleEmitter3.LightEmission = 1;
    ParticleEmitter3.LightInfluence = 0;
    ParticleEmitter3.Enabled = false;

    for i, v in v77 do
        ParticleEmitter3[i] = v;
    end;

    ParticleEmitter3.Parent = Attachment;
    local v78 = {
        Rate = 22,
        Drag = 4,
        Color = ColorSequence.new(v74),
        Lifetime = NumberRange.new(0.2, 0.35),
        Speed = NumberRange.new(1.5, 3),
        SpreadAngle = Vector2.new(180, 180),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.09), NumberSequenceKeypoint.new(1, 0) }),
        Transparency = NumberSequence.new(0, 1)
    };
    local ParticleEmitter4 = Instance.new("ParticleEmitter");
    ParticleEmitter4.Name = "Sparks";
    ParticleEmitter4.Texture = "rbxassetid://4509687978";
    ParticleEmitter4.LightEmission = 1;
    ParticleEmitter4.LightInfluence = 0;
    ParticleEmitter4.Enabled = false;

    for i, v in v78 do
        ParticleEmitter4[i] = v;
    end;

    ParticleEmitter4.Parent = Attachment;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "FoxfireWispTail";
    Attachment2.Parent = workspace.Terrain;
    local Trail = Instance.new("Trail");
    Trail.Name = "Ribbon";
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Color = ColorSequence.new(v74, p73);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) });
    Trail.Lifetime = 0.16;
    Trail.MinLength = 0.05;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.FaceCamera = true;
    Trail.Enabled = false;
    Trail.Parent = Attachment;
    u7[Attachment] = Attachment2;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p73;
    PointLight.Range = 4;
    PointLight.Brightness = 1.2;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;

    return Attachment, PointLight;
end;

local function landWisp(p79) -- Line: 326
    -- upvalues: TweenService (copy), GameSpeed (copy), u7 (copy)
    for _, child in p79:GetChildren() do
        if child:IsA("ParticleEmitter") then
            child.Enabled = false;

            if child.Name == "Sparks" then
                child:Emit(12);
            elseif child.Name == "Wake" then
                child:Emit(5);
            end;
        elseif child:IsA("Trail") then
            child.Enabled = false;
        elseif child:IsA("PointLight") then
            TweenService:Create(child, GameSpeed.TweenInfo(0.3), {
                Brightness = 0
            }):Play();
        end;
    end;

    game.Debris:AddItem(p79, 1);
    local v80 = u7[p79];

    if v80 then
        game.Debris:AddItem(v80, 1);
    end;
end;

local function launchFrom(p81, u82, p83, p84, u85) -- Line: 348
    -- upvalues: stateOf (copy), tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), projectile (copy), u5 (copy), landWisp (copy), u6 (ref), RunService (copy), GameSpeed (copy), u7 (copy)
    local v86 = stateOf(p81);

    if u82 then
        u82 = u82:FindFirstChild("Torso") or (u82:FindFirstChild("UpperTorso") or u82:FindFirstChild("HumanoidRootPart"));
    end;

    local v87;

    if p81 then
        v87 = p81:FindFirstChild("Torso") or (p81:FindFirstChild("UpperTorso") or p81:FindFirstChild("HumanoidRootPart"));
    else
        v87 = p81;
    end;

    if not u82 then
        return;
    end;

    local v88 = v86.Rig and v86.Tips[v86.Order[math.clamp(p83, 1, #v86.Order)]];
    local v89 = v88 and v88.WorldPosition;

    if not v89 then
        if v87 then
            v89 = v87.Position + Vector3.new(0, 1, 0);
        else
            v89 = v87;
        end;
    end;

    if not v89 then
        return;
    end;

    if v88 then
        v88 = v88:FindFirstChild("Glow");
    end;

    local v90 = v88 and (v88:IsA("ParticleEmitter") and v88.Color.Keypoints[1].Value) or tipTintOf(p81);

    if not v90 then
        local v91 = p81 and rigOf(p81) and p81:GetAttribute("RaceVariant");
        v90 = v91 and u2[v91] or (partyTint() or Color3_fromRGB_ret);
    end;

    local u92, u93 = projectile(v90);
    u92.WorldPosition = v89;
    local v94 = v87 and (v89 - v87.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local Vector3_new_ret = Vector3.new(v94.X, 0, v94.Z);
    u5[{
        Time = 0.5,
        Holder = u92,
        From = v89,

        Goal = function() -- Line: 368, Name: Goal
            -- upvalues: u82 (copy), u92 (copy)
            return u82.Parent and u82.Position or u92.WorldPosition;
        end,

        Side = Vector3_new_ret.Magnitude > 0 and Vector3_new_ret.Unit * 1.2 or Vector3.new(0, 0, 0),
        Clock = -(p84 or 0),

        Arrive = function(p95) -- Line: 374, Name: Arrive
            -- upvalues: landWisp (ref), u92 (copy), u85 (copy), u93 (copy)
            landWisp(u92);

            if u85 then
                u85(p95, u93.Color);
            end;
        end
    }] = true;

    if u6 then
        return;
    end;

    u6 = RunService.Heartbeat:Connect(function(p96) -- Line: 216
        -- upvalues: u5 (ref), u6 (ref), GameSpeed (ref), u7 (ref)
        if next(u5) == nil then
            u6:Disconnect();
            u6 = nil;

            return;
        end;

        local v97 = p96 * GameSpeed.Get();

        for i in u5 do
            i.Clock = i.Clock + v97;

            if i.Clock >= 0 then
                local v98;

                if i.Started then
                    v98 = i;
                else
                    i.Started = true;
                    i.Holder.WorldPosition = i.From;
                    local v99 = u7[i.Holder];

                    if v99 then
                        v99.WorldPosition = i.From + Vector3.new(0, 0.26, 0);
                    end;

                    v98 = i;

                    for _, child in i.Holder:GetChildren() do
                        if child:IsA("ParticleEmitter") or child:IsA("Trail") then
                            child.Enabled = true;
                        end;
                    end;
                end;

                local math_min_ret = math.min(1, v98.Clock / v98.Time);
                local v100 = v98.Goal();
                local WorldPosition = v98.Holder.WorldPosition;
                local v101;

                if v98.Path then
                    v101 = v98.Path(math_min_ret, v100);
                else
                    local v102 = math_min_ret * math_min_ret * (3 - math_min_ret * 2);
                    local v103 = 1 - v102;
                    v101 = v98.From * v103 * v103 + ((v98.From + v100) / 2 + Vector3.new(0, 2.4, 0) + v98.Side) * 2 * v103 * v102 + v100 * v102 * v102;
                end;

                local v104 = v101 - WorldPosition;

                if v104.Magnitude > 0.001 then
                    local v105 = -v104.Unit;
                    local Unit = v105:Cross(math.abs(v105.Y) < 0.95 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
                    v98.Holder.WorldCFrame = CFrame.fromMatrix(v101, Unit, v105, Unit:Cross(v105).Unit);
                    local v106 = u7[v98.Holder];

                    if v106 then
                        v106.WorldPosition = v101 + Unit * 0.26;
                    end;
                else
                    v98.Holder.WorldPosition = v101;
                end;

                if math_min_ret >= 1 then
                    u5[v98] = nil;
                    v98.Arrive(v100);
                end;
            end;
        end;
    end);
end;

function v3.KitsuneWisp(p107, p108, u109, p110, p111, p112) -- Line: 384
    -- upvalues: stateOf (copy), tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), projectile (copy), u5 (copy), landWisp (copy), flash (copy), u6 (ref), RunService (copy), GameSpeed (copy), u7 (copy)
    local v113 = stateOf(p108);

    if u109 then
        u109 = u109:FindFirstChild("Torso") or (u109:FindFirstChild("UpperTorso") or u109:FindFirstChild("HumanoidRootPart"));
    end;

    local u114;

    if p108 then
        u114 = p108:FindFirstChild("Torso") or (p108:FindFirstChild("UpperTorso") or p108:FindFirstChild("HumanoidRootPart"));
    else
        u114 = p108;
    end;

    if not u109 then
        return;
    end;

    local v115 = v113.Rig and v113.Tips[v113.Order[math.clamp(p110 or 1, 1, #v113.Order)]];
    local v116 = v115 and v115.WorldPosition;

    if v116 then
        u114 = v116;
    elseif u114 then
        u114 = u114.Position + Vector3.new(0, 1, 0);
    end;

    if not u114 then
        return;
    end;

    if v115 then
        v115 = v115:FindFirstChild("Glow");
    end;

    local v117 = v115 and (v115:IsA("ParticleEmitter") and v115.Color.Keypoints[1].Value) or tipTintOf(p108);

    if not v117 then
        local v118 = p108 and rigOf(p108) and p108:GetAttribute("RaceVariant");
        v117 = v118 and u2[v118] or (partyTint() or Color3_fromRGB_ret);
    end;

    local u119, u120 = projectile(v117);
    u119.WorldPosition = u114;
    local v121 = math.random() * 3.141592653589793 * 2;
    local v122 = 0.6 + math.random() * 1.2;
    local v123 = math.cos(v121) * v122;
    local v124 = 4 + math.random() * 2.2;
    local v125 = math.sin(v121) * v122;
    local u126 = u114 + Vector3.new(v123, v124, v125);
    u5[{
        Side = Vector3.new(0, 0, 0),
        Clock = 0,
        Holder = u119,
        From = u114,

        Goal = function() -- Line: 405, Name: Goal
            -- upvalues: u109 (copy), u119 (copy)
            return u109.Parent and u109.Position or u119.WorldPosition;
        end,

        Time = 0.6 + (p112 or 0),

        Path = function(p127, p128) -- Line: 411, Name: Path
            -- upvalues: u114 (copy), u126 (copy)
            if p127 < 0.38 then
                local v129 = p127 / 0.38;

                return u114:Lerp(u126, 1 - (1 - v129) * (1 - v129));
            end;

            local v130 = (p127 - 0.38) / 0.62;
            local v131 = v130 * v130 * (1.6 - 0.6 * v130);
            local v132 = 1 - v131;

            return u126 * v132 * v132 + (u126 + Vector3.new(0, 1.6, 0) + (p128 - u126) * 0.35) * 2 * v132 * v131 + p128 * v131 * v131;
        end,

        Arrive = function(p133) -- Line: 420, Name: Arrive
            -- upvalues: landWisp (ref), u119 (copy), flash (ref), u120 (copy)
            landWisp(u119);
            flash(p133, u120.Color, 7, 1.4, 0.35);
        end
    }] = true;

    if u6 then
        return;
    end;

    u6 = RunService.Heartbeat:Connect(function(p134) -- Line: 216
        -- upvalues: u5 (ref), u6 (ref), GameSpeed (ref), u7 (ref)
        if next(u5) == nil then
            u6:Disconnect();
            u6 = nil;

            return;
        end;

        local v135 = p134 * GameSpeed.Get();

        for i in u5 do
            i.Clock = i.Clock + v135;

            if i.Clock >= 0 then
                local v136;

                if i.Started then
                    v136 = i;
                else
                    i.Started = true;
                    i.Holder.WorldPosition = i.From;
                    local v137 = u7[i.Holder];

                    if v137 then
                        v137.WorldPosition = i.From + Vector3.new(0, 0.26, 0);
                    end;

                    v136 = i;

                    for _, child in i.Holder:GetChildren() do
                        if child:IsA("ParticleEmitter") or child:IsA("Trail") then
                            child.Enabled = true;
                        end;
                    end;
                end;

                local math_min_ret = math.min(1, v136.Clock / v136.Time);
                local v138 = v136.Goal();
                local WorldPosition = v136.Holder.WorldPosition;
                local v139;

                if v136.Path then
                    v139 = v136.Path(math_min_ret, v138);
                else
                    local v140 = math_min_ret * math_min_ret * (3 - math_min_ret * 2);
                    local v141 = 1 - v140;
                    v139 = v136.From * v141 * v141 + ((v136.From + v138) / 2 + Vector3.new(0, 2.4, 0) + v136.Side) * 2 * v141 * v140 + v138 * v140 * v140;
                end;

                local v142 = v139 - WorldPosition;

                if v142.Magnitude > 0.001 then
                    local v143 = -v142.Unit;
                    local Unit = v143:Cross(math.abs(v143.Y) < 0.95 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
                    v136.Holder.WorldCFrame = CFrame.fromMatrix(v139, Unit, v143, Unit:Cross(v143).Unit);
                    local v144 = u7[v136.Holder];

                    if v144 then
                        v144.WorldPosition = v139 + Unit * 0.26;
                    end;
                else
                    v136.Holder.WorldPosition = v139;
                end;

                if math_min_ret >= 1 then
                    u5[v136] = nil;
                    v136.Arrive(v138);
                end;
            end;
        end;
    end);
end;

function v3.KitsuneKindle(p145, p146, p147, p148, p149) -- Line: 428
    -- upvalues: launchFrom (copy), flash (copy)
    for i = 1, p148 or 1 do
        launchFrom(p146, p147, (p149 or p148) - i + 1, (i - 1) * 0.06, function(p150, p151) -- Line: 430
            -- upvalues: flash (ref)
            flash(p150, p151, 5, 1, 0.35);
        end);
        local _ = i;
    end;
end;

function v3.KitsuneGrace(p152, p153, p154, u155) -- Line: 436
    -- upvalues: tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), launchFrom (copy), flash (copy)
    local u156 = tipTintOf(p153);

    if not u156 then
        local v157 = p153 and rigOf(p153) and p153:GetAttribute("RaceVariant");
        u156 = v157 and u2[v157] or (partyTint() or Color3_fromRGB_ret);
    end;

    for i = 1, u155 or 1 do
        launchFrom(p153, p154, u155 - i + 1, (i - 1) * 0.05, function(p158) -- Line: 439
            -- upvalues: flash (ref), u156 (copy), i (copy), u155 (copy)
            flash(p158, u156, 7, i == u155 and 1.8 or 0.9, 0.45);
        end);
        local _ = i;
    end;
end;

local function pulse(p159, p160) -- Line: 445
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if not (p159 and p159.Parent) then
        return;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = p160;
    Highlight.OutlineColor = p160;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Parent = p159;
    TweenService:Create(Highlight, GameSpeed.TweenInfo(0.25), {
        FillTransparency = 0.75,
        OutlineTransparency = 0.3
    }):Play();
    GameSpeed.Delay(0.35, function() -- Line: 457
        -- upvalues: Highlight (copy), TweenService (ref), GameSpeed (ref)
        if Highlight.Parent then
            TweenService:Create(Highlight, GameSpeed.TweenInfo(0.5), {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
        end;
    end);
    game.Debris:AddItem(Highlight, GameSpeed.Time(0.9) + 0.1);
end;

function v3.KitsuneMirrors(p161, p162, p163) -- Line: 465
    -- upvalues: tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), flash (copy), pulse (copy)
    local v164 = tipTintOf(p162);

    if not v164 then
        local v165 = p162 and rigOf(p162) and p162:GetAttribute("RaceVariant");
        v164 = v165 and u2[v165] or (partyTint() or Color3_fromRGB_ret);
    end;

    if p162 then
        p162 = p162:FindFirstChild("Torso") or (p162:FindFirstChild("UpperTorso") or p162:FindFirstChild("HumanoidRootPart"));
    end;

    if p162 then
        flash(p162.Position, v164, 8, 1.4, 0.5);
    end;

    for _, v in p163 or {} do
        local v166;

        if v then
            v166 = v:FindFirstChild("Torso") or (v:FindFirstChild("UpperTorso") or v:FindFirstChild("HumanoidRootPart"));
        else
            v166 = v;
        end;

        if v166 then
            flash(v166.Position, v164, 6, 1.2, 0.5);
        end;

        pulse(v, v164);
    end;
end;

function v3.KitsuneDoublesPop(p167, p168) -- Line: 480
    -- upvalues: flash (copy), tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), pulse (copy)
    local v169;

    if p168 then
        v169 = p168:FindFirstChild("Torso") or (p168:FindFirstChild("UpperTorso") or p168:FindFirstChild("HumanoidRootPart"));
    else
        v169 = p168;
    end;

    if v169 then
        local Position = v169.Position;
        local v170 = tipTintOf(p168);

        if not v170 then
            local v171 = p168 and rigOf(p168) and p168:GetAttribute("RaceVariant");
            v170 = v171 and u2[v171] or (partyTint() or Color3_fromRGB_ret);
        end;

        flash(Position, v170, 6, 1.2, 0.35);
    end;

    local v172 = tipTintOf(p168);

    if not v172 then
        local v173 = p168 and rigOf(p168) and p168:GetAttribute("RaceVariant");
        v172 = v173 and u2[v173] or (partyTint() or Color3_fromRGB_ret);
    end;

    pulse(p168, v172);
end;

function v3.KitsuneFull(p174, p175) -- Line: 488
    -- upvalues: stateOf (copy)
    for _, v in stateOf(p175).Tips do
        local Fleck = v:FindFirstChild("Fleck");

        if Fleck then
            Fleck:Emit(4);
        end;
    end;
end;

function v3.KitsuneBlaze(p176, p177) -- Line: 498
    -- upvalues: stateOf (copy), flash (copy), Color3_fromRGB_ret (copy)
    p176:KitsuneFull(p177);
    local v178 = stateOf(p177);
    local v179 = v178.Tips[v178.Order[1]];

    if v179 then
        local WorldPosition = v179.WorldPosition;

        if v179 then
            v179 = v179:FindFirstChild("Glow");
        end;

        flash(WorldPosition, v179 and v179.Color.Keypoints[1].Value or Color3_fromRGB_ret, 9, 2, 0.6);
    end;
end;

local Color3_fromRGB_ret2 = Color3.fromRGB(236, 232, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(176, 150, 255);
local u180 = {
    PerTurn = 2,
    Max = 10,
    Size = Vector3.new(0.42, 1.15, 0.03),
    Summon = 0.75,
    Stagger = 0.07,
    WallRadius = 1.85,
    WallHeight = 0.55,
    WallSpread = 0.5235987755982988,
    Burn = 0.75,
    Wave = 2.6,
    Rings = { {
            Radius = 2.55,
            Height = 1,
            Spin = 0.55
        }, {
            Radius = 2.95,
            Height = -0.05,
            Spin = -0.4
        } }
};
local Color3_fromRGB_ret4 = Color3.fromRGB(246, 238, 218);
local Color3_fromRGB_ret5 = Color3.fromRGB(224, 210, 184);
local u181 = {};
local u182 = {};
local u183 = {};
local u184 = nil;

local function moonColour(p185) -- Line: 544
    -- upvalues: tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v186 = tipTintOf(p185);

    if not v186 then
        local v187 = p185 and rigOf(p185) and p185:GetAttribute("RaceVariant");
        v186 = v187 and u2[v187] or (partyTint() or Color3_fromRGB_ret);
    end;

    return v186:Lerp(Color3_fromRGB_ret2, 0.55), v186;
end;

local function rootOf(p188) -- Line: 549
    if p188 then
        p188 = p188:FindFirstChild("HumanoidRootPart");
    end;

    return p188;
end;

local function headOf(p189) -- Line: 553
    if p189 then
        p189 = p189:FindFirstChild("Head");
    end;

    return p189;
end;

local function looseFolder() -- Line: 557
    return workspace.CurrentCamera;
end;

local function plainPart(p190, p191, p192, p193) -- Line: 561
    local Part = Instance.new("Part");
    Part.Name = p190;
    Part.Shape = p191;
    Part.Material = p193;
    Part.Color = p192;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;

    return Part;
end;

local function smooth(p194) -- Line: 576
    local math_clamp_ret = math.clamp(p194, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function flatFrame(p195) -- Line: 581
    local LookVector = p195.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

    return CFrame.lookAt(p195.Position, p195.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(-0, -0, -1) or Vector3_new_ret).Unit);
end;

local function sparkle(p196, p197, p198, p199) -- Line: 590
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p196;
    local v200 = {
        Acceleration = Vector3.new(0, 1.5, 0),
        Drag = 3,
        Color = ColorSequence.new(Color3_fromRGB_ret2, p197),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(1, p199 or 3),
        SpreadAngle = Vector2.new(180, 180),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.22), NumberSequenceKeypoint.new(1, 0) }),
        Transparency = NumberSequence.new(0, 1)
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "Sparkle";
    ParticleEmitter.Texture = "rbxassetid://4509687978";
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Enabled = false;

    for i, v in v200 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    ParticleEmitter:Emit(p198 or 12);
    game.Debris:AddItem(Attachment, 1.2);
end;

local function mistPuff(p201, p202, p203) -- Line: 608
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p201;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://104048734112598";
    ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
    ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
    ParticleEmitter.Color = ColorSequence.new(p202:Lerp(Color3_fromRGB_ret2, 0.4));
    ParticleEmitter.LightEmission = 0.4;
    ParticleEmitter.LightInfluence = 0.3;
    ParticleEmitter.Lifetime = NumberRange.new(0.6, 1);
    ParticleEmitter.Speed = NumberRange.new(2, 5);
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
    ParticleEmitter.Drag = 4;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-40, 40);
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.2), NumberSequenceKeypoint.new(1, 3.2) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter:Emit(p203 or 10);
    game.Debris:AddItem(Attachment, 1.3);
end;

local function growBall(p204, p205, p206, p207, p208) -- Line: 633
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Ball = Enum.PartType.Ball;
    local Neon = Enum.Material.Neon;
    local Part = Instance.new("Part");
    Part.Name = "MoonRipple";
    Part.Shape = Ball;
    Part.Material = Neon;
    Part.Color = p205;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.Size = Vector3.new(1, 1, 1) * p206;
    Part.Transparency = 0.35;
    Part.CFrame = CFrame.new(p204);
    Part.Parent = workspace.CurrentCamera;
    TweenService:Create(Part, GameSpeed.TweenInfo(p208, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(1, 1, 1) * p207
    }):Play();
    game.Debris:AddItem(Part, GameSpeed.Time(p208) + 0.1);
end;

local function ring(p209, p210, p211, p212, p213, p214) -- Line: 643
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromScale(p210, p210);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p213;
    Frame.BackgroundTransparency = p214 and p212 and p212 or 1;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame;

    if not p214 then
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Thickness = p211;
        UIStroke.Color = p213;
        UIStroke.Transparency = p212;
        UIStroke.Parent = Frame;
    end;

    Frame.Parent = p209;

    return Frame;
end;

local function sigilLayer(p215, p216) -- Line: 665
    -- upvalues: ring (copy), Color3_fromRGB_ret2 (copy)
    local Block = Enum.PartType.Block;
    local SmoothPlastic = Enum.Material.SmoothPlastic;
    local Part = Instance.new("Part");
    Part.Name = "MoonSigil";
    Part.Shape = Block;
    Part.Material = SmoothPlastic;
    Part.Color = p215;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.05, 0.1);
    Part.Parent = workspace.CurrentCamera;
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Face = Enum.NormalId.Top;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Brightness = 2.5;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2.new(400, 400);
    SurfaceGui.Parent = Part;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.GroupTransparency = 1;
    CanvasGroup.Parent = SurfaceGui;

    if p216 then
        ring(CanvasGroup, 0.6, 3, 0.25, p215);
        ring(CanvasGroup, 0.42, 2, 0.4, Color3_fromRGB_ret2);

        for i = 1, 6 do
            local v217 = i / 6 * 3.141592653589793 * 2;
            ring(CanvasGroup, 0.05, 0, 0.15, Color3_fromRGB_ret2, true).Position = UDim2.fromScale(math.cos(v217) * 0.255 + 0.5, math.sin(v217) * 0.255 + 0.5);
            local _ = i;
        end;
    else
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxassetid://4509687978";
        ImageLabel.ImageColor3 = p215;
        ImageLabel.ImageTransparency = 0.5;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Parent = CanvasGroup;
        ring(CanvasGroup, 0.97, 6, 0.05, p215);
        ring(CanvasGroup, 0.89, 2, 0.3, Color3_fromRGB_ret2);
        ring(CanvasGroup, 0.74, 2, 0.55, p215);

        for i = 1, 12 do
            local v218 = i / 12 * 3.141592653589793 * 2;
            ring(CanvasGroup, i % 3 == 0 and 0.05 or 0.025, 0, 0.1, Color3_fromRGB_ret2, true).Position = UDim2.fromScale(math.cos(v218) * 0.465 + 0.5, math.sin(v218) * 0.465 + 0.5);
            local _ = i;
        end;

        for i = 1, 3 do
            local v219 = i / 3 * 3.141592653589793 * 2 + 0.5235987755982988;
            ring(CanvasGroup, 0.09, 2, 0.2, Color3_fromRGB_ret2).Position = UDim2.fromScale(math.cos(v219) * 0.405 + 0.5, math.sin(v219) * 0.405 + 0.5);
            local _ = i;
        end;
    end;

    return Part, CanvasGroup;
end;

local function wrapAngle(p220) -- Line: 715
    return (p220 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
end;

local function flatAngle(p221) -- Line: 719
    return math.atan2(p221.X, p221.Z);
end;

local function backOut(p222) -- Line: 723
    local v223 = math.clamp(p222, 0, 1) - 1;

    return v223 * v223 * (2.6 * v223 + 1.6) + 1;
end;

local function tailTint(p224) -- Line: 728
    -- upvalues: tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy)
    local v225 = tipTintOf(p224);

    if v225 then
        return v225;
    end;

    local v226 = p224 and rigOf(p224) and p224:GetAttribute("RaceVariant");

    return v226 and u2[v226] or (partyTint() or Color3_fromRGB_ret);
end;

local function veilFolder() -- Line: 732
    local MoonVeilFX = workspace:FindFirstChild("MoonVeilFX");

    if not MoonVeilFX then
        MoonVeilFX = Instance.new("Folder");
        MoonVeilFX.Name = "MoonVeilFX";
        MoonVeilFX.Parent = workspace;
    end;

    return MoonVeilFX;
end;

local function ofudaFace(p227, p228, p229) -- Line: 742
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy)
    local v230 = p229:Lerp(Color3.new(0, 0, 0), 0.25);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Face = p228;
    SurfaceGui.LightInfluence = 0.25;
    SurfaceGui.Brightness = 1.2;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2.new(140, 384);
    SurfaceGui.Parent = p227;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Paper";
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.BackgroundColor3 = Color3_fromRGB_ret4;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.GroupTransparency = 1;
    CanvasGroup.Parent = SurfaceGui;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3_fromRGB_ret5);
    UIGradient.Parent = CanvasGroup;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 4;
    UIStroke.Color = p229;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = CanvasGroup;
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.new(1, -20, 1, -20);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = CanvasGroup;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Thickness = 3;
    UIStroke2.Color = v230;
    UIStroke2.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.AnchorPoint = Vector2.new(0.5, 0);
    TextLabel.Position = UDim2.new(0.5, 0, 0, 22);
    TextLabel.Size = UDim2.fromOffset(64, 64);
    TextLabel.BackgroundColor3 = p229;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Text = "狐";
    TextLabel.TextColor3 = Color3_fromRGB_ret4;
    TextLabel.TextScaled = true;
    TextLabel.Font = Enum.Font.GothamBold;
    TextLabel.Parent = CanvasGroup;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = TextLabel;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Thickness = 3;
    UIStroke3.Color = v230;
    UIStroke3.Parent = TextLabel;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.AnchorPoint = Vector2.new(0.5, 0);
    TextLabel2.Position = UDim2.new(0.5, 0, 0, 98);
    TextLabel2.Size = UDim2.new(0, 86, 0, 234);
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Text = "稲\n荷\n守\n護";
    TextLabel2.TextColor3 = Color3.new(1, 1, 1);
    TextLabel2.TextStrokeColor3 = v230;
    TextLabel2.TextStrokeTransparency = 0.35;
    TextLabel2.TextScaled = true;
    TextLabel2.LineHeight = 0.92;
    TextLabel2.Font = Enum.Font.GothamBold;
    TextLabel2.Parent = CanvasGroup;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Name = "Shine";
    UIGradient2.Rotation = 90;
    local v231 = p229:Lerp(Color3.new(1, 1, 1), 0.8);
    UIGradient2.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, p229),
        ColorSequenceKeypoint.new(0.4, p229),
        ColorSequenceKeypoint.new(0.5, v231),
        ColorSequenceKeypoint.new(0.6, p229),
        ColorSequenceKeypoint.new(1, p229)
    });
    UIGradient2.Offset = Vector2.new(0, -0.75);
    UIGradient2.Parent = TextLabel2;
    local Frame2 = Instance.new("Frame");
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.new(0.5, 0, 1, -28);
    Frame2.Size = UDim2.fromOffset(18, 18);
    Frame2.Rotation = 45;
    Frame2.BackgroundColor3 = p229;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = CanvasGroup;

    return SurfaceGui, CanvasGroup, UIStroke, UIGradient2;
end;

local function makeOfuda(p232, p233) -- Line: 832
    -- upvalues: u180 (copy), Color3_fromRGB_ret4 (copy), ofudaFace (copy), Color3_fromRGB_ret2 (copy)
    local Part = Instance.new("Part");
    Part.Name = "Ofuda";
    Part.Size = u180.Size;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.Color = Color3_fromRGB_ret4;
    Part.Transparency = 1;
    local v234 = {};
    local v235 = {};
    local v236 = {};
    local v237 = {};

    for _, v in { Enum.NormalId.Front, Enum.NormalId.Back } do
        local v238, v239, v240, v241 = ofudaFace(Part, v, p232.Tint);
        table.insert(v234, v241);
        table.insert(v235, v238);
        table.insert(v236, v239);
        table.insert(v237, v240);
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, u180.Size.Y * 0.42, 0);
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -u180.Size.Y * 0.42, 0);
    Attachment2.Parent = Part;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Parent = Part;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Texture = "rbxassetid://4509687978";
    Trail.Color = ColorSequence.new(p232.Tint:Lerp(Color3_fromRGB_ret2, 0.3), p232.Tint);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) });
    Trail.Lifetime = 0.28;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.FaceCamera = true;
    Trail.Enabled = false;
    Trail.Parent = Part;
    local v242 = {
        Acceleration = Vector3.new(0, 1.2, 0),
        Color = ColorSequence.new(Color3_fromRGB_ret2, p232.Tint),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(0.3, 0.8),
        SpreadAngle = Vector2.new(40, 40),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.09), NumberSequenceKeypoint.new(1, 0) }),
        Transparency = NumberSequence.new(0.1, 1)
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "Embers";
    ParticleEmitter.Texture = "rbxassetid://4509687978";
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Enabled = false;

    for i, v in v242 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment2;
    ParticleEmitter.Rate = 2;
    local v243 = {
        Texture = "rbxassetid://138967342030009",
        LightEmission = 1,
        Acceleration = Vector3.new(0, 3, 0),
        Color = ColorSequence.new(Color3_fromRGB_ret2, p232.Tint),
        Lifetime = NumberRange.new(0.25, 0.45),
        Speed = NumberRange.new(1, 2.2),
        SpreadAngle = Vector2.new(25, 25),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(1, 0) }),
        Transparency = NumberSequence.new(0.1, 1),
        Rotation = NumberRange.new(-20, 20)
    };
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Name = "Flame";
    ParticleEmitter2.Texture = "rbxassetid://4509687978";
    ParticleEmitter2.LightEmission = 1;
    ParticleEmitter2.LightInfluence = 0;
    ParticleEmitter2.Enabled = false;

    for i, v in v243 do
        ParticleEmitter2[i] = v;
    end;

    ParticleEmitter2.Parent = Attachment3;
    ParticleEmitter2.Rate = 45;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "Halo";
    BillboardGui.Size = UDim2.fromScale(1.5, 2.2);
    BillboardGui.StudsOffset = Vector3.new(0, 0, -0.45);
    BillboardGui.LightInfluence = 0;
    BillboardGui.Brightness = 2;
    BillboardGui.Parent = Attachment3;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = "rbxassetid://4509687978";
    ImageLabel.ImageColor3 = p232.Tint;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.Parent = BillboardGui;
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Name = "Wisp";
    Attachment4.Parent = Part;
    local v244 = {
        Color = ColorSequence.new(Color3_fromRGB_ret2, p232.Tint),
        Lifetime = NumberRange.new(0.3, 0.4),
        Speed = NumberRange.new(0, 0),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.13), NumberSequenceKeypoint.new(1, 0) }),
        Transparency = NumberSequence.new(0, 1)
    };
    local ParticleEmitter3 = Instance.new("ParticleEmitter");
    ParticleEmitter3.Name = "WispTrail";
    ParticleEmitter3.Texture = "rbxassetid://4509687978";
    ParticleEmitter3.LightEmission = 1;
    ParticleEmitter3.LightInfluence = 0;
    ParticleEmitter3.Enabled = false;

    for i, v in v244 do
        ParticleEmitter3[i] = v;
    end;

    ParticleEmitter3.Parent = Attachment4;
    ParticleEmitter3.Rate = 50;
    Part.Parent = p232.Folder;

    return {
        Ring = 1,
        Slot = 0,
        Flare = 0,
        Part = Part,
        Guis = v235,
        Papers = v236,
        Edges = v237,
        Shines = v234,
        Halo = BillboardGui,
        HaloGlow = ImageLabel,
        Wisp = Attachment4,
        WispTrail = ParticleEmitter3,
        Top = Attachment,
        Bottom = Attachment2,
        Centre = Attachment3,
        Trail = Trail,
        Embers = ParticleEmitter,
        Flame = ParticleEmitter2,
        Born = p233,
        Seed = math.random() * 10
    };
end;

local function liveOfuda(p245) -- Line: 924
    local v246 = {};

    for _, v in p245.Ofuda do
        if not v.Burn then
            table.insert(v246, v);
        end;
    end;

    return v246;
end;

local function rebuildBeams(p247) -- Line: 934
    -- upvalues: liveOfuda (copy)
    for _, v in p247.Beams do
        v:Destroy();
    end;

    p247.Beams = {};
    local v248 = { {}, {} };

    for i, v in liveOfuda(p247) do
        v.Ring = (i - 1) % 2 + 1;
        table.insert(v248[v.Ring], v);
    end;

    for i, v in v248 do
        local v249 = #v;
        p247.RingCount[i] = v249;
        local v250 = v;

        for i2, v2 in v do
            v2.Slot = i2 - 1;
            v2.Next = nil;

            if v249 >= 3 then
                local v251 = v250[i2 % v249 + 1];
                local Beam = Instance.new("Beam");
                Beam.Attachment0 = v2.Centre;
                Beam.Attachment1 = v251.Centre;
                Beam.Texture = "rbxassetid://4509687978";
                Beam.TextureMode = Enum.TextureMode.Stretch;
                Beam.Color = ColorSequence.new(p247.Tint);
                Beam.LightEmission = 1;
                Beam.LightInfluence = 0;
                Beam.FaceCamera = true;
                Beam.Width0 = 0.12;
                Beam.Width1 = 0.12;
                Beam.Transparency = NumberSequence.new(1);
                Beam.Segments = 2;
                Beam.Parent = v2.Part;
                v2.Beam = Beam;
                v2.Next = v251;
                table.insert(p247.Beams, Beam);
            else
                v2.Beam = nil;
            end;
        end;
    end;
end;

local function burnOfuda(p252, p253, p254) -- Line: 976
    -- upvalues: flash (copy), sparkle (copy)
    if p253.Burn then
        return;
    end;

    p253.Burn = 0;
    p253.Launch = p254;
    p253.Flame.Enabled = true;
    p253.WispTrail.Enabled = false;
    p253.Halo.Enabled = false;
    p253.Embers:Emit(14);

    if p253.Beam then
        p253.Beam.Enabled = false;
    end;

    local Position = p253.Part.Position;
    flash(Position, p252.Tint, 6, 1.8, 0.45);
    sparkle(Position, p252.Tint, 10, 3);
end;

local function syncOfuda(p255, p256) -- Line: 994
    -- upvalues: u180 (copy), liveOfuda (copy), makeOfuda (copy), burnOfuda (copy), rebuildBeams (copy)
    local v257 = (tonumber(p256) or 3) * u180.PerTurn;
    local math_floor_ret = math.floor(v257);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u180.Max);
    local v258 = liveOfuda(p255);
    local v259 = 0;
    local v260 = false;

    while #v258 < math_clamp_ret do
        local v261 = makeOfuda(p255, p255.Clock + v259 * u180.Stagger);
        v259 = v259 + 1;
        table.insert(p255.Ofuda, v261);
        table.insert(v258, v261);
        v260 = true;
    end;

    while math_clamp_ret < #v258 do
        burnOfuda(p255, table.remove(v258), false);
        v260 = true;
    end;

    if v260 then
        rebuildBeams(p255);
    end;
end;

local function wallCurve(p262) -- Line: 1015
    if p262 < 0.12 then
        local math_clamp_ret = math.clamp(p262 / 0.12, 0, 1);

        return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    end;

    if p262 < 0.6 then
        return 1;
    end;

    local math_clamp_ret = math.clamp((p262 - 0.6) / 0.45, 0, 1);

    return 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function placeOfuda(p263, p264, p265) -- Line: 1024
    -- upvalues: liveOfuda (copy), u180 (copy), Color3_fromRGB_ret4 (copy)
    local v266 = liveOfuda(p263);
    p263.Boost = math.max(0, p263.Boost - p264 * 1.4);

    for i, v in u180.Rings do
        local Spins = p263.Spins;
        Spins[i] = Spins[i] + p264 * v.Spin * (1 + p263.Boost * 2.5);
    end;

    local v267;

    if p263.WallClock then
        p263.WallClock = p263.WallClock + p264;
        local WallClock = p263.WallClock;

        if WallClock < 0.12 then
            local math_clamp_ret = math.clamp(WallClock / 0.12, 0, 1);
            v267 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        elseif WallClock < 0.6 then
            v267 = 1;
        else
            local math_clamp_ret = math.clamp((WallClock - 0.6) / 0.45, 0, 1);
            v267 = 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        end;

        if p263.WallClock > 1.1 then
            p263.WallClock = nil;
        end;
    else
        v267 = 0;
    end;

    local v268 = {};

    if v267 > 0 and #v266 > 0 then
        local v269 = {};

        for _, v in v266 do
            local math_max_ret = math.max(p263.RingCount[v.Ring], 1);
            local v270 = { v, (math.abs((p263.Spins[v.Ring] + v.Slot / math_max_ret * 3.141592653589793 * 2 - p263.WallAngle + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)) };
            table.insert(v269, v270);
        end;

        table.sort(v269, function(p271, p272) -- Line: 1046
            return p271[2] < p272[2];
        end);

        for i = 1, math.min(3, #v269) do
            v268[v269[i][1]] = i;
            local _ = i;
        end;
    end;

    local v273 = p263.Clock * (6.283185307179586 / u180.Wave);
    local v274 = { 0, -1, 1 };

    for _, v in v266 do
        local v275 = u180.Rings[v.Ring];
        local math_max_ret = math.max(p263.RingCount[v.Ring], 1);
        local math_clamp_ret = math.clamp((p263.Clock - v.Born) / u180.Summon, 0, 1);
        local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
        local v276 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
        local v277 = math.clamp(math_clamp_ret, 0, 1) - 1;
        local math_clamp_ret3 = math.clamp((math_clamp_ret - 0.35) / 0.65, 0, 1);
        local v278 = 0.06 + 0.94 * (math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3));
        local v279 = p263.Spins[v.Ring] + v.Slot / math_max_ret * 3.141592653589793 * 2 - (1 - v276) * 3.2;
        local v280 = v275.Radius * (v277 * v277 * (2.6 * v277 + 1.6) + 1) * (1 + 0.5 * (p263.CloseK or 0));
        local v281 = v275.Height * v276 - (1 - v276) * 2.4 + math.sin(p263.Clock * 1.7 + v.Seed) * 0.1;
        local v282 = math.sin(v279) * v280;
        local v283 = math.cos(v279) * v280;
        local Vector3_new_ret = Vector3.new(v282, v281, v283);
        local math_sin_ret = math.sin(v279);
        local math_cos_ret = math.cos(v279);
        local Vector3_new_ret2 = Vector3.new(math_sin_ret, 0, math_cos_ret);
        local v284 = v268[v];
        local math_exp_ret = math.exp(-((v279 - v273 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) ^ 2 / 0.12);
        local v285 = p263.Pulse * 0.5 + math_exp_ret * 0.6;

        if v284 then
            local v286 = p263.WallAngle + v274[v284] * u180.WallSpread;
            local math_sin_ret2 = math.sin(v286);
            local math_cos_ret2 = math.cos(v286);
            local Vector3_new_ret3 = Vector3.new(math_sin_ret2, 0, math_cos_ret2);
            Vector3_new_ret = Vector3_new_ret:Lerp(Vector3_new_ret3 * u180.WallRadius + Vector3.new(0, u180.WallHeight, 0), v267);
            Vector3_new_ret2 = Vector3_new_ret2:Lerp(Vector3_new_ret3, v267);
            v285 = v285 + v267 * 1.5;
        end;

        v.Flare = v285;
        local v287 = p263.Place:PointToWorldSpace(Vector3_new_ret);
        local v288 = p263.Place:VectorToWorldSpace(Vector3_new_ret2);
        local CFrame_Angles_ret = CFrame.Angles(math.sin(p263.Clock * 2.3 + v.Seed) * 0.12, math.sin(p263.Clock * 1.6 + v.Seed * 1.3) * 0.22 + (1 - v276) * 6, math.sin(p263.Clock * 2.9 + v.Seed) * 0.06);
        local v289 = CFrame.lookAt(v287, v287 + v288) * CFrame_Angles_ret;

        if v.Place then
            v289 = v.Place:Lerp(v289, (math.min(1, p264 * (math_clamp_ret < 1 and 30 or 12)))) or v289;
        end;

        v.Place = v289;
        v.Part.Size = Vector3.new(u180.Size.X * v278, u180.Size.Y, u180.Size.Z);
        v.Part.CFrame = v.Place;
        local v290 = p265 * math.min(1, math_clamp_ret * 2.5);
        v.Part.Transparency = 1 - v290;
        v.Trail.Enabled = v290 > 0.05;
        local v291 = v;

        for _, v2 in v.Papers do
            v2.GroupTransparency = 1 - v290;
        end;

        for _, v2 in v291.Guis do
            v2.Brightness = 1.2 + v285 * 2.6;
        end;

        for _, v2 in v291.Edges do
            v2.Thickness = 4 + v285 * 5;
        end;

        local v292 = (p263.Clock * 0.45 + v291.Seed * 0.37) % 1;

        for _, v2 in v291.Shines do
            v2.Offset = Vector2.new(0, -0.75 + 1.5 * v292);
        end;

        local v293 = math.sin(p263.Clock * 3 + v291.Seed) * 0.12 + 0.4 + 0.35 * v285;
        local math_clamp_ret4 = math.clamp(v293, 0, 1);
        v291.HaloGlow.ImageTransparency = 1 - v290 * math_clamp_ret4;
        local v294 = (math.min(v285, 1.5) * 0.2 + 1) * (0.4 + 0.6 * v278);
        v291.Halo.Size = UDim2.fromScale(1.5 * v294, 2.2 * v294);
        local v295 = p263.Clock * 4.2 + v291.Seed * 2;
        local Wisp = v291.Wisp;
        local v296 = math.cos(v295) * 0.38;
        local v297 = math.sin(v295 * 0.43) * 0.5;
        local v298 = math.sin(v295) * 0.38;
        Wisp.Position = Vector3.new(v296, v297, v298);
        v291.WispTrail.Enabled = v290 > 0.4;
        v291.Embers.Enabled = v290 > 0.4;
    end;

    for _, v in v266 do
        if v.Beam then
            local math_min_ret = math.min(v.Part.Transparency, v.Next.Part.Transparency);
            local math_clamp_ret = math.clamp((v.Flare + v.Next.Flare) * 0.5, 0, 2);
            v.Beam.Transparency = NumberSequence.new(1 - math.clamp((1 - math_min_ret) * (math_clamp_ret * 0.3 + 0.35), 0, 1));
            v.Beam.Width0 = math_clamp_ret * 0.08 + 0.1;
            v.Beam.Width1 = v.Beam.Width0;
        end;
    end;

    for i = #p263.Ofuda, 1, -1 do
        local v299 = p263.Ofuda[i];
        local v300;

        if v299.Burn then
            v299.Burn = v299.Burn + p264;
            local math_min_ret = math.min(1, v299.Burn / u180.Burn);
            local v301 = v299.Launch and math_min_ret * 8 or math_min_ret * 2.4;
            v299.Part.CFrame = v299.Part.CFrame:Lerp(v299.Part.CFrame + Vector3.new(0, (v299.Launch and math_min_ret * 4 + math_min_ret * 2 * math_min_ret or math_min_ret * 0.6) * p264 * 3, 0), 1) * CFrame.Angles(p264 * 2.2, p264 * v301, 0);
            v299.Part.Size = Vector3.new(u180.Size.X * (1 - math_min_ret * 0.35), u180.Size.Y * (1 - math_min_ret * 0.85), u180.Size.Z);
            v299.Part.Color = Color3_fromRGB_ret4:Lerp(Color3.fromRGB(40, 22, 22), math_min_ret);
            v299.Part.Transparency = math_min_ret;
            v299.Trail.Enabled = math_min_ret < 0.8;
            v300 = i;

            for _, v in v299.Papers do
                v.GroupTransparency = math_min_ret;
            end;

            for _, v in v299.Guis do
                v.Brightness = (1 - math_min_ret) * 3.5;
            end;

            if math_min_ret > 0.7 then
                v299.Flame.Enabled = false;
            end;

            if math_min_ret >= 1 then
                v299.Part:Destroy();
                table.remove(p263.Ofuda, v300);
            end;
        else
            v300 = i;
        end;
    end;
end;

local function dartOfuda(p302, p303, u304, u305) -- Line: 1149
    -- upvalues: RunService (copy), GameSpeed (copy)
    if u304 then
        u304 = u304:FindFirstChild("Torso") or (u304:FindFirstChild("UpperTorso") or u304:FindFirstChild("HumanoidRootPart"));
    end;

    if not u304 then
        return;
    end;

    local u306 = p303.Part:Clone();
    u306.Name = "OfudaDart";

    for _, descendant in u306:GetDescendants() do
        if descendant:IsA("Beam") then
            descendant:Destroy();
        elseif descendant:IsA("Trail") then
            descendant.Enabled = true;
        end;
    end;

    u306.Parent = p302.Folder;
    local Position = p303.Part.Position;
    local u307 = 0;
    local u308 = nil;
    u308 = RunService.Heartbeat:Connect(function(p309) -- Line: 1168
        -- upvalues: u307 (ref), GameSpeed (ref), u304 (copy), Position (copy), u306 (copy), u308 (ref), u305 (copy)
        u307 = u307 + p309 * GameSpeed.Get();
        local math_min_ret = math.min(1, u307 / 0.5);
        local v310 = u304.Parent and u304.Position or Position;
        local v311 = math.sin(math_min_ret * 3.141592653589793) * 1.6;
        local Vector3_new_ret = Vector3.new(0, v311, 0);
        local math_clamp_ret = math.clamp(math_min_ret, 0, 1);
        local v312 = Position:Lerp(v310, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)) + Vector3_new_ret;
        u306.CFrame = CFrame.lookAt(v312, v310) * CFrame.Angles(0, 0, u307 * 14);

        if math_min_ret >= 1 then
            u308:Disconnect();
            u306:Destroy();
            u305(v310);
        end;
    end);
    p303.Embers:Emit(8);
end;

local function veilPoint(p313) -- Line: 1184
    if p313 then
        p313 = p313.Position + Vector3.new(0, 1.2, 0);
    end;

    return p313;
end;

local function destroyVeil(p314) -- Line: 1188
    p314.Folder:Destroy();
    game.Debris:AddItem(p314.Burst, 1.6);
end;

local function runAuras() -- Line: 1193
    -- upvalues: u184 (ref), RunService (copy), u181 (copy), u182 (copy), u183 (copy), GameSpeed (copy), placeOfuda (copy), HttpService (copy)
    if u184 then
        return;
    end;

    u184 = RunService.Heartbeat:Connect(function(p315) -- Line: 1197
        -- upvalues: u181 (ref), u182 (ref), u183 (ref), u184 (ref), GameSpeed (ref), placeOfuda (ref), HttpService (ref)
        if next(u181) == nil and (next(u182) == nil and next(u183) == nil) then
            u184:Disconnect();
            u184 = nil;

            return;
        end;

        local v316 = p315 * GameSpeed.Get();

        for i, v in u181 do
            local v317;

            if i then
                v317 = i:FindFirstChild("HumanoidRootPart");
            else
                v317 = i;
            end;

            if v317 and i.Parent then
                local v318;
                local v319 = 0;

                while true do
                    if v319 == 0 then
                        v319 = -1;
                        v.Clock = v.Clock + v316;
                        v.Pulse = math.max(0, v.Pulse - v316 * 2.5);

                        if not v.Closing then
                            local math_clamp_ret = math.clamp(v.Clock / 0.7, 0, 1);
                            v318 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

                            if v.Last then
                                v318 = v318 * (math.sin(v.Clock * 5) * 0.15 + 0.85);
                            end;

                            v319 = 1;
                            continue;
                        end;

                        v.CloseClock = v.CloseClock + v316;
                        v.CloseK = math.min(1, v.CloseClock / 0.9);

                        if v.CloseK >= 1 and (#v.Ofuda == 0 or v.CloseClock > 2.1) then
                            v319 = 2;
                            continue;
                        end;

                        local math_clamp_ret = math.clamp(v.CloseK, 0, 1);
                        v318 = 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                        v319 = 1;
                        continue;
                    elseif v319 == 1 then
                        v319 = -1;
                        local LookVector = v317.CFrame.LookVector;
                        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                        local CFrame_lookAt_ret = CFrame.lookAt(v317.Position, v317.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(-0, -0, -1) or Vector3_new_ret).Unit);
                        v.Place = (v.Place or CFrame_lookAt_ret):Lerp(CFrame_lookAt_ret, (math.min(1, v316 * 5)));
                        placeOfuda(v, v316, v318);

                        if v317 then
                            v317 = v317.Position + Vector3.new(0, 1.2, 0);
                        end;

                        v.Burst.WorldPosition = v317;
                        v319 = 3;
                        continue;
                    elseif v319 == 2 then
                        v319 = -1;
                        v.Folder:Destroy();
                        game.Debris:AddItem(v.Burst, 1.6);
                        u181[i] = nil;
                        v319 = 3;
                        continue;
                    elseif v319 == 3 then
                        v319 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            else
                v.Folder:Destroy();
                game.Debris:AddItem(v.Burst, 1.6);
                u181[i] = nil;
            end;
        end;

        for i, v in u182 do
            local v320;

            if i then
                v320 = i:FindFirstChild("HumanoidRootPart");
            else
                v320 = i;
            end;

            if v320 and i.Parent then
                v.Clock = v.Clock + v316;
                local math_clamp_ret = math.clamp(v.Clock / 0.4, 0, 1);
                local v321 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                local v322 = 5 * v321;
                v.Part.Size = Vector3.new(v322, 0.05, v322);
                v.Part.CFrame = CFrame.new(v320.Position - Vector3.new(0, 2.92, 0)) * CFrame.Angles(0, v.Clock * 0.5, 0);
                v.Group.GroupTransparency = 1 - v321 * (math.sin(v.Clock * 2.2) * 0.08 + 0.6);
            else
                v.Part:Destroy();
                u182[i] = nil;
            end;
        end;

        for i, v in u183 do
            local v323;

            if i then
                v323 = i:FindFirstChild("Head");
            else
                v323 = i;
            end;

            if v323 and i.Parent then
                v.Clock = v.Clock + v316;
                v.Check = v.Check - v316;
                local v324, v325, v326, v327, v328, v329;

                if v.Check <= 0 then
                    v.Check = 0.3;
                    local v330;

                    if i then
                        v330 = i:GetAttribute("Effects");
                    else
                        v330 = i;
                    end;

                    local v331;

                    if type(v330) == "string" then
                        local v332;
                        v331, v332 = pcall(HttpService.JSONDecode, HttpService, v330);

                        if v331 then
                            if type(v332) == "table" then
                                v331 = v332.Beguiled ~= nil;
                            else
                                v331 = false;
                            end;
                        end;
                    else
                        v331 = false;
                    end;

                    if v331 then
                        v324 = v323.Position + Vector3.new(0, 1.15, 0);
                        v325 = v;

                        for i2, v2 in v.Wisps do
                            v326 = v325.Clock * 2.6 + (i2 - 1) * 3.141592653589793;
                            v327 = math.cos(v326) * 1.1;
                            v328 = math.sin(v325.Clock * 3.1 + i2) * 0.18;
                            v329 = math.sin(v326) * 1.1;
                            v2.WorldPosition = v324 + Vector3.new(v327, v328, v329);
                        end;
                    else
                        for _, v2 in v.Wisps do
                            for _, child in v2:GetChildren() do
                                if child:IsA("ParticleEmitter") then
                                    child.Enabled = false;
                                end;
                            end;
                        end;

                        for _, v2 in v.Wisps do
                            game.Debris:AddItem(v2, 0.6);
                        end;

                        u183[i] = nil;
                    end;
                else
                    v324 = v323.Position + Vector3.new(0, 1.15, 0);
                    v325 = v;

                    for i2, v2 in v.Wisps do
                        v326 = v325.Clock * 2.6 + (i2 - 1) * 3.141592653589793;
                        v327 = math.cos(v326) * 1.1;
                        v328 = math.sin(v325.Clock * 3.1 + i2) * 0.18;
                        v329 = math.sin(v326) * 1.1;
                        v2.WorldPosition = v324 + Vector3.new(v327, v328, v329);
                    end;
                end;
            else
                for _, v2 in v.Wisps do
                    v2:Destroy();
                end;

                u183[i] = nil;
            end;
        end;
    end);
end;

local function openVeil(p333) -- Line: 1286
    -- upvalues: u181 (copy), tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), syncOfuda (copy), u184 (ref), RunService (copy), u182 (copy), u183 (copy), GameSpeed (copy), placeOfuda (copy), HttpService (copy)
    local v334 = u181[p333];

    if v334 and not v334.Closing then
        return v334;
    end;

    if v334 then
        v334.Folder:Destroy();
        game.Debris:AddItem(v334.Burst, 1.6);
        u181[p333] = nil;
    end;

    local v335;

    if p333 then
        v335 = p333:FindFirstChild("HumanoidRootPart");
    else
        v335 = p333;
    end;

    if not v335 then
        return nil;
    end;

    local v336 = tipTintOf(p333);

    if not v336 then
        local v337 = p333 and rigOf(p333) and p333:GetAttribute("RaceVariant");
        v336 = v337 and u2[v337] or (partyTint() or Color3_fromRGB_ret);
    end;

    local v338 = v336:Lerp(Color3_fromRGB_ret2, 0.55);
    local v339 = tipTintOf(p333);

    if not v339 then
        local v340 = p333 and rigOf(p333) and p333:GetAttribute("RaceVariant");
        v339 = v340 and u2[v340] or (partyTint() or Color3_fromRGB_ret);
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "MoonVeil";
    local MoonVeilFX = workspace:FindFirstChild("MoonVeilFX");

    if not MoonVeilFX then
        MoonVeilFX = Instance.new("Folder");
        MoonVeilFX.Name = "MoonVeilFX";
        MoonVeilFX.Parent = workspace;
    end;

    Folder.Parent = MoonVeilFX;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "VeilBurst";
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v335.Position;
    local v341 = {
        Acceleration = Vector3.new(0, -3, 0),
        Drag = 2,
        Color = ColorSequence.new(Color3_fromRGB_ret2, v339),
        Lifetime = NumberRange.new(0.9, 1.5),
        Speed = NumberRange.new(3, 7),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-180, 180),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0.05) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "Petals";
    ParticleEmitter.Texture = "rbxassetid://4509687978";
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Enabled = false;

    for i, v in v341 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    local v342 = p333:GetAttribute("VeilTurns") or 3;
    local v343 = {
        Clock = 0,
        Pulse = 0,
        Boost = 0,
        Folder = Folder,
        Burst = Attachment,
        Colour = v338,
        Deep = v336,
        Tint = v339,
        Ofuda = {},
        Beams = {},
        RingCount = { 0, 0 },
        Spins = { math.random() * 3.141592653589793 * 2, math.random() * 3.141592653589793 * 2 }
    };
    local LookVector = v335.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
    v343.Place = CFrame.lookAt(v335.Position, v335.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(-0, -0, -1) or Vector3_new_ret).Unit);
    v343.Last = v342 <= 1;
    syncOfuda(v343, v342);
    u181[p333] = v343;

    if u184 then
        return v343;
    end;

    u184 = RunService.Heartbeat:Connect(function(p344) -- Line: 1197
        -- upvalues: u181 (ref), u182 (ref), u183 (ref), u184 (ref), GameSpeed (ref), placeOfuda (ref), HttpService (ref)
        if next(u181) == nil and (next(u182) == nil and next(u183) == nil) then
            u184:Disconnect();
            u184 = nil;

            return;
        end;

        local v345 = p344 * GameSpeed.Get();

        for i, v in u181 do
            local v346;

            if i then
                v346 = i:FindFirstChild("HumanoidRootPart");
            else
                v346 = i;
            end;

            if v346 and i.Parent then
                local v347;
                local v348 = 0;

                while true do
                    if v348 == 0 then
                        v348 = -1;
                        v.Clock = v.Clock + v345;
                        v.Pulse = math.max(0, v.Pulse - v345 * 2.5);

                        if not v.Closing then
                            local math_clamp_ret = math.clamp(v.Clock / 0.7, 0, 1);
                            v347 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

                            if v.Last then
                                v347 = v347 * (math.sin(v.Clock * 5) * 0.15 + 0.85);
                            end;

                            v348 = 1;
                            continue;
                        end;

                        v.CloseClock = v.CloseClock + v345;
                        v.CloseK = math.min(1, v.CloseClock / 0.9);

                        if v.CloseK >= 1 and (#v.Ofuda == 0 or v.CloseClock > 2.1) then
                            v348 = 2;
                            continue;
                        end;

                        local math_clamp_ret = math.clamp(v.CloseK, 0, 1);
                        v347 = 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                        v348 = 1;
                        continue;
                    elseif v348 == 1 then
                        v348 = -1;
                        local LookVector2 = v346.CFrame.LookVector;
                        local Vector3_new_ret2 = Vector3.new(LookVector2.X, 0, LookVector2.Z);
                        local CFrame_lookAt_ret = CFrame.lookAt(v346.Position, v346.Position + (Vector3_new_ret2.Magnitude < 0.001 and Vector3.new(-0, -0, -1) or Vector3_new_ret2).Unit);
                        v.Place = (v.Place or CFrame_lookAt_ret):Lerp(CFrame_lookAt_ret, (math.min(1, v345 * 5)));
                        placeOfuda(v, v345, v347);

                        if v346 then
                            v346 = v346.Position + Vector3.new(0, 1.2, 0);
                        end;

                        v.Burst.WorldPosition = v346;
                        v348 = 3;
                        continue;
                    elseif v348 == 2 then
                        v348 = -1;
                        v.Folder:Destroy();
                        game.Debris:AddItem(v.Burst, 1.6);
                        u181[i] = nil;
                        v348 = 3;
                        continue;
                    elseif v348 == 3 then
                        v348 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            else
                v.Folder:Destroy();
                game.Debris:AddItem(v.Burst, 1.6);
                u181[i] = nil;
            end;
        end;

        for i, v in u182 do
            local v349;

            if i then
                v349 = i:FindFirstChild("HumanoidRootPart");
            else
                v349 = i;
            end;

            if v349 and i.Parent then
                v.Clock = v.Clock + v345;
                local math_clamp_ret = math.clamp(v.Clock / 0.4, 0, 1);
                local v350 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                local v351 = 5 * v350;
                v.Part.Size = Vector3.new(v351, 0.05, v351);
                v.Part.CFrame = CFrame.new(v349.Position - Vector3.new(0, 2.92, 0)) * CFrame.Angles(0, v.Clock * 0.5, 0);
                v.Group.GroupTransparency = 1 - v350 * (math.sin(v.Clock * 2.2) * 0.08 + 0.6);
            else
                v.Part:Destroy();
                u182[i] = nil;
            end;
        end;

        for i, v in u183 do
            local v352;

            if i then
                v352 = i:FindFirstChild("Head");
            else
                v352 = i;
            end;

            if v352 and i.Parent then
                v.Clock = v.Clock + v345;
                v.Check = v.Check - v345;
                local v353, v354, v355, v356, v357, v358;

                if v.Check <= 0 then
                    v.Check = 0.3;
                    local v359;

                    if i then
                        v359 = i:GetAttribute("Effects");
                    else
                        v359 = i;
                    end;

                    local v360;

                    if type(v359) == "string" then
                        local v361;
                        v360, v361 = pcall(HttpService.JSONDecode, HttpService, v359);

                        if v360 then
                            if type(v361) == "table" then
                                v360 = v361.Beguiled ~= nil;
                            else
                                v360 = false;
                            end;
                        end;
                    else
                        v360 = false;
                    end;

                    if v360 then
                        v353 = v352.Position + Vector3.new(0, 1.15, 0);
                        v354 = v;

                        for i2, v2 in v.Wisps do
                            v355 = v354.Clock * 2.6 + (i2 - 1) * 3.141592653589793;
                            v356 = math.cos(v355) * 1.1;
                            v357 = math.sin(v354.Clock * 3.1 + i2) * 0.18;
                            v358 = math.sin(v355) * 1.1;
                            v2.WorldPosition = v353 + Vector3.new(v356, v357, v358);
                        end;
                    else
                        for _, v2 in v.Wisps do
                            for _, child in v2:GetChildren() do
                                if child:IsA("ParticleEmitter") then
                                    child.Enabled = false;
                                end;
                            end;
                        end;

                        for _, v2 in v.Wisps do
                            game.Debris:AddItem(v2, 0.6);
                        end;

                        u183[i] = nil;
                    end;
                else
                    v353 = v352.Position + Vector3.new(0, 1.15, 0);
                    v354 = v;

                    for i2, v2 in v.Wisps do
                        v355 = v354.Clock * 2.6 + (i2 - 1) * 3.141592653589793;
                        v356 = math.cos(v355) * 1.1;
                        v357 = math.sin(v354.Clock * 3.1 + i2) * 0.18;
                        v358 = math.sin(v355) * 1.1;
                        v2.WorldPosition = v353 + Vector3.new(v356, v357, v358);
                    end;
                end;
            else
                for _, v2 in v.Wisps do
                    v2:Destroy();
                end;

                u183[i] = nil;
            end;
        end;
    end);

    return v343;
end;

local function closeVeil(p362, p363) -- Line: 1343
    -- upvalues: u181 (copy), liveOfuda (copy), GameSpeed (copy), burnOfuda (copy)
    local u364 = u181[p362];

    if not u364 or u364.Closing then
        return u364;
    end;

    u364.Closing = true;
    u364.CloseClock = 0;
    u364.CloseK = 0;

    for i, v in liveOfuda(u364) do
        if p363 then
            task.delay(GameSpeed.Time(0.04 * i), function() -- Line: 1353
                -- upvalues: burnOfuda (ref), u364 (copy), v (copy)
                burnOfuda(u364, v, true);
            end);
        end;
    end;

    local Petals = u364.Burst:FindFirstChild("Petals");

    if p363 and Petals then
        Petals:Emit(60);
    end;

    return u364;
end;

local function moonFlight(p365, p366, u367, p368, u369) -- Line: 1365
    -- upvalues: projectile (copy), u5 (copy), landWisp (copy), u6 (ref), RunService (copy), GameSpeed (copy), u7 (copy)
    if u367 then
        u367 = u367:FindFirstChild("Torso") or (u367:FindFirstChild("UpperTorso") or u367:FindFirstChild("HumanoidRootPart"));
    end;

    if not (u367 and p366) then
        return;
    end;

    local u370 = projectile(p365.Tint);
    u370.WorldPosition = p366;
    u5[{
        Side = Vector3.new(0, 1, 0),
        Time = 0.6,
        Holder = u370,
        From = p366,

        Goal = function() -- Line: 1375, Name: Goal
            -- upvalues: u367 (copy), u370 (copy)
            return u367.Parent and u367.Position or u370.WorldPosition;
        end,

        Clock = -(p368 or 0),

        Arrive = function(p371) -- Line: 1381, Name: Arrive
            -- upvalues: landWisp (ref), u370 (copy), u369 (copy)
            landWisp(u370);
            u369(p371);
        end
    }] = true;

    if u6 then
        return;
    end;

    u6 = RunService.Heartbeat:Connect(function(p372) -- Line: 216
        -- upvalues: u5 (ref), u6 (ref), GameSpeed (ref), u7 (ref)
        if next(u5) == nil then
            u6:Disconnect();
            u6 = nil;

            return;
        end;

        local v373 = p372 * GameSpeed.Get();

        for i in u5 do
            i.Clock = i.Clock + v373;

            if i.Clock >= 0 then
                local v374;

                if i.Started then
                    v374 = i;
                else
                    i.Started = true;
                    i.Holder.WorldPosition = i.From;
                    local v375 = u7[i.Holder];

                    if v375 then
                        v375.WorldPosition = i.From + Vector3.new(0, 0.26, 0);
                    end;

                    v374 = i;

                    for _, child in i.Holder:GetChildren() do
                        if child:IsA("ParticleEmitter") or child:IsA("Trail") then
                            child.Enabled = true;
                        end;
                    end;
                end;

                local math_min_ret = math.min(1, v374.Clock / v374.Time);
                local v376 = v374.Goal();
                local WorldPosition = v374.Holder.WorldPosition;
                local v377;

                if v374.Path then
                    v377 = v374.Path(math_min_ret, v376);
                else
                    local v378 = math_min_ret * math_min_ret * (3 - math_min_ret * 2);
                    local v379 = 1 - v378;
                    v377 = v374.From * v379 * v379 + ((v374.From + v376) / 2 + Vector3.new(0, 2.4, 0) + v374.Side) * 2 * v379 * v378 + v376 * v378 * v378;
                end;

                local v380 = v377 - WorldPosition;

                if v380.Magnitude > 0.001 then
                    local v381 = -v380.Unit;
                    local Unit = v381:Cross(math.abs(v381.Y) < 0.95 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
                    v374.Holder.WorldCFrame = CFrame.fromMatrix(v377, Unit, v381, Unit:Cross(v381).Unit);
                    local v382 = u7[v374.Holder];

                    if v382 then
                        v382.WorldPosition = v377 + Unit * 0.26;
                    end;
                else
                    v374.Holder.WorldPosition = v377;
                end;

                if math_min_ret >= 1 then
                    u5[v374] = nil;
                    v374.Arrive(v376);
                end;
            end;
        end;
    end);
end;

local function flatTowards(p383, p384) -- Line: 1389
    local v385 = p384 and p384.Position - p383.Position or p383.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(v385.X, 0, v385.Z);

    return Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(-0, -0, -1);
end;

function v3.KitsuneVeil(p386, p387) -- Line: 1395
    -- upvalues: openVeil (copy), tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), flash (copy), mistPuff (copy), sparkle (copy), growBall (copy), stateOf (copy)
    local v388;

    if p387 then
        v388 = p387:FindFirstChild("HumanoidRootPart");
    else
        v388 = p387;
    end;

    if not v388 then
        return;
    end;

    local v389 = openVeil(p387);
    local v390 = v389 and v389.Tint or tipTintOf(p387);

    if not v390 then
        local v391 = p387 and rigOf(p387) and p387:GetAttribute("RaceVariant");
        v390 = v391 and u2[v391] or (partyTint() or Color3_fromRGB_ret);
    end;

    flash(v388.Position + Vector3.new(0, 1, 0), v390, 14, 2.4, 0.8);
    mistPuff(v388.Position - Vector3.new(0, 2.4, 0), v390, 16);
    sparkle(v388.Position - Vector3.new(0, 2, 0), v390, 30, 7);
    growBall(v388.Position - Vector3.new(0, 1.5, 0), v390, 1, 7, 0.45);

    for _, v in stateOf(p387).Tips do
        local Glow = v:FindFirstChild("Glow");

        if Glow then
            Glow:Emit(4);
        end;

        local Fleck = v:FindFirstChild("Fleck");

        if Fleck then
            Fleck:Emit(5);
        end;
    end;
end;

function v3.KitsuneVeilRipple(p392, p393, p394) -- Line: 1419
    -- upvalues: u181 (copy), u180 (copy), sparkle (copy), flash (copy), growBall (copy), mistPuff (copy)
    local v395 = u181[p393];

    if p393 then
        p393 = p393:FindFirstChild("HumanoidRootPart");
    end;

    if not (v395 and (p393 and not v395.Closing)) then
        return;
    end;

    v395.Pulse = 1;
    v395.Boost = 1;

    if p394 and p394 then
        p394 = p394:FindFirstChild("HumanoidRootPart");
    end;

    local v396 = p394 and p394.Position - p393.Position or p393.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(v396.X, 0, v396.Z);
    local v397 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(-0, -0, -1);
    local v398 = v395.Place:VectorToObjectSpace(v397);
    v395.WallAngle = math.atan2(v398.X, v398.Z);
    v395.WallClock = 0;
    local v399 = p393.Position + v397 * u180.WallRadius + Vector3.new(0, u180.WallHeight, 0);
    sparkle(v399, v395.Tint, 22, 6);
    flash(v399, v395.Tint, 10, 2.4, 0.4);
    growBall(v399, v395.Tint, 0.4, 3.2, 0.35);
    mistPuff(v399, v395.Tint, 5);
end;

function v3.KitsuneVeilHeal(p400, p401, u402) -- Line: 1437
    -- upvalues: u181 (copy), tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), flash (copy), sparkle (copy), growBall (copy), pulse (copy), liveOfuda (copy), launchFrom (copy), dartOfuda (copy)
    local v403;

    if p401 then
        v403 = u181[p401];
    else
        v403 = p401;
    end;

    local u404 = v403 and v403.Tint;

    if not u404 then
        if p401 then
            u404 = tipTintOf(p401);

            if not u404 then
                local v405 = p401 and rigOf(p401) and p401:GetAttribute("RaceVariant");
                u404 = v405 and u2[v405] or (partyTint() or Color3_fromRGB_ret);
            end;

            if not u404 then
                u404 = Color3_fromRGB_ret;
            end;
        else
            u404 = Color3_fromRGB_ret;
        end;
    end;

    local function v407(p406) -- Line: 1440
        -- upvalues: flash (ref), u404 (copy), sparkle (ref), growBall (ref), pulse (ref), u402 (copy)
        flash(p406, u404, 8, 1.6, 0.45);
        sparkle(p406, u404, 18, 3.5);
        growBall(p406, u404, 0.4, 2.6, 0.3);
        pulse(u402, u404);
    end;

    local v408 = v403 and not v403.Closing and (liveOfuda(v403) or {}) or {};

    if #v408 == 0 then
        launchFrom(p401, u402, 1, 0, v407);

        return;
    end;

    v403.Pulse = math.max(v403.Pulse, 0.6);
    dartOfuda(v403, v408[math.random(1, #v408)], u402, v407);
end;

function v3.KitsuneVeilEnd(p409, p410, p411, p412) -- Line: 1456
    -- upvalues: closeVeil (copy), tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), flash (copy), sparkle (copy), pulse (copy), moonFlight (copy), launchFrom (copy)
    local v413;

    if p410 then
        v413 = p410:FindFirstChild("HumanoidRootPart");
    else
        v413 = p410;
    end;

    local v414;

    if v413 then
        v414 = v413.Position + Vector3.new(0, 1.2, 0);
    else
        v414 = v413;
    end;

    local v415 = closeVeil(p410, true);
    local u416 = v415 and v415.Tint or tipTintOf(p410);

    if not u416 then
        local v417 = p410 and rigOf(p410) and p410:GetAttribute("RaceVariant");
        u416 = v417 and u2[v417] or (partyTint() or Color3_fromRGB_ret);
    end;

    if v413 then
        flash(v413.Position + Vector3.new(0, 1, 0), u416, 12, 2, 0.6);
        sparkle(v413.Position + Vector3.new(0, 2, 0), u416, 26, 7);
    end;

    if not p411 then
        return;
    end;

    for i, v in p412 or {} do
        local function v419(p418) -- Line: 1469
            -- upvalues: flash (ref), u416 (copy), sparkle (ref), pulse (ref), v (copy)
            flash(p418, u416, 8, 1.8, 0.5);
            sparkle(p418, u416, 18, 3.5);
            pulse(v, u416);
        end;

        if v415 and v414 then
            moonFlight(v415, v414, v, 0.15 + 0.08 * (i - 1), v419);
        else
            launchFrom(p410, v, i, 0.08 * (i - 1), v419);
        end;
    end;
end;

function v3.KitsuneVeilReady(p420, p421) -- Line: 1482
    -- upvalues: stateOf (copy), flash (copy), tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    for _, v in stateOf(p421).Tips do
        local Fleck = v:FindFirstChild("Fleck");

        if Fleck then
            Fleck:Emit(5);
        end;

        local Glow = v:FindFirstChild("Glow");

        if Glow then
            Glow:Emit(2);
        end;
    end;

    local v422;

    if p421 then
        v422 = p421:FindFirstChild("HumanoidRootPart");
    else
        v422 = p421;
    end;

    if v422 then
        local v423 = v422.Position + Vector3.new(0, 1.5, 0);
        local v424 = tipTintOf(p421);

        if not v424 then
            local v425 = p421 and rigOf(p421) and p421:GetAttribute("RaceVariant");
            v424 = v425 and u2[v425] or (partyTint() or Color3_fromRGB_ret);
        end;

        flash(v423, v424:Lerp(Color3_fromRGB_ret2, 0.55), 7, 1.2, 0.5);
    end;
end;

function v3.KitsuneLantern(p426, p427, u428, p429, p430) -- Line: 1500
    -- upvalues: tipTintOf (copy), rigOf (copy), u2 (copy), partyTint (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), stateOf (copy), RunService (copy), GameSpeed (copy), u5 (copy), TweenService (copy), sparkle (copy), flash (copy), growBall (copy), mistPuff (copy), u6 (ref), u7 (copy)
    local u431;

    if p427 then
        u431 = p427:FindFirstChild("HumanoidRootPart");
    else
        u431 = p427;
    end;

    if u428 then
        u428 = u428:FindFirstChild("Torso") or (u428:FindFirstChild("UpperTorso") or u428:FindFirstChild("HumanoidRootPart"));
    end;

    if not (u431 and u428) then
        return;
    end;

    local u432 = tipTintOf(p427);

    if not u432 then
        local v433 = p427 and rigOf(p427) and p427:GetAttribute("RaceVariant");
        u432 = v433 and u2[v433] or (partyTint() or Color3_fromRGB_ret);
    end;

    local u434 = u432:Lerp(Color3_fromRGB_ret2, 0.55);
    local v435 = stateOf(p427);
    local v436 = {};

    for _, v in v435.Order do
        if v435.Tips[v] then
            table.insert(v436, v435.Tips[v]);
        end;
    end;

    local v437 = #v436 == 0 and { false } or v436;
    local u438 = #v437 >= 9 and 0.6 or (#v437 >= 6 and 0.75 or 1);
    local u439 = {};
    local u440 = p430 or 0.55;
    local u441 = p429 or 0.9;

    for i, v in v437 do
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "FoxfireLantern";
        Attachment.Parent = workspace.Terrain;

        local function spot() -- Line: 1525
            -- upvalues: v (copy), u431 (copy)
            if v and v.Parent then
                return v.WorldPosition;
            end;

            return u431.Position + Vector3.new(0, 1, 0) - u431.CFrame.LookVector * 1.5;
        end;

        local v442;

        if v and v.Parent then
            v442 = v.WorldPosition;
        else
            v442 = u431.Position + Vector3.new(0, 1, 0) - u431.CFrame.LookVector * 1.5;
        end;

        Attachment.WorldPosition = v442;
        local v443 = {
            LockedToPart = true,
            Rate = 60,
            ZOffset = 1,
            Color = ColorSequence.new(Color3.new(1, 1, 1)),
            Lifetime = NumberRange.new(0.06, 0.1),
            Speed = NumberRange.new(0),
            Size = NumberSequence.new(0.05),
            Transparency = NumberSequence.new(0, 0.4)
        };
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Name = "Core";
        ParticleEmitter.Texture = "rbxassetid://4509687978";
        ParticleEmitter.LightEmission = 1;
        ParticleEmitter.LightInfluence = 0;
        ParticleEmitter.Enabled = false;
        local v444 = v;
        local v445 = i;

        for i2, v2 in v443 do
            ParticleEmitter[i2] = v2;
        end;

        ParticleEmitter.Parent = Attachment;
        local v446 = {
            LockedToPart = true,
            Rate = 45,
            ZOffset = 0.5,
            Color = ColorSequence.new(u434, u432),
            Lifetime = NumberRange.new(0.12, 0.2),
            Speed = NumberRange.new(0),
            Size = NumberSequence.new(0.1),
            Transparency = NumberSequence.new(0.2, 0.9)
        };
        local ParticleEmitter2 = Instance.new("ParticleEmitter");
        ParticleEmitter2.Name = "Glow";
        ParticleEmitter2.Texture = "rbxassetid://4509687978";
        ParticleEmitter2.LightEmission = 1;
        ParticleEmitter2.LightInfluence = 0;
        ParticleEmitter2.Enabled = false;

        for i2, v2 in v446 do
            ParticleEmitter2[i2] = v2;
        end;

        ParticleEmitter2.Parent = Attachment;
        local v447 = {
            LockedToPart = true,
            Rate = 12,
            Color = ColorSequence.new(u432),
            Lifetime = NumberRange.new(0.3, 0.4),
            Speed = NumberRange.new(0),
            Size = NumberSequence.new(0.2),
            Transparency = NumberSequence.new(0.6, 1)
        };
        local ParticleEmitter3 = Instance.new("ParticleEmitter");
        ParticleEmitter3.Name = "Halo";
        ParticleEmitter3.Texture = "rbxassetid://4509687978";
        ParticleEmitter3.LightEmission = 1;
        ParticleEmitter3.LightInfluence = 0;
        ParticleEmitter3.Enabled = false;

        for i2, v2 in v447 do
            ParticleEmitter3[i2] = v2;
        end;

        ParticleEmitter3.Parent = Attachment;
        local v448 = {
            Rate = 14,
            Acceleration = Vector3.new(0, 1.2, 0),
            Color = ColorSequence.new(Color3_fromRGB_ret2, u432),
            Lifetime = NumberRange.new(0.4, 0.7),
            Speed = NumberRange.new(0.5, 1.2),
            SpreadAngle = Vector2.new(180, 180),
            Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.12), NumberSequenceKeypoint.new(1, 0) }),
            Transparency = NumberSequence.new(0, 1)
        };
        local ParticleEmitter4 = Instance.new("ParticleEmitter");
        ParticleEmitter4.Name = "Flicker";
        ParticleEmitter4.Texture = "rbxassetid://4509687978";
        ParticleEmitter4.LightEmission = 1;
        ParticleEmitter4.LightInfluence = 0;
        ParticleEmitter4.Enabled = false;

        for i2, v2 in v448 do
            ParticleEmitter4[i2] = v2;
        end;

        ParticleEmitter4.Parent = Attachment;

        for _, v2 in {
            ParticleEmitter,
            ParticleEmitter2,
            ParticleEmitter3,
            ParticleEmitter4
        } do
            v2.Enabled = true;
        end;

        local v449;

        if v445 % 2 == 1 then
            v449 = Instance.new("PointLight");
            v449.Color = u434;
            v449.Range = 2;
            v449.Brightness = 0.4;
            v449.Shadows = false;
            v449.Parent = Attachment;
        else
            v449 = nil;
        end;

        if v444 then
            local Glow = v444:FindFirstChild("Glow");

            if Glow then
                Glow:Emit(3);
            end;

            local Fleck = v444:FindFirstChild("Fleck");

            if Fleck then
                Fleck:Emit(4);
            end;
        end;

        table.insert(u439, {
            Holder = Attachment,
            Spot = spot,
            Core = ParticleEmitter,
            Glow = ParticleEmitter2,
            Halo = ParticleEmitter3,
            Light = v449,
            Seed = v445 * 1.3
        });
    end;

    local u450 = 0;
    local u451 = 0;
    local u452 = nil;
    u452 = RunService.Heartbeat:Connect(function(p453) -- Line: 1563
        -- upvalues: u450 (ref), GameSpeed (ref), u441 (copy), u439 (copy), u438 (copy), u452 (ref), u431 (copy), u5 (ref), u428 (copy), u440 (copy), TweenService (ref), u451 (ref), sparkle (ref), u434 (copy), flash (ref), growBall (ref), mistPuff (ref), u432 (copy), u6 (ref), RunService (ref), u7 (ref)
        u450 = u450 + p453 * GameSpeed.Get();
        local math_min_ret = math.min(1, u450 / u441);
        local math_clamp_ret = math.clamp(math_min_ret, 0, 1);
        local v454 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

        for _, v in u439 do
            local v455 = math.clamp(v454 * 1.15 - v.Seed % 1 * 0.15, 0, 1) * u438;
            v.Core.Size = NumberSequence.new(0.08 + 0.35 * v455);
            v.Glow.Size = NumberSequence.new(0.15 + 1.25 * v455, 0.08 + 0.85 * v455);
            v.Halo.Size = NumberSequence.new(0.3 + 2.2 * v455);

            if v.Light then
                v.Light.Range = 2 + 6 * v455;
                v.Light.Brightness = 0.4 + 1.1 * v455;
            end;

            if math_min_ret < 1 then
                local Holder = v.Holder;
                local v456 = v.Spot();
                local v457 = math.sin(u450 * 7 + v.Seed) * 0.05;
                Holder.WorldPosition = v456 + Vector3.new(0, v457, 0);
            end;
        end;

        if math_min_ret < 1 then
            return;
        end;

        u452:Disconnect();

        for i, v in u439 do
            local Holder = v.Holder;
            local WorldPosition = Holder.WorldPosition;
            local v458 = WorldPosition - u431.Position;
            local Vector3_new_ret = Vector3.new(v458.X, 0, v458.Z);
            local v459 = 0.05 * (i - 1);
            u5[{
                Holder = Holder,
                From = WorldPosition,

                Goal = function() -- Line: 1593, Name: Goal
                    -- upvalues: u428 (ref), Holder (copy)
                    return u428.Parent and u428.Position or Holder.WorldPosition;
                end,

                Side = (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit * 1.8 or Vector3.new(0, 0, 0)) + Vector3.new(0, 0.6, 0),
                Clock = -v459,
                Time = math.max(0.2, u440 - v459),

                Arrive = function(p460) -- Line: 1599, Name: Arrive
                    -- upvalues: Holder (copy), TweenService (ref), GameSpeed (ref), u451 (ref), u439 (ref), sparkle (ref), u434 (ref), flash (ref), growBall (ref), mistPuff (ref), u432 (ref)
                    for _, child in Holder:GetChildren() do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = false;
                        elseif child:IsA("PointLight") then
                            TweenService:Create(child, GameSpeed.TweenInfo(0.3), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;

                    game.Debris:AddItem(Holder, 0.8);
                    u451 = u451 + 1;

                    if u451 < #u439 then
                        sparkle(p460, u434, 6, 3);

                        return;
                    end;

                    flash(p460, u434, 12, 2.4, 0.5);
                    growBall(p460, u434, 0.8, 5, 0.4);
                    mistPuff(p460, u432, 14);
                    sparkle(p460, u434, 28, 6);
                end
            }] = true;
        end;

        if u6 then
            return;
        end;

        u6 = RunService.Heartbeat:Connect(function(p461) -- Line: 216
            -- upvalues: u5 (ref), u6 (ref), GameSpeed (ref), u7 (ref)
            if next(u5) == nil then
                u6:Disconnect();
                u6 = nil;

                return;
            end;

            local v462 = p461 * GameSpeed.Get();

            for i in u5 do
                i.Clock = i.Clock + v462;

                if i.Clock >= 0 then
                    local v463;

                    if i.Started then
                        v463 = i;
                    else
                        i.Started = true;
                        i.Holder.WorldPosition = i.From;
                        local v464 = u7[i.Holder];

                        if v464 then
                            v464.WorldPosition = i.From + Vector3.new(0, 0.26, 0);
                        end;

                        v463 = i;

                        for _, child in i.Holder:GetChildren() do
                            if child:IsA("ParticleEmitter") or child:IsA("Trail") then
                                child.Enabled = true;
                            end;
                        end;
                    end;

                    local math_min_ret2 = math.min(1, v463.Clock / v463.Time);
                    local v465 = v463.Goal();
                    local WorldPosition = v463.Holder.WorldPosition;
                    local v466;

                    if v463.Path then
                        v466 = v463.Path(math_min_ret2, v465);
                    else
                        local v467 = math_min_ret2 * math_min_ret2 * (3 - math_min_ret2 * 2);
                        local v468 = 1 - v467;
                        v466 = v463.From * v468 * v468 + ((v463.From + v465) / 2 + Vector3.new(0, 2.4, 0) + v463.Side) * 2 * v468 * v467 + v465 * v467 * v467;
                    end;

                    local v469 = v466 - WorldPosition;

                    if v469.Magnitude > 0.001 then
                        local v470 = -v469.Unit;
                        local Unit = v470:Cross(math.abs(v470.Y) < 0.95 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
                        v463.Holder.WorldCFrame = CFrame.fromMatrix(v466, Unit, v470, Unit:Cross(v470).Unit);
                        local v471 = u7[v463.Holder];

                        if v471 then
                            v471.WorldPosition = v466 + Unit * 0.26;
                        end;
                    else
                        v463.Holder.WorldPosition = v466;
                    end;

                    if math_min_ret2 >= 1 then
                        u5[v463] = nil;
                        v463.Arrive(v465);
                    end;
                end;
            end;
        end);
    end);
end;

local function startMark(p472) -- Line: 1624
    -- upvalues: u183 (copy), partyTint (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), u184 (ref), RunService (copy), u181 (copy), u182 (copy), GameSpeed (copy), placeOfuda (copy), HttpService (copy)
    if not u183[p472] then
        local v473;

        if p472 then
            v473 = p472:FindFirstChild("Head");
        else
            v473 = p472;
        end;

        if v473 then
            local v474 = partyTint() or Color3_fromRGB_ret3;
            local v475 = {};

            for i = 1, 2 do
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "BeguileWisp" .. i;
                Attachment.Parent = workspace.Terrain;
                local v476 = {
                    LockedToPart = true,
                    Rate = 40,
                    ZOffset = 1,
                    Color = ColorSequence.new(Color3_fromRGB_ret2),
                    Lifetime = NumberRange.new(0.06, 0.1),
                    Speed = NumberRange.new(0),
                    Size = NumberSequence.new(0.18, 0.1),
                    Transparency = NumberSequence.new(0.1, 0.5)
                };
                local ParticleEmitter = Instance.new("ParticleEmitter");
                ParticleEmitter.Name = "Core";
                ParticleEmitter.Texture = "rbxassetid://4509687978";
                ParticleEmitter.LightEmission = 1;
                ParticleEmitter.LightInfluence = 0;
                ParticleEmitter.Enabled = false;
                local _ = i;

                for i2, v in v476 do
                    ParticleEmitter[i2] = v;
                end;

                ParticleEmitter.Parent = Attachment;
                local v477 = {
                    LockedToPart = true,
                    Rate = 30,
                    Color = ColorSequence.new(v474),
                    Lifetime = NumberRange.new(0.1, 0.16),
                    Speed = NumberRange.new(0),
                    Size = NumberSequence.new(0.55, 0.3),
                    Transparency = NumberSequence.new(0.35, 0.9)
                };
                local ParticleEmitter2 = Instance.new("ParticleEmitter");
                ParticleEmitter2.Name = "Glow";
                ParticleEmitter2.Texture = "rbxassetid://4509687978";
                ParticleEmitter2.LightEmission = 1;
                ParticleEmitter2.LightInfluence = 0;
                ParticleEmitter2.Enabled = false;

                for i2, v in v477 do
                    ParticleEmitter2[i2] = v;
                end;

                ParticleEmitter2.Parent = Attachment;
                local v478 = {
                    Rate = 26,
                    Color = ColorSequence.new(v474),
                    Lifetime = NumberRange.new(0.25, 0.4),
                    Speed = NumberRange.new(0),
                    Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 0) }),
                    Transparency = NumberSequence.new(0.4, 1)
                };
                local ParticleEmitter3 = Instance.new("ParticleEmitter");
                ParticleEmitter3.Name = "Wake";
                ParticleEmitter3.Texture = "rbxassetid://4509687978";
                ParticleEmitter3.LightEmission = 1;
                ParticleEmitter3.LightInfluence = 0;
                ParticleEmitter3.Enabled = false;

                for i2, v in v478 do
                    ParticleEmitter3[i2] = v;
                end;

                ParticleEmitter3.Parent = Attachment;

                for _, v in { ParticleEmitter, ParticleEmitter2, ParticleEmitter3 } do
                    v.Enabled = true;
                end;

                table.insert(v475, Attachment);
            end;

            u183[p472] = {
                Check = 0.3,
                Wisps = v475,
                Clock = math.random() * 3
            };

            if u184 then
                return;
            end;

            u184 = RunService.Heartbeat:Connect(function(p479) -- Line: 1197
                -- upvalues: u181 (ref), u182 (ref), u183 (ref), u184 (ref), GameSpeed (ref), placeOfuda (ref), HttpService (ref)
                if next(u181) == nil and (next(u182) == nil and next(u183) == nil) then
                    u184:Disconnect();
                    u184 = nil;

                    return;
                end;

                local v480 = p479 * GameSpeed.Get();

                for i, v in u181 do
                    local v481;

                    if i then
                        v481 = i:FindFirstChild("HumanoidRootPart");
                    else
                        v481 = i;
                    end;

                    if v481 and i.Parent then
                        local v482;
                        local v483 = 0;

                        while true do
                            if v483 == 0 then
                                v483 = -1;
                                v.Clock = v.Clock + v480;
                                v.Pulse = math.max(0, v.Pulse - v480 * 2.5);

                                if not v.Closing then
                                    local math_clamp_ret = math.clamp(v.Clock / 0.7, 0, 1);
                                    v482 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

                                    if v.Last then
                                        v482 = v482 * (math.sin(v.Clock * 5) * 0.15 + 0.85);
                                    end;

                                    v483 = 1;
                                    continue;
                                end;

                                v.CloseClock = v.CloseClock + v480;
                                v.CloseK = math.min(1, v.CloseClock / 0.9);

                                if v.CloseK >= 1 and (#v.Ofuda == 0 or v.CloseClock > 2.1) then
                                    v483 = 2;
                                    continue;
                                end;

                                local math_clamp_ret = math.clamp(v.CloseK, 0, 1);
                                v482 = 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                                v483 = 1;
                                continue;
                            elseif v483 == 1 then
                                v483 = -1;
                                local LookVector = v481.CFrame.LookVector;
                                local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                                local CFrame_lookAt_ret = CFrame.lookAt(v481.Position, v481.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(-0, -0, -1) or Vector3_new_ret).Unit);
                                v.Place = (v.Place or CFrame_lookAt_ret):Lerp(CFrame_lookAt_ret, (math.min(1, v480 * 5)));
                                placeOfuda(v, v480, v482);

                                if v481 then
                                    v481 = v481.Position + Vector3.new(0, 1.2, 0);
                                end;

                                v.Burst.WorldPosition = v481;
                                v483 = 3;
                                continue;
                            elseif v483 == 2 then
                                v483 = -1;
                                v.Folder:Destroy();
                                game.Debris:AddItem(v.Burst, 1.6);
                                u181[i] = nil;
                                v483 = 3;
                                continue;
                            elseif v483 == 3 then
                                v483 = -1;
                                break;
                            else
                                break;
                            end;
                        end;
                    else
                        v.Folder:Destroy();
                        game.Debris:AddItem(v.Burst, 1.6);
                        u181[i] = nil;
                    end;
                end;

                for i, v in u182 do
                    local v484;

                    if i then
                        v484 = i:FindFirstChild("HumanoidRootPart");
                    else
                        v484 = i;
                    end;

                    if v484 and i.Parent then
                        v.Clock = v.Clock + v480;
                        local math_clamp_ret = math.clamp(v.Clock / 0.4, 0, 1);
                        local v485 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                        local v486 = 5 * v485;
                        v.Part.Size = Vector3.new(v486, 0.05, v486);
                        v.Part.CFrame = CFrame.new(v484.Position - Vector3.new(0, 2.92, 0)) * CFrame.Angles(0, v.Clock * 0.5, 0);
                        v.Group.GroupTransparency = 1 - v485 * (math.sin(v.Clock * 2.2) * 0.08 + 0.6);
                    else
                        v.Part:Destroy();
                        u182[i] = nil;
                    end;
                end;

                for i, v in u183 do
                    local v487;

                    if i then
                        v487 = i:FindFirstChild("Head");
                    else
                        v487 = i;
                    end;

                    if v487 and i.Parent then
                        v.Clock = v.Clock + v480;
                        v.Check = v.Check - v480;
                        local v488, v489, v490, v491, v492, v493;

                        if v.Check <= 0 then
                            v.Check = 0.3;
                            local v494;

                            if i then
                                v494 = i:GetAttribute("Effects");
                            else
                                v494 = i;
                            end;

                            local v495;

                            if type(v494) == "string" then
                                local v496;
                                v495, v496 = pcall(HttpService.JSONDecode, HttpService, v494);

                                if v495 then
                                    if type(v496) == "table" then
                                        v495 = v496.Beguiled ~= nil;
                                    else
                                        v495 = false;
                                    end;
                                end;
                            else
                                v495 = false;
                            end;

                            if v495 then
                                v488 = v487.Position + Vector3.new(0, 1.15, 0);
                                v489 = v;

                                for i2, v2 in v.Wisps do
                                    v490 = v489.Clock * 2.6 + (i2 - 1) * 3.141592653589793;
                                    v491 = math.cos(v490) * 1.1;
                                    v492 = math.sin(v489.Clock * 3.1 + i2) * 0.18;
                                    v493 = math.sin(v490) * 1.1;
                                    v2.WorldPosition = v488 + Vector3.new(v491, v492, v493);
                                end;
                            else
                                for _, v2 in v.Wisps do
                                    for _, child in v2:GetChildren() do
                                        if child:IsA("ParticleEmitter") then
                                            child.Enabled = false;
                                        end;
                                    end;
                                end;

                                for _, v2 in v.Wisps do
                                    game.Debris:AddItem(v2, 0.6);
                                end;

                                u183[i] = nil;
                            end;
                        else
                            v488 = v487.Position + Vector3.new(0, 1.15, 0);
                            v489 = v;

                            for i2, v2 in v.Wisps do
                                v490 = v489.Clock * 2.6 + (i2 - 1) * 3.141592653589793;
                                v491 = math.cos(v490) * 1.1;
                                v492 = math.sin(v489.Clock * 3.1 + i2) * 0.18;
                                v493 = math.sin(v490) * 1.1;
                                v2.WorldPosition = v488 + Vector3.new(v491, v492, v493);
                            end;
                        end;
                    else
                        for _, v2 in v.Wisps do
                            v2:Destroy();
                        end;

                        u183[i] = nil;
                    end;
                end;
            end);
        end;
    end;
end;

function v3.KitsuneStatus(p497, p498, p499) -- Line: 1646
    -- upvalues: startMark (copy)
    if p499 == "Beguiled" and p498 then
        startMark(p498);
    end;
end;

local function syncWard(p500) -- Line: 1652
    -- upvalues: u182 (copy), partyTint (copy), u2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), sigilLayer (copy), u184 (ref), RunService (copy), u181 (copy), u183 (copy), GameSpeed (copy), placeOfuda (copy), HttpService (copy)
    local Attribute = p500:GetAttribute("MoonWard");
    local v501 = u182[p500];

    if Attribute and not v501 then
        local v502;

        if p500 then
            v502 = p500:FindFirstChild("HumanoidRootPart");
        else
            v502 = p500;
        end;

        if v502 then
            local v503 = (partyTint() or (u2[Attribute] or Color3_fromRGB_ret)):Lerp(Color3_fromRGB_ret2, 0.55);
            local v504, v505 = sigilLayer(v503, false);
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v503;
            PointLight.Range = 6;
            PointLight.Brightness = 0.7;
            PointLight.Shadows = false;
            PointLight.Parent = v504;
            u182[p500] = {
                Clock = 0,
                Part = v504,
                Group = v505
            };

            if u184 then
                return;
            end;

            u184 = RunService.Heartbeat:Connect(function(p506) -- Line: 1197
                -- upvalues: u181 (ref), u182 (ref), u183 (ref), u184 (ref), GameSpeed (ref), placeOfuda (ref), HttpService (ref)
                if next(u181) == nil and (next(u182) == nil and next(u183) == nil) then
                    u184:Disconnect();
                    u184 = nil;

                    return;
                end;

                local v507 = p506 * GameSpeed.Get();

                for i, v in u181 do
                    local v508;

                    if i then
                        v508 = i:FindFirstChild("HumanoidRootPart");
                    else
                        v508 = i;
                    end;

                    if v508 and i.Parent then
                        local v509;
                        local v510 = 0;

                        while true do
                            if v510 == 0 then
                                v510 = -1;
                                v.Clock = v.Clock + v507;
                                v.Pulse = math.max(0, v.Pulse - v507 * 2.5);

                                if not v.Closing then
                                    local math_clamp_ret = math.clamp(v.Clock / 0.7, 0, 1);
                                    v509 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

                                    if v.Last then
                                        v509 = v509 * (math.sin(v.Clock * 5) * 0.15 + 0.85);
                                    end;

                                    v510 = 1;
                                    continue;
                                end;

                                v.CloseClock = v.CloseClock + v507;
                                v.CloseK = math.min(1, v.CloseClock / 0.9);

                                if v.CloseK >= 1 and (#v.Ofuda == 0 or v.CloseClock > 2.1) then
                                    v510 = 2;
                                    continue;
                                end;

                                local math_clamp_ret = math.clamp(v.CloseK, 0, 1);
                                v509 = 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                                v510 = 1;
                                continue;
                            elseif v510 == 1 then
                                v510 = -1;
                                local LookVector = v508.CFrame.LookVector;
                                local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                                local CFrame_lookAt_ret = CFrame.lookAt(v508.Position, v508.Position + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(-0, -0, -1) or Vector3_new_ret).Unit);
                                v.Place = (v.Place or CFrame_lookAt_ret):Lerp(CFrame_lookAt_ret, (math.min(1, v507 * 5)));
                                placeOfuda(v, v507, v509);

                                if v508 then
                                    v508 = v508.Position + Vector3.new(0, 1.2, 0);
                                end;

                                v.Burst.WorldPosition = v508;
                                v510 = 3;
                                continue;
                            elseif v510 == 2 then
                                v510 = -1;
                                v.Folder:Destroy();
                                game.Debris:AddItem(v.Burst, 1.6);
                                u181[i] = nil;
                                v510 = 3;
                                continue;
                            elseif v510 == 3 then
                                v510 = -1;
                                break;
                            else
                                break;
                            end;
                        end;
                    else
                        v.Folder:Destroy();
                        game.Debris:AddItem(v.Burst, 1.6);
                        u181[i] = nil;
                    end;
                end;

                for i, v in u182 do
                    local v511;

                    if i then
                        v511 = i:FindFirstChild("HumanoidRootPart");
                    else
                        v511 = i;
                    end;

                    if v511 and i.Parent then
                        v.Clock = v.Clock + v507;
                        local math_clamp_ret = math.clamp(v.Clock / 0.4, 0, 1);
                        local v512 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                        local v513 = 5 * v512;
                        v.Part.Size = Vector3.new(v513, 0.05, v513);
                        v.Part.CFrame = CFrame.new(v511.Position - Vector3.new(0, 2.92, 0)) * CFrame.Angles(0, v.Clock * 0.5, 0);
                        v.Group.GroupTransparency = 1 - v512 * (math.sin(v.Clock * 2.2) * 0.08 + 0.6);
                    else
                        v.Part:Destroy();
                        u182[i] = nil;
                    end;
                end;

                for i, v in u183 do
                    local v514;

                    if i then
                        v514 = i:FindFirstChild("Head");
                    else
                        v514 = i;
                    end;

                    if v514 and i.Parent then
                        v.Clock = v.Clock + v507;
                        v.Check = v.Check - v507;
                        local v515, v516, v517, v518, v519, v520;

                        if v.Check <= 0 then
                            v.Check = 0.3;
                            local v521;

                            if i then
                                v521 = i:GetAttribute("Effects");
                            else
                                v521 = i;
                            end;

                            local v522;

                            if type(v521) == "string" then
                                local v523;
                                v522, v523 = pcall(HttpService.JSONDecode, HttpService, v521);

                                if v522 then
                                    if type(v523) == "table" then
                                        v522 = v523.Beguiled ~= nil;
                                    else
                                        v522 = false;
                                    end;
                                end;
                            else
                                v522 = false;
                            end;

                            if v522 then
                                v515 = v514.Position + Vector3.new(0, 1.15, 0);
                                v516 = v;

                                for i2, v2 in v.Wisps do
                                    v517 = v516.Clock * 2.6 + (i2 - 1) * 3.141592653589793;
                                    v518 = math.cos(v517) * 1.1;
                                    v519 = math.sin(v516.Clock * 3.1 + i2) * 0.18;
                                    v520 = math.sin(v517) * 1.1;
                                    v2.WorldPosition = v515 + Vector3.new(v518, v519, v520);
                                end;
                            else
                                for _, v2 in v.Wisps do
                                    for _, child in v2:GetChildren() do
                                        if child:IsA("ParticleEmitter") then
                                            child.Enabled = false;
                                        end;
                                    end;
                                end;

                                for _, v2 in v.Wisps do
                                    game.Debris:AddItem(v2, 0.6);
                                end;

                                u183[i] = nil;
                            end;
                        else
                            v515 = v514.Position + Vector3.new(0, 1.15, 0);
                            v516 = v;

                            for i2, v2 in v.Wisps do
                                v517 = v516.Clock * 2.6 + (i2 - 1) * 3.141592653589793;
                                v518 = math.cos(v517) * 1.1;
                                v519 = math.sin(v516.Clock * 3.1 + i2) * 0.18;
                                v520 = math.sin(v517) * 1.1;
                                v2.WorldPosition = v515 + Vector3.new(v518, v519, v520);
                            end;
                        end;
                    else
                        for _, v2 in v.Wisps do
                            v2:Destroy();
                        end;

                        u183[i] = nil;
                    end;
                end;
            end);

            return;
        end;
    end;

    if not Attribute and v501 then
        v501.Part:Destroy();
        u182[p500] = nil;
    end;
end;

local function syncVeil(p524) -- Line: 1672
    -- upvalues: openVeil (copy), u181 (copy), liveOfuda (copy)
    if p524:GetAttribute("MoonVeil") then
        openVeil(p524);

        return;
    end;

    local v525 = u181[p524];

    if v525 then
        if v525.Closing then
            return;
        end;

        v525.Closing = true;
        v525.CloseClock = 0;
        v525.CloseK = 0;

        for _, _ in liveOfuda(v525) do

        end;

        v525.Burst:FindFirstChild("Petals");
    end;
end;

local function moonHook(u526) -- Line: 1680
    -- upvalues: openVeil (copy), u181 (copy), liveOfuda (copy), syncWard (copy), syncOfuda (copy)
    u526:GetAttributeChangedSignal("MoonVeil"):Connect(function() -- Line: 1681
        -- upvalues: u526 (copy), openVeil (ref), u181 (ref), liveOfuda (ref)
        local v527 = u526;

        if v527:GetAttribute("MoonVeil") then
            openVeil(v527);

            return;
        end;

        local v528 = u181[v527];

        if v528 then
            if v528.Closing then
                return;
            end;

            v528.Closing = true;
            v528.CloseClock = 0;
            v528.CloseK = 0;

            for _, _ in liveOfuda(v528) do

            end;

            v528.Burst:FindFirstChild("Petals");
        end;
    end);
    u526:GetAttributeChangedSignal("MoonWard"):Connect(function() -- Line: 1684
        -- upvalues: syncWard (ref), u526 (copy)
        syncWard(u526);
    end);
    u526:GetAttributeChangedSignal("VeilTurns"):Connect(function() -- Line: 1687
        -- upvalues: u181 (ref), u526 (copy), syncOfuda (ref)
        local v529 = u181[u526];
        local Attribute = u526:GetAttribute("VeilTurns");

        if v529 and (not v529.Closing and Attribute) then
            v529.Last = Attribute <= 1;
            syncOfuda(v529, Attribute);
        end;
    end);

    if u526:GetAttribute("MoonVeil") then
        if u526:GetAttribute("MoonVeil") then
            openVeil(u526);
        else
            local v530 = u181[u526];

            if v530 and not v530.Closing then
                v530.Closing = true;
                v530.CloseClock = 0;
                v530.CloseK = 0;

                for _, _ in liveOfuda(v530) do

                end;

                v530.Burst:FindFirstChild("Petals");
            end;
        end;
    end;

    if u526:GetAttribute("MoonWard") then
        syncWard(u526);
    end;
end;

function v3.KitsuneWatch(u531) -- Line: 1703
    -- upvalues: script_KitsuneDoubles (copy), u4 (copy), moonHook (copy)
    task.spawn(script_KitsuneDoubles.Watch);
    local Players = workspace:WaitForChild("Players");

    local function hook(u532) -- Line: 1706
        -- upvalues: u531 (copy), u4 (ref), moonHook (ref)
        u532:GetAttributeChangedSignal("Glow"):Connect(function() -- Line: 1707
            -- upvalues: u531 (ref), u532 (copy)
            u531:KitsuneRefresh(u532);
        end);
        u532:GetAttributeChangedSignal("Effects"):Connect(function() -- Line: 1710
            -- upvalues: u532 (copy), u531 (ref)
            if u532:GetAttribute("Glow") ~= nil then
                u531:KitsuneRefresh(u532);
            end;
        end);
        u532.ChildAdded:Connect(function(p533) -- Line: 1715
            -- upvalues: u4 (ref), u532 (copy), u531 (ref)
            if p533:IsA("Model") and string.sub(p533.Name, 1, 7) == "Tails (" then
                u4[u532] = nil;
                task.defer(function() -- Line: 1718
                    -- upvalues: u531 (ref), u532 (ref)
                    u531:KitsuneRefresh(u532);
                end);
            end;
        end);
        u532.AncestryChanged:Connect(function() -- Line: 1723
            -- upvalues: u532 (copy), u4 (ref)
            if not u532:IsDescendantOf(game) then
                u4[u532] = nil;
            end;
        end);
        moonHook(u532);

        if u532:GetAttribute("Glow") ~= nil then
            u531:KitsuneRefresh(u532);
        end;
    end;

    for _, child in Players:GetChildren() do
        hook(child);
    end;

    Players.ChildAdded:Connect(hook);
end;

return v3;
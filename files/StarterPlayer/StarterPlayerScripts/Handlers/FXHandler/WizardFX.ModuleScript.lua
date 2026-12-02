-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local TweenService = game:GetService("TweenService");
local FX = game.ReplicatedStorage.Storage.FX;
local Staging = require(game.ReplicatedStorage.Classes.Staging);
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(110, 150, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 220, 255);
local u1 = { {
        Angle = -8,
        Radius = 9,
        Size = 2.5,
        Side = -1
    }, {
        Angle = 16,
        Radius = 10,
        Size = 3.1,
        Side = 1
    }, {
        Angle = 40,
        Radius = 10.5,
        Size = 3.5,
        Side = -1.4
    }, {
        Angle = 63,
        Radius = 10,
        Size = 3.1,
        Side = 2
    }, {
        Angle = 85,
        Radius = 9,
        Size = 2.5,
        Side = 3
    } };
local u2 = {
    Tilt = 12,
    Frame = {
        Left = -0.9,
        Right = 0.9,
        Bottom = -0.62,
        Top = 0.7
    }
};
local u3 = {
    {
        Texture = "rbxassetid://124597049345493",
        Width = 1.75,
        Transparency = 0.55,
        Length = 1,
        Speed = -2.5,
        Brightness = 1,
        ZOffset = 0,
        Colour = Color3.fromRGB(90, 110, 255),
        Mode = Enum.TextureMode.Stretch
    },
    {
        Texture = "rbxassetid://104934783531549",
        Width = 1,
        Transparency = 0.05,
        Length = 2.6,
        Speed = -6,
        Brightness = 1.2,
        ZOffset = 0.5,
        Colour = Color3.fromRGB(165, 195, 255),
        Mode = Enum.TextureMode.Wrap
    },
    {
        Texture = "rbxassetid://132186837978261",
        Width = 0.42,
        Transparency = 0,
        Length = 3.5,
        Speed = -9,
        Brightness = 1.8,
        ZOffset = 1,
        Colour = Color3.new(1, 1, 1),
        Mode = Enum.TextureMode.Wrap
    }
};
local v4 = {};

local function skills(p5) -- Line: 48
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild(p5);
end;

local function ignoreFolder() -- Line: 52
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function setEmitters(p6, p7) -- Line: 56
    for _, descendant in ipairs(p6:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant.Rate > 0 then
            descendant.Enabled = p7;
        end;
    end;
end;

local function scaleEmitters(p8, p9) -- Line: 64
    if p9 == 1 then
        return;
    end;

    for _, descendant in ipairs(p8:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v10 = {};

            for _, v in ipairs(descendant.Size.Keypoints) do
                table.insert(v10, NumberSequenceKeypoint.new(v.Time, v.Value * p9, v.Envelope * p9));
            end;

            descendant.Size = NumberSequence.new(v10);
        end;
    end;
end;

local function hasEffect(p11, p12) -- Line: 77
    -- upvalues: HttpService (copy)
    if p11 then
        p11 = p11:GetAttribute("Effects");
    end;

    if not p11 then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p11);

    if success then
        if type(result) == "table" then
            success = result[p12] ~= nil;
        else
            success = false;
        end;
    end;

    return success;
end;

local function curve(p13, p14) -- Line: 84
    local v15 = -1;
    local v16 = {};

    for i, v in ipairs(p14) do
        local v17 = i == 1 and 0 or (i == #p14 and 1 or math.clamp(v[1] / p13, 0, 1));

        if v15 < v17 then
            table.insert(v16, NumberSequenceKeypoint.new(v17, v[2]));
            v15 = v17;
        elseif i == #p14 then
            v16[#v16] = NumberSequenceKeypoint.new(1, v[2]);
        end;
    end;

    return NumberSequence.new(v16);
end;

local function playSound(p18, p19, p20, p21, p22) -- Line: 99
    if not (p19 and (p19:IsA("Sound") and (p20 and p20.Parent))) then
        return;
    end;

    local v23 = p18:PrepareSound(p19, p20);
    v23.Volume = p19.Volume * (p21 or 1);
    v23.PlaybackSpeed = v23.PlaybackSpeed * (p22 or 1);
    v23:Play();
    game.Debris:AddItem(v23, (math.max(3, v23.TimeLength / v23.PlaybackSpeed + 0.5)));
end;

local function newPart(p24, p25) -- Line: 108
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = p24;
    Part.CFrame = p25;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Part;
end;

function v4.StaffHead(p26, p27) -- Line: 122
    if not p27 then
        return nil;
    end;

    local ThreadBall = p27:FindFirstChild("ThreadBall", true);

    if ThreadBall and (ThreadBall:IsA("Attachment") and (ThreadBall.Parent and ThreadBall.Parent:IsA("BasePart"))) then
        local StaffTip = p27:FindFirstChild("StaffTip", true);
        local v28 = StaffTip and (StaffTip.WorldPosition - ThreadBall.WorldPosition or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);

        return ThreadBall.Parent, CFrame.lookAt(ThreadBall.WorldPosition, ThreadBall.WorldPosition - (v28.Magnitude < 0.01 and Vector3.new(0, 1, 0) or v28).Unit);
    end;

    for _, child in ipairs(p27:GetChildren()) do
        local v29 = child:IsA("Model") and string.find(child.Name, "Staff") and child:FindFirstChild("Main");

        if v29 and v29:IsA("BasePart") then
            return v29, v29.CFrame * CFrame.new(0, 0, v29.Size.Z / 2 - 0.45);
        end;
    end;

    local v30 = p27:FindFirstChild("RightGrip") or p27:FindFirstChild("HumanoidRootPart");

    if v30 then
        return v30, v30.CFrame;
    end;

    return nil;
end;

function v4.LeftHand(p31, p32) -- Line: 146
    if p32 then
        p32 = p32:FindFirstChild("Left Arm");
    end;

    if not p32 then
        return nil;
    end;

    local LeftGripAttachment = p32:FindFirstChild("LeftGripAttachment");

    return LeftGripAttachment and LeftGripAttachment.WorldPosition or (p32.CFrame * CFrame.new(0, -1, 0)).Position;
end;

function v4.FlyBolt(p33, u34, u35, u36, p37, p38, p39, p40, u41, u42, p43, p44) -- Line: 153
    -- upvalues: scaleEmitters (copy), setEmitters (copy), GameSpeed (copy), RunService (copy)
    local CFrame_new_ret = CFrame.new(u34);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame_new_ret;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u45;

    if p37 then
        u45 = p37:Clone();
        scaleEmitters(u45, p44 or 1);
        u45.Parent = Part;
        setEmitters(u45, true);
    else
        u45 = nil;
    end;

    local u46;

    if p43 then
        u46 = p43:Clone();

        if (p44 or 1) ~= 1 then
            u46:ScaleTo(p44);
        end;

        u46.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    else
        u46 = nil;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, p40 / 2, 0);
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -p40 / 2, 0);
    Attachment2.Parent = Part;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Texture = p38;
    Trail.Lifetime = 0.16;
    Trail.FaceCamera = true;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.Color = ColorSequence.new(Color3.new(1, 1, 1), p39);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 0.4), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new(1, 0.15);
    Trail.Parent = Part;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p39;
    PointLight.Range = 10;
    PointLight.Brightness = 2;
    PointLight.Parent = Part;
    local u47 = GameSpeed.Clock();
    local u48 = nil;
    u48 = RunService.Heartbeat:Connect(function() -- Line: 195
        -- upvalues: u35 (copy), GameSpeed (ref), u47 (copy), u36 (copy), u34 (copy), u41 (copy), Part (copy), u46 (ref), u48 (ref), u45 (ref), setEmitters (ref), Trail (copy), PointLight (copy), u42 (copy)
        local v49 = u35();
        local v50 = (GameSpeed.Clock() - u47) / u36;
        local math_clamp_ret = math.clamp(v50, 0, 1);
        local v51 = math_clamp_ret * 0.7 + math_clamp_ret * math_clamp_ret * 0.3;
        local v52 = u34:Lerp(v49, v51);
        local v53 = math.sin(3.141592653589793 * v51) * u41;
        local v54 = v52 + Vector3.new(0, v53, 0);
        local v55 = v49 - u34;
        Part.CFrame = CFrame.lookAt(v54, v54 + (v55.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v55));

        if u46 then
            u46:PivotTo(Part.CFrame);
        end;

        if math_clamp_ret >= 1 then
            u48:Disconnect();

            if u45 then
                setEmitters(u45, false);
            end;

            Trail.Enabled = false;
            PointLight.Enabled = false;

            if u46 then
                u46:Destroy();
            end;

            game.Debris:AddItem(Part, 0.8);

            if u42 then
                u42(v49);
            end;
        end;
    end);
end;

function v4.WizardBolt(u56, p57, p58, p59, p60, p61) -- Line: 226
    -- upvalues: FX (copy), scaleEmitters (copy), GameSpeed (copy), RunService (copy), setEmitters (copy), TweenService (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local u62 = u56:BodyPart(p58);
    local _, v63 = u56:StaffHead(p57);

    if not (u62 and v63) then
        return;
    end;

    local u64 = p60 == "Frost";
    local u65 = FX.Skills:FindFirstChild(u64 and "FrostLance" or "ArcaneBolt");

    if not u65 then
        return;
    end;

    local u66 = p60 == "Echo" and 0.6 or 1 + 0.18 * (p61 or 0);
    local Bolt = u65:FindFirstChild("Bolt");

    if u64 or not Bolt then
        local Impact = u65:FindFirstChild("Impact");
        u56:FlyBolt(v63.Position, function() -- Line: 290
            -- upvalues: u62 (copy)
            return u62.Position;
        end, p59 or 0.26, u65:FindFirstChild("Projectile"), u64 and "rbxassetid://130576346369589" or "rbxassetid://81366087015326", u64 and Color3_fromRGB_ret2 or Color3_fromRGB_ret, (u64 and 0.55 or 0.7) * u66, u64 and 0.25 or 0.8, function(p67) -- Line: 292
            -- upvalues: Impact (copy), u56 (copy), scaleEmitters (ref), u66 (copy), u64 (copy), u62 (copy)
            if Impact then
                local v68 = u56:PlaceEffect(Impact, workspace.Terrain, CFrame.new(p67));
                scaleEmitters(v68, u66);
                u56:TriggerEmitters(v68);
            end;

            u56:PlaySound(u64 and "WizLanceImpact" or "WizBoltImpact", u62);
            u56:CameraShake(u64 and 0.22 or 0.12 * u66, 0.15);
        end, u64 and u65:FindFirstChild("LanceModel") or nil, u66);

        return;
    end;

    local Position = v63.Position;
    local u69 = Bolt:Clone();

    if u66 ~= 1 then
        scaleEmitters(u69, u66);

        for _, descendant in ipairs(u69:GetDescendants()) do
            if descendant:IsA("Beam") then
                descendant.Width0 = descendant.Width0 * u66;
                descendant.Width1 = descendant.Width1 * u66;
            end;
        end;
    end;

    u69.CFrame = CFrame.new(Position);
    u69.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u70 = (u62.Position - Position).Magnitude * 0.35;
    local u71 = p59 or 0.4;
    local u72 = GameSpeed.Clock();
    local u73 = nil;
    u73 = RunService.Heartbeat:Connect(function() -- Line: 253
        -- upvalues: u62 (copy), Position (copy), u70 (copy), GameSpeed (ref), u72 (copy), u71 (copy), u69 (copy), u73 (ref), u56 (copy), setEmitters (ref), TweenService (ref), u65 (copy), scaleEmitters (ref), u66 (copy)
        local Position2 = u62.Position;
        local v74 = Position:Lerp(Position2, 0.5) + Vector3.new(0, u70, 0);
        local v75 = (GameSpeed.Clock() - u72) / u71;
        local math_clamp_ret = math.clamp(v75, 0, 1);
        local v76 = math_clamp_ret * math_clamp_ret;
        local v77 = Position:Lerp(v74, v76);
        local v78 = v74:Lerp(Position2, v76);
        local v79 = v77:Lerp(v78, v76);
        local v80 = v78 - v77;

        if v80.Magnitude < 0.01 then
            v80 = Position2 - Position;
        end;

        u69.CFrame = CFrame.lookAt(v79, v79 + v80);

        if math_clamp_ret >= 1 then
            u73:Disconnect();
            u56:TriggerEmitters(u69.Impact);
            setEmitters(u69, false);

            for _, descendant in ipairs(u69:GetDescendants()) do
                if descendant:IsA("Beam") or descendant:IsA("Trail") then
                    descendant.Enabled = false;
                elseif descendant:IsA("PointLight") then
                    TweenService:Create(descendant, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quart), {
                        Brightness = 0,
                        Range = descendant.Range * 2.5
                    }):Play();
                end;
            end;

            game.Debris:AddItem(u69, 3);
            local Impact = u65:FindFirstChild("Impact");

            if Impact then
                local v81 = u56:PlaceEffect(Impact, workspace.Terrain, CFrame.new(Position2));
                scaleEmitters(v81, u66);
                u56:TriggerEmitters(v81);
            end;

            u56:PlaySound("WizBoltImpact", u62);
            u56:CameraShake(0.28 * u66, 0.22);
        end;
    end);
end;

function v4.ManaSiphon(u82, u83, p84, p85) -- Line: 303
    -- upvalues: FX (copy), GameSpeed (copy), Color3_fromRGB_ret (copy)
    local ManaSiphon = FX.Skills:FindFirstChild("ManaSiphon");
    local v86 = u82:BodyPart(p84);

    if not (ManaSiphon and v86) then
        return;
    end;

    local u87 = p85 or 0.4;
    local u88 = u82:BodyPart(u83);
    local Position = v86.Position;
    local Drain = ManaSiphon:FindFirstChild("Drain");

    if Drain then
        u82:TriggerEmitters(u82:PlaceEffect(Drain, workspace.Terrain, CFrame.new(Position)));
    end;

    u82:PlaySound("WizManaSiphon", u88 or v86);
    local Stream = ManaSiphon:FindFirstChild("Stream");
    local Gain = ManaSiphon:FindFirstChild("Gain");

    local function handPosition() -- Line: 317
        -- upvalues: u82 (copy), u83 (copy), u88 (copy), Position (copy)
        return u82:LeftHand(u83) or u88 and u88.Position or Position;
    end;

    for i, v in ipairs({ 0.7, 1.6, 2.5 }) do
        local u89 = (i - 1) * 0.05;
        GameSpeed.Delay(u89, function() -- Line: 322
            -- upvalues: u82 (copy), Position (copy), handPosition (copy), u87 (ref), u89 (copy), Stream (copy), Color3_fromRGB_ret (ref), v (copy), i (copy), Gain (copy)
            u82:FlyBolt(Position, handPosition, u87 - u89, Stream, "rbxassetid://81366087015326", Color3_fromRGB_ret, 0.4, v, i == 1 and (function(p90) -- Line: 323
                -- upvalues: Gain (ref), u82 (ref)
                if Gain then
                    u82:TriggerEmitters(u82:PlaceEffect(Gain, workspace.Terrain, CFrame.new(p90)));
                end;
            end or nil) or nil);
        end);
    end;
end;

function v4.ArcaneOverflow(u91, u92, p93, p94) -- Line: 332
    -- upvalues: FX (copy), scaleEmitters (copy), setEmitters (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), Random_new_ret (copy), RunService (copy)
    local ManaSiphon = FX.Skills:FindFirstChild("ManaSiphon");
    local u95 = u91:BodyPart(u92);

    if not (ManaSiphon and u95) then
        return;
    end;

    local u96 = p93 or 2.93;
    local u97 = p94 or 0.25;
    local Stream = ManaSiphon:FindFirstChild("Stream");
    local Gain = ManaSiphon:FindFirstChild("Gain");
    local Drain = ManaSiphon:FindFirstChild("Drain");
    local ArcaneBolt = FX.Skills:FindFirstChild("ArcaneBolt");

    if ArcaneBolt then
        ArcaneBolt = ArcaneBolt:FindFirstChild("Impact");
    end;

    u91:PlaySound("WizManaSiphon", u95);

    local function hand() -- Line: 346
        -- upvalues: u91 (copy), u92 (copy), u95 (copy)
        return u91:LeftHand(u92) or u95.Position;
    end;

    local function holderAt(p98, p99) -- Line: 349
        -- upvalues: u91 (copy), u92 (copy), u95 (copy), scaleEmitters (ref), setEmitters (ref)
        local CFrame_new_ret = CFrame.new(u91:LeftHand(u92) or u95.Position);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = CFrame_new_ret;
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v100 = p98:Clone();
        scaleEmitters(v100, p99);
        v100.Parent = Part;
        setEmitters(v100, true);

        return Part, v100;
    end;

    local u101 = {};
    local u102 = {};
    local u103 = nil;
    local u104 = nil;
    local u105 = {};
    local u106, u107;

    if Stream then
        local CFrame_new_ret = CFrame.new(u91:LeftHand(u92) or u95.Position);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = CFrame_new_ret;
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v108 = Stream:Clone();
        scaleEmitters(v108, 0.45);
        v108.Parent = Part;
        setEmitters(v108, true);
        u106 = Part;
        table.insert(u101, u106);
        table.insert(u102, v108);
        u107 = Instance.new("PointLight");
        u107.Color = Color3_fromRGB_ret;
        u107.Range = 5;
        u107.Brightness = 1.5;
        u107.Parent = u106;

        for i = 1, 3 do
            local CFrame_new_ret2 = CFrame.new(u91:LeftHand(u92) or u95.Position);
            local Part2 = Instance.new("Part");
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.Transparency = 1;
            Part2.Size = Vector3.new(0.2, 0.2, 0.2);
            Part2.CFrame = CFrame_new_ret2;
            Part2.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local v109 = Stream:Clone();
            scaleEmitters(v109, 0.22);
            v109.Parent = Part2;
            setEmitters(v109, true);
            table.insert(u101, Part2);
            table.insert(u102, v109);
            table.insert(u105, Part2);
            local _ = i;
        end;
    else
        u106 = nil;
        u107 = nil;
    end;

    for i = 1, 8 do
        GameSpeed.Delay(u97 + (i - 1) * 0.16, function() -- Line: 379
            -- upvalues: u92 (copy), u95 (copy), Random_new_ret (ref), u91 (copy), hand (copy), Stream (copy), Color3_fromRGB_ret (ref)
            if not (u92.Parent and u95.Parent) then
                return;
            end;

            local v110 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local Position = u95.Position;
            local v111 = math.cos(v110) * 5.5;
            local v112 = Random_new_ret:NextNumber(1.5, 5);
            local v113 = math.sin(v110) * 5.5;
            u91:FlyBolt(Position + Vector3.new(v111, v112, v113), hand, 0.45, Stream, "rbxassetid://81366087015326", Color3_fromRGB_ret, 0.3, 1);
        end);
        local _ = i;
    end;

    GameSpeed.Delay(1.75, function() -- Line: 387
        -- upvalues: Stream (copy), u92 (copy), u103 (ref), u104 (ref), u91 (copy), u95 (copy), setEmitters (ref), u101 (copy), u102 (copy), Gain (copy)
        if not (Stream and u92.Parent) then
            return;
        end;

        local CFrame_new_ret = CFrame.new(u91:LeftHand(u92) or u95.Position);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = CFrame_new_ret;
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v114 = Stream:Clone();
        v114.Parent = Part;
        setEmitters(v114, true);
        u103 = Part;
        u104 = v114;
        table.insert(u101, u103);
        table.insert(u102, u104);

        if Gain then
            u91:TriggerEmitters(u91:PlaceEffect(Gain, workspace.Terrain, CFrame.new(u91:LeftHand(u92) or u95.Position)));
        end;
    end);
    local u115 = GameSpeed.Clock();
    local u116 = nil;
    u116 = RunService.Heartbeat:Connect(function() -- Line: 398
        -- upvalues: GameSpeed (ref), u115 (copy), u92 (copy), u95 (copy), u91 (copy), u97 (ref), u106 (ref), u103 (ref), u107 (ref), u105 (copy), u96 (ref), u116 (ref), u102 (copy), setEmitters (ref), u101 (copy), Gain (copy), ArcaneBolt (copy), Drain (copy)
        local v117 = GameSpeed.Clock() - u115;
        local v118 = u92.Parent and u95.Parent;
        local v119 = u91:LeftHand(u92) or u95.Position;
        local math_clamp_ret = math.clamp((v117 - u97) / (1.75 - u97), 0, 1);

        if u106 then
            u106.CFrame = CFrame.new(v119);
        end;

        if u103 then
            u103.CFrame = CFrame.new(v119);
        end;

        if u107 then
            u107.Range = math_clamp_ret * 7 + 5 + (u103 and 3 or 0);
            u107.Brightness = math_clamp_ret * 1.5 + 1.5;
        end;

        local v120 = math_clamp_ret * 0.55 + 0.45 + (u103 and 0.35 or 0);

        for i, v in u105 do
            local v121 = v117 * 7 + (i - 1) / #u105 * 3.141592653589793 * 2;
            local v122 = i * 1.1;
            local math_cos_ret = math.cos(v121);
            local v123 = math.sin(v121) * math.sin(v122);
            local v124 = math.sin(v121) * math.cos(v122);
            local v125 = Vector3.new(math_cos_ret, v123, v124) * v120;
            v.CFrame = CFrame.new(v119 + v125);
        end;

        if u96 <= v117 or not v118 then
            u116:Disconnect();

            for _, v in u102 do
                setEmitters(v, false);
            end;

            for _, v in u101 do
                game.Debris:AddItem(v, 1);
            end;

            if u107 then
                u107.Enabled = false;
            end;

            if not v118 then
                return;
            end;

            local v126 = u95.CFrame * CFrame.new(0, 0.25, -0.55);

            for _, v in { Gain, ArcaneBolt, Drain } do
                if v then
                    u91:TriggerEmitters(u91:PlaceEffect(v, workspace.Terrain, v126));
                end;
            end;

            u91:PlaySound("WizBoltImpact", u95);
            u91:BlastShake(v126.Position, 0.22, 0.22);
        end;
    end);
end;

function v4.Overcharge(u127, p128, p129, p130) -- Line: 445
    -- upvalues: FX (copy), GameSpeed (copy)
    local u131 = u127:BodyPart(p128);

    if not u131 then
        return;
    end;

    local _, v132 = u127:StaffHead(p128);
    local v133 = v132 and v132.Position or u131.Position;
    local ArcaneBolt = FX.Skills:FindFirstChild("ArcaneBolt");

    if ArcaneBolt then
        ArcaneBolt = ArcaneBolt:FindFirstChild("Cast");
    end;

    if ArcaneBolt then
        ArcaneBolt = ArcaneBolt:FindFirstChild("Flare");
    end;

    if ArcaneBolt then
        u127:TriggerEmitters(u127:PlaceEffect(ArcaneBolt, workspace.Terrain, CFrame.new(v133)));
    end;

    local ManaSiphon = FX.Skills:FindFirstChild("ManaSiphon");

    if ManaSiphon then
        ManaSiphon = ManaSiphon:FindFirstChild("Gain");
    end;

    if ManaSiphon then
        u127:TriggerEmitters(u127:PlaceEffect(ManaSiphon, workspace.Terrain, CFrame.new(u131.Position)));
    end;

    u127:PlaySound("WizChargePing", u131);

    if p130 then
        u127:PlaySound("WizBoltImpact", u131);

        if ArcaneBolt then
            for i = 1, 3 do
                local u134 = (i - 1) / 3 * 3.141592653589793 * 2;
                GameSpeed.Delay(i * 0.06, function() -- Line: 467
                    -- upvalues: u131 (copy), u127 (copy), ArcaneBolt (copy), u134 (copy)
                    if u131.Parent then
                        local workspace_Terrain = workspace.Terrain;
                        local CFrame_new = CFrame.new;
                        local Position = u131.Position;
                        local v135 = math.cos(u134) * 2.1;
                        local v136 = math.sin(u134) * 2.1;
                        u127:TriggerEmitters(u127:PlaceEffect(ArcaneBolt, workspace_Terrain, CFrame_new(Position + Vector3.new(v135, 0.7, v136))));
                    end;
                end);
                local _ = i;
            end;
        end;
    end;
end;

function v4.ManaShare(u137, p138, p139, p140) -- Line: 477
    -- upvalues: FX (copy), Color3_fromRGB_ret (copy)
    local ManaSiphon = FX.Skills:FindFirstChild("ManaSiphon");
    local u141 = u137:BodyPart(p139);
    local _, v142 = u137:StaffHead(p138);
    local v143 = u137:LeftHand(p138);

    if v143 then
        v142 = v143;
    elseif v142 then
        v142 = v142.Position;
    end;

    if not (ManaSiphon and (u141 and v142)) then
        return;
    end;

    local Gain = ManaSiphon:FindFirstChild("Gain");
    u137:FlyBolt(v142, function() -- Line: 484
        -- upvalues: u141 (copy)
        return u141.Position;
    end, p140 or 0.4, ManaSiphon:FindFirstChild("Stream"), "rbxassetid://81366087015326", Color3_fromRGB_ret, 0.35, 1.4, function(p144) -- Line: 486
        -- upvalues: Gain (copy), u137 (copy)
        if Gain then
            u137:TriggerEmitters(u137:PlaceEffect(Gain, workspace.Terrain, CFrame.new(p144)));
        end;
    end);
end;

local function buildBlizzard(p145, p146, p147) -- Line: 494
    -- upvalues: FX (copy)
    local v148 = FX.Skills:FindFirstChild("Blizzard") and FX.Skills:FindFirstChild("Blizzard"):FindFirstChild("Forge");

    if not (v148 and (p147 and #p147 > 0)) then
        return nil;
    end;

    local v149 = Vector3.new(0, 0, 0);
    local v150 = 0;

    for _, v in ipairs(p147) do
        local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            v149 = v149 + HumanoidRootPart.Position;
            v150 = v150 + 1;
        end;
    end;

    if v150 == 0 then
        return nil;
    end;

    local v151 = v149 / v150;
    local v152;

    if p146 then
        v152 = p146:FindFirstChild("HumanoidRootPart");
    else
        v152 = p146;
    end;

    local v153 = v152 and ((v152.Position - v151) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, -1)) or Vector3.new(0, 0, -1);
    local v154 = v153.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v153;
    local table_clone_ret = table.clone(p147);
    table.insert(table_clone_ret, p146);
    local v155 = p145:GroundCFrame({
        Position = v151,
        CFrame = CFrame.lookAt(v151, v151 + v154)
    }, table_clone_ret);
    local Model = Instance.new("Model");
    Model.Name = "BlizzardForge";
    local v156 = {};

    for _, v in { "Floor", "Clouds", "Model" } do
        local v157 = v148[v]:Clone();

        for _, descendant in ipairs(v157:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true;
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
            end;
        end;

        if v157:IsA("BasePart") then
            v157.Anchored = true;
            v157.CanCollide = false;
            v157.CanQuery = false;
            v157.CanTouch = false;
        end;

        v157.Parent = Model;
        v156[v] = v157;
    end;

    Model.PrimaryPart = v156.Floor;
    Model:ScaleTo(0.4);
    local CFrame2 = v156.Floor.CFrame;

    for _, v in { "Clouds", "Model" } do
        local v158 = v156[v];
        local Pivot = v158:GetPivot();
        v158:PivotTo(Pivot + CFrame2:VectorToWorldSpace(CFrame2:PointToObjectSpace(Pivot.Position) * -0.5));
    end;

    v156.Clouds:PivotTo(v156.Clouds:GetPivot() + Vector3.new(0, 4, 0));
    Model:PivotTo(v155 * CFrame.Angles(0, 3.141592653589793, 0));
    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(Model, 16);

    return {
        Rig = Model,
        Placed = v156
    };
end;

v4.SkillHooks = {
    ArcaneBolt = function(u159, u160, p161, p162) -- Line: 554, Name: ArcaneBolt
        -- upvalues: FX (copy), GameSpeed (copy), Random_new_ret (copy), TweenService (copy), RunService (copy), setEmitters (copy)
        local ArcaneBolt = FX.Skills:FindFirstChild("ArcaneBolt");

        if ArcaneBolt then
            ArcaneBolt = ArcaneBolt:FindFirstChild("Spark");
        end;

        if p162 ~= "Cast" or not ArcaneBolt then
            return;
        end;

        for i = 1, 6 do
            GameSpeed.Delay((i - 1) * 0.1 + 0.25, function() -- Line: 559
                -- upvalues: u159 (copy), u160 (copy), Random_new_ret (ref), ArcaneBolt (copy), TweenService (ref), GameSpeed (ref), RunService (ref), setEmitters (ref)
                local _, v163 = u159:StaffHead(u160);
                local HumanoidRootPart = u160:FindFirstChild("HumanoidRootPart");

                if not (v163 and HumanoidRootPart) then
                    return;
                end;

                local Position = v163.Position;
                local CFrame2 = HumanoidRootPart.CFrame;
                local v164 = Random_new_ret:NextNumber(-4, 4);
                local v165 = Random_new_ret:NextNumber(-1.5, 1.5);
                local v166 = -Random_new_ret:NextNumber(2, 5);
                local u167 = Position + CFrame2:VectorToWorldSpace((Vector3.new(v164, v165, v166)));
                local v168 = u167:Lerp(Position, 0.5);
                local v169 = Random_new_ret:NextNumber(-1.5, 1.5);
                local v170 = Random_new_ret:NextNumber(0.5, 1.5);
                local u171 = v168 + Vector3.new(v169, v170, Random_new_ret:NextNumber(-1.5, 1.5));
                local u172 = Random_new_ret:NextNumber(0.3, 0.4);
                local u173 = ArcaneBolt:Clone();
                u173.CFrame = CFrame.new(u167);
                u173.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
                local u174 = {};

                for _, descendant in ipairs(u173:GetDescendants()) do
                    if descendant:IsA("PointLight") then
                        table.insert(u174, descendant);
                        TweenService:Create(descendant, GameSpeed.TweenInfo(0.1, Enum.EasingStyle.Quad), {
                            Brightness = 1
                        }):Play();
                    end;
                end;

                local u175 = GameSpeed.Clock();
                local u176 = false;
                local u177 = nil;
                u177 = RunService.Heartbeat:Connect(function() -- Line: 580
                    -- upvalues: u159 (ref), u160 (ref), Position (copy), GameSpeed (ref), u175 (copy), u172 (copy), u173 (copy), u167 (copy), u171 (copy), u176 (ref), setEmitters (ref), u174 (copy), TweenService (ref), u177 (ref)
                    local _, v178 = u159:StaffHead(u160);
                    local v179 = v178 and v178.Position or Position;
                    local v180 = (GameSpeed.Clock() - u175) / u172;
                    local math_clamp_ret = math.clamp(v180, 0, 1);
                    local math_sin_ret = math.sin(math_clamp_ret * 3.141592653589793 / 2);
                    u173.CFrame = CFrame.new(u167:Lerp(u171, math_sin_ret):Lerp(u171:Lerp(v179, math_sin_ret), math_sin_ret));

                    if not u176 and math_clamp_ret * u172 >= u172 - 0.1 then
                        u176 = true;
                        u159:TriggerEmitters(u173);
                        setEmitters(u173, false);

                        for _, v in ipairs(u174) do
                            TweenService:Create(v, GameSpeed.TweenInfo(0.3, Enum.EasingStyle.Quad), {
                                Brightness = 0,
                                Range = v.Range * 3
                            }):Play();
                        end;

                        game.Debris:AddItem(u173, 2);
                    end;

                    if math_clamp_ret >= 1 or not u173.Parent then
                        u177:Disconnect();
                    end;
                end);
            end);
            local _ = i;
        end;
    end,

    Blizzard = function(p181, p182, p183, p184) -- Line: 603, Name: Blizzard
        -- upvalues: buildBlizzard (copy), RunService (copy), GameSpeed (copy)
        if p184 ~= "Cast" then
            return;
        end;

        local Enemies = workspace:FindFirstChild("Enemies");
        local v185 = {};

        for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
            local v186 = v:FindFirstChildOfClass("Humanoid");

            if v:FindFirstChild("HumanoidRootPart") and (v186 and v186.Health > 0) then
                table.insert(v185, v);
            end;
        end;

        local u187 = buildBlizzard(p181, p182, v185);

        if not u187 then
            return;
        end;

        p181.BlizzardStorms = p181.BlizzardStorms or {};
        p181.BlizzardStorms[p182] = u187;
        u187.Streaming = true;
        local u188 = {};
        local u189 = {};

        for _, descendant in ipairs(u187.Placed.Clouds:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.TimeScale = 0.9;
                table.insert(u188, descendant);
                u189[descendant] = 0;
            end;
        end;

        u187.CloudEmitters = u188;
        local os_clock_ret = os.clock();
        local u190 = 0;
        local u191 = nil;
        u191 = RunService.Heartbeat:Connect(function(p192) -- Line: 630
            -- upvalues: u187 (copy), os_clock_ret (copy), u191 (ref), u190 (ref), GameSpeed (ref), u188 (copy), u189 (copy)
            if not (u187.Streaming and (u187.Rig.Parent and os.clock() - os_clock_ret <= 6)) then
                u191:Disconnect();

                return;
            end;

            u190 = u190 + p192 * GameSpeed.Get();
            local math_clamp_ret = math.clamp(u190 / 0.9, 0, 1);

            for _, v in ipairs(u188) do
                local v193 = u189;
                v193[v] = v193[v] + v.Rate * math_clamp_ret * p192 * GameSpeed.Get();
                local math_floor_ret = math.floor(u189[v]);

                if math_floor_ret > 0 then
                    v:Emit(math_floor_ret);
                    local v194 = u189;
                    v194[v] = v194[v] - math_floor_ret;
                end;
            end;
        end);
    end
};

function v4.Blizzard(u195, p196, u197, p198, p199, p200, p201) -- Line: 650
    -- upvalues: buildBlizzard (copy), GameSpeed (copy), TweenService (copy)
    local shared_vfx = shared.vfx;

    if not shared_vfx then
        return;
    end;

    local v202 = p198 or 0.45;
    local v203 = p201 or 0.7;
    local u204 = u195.BlizzardStorms and u195.BlizzardStorms[p196];

    if u195.BlizzardStorms then
        u195.BlizzardStorms[p196] = nil;
    end;

    if not (u204 and u204.Rig.Parent) then
        u204 = buildBlizzard(u195, p196, u197);
    end;

    if not u204 then
        return;
    end;

    local Placed = u204.Placed;
    GameSpeed.Delay(math.max(0, v202 - 0.2), function() -- Line: 665
        -- upvalues: shared_vfx (copy), Placed (copy)
        shared_vfx.emit(Placed.Floor);
    end);
    GameSpeed.Delay(v202, function() -- Line: 668
        -- upvalues: u204 (ref), shared_vfx (copy), Placed (copy), TweenService (ref)
        u204.Streaming = false;
        shared_vfx.emit(Placed.Clouds);

        for _, descendant in ipairs(Placed.Clouds:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                TweenService:Create(descendant, TweenInfo.new(0.8), {
                    TimeScale = 0.8
                }):Play();
            end;
        end;
    end);

    for i = 1, p200 or 1 do
        local v205 = v202 + (i - 1) * v203;
        local u206 = i == 1;
        GameSpeed.Delay(v205, function() -- Line: 683
            -- upvalues: shared_vfx (copy), Placed (copy)
            shared_vfx.emit(Placed.Model);
        end);
        GameSpeed.Delay(v205 + 0.05, function() -- Line: 686
            -- upvalues: shared_vfx (copy), Placed (copy)
            shared_vfx.emit(Placed.Model);
        end);
        GameSpeed.Delay(v205, function() -- Line: 689
            -- upvalues: u197 (copy), u195 (copy), u206 (copy)
            local v207 = u197 and u197[1] and u195:BodyPart(u197[1]);

            if v207 then
                u195:PlaySound("WizBlizzardImpact", v207);
            end;

            u195:CameraShake(u206 and 0.3 or 0.18, u206 and 0.3 or 0.22);
        end);
        local _ = i;
    end;
end;

function v4.StageClient(p208) -- Line: 699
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

function v4.LiftCamera(p209, p210, p211) -- Line: 710
    -- upvalues: Staging (copy), u2 (copy), TweenService (copy), GameSpeed (copy)
    local v212 = p209:StageClient();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("CameraPart");
    end;

    if not (v212 and (Map and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable)) then
        return nil;
    end;

    local v213 = Staging.Settings(Map);
    v213.Pitch = v213.Pitch + u2.Tilt;
    local table_clone_ret = table.clone(p210);
    local v214 = { p209.FramedSpirit };

    for _, v in ipairs({ "Enemies", "Players" }) do
        local v215 = workspace:FindFirstChild(v);

        for _, v2 in ipairs(v215 and v215:GetChildren() or {}) do
            if v212:IsStagedFighter(v2) then
                table.insert(v214, v2);
            end;
        end;
    end;

    for _, v in pairs(v214) do
        if v.Parent and v.PrimaryPart then
            local Attribute = v:GetAttribute("StageHome");
            local v216 = Staging.Origin(v);
            Staging.Corners(typeof(Attribute) == "CFrame" and Attribute and Attribute or v216, Staging.ModelBox(v, v216), table_clone_ret);
        end;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local Fit = Staging.Fit;
    local v217 = Staging.Rotation(Map, v213);
    local FieldOfView = workspace_CurrentCamera.FieldOfView;
    local v218 = ViewportSize.X / math.max(ViewportSize.Y, 1);
    local success, result = pcall(Fit, v217, table_clone_ret, FieldOfView, v218, u2.Frame);

    if not success then
        return nil;
    end;

    local v219 = v212:UnderCeiling(result);

    if v212.StageTween then
        v212.StageTween:Cancel();
    end;

    local v220 = TweenService:Create(workspace_CurrentCamera, GameSpeed.TweenInfo(p211, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = v219
    });
    v212.StageTween = v220;
    v220:Play();

    return v220;
end;

function v4.SettleCamera(p221, p222, p223) -- Line: 748
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if not p222 then
        return;
    end;

    local v224 = p221:StageClient();
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (v224 and (v224.StageTween == p222 and (v224.StageCamera and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable))) then
        return;
    end;

    local v225 = TweenService:Create(workspace_CurrentCamera, GameSpeed.TweenInfo(p223, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = v224.StageCamera
    });
    v224.StageTween = v225;
    v225:Play();
end;

function v4.BlastShake(p226, p227, p228, p229) -- Line: 758
    p226:CameraShake(p228 * math.clamp((workspace.CurrentCamera.CFrame.Position - p227).Magnitude / 20, 1, 3), p229);
end;

function v4.CircleBeam(p230, u231, u232, u233, u234, u235, u236) -- Line: 764
    -- upvalues: u3 (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), RunService (copy)
    local CFrame_new_ret = CFrame.new(u231);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame_new_ret;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local CFrame_new_ret2 = CFrame.new(u231);
    local Part2 = Instance.new("Part");
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Transparency = 1;
    Part2.Size = Vector3.new(0.2, 0.2, 0.2);
    Part2.CFrame = CFrame_new_ret2;
    Part2.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local CFrame_new_ret3 = CFrame.new(u231);
    local Part3 = Instance.new("Part");
    Part3.Anchored = true;
    Part3.CanCollide = false;
    Part3.CanQuery = false;
    Part3.CanTouch = false;
    Part3.CastShadow = false;
    Part3.Transparency = 1;
    Part3.Size = Vector3.new(0.2, 0.2, 0.2);
    Part3.CFrame = CFrame_new_ret3;
    Part3.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    Part3.Shape = Enum.PartType.Cylinder;
    Part3.Material = Enum.Material.ForceField;
    Part3.Color = Color3.fromRGB(120, 160, 255);
    Part3.Transparency = 0;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = Part2;
    local u237 = {};

    for _, v in ipairs(u3) do
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = Attachment;
        Beam.Attachment1 = Attachment2;
        Beam.Texture = v.Texture;
        Beam.TextureMode = v.Mode;
        Beam.TextureLength = v.Mode == Enum.TextureMode.Wrap and (u233 * v.Length or 1) or 1;
        Beam.TextureSpeed = v.Speed;
        Beam.FaceCamera = true;
        Beam.LightEmission = 1;
        Beam.LightInfluence = 0;
        Beam.Brightness = v.Brightness;
        Beam.Segments = 1;
        Beam.Color = ColorSequence.new(v.Colour);
        Beam.Transparency = NumberSequence.new(v.Transparency);
        Beam.Width0 = 0;
        Beam.Width1 = 0;
        Beam.ZOffset = v.ZOffset;
        Beam.Parent = Part;
        table.insert(u237, {
            Beam = Beam,
            Scale = v.Width
        });
    end;

    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://114367351018581";
    ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4;
    ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot;
    ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Front;
    ParticleEmitter.Size = NumberSequence.new(u233 * 0.5, u233 * 0.78);
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.7, 0.4), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(215, 230, 255), Color3_fromRGB_ret);
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.Brightness = 2;
    ParticleEmitter.Lifetime = NumberRange.new(0.22);
    ParticleEmitter.Rate = 40;
    ParticleEmitter.Speed = NumberRange.new(60);
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Parent = Attachment;
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Texture = "rbxassetid://90763593059092";
    ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityParallel;
    ParticleEmitter2.Rotation = NumberRange.new(90);
    ParticleEmitter2.Size = NumberSequence.new(0.4, 0.06);
    ParticleEmitter2.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3_fromRGB_ret);
    ParticleEmitter2.LightEmission = 1;
    ParticleEmitter2.Brightness = 2;
    ParticleEmitter2.Lifetime = NumberRange.new(0.15, 0.35);
    ParticleEmitter2.Speed = NumberRange.new(8, 20);
    ParticleEmitter2.SpreadAngle = Vector2.new(180, 180);
    ParticleEmitter2.Drag = 3;
    ParticleEmitter2.Rate = 160;
    ParticleEmitter2.Enabled = false;
    ParticleEmitter2.Parent = Part3;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = u233 * 6;
    PointLight.Brightness = 0;
    PointLight.Parent = Part2;
    local u238 = GameSpeed.Clock();
    local u239 = false;
    local u240 = nil;
    local u241 = nil;
    u241 = RunService.Heartbeat:Connect(function() -- Line: 839
        -- upvalues: GameSpeed (ref), u238 (copy), u240 (ref), u232 (copy), u234 (copy), u231 (copy), u233 (copy), u235 (copy), Part (copy), Part2 (copy), u237 (copy), Part3 (copy), PointLight (copy), u239 (ref), ParticleEmitter (copy), ParticleEmitter2 (copy), u236 (copy), u241 (ref)
        local v242 = GameSpeed.Clock() - u238;
        local v243 = u240 or u232();
        local math_clamp_ret = math.clamp(v242 / u234, 0, 1);
        local v244 = 1 - (1 - math_clamp_ret) ^ 2;
        local v245 = u231:Lerp(v243, v244);
        local v246;

        if v242 < u234 then
            v246 = u233 * (v244 * 0.65 + 0.35);
        elseif v242 < u234 + u235 then
            v246 = u233 * (math.sin(v242 * 55) * 0.07 + 1 + math.sin(v242 * 23) * 0.04);
        else
            v246 = u233 * (1 - math.clamp((v242 - u234 - u235) / 0.22, 0, 1)) ^ 1.6;
        end;

        if (v243 - u231).Magnitude > 0.05 then
            Part.CFrame = CFrame.lookAt(u231, v243);
        end;

        Part2.CFrame = CFrame.new(v245);

        for _, v in ipairs(u237) do
            v.Beam.Width0 = v246 * v.Scale * 0.55;
            v.Beam.Width1 = v246 * v.Scale;
        end;

        local Magnitude = (v245 - u231).Magnitude;

        if Magnitude > 0.05 then
            Part3.Size = Vector3.new(Magnitude, v246 * 0.82, v246 * 0.82);
            Part3.CFrame = CFrame.lookAt((u231 + v245) / 2, v245) * CFrame.Angles(0, 1.5707963267948966, 0);
        end;

        PointLight.Brightness = 5 * (v246 / u233);

        if math_clamp_ret >= 1 and not u239 then
            u239 = true;
            u240 = v243;
            ParticleEmitter.Speed = NumberRange.new(math.max(Magnitude, 1) / 0.22);
            ParticleEmitter.Enabled = true;
            ParticleEmitter2.Enabled = true;

            if u236 then
                task.spawn(u236, v243);
            end;
        end;

        if u234 + u235 < v242 then
            ParticleEmitter.Enabled = false;
            ParticleEmitter2.Enabled = false;
        end;

        if u234 + u235 + 0.22 <= v242 then
            u241:Disconnect();

            for _, v in ipairs(u237) do
                v.Beam:Destroy();
            end;

            Part3:Destroy();
            game.Debris:AddItem(Part, 0.4);
            game.Debris:AddItem(Part2, 0.1);
        end;
    end);
end;

function v4.ArcaneBlast(p247, p248, p249) -- Line: 893
    -- upvalues: FX (copy), scaleEmitters (copy), TweenService (copy), GameSpeed (copy)
    local ArcaneCataclysm = FX.Skills:FindFirstChild("ArcaneCataclysm");

    if not ArcaneCataclysm then
        return;
    end;

    for _, v in ipairs({ "Blast", "BlastGround", "BlastColumn" }) do
        local v250 = ArcaneCataclysm:FindFirstChild(v);

        if v250 then
            local v251 = p247:PlaceEffect(v250, workspace.Terrain, p248 * CFrame.new(v250.CFrame.Position * p249) * v250.CFrame.Rotation);
            scaleEmitters(v251, p249);
            p247:TriggerEmitters(v251);
        end;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p248.Position + Vector3.new(0, 3 * p249, 0);
    Attachment.Parent = workspace.Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3.fromRGB(130, 160, 255);
    PointLight.Range = 22 * p249;
    PointLight.Brightness = 7;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, 0.7);
end;

function v4.Annihilation(u252, u253, u254, u255) -- Line: 916
    -- upvalues: FX (copy), GameSpeed (copy), u1 (copy), curve (copy), playSound (copy), Random_new_ret (copy), TweenService (copy), scaleEmitters (copy)
    local ArcaneCataclysm = FX.Skills:FindFirstChild("ArcaneCataclysm");
    local u256;

    if u253 then
        u256 = u253:FindFirstChild("HumanoidRootPart");
    else
        u256 = u253;
    end;

    if not (ArcaneCataclysm and (u256 and (u254 and (#u254 > 0 and u255)))) then
        return;
    end;

    local u257 = GameSpeed.Clock();

    local function at(p258, p259) -- Line: 921
        -- upvalues: GameSpeed (ref), u257 (copy)
        local Delay = GameSpeed.Delay;
        local v260 = p258 - (GameSpeed.Clock() - u257);
        Delay(math.max(0, v260), p259);
    end;

    local u261 = 1 + 0.1 * (u255.Charges or 0);
    local v262 = Vector3.new(0, 0, 0);
    local v263 = 0;

    for _, v in ipairs(u254) do
        local v264 = u252:BodyPart(v);

        if v264 then
            v262 = v262 + v264.Position;
            v263 = v263 + 1;
        end;
    end;

    if v263 == 0 then
        return;
    end;

    local u265 = v262 / v263;
    local v266 = (u265 - u256.Position) * Vector3.new(1, 0, 1);
    local u267 = v266.Magnitude > 0.01 and v266.Unit or Vector3.new(0, 0, -1);
    local v268 = u267:Cross(Vector3.new(0, 1, 0));
    local v269 = u256.Position + Vector3.new(0, u255.Apex, 0);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and (workspace_CurrentCamera.CFrame.Position - v269):Dot(v268) < 0 then
        v268 = -v268;
    end;

    local v270 = u255.Volleys or 4;
    local v271 = #u1;
    local v272 = u255.FireTime + (v270 - 1) * u255.VolleyGap;
    local u273 = u255.Singularity and u255.FinalTime + 0.05 or v272 + u255.FlightTime + (v271 - 1) * u255.Stagger + 0.35;
    local u274 = {};
    local u275 = {
        Circles = u274
    };
    u252.AnnihilationStates = u252.AnnihilationStates or {};
    u252.AnnihilationStates[u253] = u275;
    u252:BodyPart(u253);
    local u276 = { v269 - Vector3.new(0, 3, 0), v269 + Vector3.new(0, 3, 0) };
    local u277 = {};

    for i, v in ipairs(u1) do
        local math_rad_ret = math.rad(v.Angle);
        u277[i] = v269 + Vector3.new(0, 1, 0) * (v.Radius * math.cos(math_rad_ret)) - u267 * (v.Radius * math.sin(math_rad_ret)) + v268 * v.Side;
        table.insert(u276, u277[i]);
    end;

    local u278 = nil;

    local function v279() -- Line: 962
        -- upvalues: u256 (copy), u278 (ref), u252 (copy), u276 (copy)
        if not u256.Parent then
            return;
        end;

        u278 = u252:LiftCamera(u276, 1.1);
    end;

    local Delay = GameSpeed.Delay;
    local v280 = u255.LaunchTime - (GameSpeed.Clock() - u257);
    Delay(math.max(0, v280), v279);

    local function v281() -- Line: 966
        -- upvalues: u252 (copy), u278 (ref)
        u252:SettleCamera(u278, 0.9);
    end;

    local Delay2 = GameSpeed.Delay;
    local v282 = u255.DropTime - (GameSpeed.Clock() - u257);
    Delay2(math.max(0, v282), v281);
    local Circle = ArcaneCataclysm:FindFirstChild("Circle");
    local WizChargePing = FX.Sounds:FindFirstChild("WizChargePing");

    for i, v in ipairs(u1) do
        local u283 = u255.CircleTime + (i - 1) * 0.09;

        local function v295() -- Line: 974
            -- upvalues: u256 (copy), u277 (copy), i (copy), u265 (ref), v (copy), Circle (copy), u273 (copy), u283 (copy), u255 (copy), curve (ref), playSound (ref), u252 (copy), WizChargePing (copy), u274 (copy)
            if not u256.Parent then
                return;
            end;

            local v284 = u277[i];
            local workspace_CurrentCamera2 = workspace.CurrentCamera;
            local Unit = ((u265 - v284).Unit + (workspace_CurrentCamera2 and ((workspace_CurrentCamera2.CFrame.Position - v284).Unit or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0)) * 0.8).Unit;
            local Size = v.Size;
            local Vector3_new_ret = Vector3.new(Size * 2, Size * 2, 0.2);
            local CFrame_lookAt_ret = CFrame.lookAt(v284, v284 + Unit);
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Transparency = 1;
            Part.Size = Vector3_new_ret;
            Part.CFrame = CFrame_lookAt_ret;
            Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local v285 = {
                Part = Part,
                Normal = Unit
            };
            local u286 = Circle and Circle:Clone();

            if u286 then
                u286.Parent = Part;
                u286.CFrame = CFrame.new();
                local u287 = u273 - u283;
                local v288 = u255.FireTime - u283;
                local v289 = u255.ChargeTime - u283;
                local v290 = u255.Singularity and 0.15 or 1.15;

                local function set(p291, p292, p293) -- Line: 992
                    -- upvalues: u286 (copy), u287 (copy), curve (ref)
                    local v294 = u286:FindFirstChild(p291);

                    if not v294 then
                        return;
                    end;

                    v294.Lifetime = NumberRange.new(u287);
                    v294.Size = curve(u287, p292);
                    v294.Transparency = curve(u287, p293);
                    v294:Emit(1);
                end;

                set("Outer", {
                    { 0, Size * 0.3 },
                    { 0.3, Size * 1.08 },
                    { 0.45, Size },
                    { u287 - 0.3, Size },
                    { u287, Size * v290 }
                }, {
                    { 0, 1 },
                    { 0.22, 0.05 },
                    { u287 - 0.3, 0.1 },
                    { u287, 1 }
                });
                set("Inner", {
                    { 0, 0 },
                    { 0.15, 0 },
                    { 0.45, Size * 0.58 },
                    { u287 - 0.3, Size * 0.58 },
                    { u287, Size * 0.58 * v290 }
                }, {
                    { 0, 1 },
                    { 0.15, 1 },
                    { 0.4, 0.15 },
                    { u287 - 0.3, 0.15 },
                    { u287, 1 }
                });
                set("Core", {
                    { 0, 0 },
                    { v289, Size * 0.08 },
                    { v288, Size * 0.42 },
                    { u287 - 0.3, Size * 0.42 },
                    { u287, u255.Singularity and (Size * 0.6 or 0) or 0 }
                }, {
                    { 0, 1 },
                    { v289, 0.7 },
                    { v288, 0.05 },
                    { u287 - 0.2, 0.1 },
                    { u287, 1 }
                });
                set("Glow", {
                    { 0, Size * 1.6 },
                    { u287, Size * 1.6 }
                }, {
                    { 0, 1 },
                    { 0.4, 0.75 },
                    { v288, 0.45 },
                    { u287 - 0.3, 0.5 },
                    { u287, 1 }
                });
                local Pulse = u286:FindFirstChild("Pulse");

                if Pulse then
                    Pulse.Size = NumberSequence.new(Size * 1.25);
                    Pulse:Emit(1);
                end;

                local Flare = u286:FindFirstChild("Flare");

                if Flare then
                    Flare.Size = NumberSequence.new(Size * 0.75);
                end;

                local Draw = u286:FindFirstChild("Draw");

                if Draw then
                    Draw.Parent = Part;
                    v285.Draw = Draw;
                end;

                v285.Holder = u286;
            end;

            playSound(u252, WizChargePing, Part, 0.35, 0.8 + i * 0.08);
            u274[i] = v285;
            game.Debris:AddItem(Part, u273 - u283 + 1.5);
        end;

        local Delay3 = GameSpeed.Delay;
        local v296 = u283 - (GameSpeed.Clock() - u257);
        Delay3(math.max(0, v296), v295);
    end;

    local Delay3 = GameSpeed.Delay;
    local v297 = u255.ChargeTime - (GameSpeed.Clock() - u257);
    Delay3(math.max(0, v297), function() -- Line: 1025
        -- upvalues: u274 (copy)
        for _, v in pairs(u274) do
            if v.Draw then
                v.Draw.Enabled = true;
            end;
        end;
    end);
    local Delay4 = GameSpeed.Delay;
    local v298 = v272 + 0.1 - (GameSpeed.Clock() - u257);
    Delay4(math.max(0, v298), function() -- Line: 1032
        -- upvalues: u274 (copy)
        for _, v in pairs(u274) do
            if v.Draw then
                v.Draw.Enabled = false;
            end;
        end;
    end);
    local WizBeamFire = FX.Sounds:FindFirstChild("WizBeamFire");
    local WizAnnihilationBlast = FX.Sounds:FindFirstChild("WizAnnihilationBlast");

    for i = 1, v270 do
        local v299 = u255.FireTime + (i - 1) * u255.VolleyGap;
        local u300;

        if i == v270 then
            u300 = not u255.Singularity;
        else
            u300 = false;
        end;

        local math_max_ret = math.max(v271, #u254);

        local function v301() -- Line: 1046
            -- upvalues: playSound (ref), u252 (copy), WizBeamFire (copy), u300 (copy), Random_new_ret (ref)
            playSound(u252, WizBeamFire, workspace.CurrentCamera, u300 and 0.85 or 0.7, Random_new_ret:NextNumber(0.95, 1.05));
        end;

        local Delay5 = GameSpeed.Delay;
        local v302 = v299 - (GameSpeed.Clock() - u257);
        Delay5(math.max(0, v302), v301);

        local function v304() -- Line: 1049
            -- upvalues: u252 (copy), u265 (ref), u300 (copy), u261 (copy), playSound (ref), WizAnnihilationBlast (copy), Random_new_ret (ref), u254 (copy)
            u252:BlastShake(u265, (u300 and 0.4 or 0.25) * u261, u300 and 0.4 or 0.24);
            playSound(u252, WizAnnihilationBlast, workspace.CurrentCamera, u300 and 1 or 0.8, Random_new_ret:NextNumber(0.94, 1.04));
            local v303 = u300 and u252:BodyPart(u254[1]);

            if v303 then
                u252:PlaySound("WizCataclysmImpact", v303);
            end;
        end;

        local Delay6 = GameSpeed.Delay;
        local v305 = v299 + u255.FlightTime - (GameSpeed.Clock() - u257);
        Delay6(math.max(0, v305), v304);
        local v306 = i;

        for i2 = 1, math_max_ret do
            local u307 = (i2 - 1 + (v306 - 1) * 2) % v271 + 1;
            local u308 = u254[(i2 - 1) % #u254 + 1];
            local u309 = i2 <= #u254;

            local function v321() -- Line: 1063
                -- upvalues: u274 (copy), u307 (copy), u308 (copy), u252 (copy), u253 (copy), u309 (copy), u300 (copy), u261 (copy), u255 (copy), playSound (ref), WizAnnihilationBlast (copy), Random_new_ret (ref)
                local v310 = u274[u307];

                if not (v310 and v310.Part.Parent) then
                    return;
                end;

                if v310.Holder then
                    for _, v in ipairs({ "Pulse", "Flare" }) do
                        local v311 = v310.Holder:FindFirstChild(v);

                        if v311 then
                            v311:Emit(1);
                        end;
                    end;
                end;

                local u312 = u308 and u308:FindFirstChild("HumanoidRootPart");

                if not u312 then
                    return;
                end;

                local Position = v310.Part.Position;
                local u313 = u252:GroundCFrame(u312, { u308, u253 });

                if u309 then
                    local u314 = u252:BodyPart(u308);
                    local u315 = u314 and u314.Position or u313.Position + Vector3.new(0, 2.5, 0);
                    u252:CircleBeam(Position, function() -- Line: 1081
                        -- upvalues: u314 (copy), u315 (ref)
                        if u314 and u314.Parent then
                            u315 = u314.Position;
                        end;

                        return u315;
                    end, (u300 and 4.5 or 3.6) * u261, u255.FlightTime, 0.3, function() -- Line: 1086
                        -- upvalues: u252 (ref), u313 (copy), u300 (ref), u261 (ref), playSound (ref), WizAnnihilationBlast (ref), u314 (copy), u312 (copy), Random_new_ret (ref)
                        u252:ArcaneBlast(u313, (u300 and 1.25 or 1) * u261);
                        playSound(u252, WizAnnihilationBlast, u314 or u312, u300 and 1.6 or 1.2, Random_new_ret:NextNumber(0.92, 1.08));
                    end);

                    return;
                end;

                local v316 = Random_new_ret:NextNumber(3, 6);
                local v317 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local Position2 = u313.Position;
                local v318 = math.cos(v317) * v316;
                local v319 = math.sin(v317) * v316;
                local u320 = Position2 + Vector3.new(v318, 0, v319);
                u252:CircleBeam(Position, function() -- Line: 1094
                    -- upvalues: u320 (copy)
                    return u320;
                end, 2.3 * u261, u255.FlightTime, 0.22, function() -- Line: 1096
                    -- upvalues: u252 (ref), u320 (copy), u313 (copy), u261 (ref)
                    u252:ArcaneBlast(CFrame.new(u320) * u313.Rotation, 0.55 * u261);
                end);
            end;

            local Delay7 = GameSpeed.Delay;
            local v322 = v299 + (i2 - 1) * u255.Stagger - (GameSpeed.Clock() - u257);
            Delay7(math.max(0, v322), v321);
            local _ = i2;
        end;
    end;

    if u255.Singularity then
        local function v327() -- Line: 1105
            -- upvalues: u274 (copy), u267 (copy), u275 (copy), TweenService (ref), GameSpeed (ref), ArcaneCataclysm (copy), u252 (copy), scaleEmitters (ref), u261 (copy)
            local v323 = Vector3.new(0, 0, 0);
            local v324 = 0;

            for _, v in pairs(u274) do
                if v.Part.Parent then
                    v323 = v323 + v.Part.Position;
                    v324 = v324 + 1;
                end;
            end;

            if v324 == 0 then
                return;
            end;

            local v325 = v323 / v324 + u267 * 5;
            u275.Point = v325;

            for _, v in pairs(u274) do
                if v.Part.Parent then
                    TweenService:Create(v.Part, GameSpeed.TweenInfo(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        CFrame = CFrame.lookAt(v325, v325 + v.Normal)
                    }):Play();
                end;
            end;

            local Singularity = ArcaneCataclysm:FindFirstChild("Singularity");

            if Singularity then
                local v326 = u252:PlaceEffect(Singularity, workspace.Terrain, CFrame.new(v325));
                scaleEmitters(v326, u261);
                u252:TriggerEmitters(v326);
            end;
        end;

        local Delay5 = GameSpeed.Delay;
        local v328 = u255.FinalTime - 0.35 - (GameSpeed.Clock() - u257);
        Delay5(math.max(0, v328), v327);
    end;

    local Delay5 = GameSpeed.Delay;
    local v329 = u273 + 1 - (GameSpeed.Clock() - u257);
    Delay5(math.max(0, v329), function() -- Line: 1129
        -- upvalues: u252 (copy), u253 (copy), u275 (copy)
        if u252.AnnihilationStates[u253] == u275 then
            u252.AnnihilationStates[u253] = nil;
        end;
    end);
end;

function v4.AnnihilationFinal(u330, p331, p332, p333) -- Line: 1136
    -- upvalues: FX (copy), playSound (copy), GameSpeed (copy)
    local ArcaneCataclysm = FX.Skills:FindFirstChild("ArcaneCataclysm");
    local u334;

    if p332 then
        u334 = p332:FindFirstChild("HumanoidRootPart");
    else
        u334 = p332;
    end;

    if not (ArcaneCataclysm and u334) then
        return;
    end;

    local v335;

    if p331 then
        v335 = p331:FindFirstChild("HumanoidRootPart");
    else
        v335 = p331;
    end;

    local v336 = u330.AnnihilationStates and u330.AnnihilationStates[p331];
    local v337 = v336 and v336.Point;

    if v337 then
        v335 = v337;
    elseif v335 then
        v335 = v335.Position + Vector3.new(0, 26, 0);
    end;

    if not v335 then
        return;
    end;

    local u338 = 1 + 0.1 * (p333 or 0);
    local u339 = u330:GroundCFrame(u334, { p332, p331 });
    local u340 = u330:BodyPart(p332);
    local u341 = u340 and u340.Position or u339.Position + Vector3.new(0, 2.5, 0);
    playSound(u330, FX.Sounds:FindFirstChild("WizSingularityBeam"), workspace.CurrentCamera, 1, 1);
    u330:CircleBeam(v335, function() -- Line: 1149
        -- upvalues: u340 (copy), u341 (ref)
        if u340 and u340.Parent then
            u341 = u340.Position;
        end;

        return u341;
    end, 7.2 * u338, 0.1, 0.7, function() -- Line: 1154
        -- upvalues: u330 (copy), u339 (copy), u338 (copy), GameSpeed (ref), playSound (ref), FX (ref), u334 (copy)
        u330:ArcaneBlast(u339, 1.8 * u338);
        GameSpeed.Delay(0.12, function() -- Line: 1156
            -- upvalues: u330 (ref), u339 (ref), u338 (ref)
            u330:ArcaneBlast(u339, 1.2 * u338);
        end);
        playSound(u330, FX.Sounds:FindFirstChild("WizAnnihilationBlast"), workspace.CurrentCamera, 1.2, 0.85);
        u330:PlaySound("WizCataclysmImpact", u334);
        u330:BlastShake(u339.Position, 0.6 * u338, 0.5);
    end);
end;

function v4.WardRaise(u342, u343, p344) -- Line: 1165
    -- upvalues: FX (copy), GameSpeed (copy)
    local ArcaneBarrier = FX.Skills:FindFirstChild("ArcaneBarrier");

    if ArcaneBarrier then
        ArcaneBarrier = ArcaneBarrier:FindFirstChild("Ally");
    end;

    if not ArcaneBarrier then
        return;
    end;

    for i, v in ipairs(p344 or {}) do
        GameSpeed.Delay((i - 1) * 0.06, function() -- Line: 1170
            -- upvalues: v (copy), u343 (copy), u342 (copy), ArcaneBarrier (copy), GameSpeed (ref)
            local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

            if not HumanoidRootPart or v == u343 then
                return;
            end;

            local u345 = u342:GroundCFrame(HumanoidRootPart, { v });

            for _, child in ipairs(ArcaneBarrier:GetChildren()) do
                if child:IsA("Attachment") then
                    GameSpeed.Delay(child:GetAttribute("Delay") or 0, function() -- Line: 1176
                        -- upvalues: u342 (ref), child (copy), u345 (copy)
                        u342:TriggerEmitters(u342:PlaceEffect(child, workspace.Terrain, u345 * child.CFrame));
                    end);
                end;
            end;

            local v346 = u342:BodyPart(v);

            if v346 then
                u342:PlaySound("WizWardRaise", v346);
            end;
        end);
    end;
end;

function v4.WardAbsorb(p347, p348, p349, p350) -- Line: 1189
    -- upvalues: FX (copy)
    local Ward = FX.Skills:FindFirstChild("Ward");
    local v351 = p347:BodyPart(p348);

    if not v351 then
        return;
    end;

    if Ward then
        Ward = Ward:FindFirstChild(p350 and "Break" or "Absorb");
    end;

    if Ward then
        p347:TriggerEmitters(p347:PlaceEffect(Ward, workspace.Terrain, CFrame.new(v351.Position)));
    end;

    p347:PlaySound(p350 and "WizWardBreak" or "WizWardAbsorb", v351);
end;

function v4.ManaShieldFlash(p352, p353, p354) -- Line: 1200
    -- upvalues: FX (copy)
    local Ward = FX.Skills:FindFirstChild("Ward");
    local v355 = p352:BodyPart(p353);

    if Ward then
        Ward = Ward:FindFirstChild("Mana");
    end;

    if v355 and Ward then
        p352:TriggerEmitters(p352:PlaceEffect(Ward, workspace.Terrain, CFrame.new(v355.Position)));
    end;

    p352:PlaySound("ManaShieldProc", v355);
end;

function v4.WardChime(p356, p357) -- Line: 1210
    p356:PlaySound("WizWardRaise", p356:BodyPart(p357));
end;

function v4.FrozenShatter(p358, p359) -- Line: 1214
    -- upvalues: FX (copy)
    local Frozen = FX.Skills:FindFirstChild("Frozen");
    local v360 = p358:BodyPart(p359);

    if not v360 then
        return;
    end;

    if Frozen then
        Frozen = Frozen:FindFirstChild("Shatter");
    end;

    if Frozen then
        p358:TriggerEmitters(p358:PlaceEffect(Frozen, workspace.Terrain, CFrame.new(v360.Position)));
    end;

    p358:PlaySound("WizIceShatter", v360);
    p358:CameraShake(0.3, 0.2);
end;

function v4.FrozenAura(u361, u362) -- Line: 1226
    -- upvalues: FX (copy), setEmitters (copy), RunService (copy), GameSpeed (copy)
    u361.FrozenAuras = u361.FrozenAuras or {};

    if u361.FrozenAuras[u362] then
        return;
    end;

    local v363;

    if u362 then
        v363 = u362:FindFirstChild("HumanoidRootPart");
    else
        v363 = u362;
    end;

    if not v363 then
        return;
    end;

    local u364 = {
        Speeds = {}
    };
    u361.FrozenAuras[u362] = u364;
    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3.fromRGB(180, 230, 255);
    Highlight.FillTransparency = 0.5;
    Highlight.OutlineColor = Color3.fromRGB(235, 250, 255);
    Highlight.OutlineTransparency = 0.15;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = u362;
    Highlight.Parent = u362;
    local BoundingBox, v365 = u362:GetBoundingBox();
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = v365 * 0.8;
    Part.CFrame = BoundingBox;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local Frozen = FX.Skills:FindFirstChild("Frozen");

    if Frozen then
        Frozen = Frozen:FindFirstChild("Shell");
    end;

    if Frozen then
        for _, child in ipairs(Frozen:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child:Clone().Parent = Part;
            end;
        end;

        u361:TriggerEmitters(Part);
        setEmitters(Part, true);
    end;

    local u366 = u362:FindFirstChildOfClass("Humanoid") or u362:FindFirstChildOfClass("AnimationController");

    if u366 then
        u366 = u366:FindFirstChildOfClass("Animator");
    end;

    local u367 = RunService.Heartbeat:Connect(function() -- Line: 1256
        -- upvalues: u366 (copy), u364 (copy)
        if not u366 then
            return;
        end;

        for _, v in ipairs(u366:GetPlayingAnimationTracks()) do
            if v.Speed ~= 0 then
                u364.Speeds[v] = u364.Speeds[v] or v.Speed;
                v:AdjustSpeed(0);
            end;
        end;
    end);
    task.spawn(function() -- Line: 1265
        -- upvalues: GameSpeed (ref), u362 (copy), u367 (copy), u364 (copy), Highlight (copy), Part (copy), u361 (copy)
        local v368 = GameSpeed.Clock();

        while u362.Parent and (not u362:GetAttribute("Frozen") and GameSpeed.Clock() - v368 < 2) do
            GameSpeed.Wait(0.05);
        end;

        while u362.Parent and u362:GetAttribute("Frozen") do
            GameSpeed.Wait(0.1);
        end;

        u367:Disconnect();

        for i, v in pairs(u364.Speeds) do
            if i.IsPlaying then
                i:AdjustSpeed(v);
            end;
        end;

        Highlight:Destroy();

        for _, child in ipairs(Part:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = false;
                child:Clear();
            end;
        end;

        Part:Destroy();
        u361.FrozenAuras[u362] = nil;
    end);
end;

function v4.WardAura(u369, u370) -- Line: 1291
    -- upvalues: GameSpeed (copy), HttpService (copy)
    u369.WardAuras = u369.WardAuras or {};

    if u369.WardAuras[u370] then
        return;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3.fromRGB(130, 150, 255);
    Highlight.FillTransparency = 0.88;
    Highlight.OutlineColor = Color3.fromRGB(175, 195, 255);
    Highlight.OutlineTransparency = 0.4;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = u370;
    Highlight.Parent = u370;
    u369.WardAuras[u370] = Highlight;
    task.spawn(function() -- Line: 1303
        -- upvalues: GameSpeed (ref), u370 (copy), HttpService (ref), Highlight (copy), u369 (copy)
        local v371 = GameSpeed.Clock();

        while u370.Parent do
            local v372 = u370;

            if v372 then
                v372 = v372:GetAttribute("Effects");
            end;

            local v373;

            if v372 then
                local v374;
                v373, v374 = pcall(HttpService.JSONDecode, HttpService, v372);

                if v373 then
                    if type(v374) == "table" then
                        v373 = v374.Warded ~= nil;
                    else
                        v373 = false;
                    end;
                end;
            else
                v373 = false;
            end;

            if v373 or GameSpeed.Clock() - v371 >= 2 then
                break;
            end;

            GameSpeed.Wait(0.1);
        end;

        while u370.Parent do
            local v375 = u370;

            if v375 then
                v375 = v375:GetAttribute("Effects");
            end;

            local v376;

            if v375 then
                local v377;
                v376, v377 = pcall(HttpService.JSONDecode, HttpService, v375);

                if v376 then
                    if type(v377) == "table" then
                        v376 = v377.Warded ~= nil;
                    else
                        v376 = false;
                    end;
                end;
            else
                v376 = false;
            end;

            if not v376 then
                break;
            end;

            GameSpeed.Wait(0.15);
        end;

        Highlight:Destroy();
        u369.WardAuras[u370] = nil;
    end);
end;

function v4.ChargeOrbs(u378, u379) -- Line: 1316
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy), setEmitters (copy)
    u378.ChargeOrbStates = u378.ChargeOrbStates or {};

    if u378.ChargeOrbStates[u379] then
        return;
    end;

    local u380;

    if u379 then
        u380 = u379:FindFirstChild("HumanoidRootPart");
    else
        u380 = u379;
    end;

    local ArcaneCharge = FX.Skills:FindFirstChild("ArcaneCharge");

    if ArcaneCharge then
        ArcaneCharge = ArcaneCharge:FindFirstChild("Orb");
    end;

    if not (u380 and ArcaneCharge) then
        return;
    end;

    local u381 = {};
    u378.ChargeOrbStates[u379] = u381;
    local u382 = GameSpeed.Clock();
    local u383 = false;
    local u384 = nil;
    u384 = RunService.Heartbeat:Connect(function() -- Line: 1328
        -- upvalues: u379 (copy), u380 (copy), u383 (ref), u381 (copy), ArcaneCharge (copy), setEmitters (ref), GameSpeed (ref), u382 (copy), u384 (ref), u378 (copy)
        local v385 = u379.Parent and u380.Parent and (u379:GetAttribute("ArcaneCharge") or 0) or 0;

        if v385 > 0 then
            u383 = true;
        end;

        while #u381 < v385 do
            local v386 = ArcaneCharge:Clone();
            v386.Parent = u380;
            setEmitters(v386, true);
            table.insert(u381, v386);
        end;

        while v385 < #u381 do
            local table_remove_ret = table.remove(u381);
            setEmitters(table_remove_ret, false);
            game.Debris:AddItem(table_remove_ret, 0.5);
        end;

        local v387 = GameSpeed.Clock();

        for i, v in ipairs(u381) do
            local v388 = v387 * 2.2 + (i - 1) / #u381 * 3.141592653589793 * 2;
            local v389 = math.cos(v388) * 2.1;
            local v390 = math.sin(v387 * 3 + i) * 0.25 + 0.7;
            local v391 = math.sin(v388) * 2.1;
            v.Position = Vector3.new(v389, v390, v391);
        end;

        if not ((v385 ~= 0 or not u383 and v387 - u382 <= 2) and u379.Parent) then
            u384:Disconnect();
            u378.ChargeOrbStates[u379] = nil;
        end;
    end);
end;

function v4.WizardStatus(p392, p393, p394) -- Line: 1356
    if p394 == "Frozen" then
        p392:FrozenAura(p393);
        local v395 = p392:BodyPart(p393);

        if v395 then
            p392:PlaySound("WizFreeze", v395);
        end;
    else
        if p394 == "Warded" then
            p392:WardAura(p393);

            return;
        end;

        if p394 == "ArcaneCharge" then
            p392:ChargeOrbs(p393);

            if p393 then
                p393 = p393:FindFirstChild("HumanoidRootPart");
            end;

            if p393 then
                p392:PlaySound("WizChargePing", p393);
            end;
        end;
    end;
end;

return v4;
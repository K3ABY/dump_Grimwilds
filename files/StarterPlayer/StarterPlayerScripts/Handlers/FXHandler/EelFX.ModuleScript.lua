-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local LightningBolt = require(ReplicatedStorage.Classes.LightningBolt);
local FX = ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 90);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 244, 196);
local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret2), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 208, 58)), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret2) });
local v1 = {};

local function kit(p2) -- Line: 27
    -- upvalues: FX (copy)
    local Eel = FX:FindFirstChild("Eel");

    if Eel then
        Eel = Eel:FindFirstChild(p2);
    end;

    return Eel;
end;

local function animate(u3, u4, u5) -- Line: 32
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u6 = GameSpeed.Clock();
    local u7 = nil;
    u7 = RunService.Heartbeat:Connect(function() -- Line: 35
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

local function bodyPoint(p10) -- Line: 48
    if p10 then
        p10 = p10:FindFirstChild("Torso") or (p10:FindFirstChild("UpperTorso") or p10:FindFirstChild("HumanoidRootPart"));
    end;

    if p10 then
        p10 = p10.Position;
    end;

    return p10;
end;

local function mouthPoint(p11) -- Line: 53
    local v12;

    if p11 then
        v12 = p11:FindFirstChild("Mouth", true);
    else
        v12 = p11;
    end;

    if v12 and v12:IsA("Attachment") then
        return v12.WorldPosition;
    end;

    local v13;

    if p11 then
        v13 = p11:FindFirstChild("Head", true);
    else
        v13 = p11;
    end;

    if v13 and v13:IsA("BasePart") then
        return v13.Position;
    end;

    if p11 then
        p11 = p11:FindFirstChild("Torso") or (p11:FindFirstChild("UpperTorso") or p11:FindFirstChild("HumanoidRootPart"));
    end;

    if p11 then
        p11 = p11.Position;
    end;

    return p11;
end;

local function rootOf(p14) -- Line: 65
    if p14 then
        p14 = p14:FindFirstChild("HumanoidRootPart") or p14.PrimaryPart;
    end;

    return p14;
end;

local function tintOf(p15) -- Line: 69
    -- upvalues: Color3_fromRGB_ret (copy)
    return p15 and (p15:GetAttribute("StormEel") and Color3_fromRGB_ret) or nil;
end;

local function paint(p16, p17) -- Line: 73
    if not (p16 and p17) then
        return;
    end;

    local ColorSequence_new_ret2 = ColorSequence.new(p17);
    local Descendants = p16:GetDescendants();
    table.insert(Descendants, p16);

    for _, v in ipairs(Descendants) do
        if v:IsA("ParticleEmitter") or (v:IsA("Beam") or v:IsA("Trail")) then
            v.Color = ColorSequence_new_ret2;
        elseif v:IsA("Light") then
            v.Color = p17;
        end;
    end;
end;

local function stormStrand(p18, p19, p20, p21, p22) -- Line: 87
    -- upvalues: LightningBolt (copy), ColorSequence_new_ret (copy), GameSpeed (copy)
    if not (p18 and p19) then
        return;
    end;

    local v23 = p19 - p18;

    if v23.Magnitude >= 0.05 then
        local Unit = v23.Unit;
        local new = LightningBolt.new;
        local math_floor_ret = math.floor(v23.Magnitude * 1.1);
        local v24 = new({
            WorldPosition = p18,
            WorldAxis = Unit
        }, {
            WorldPosition = p19,
            WorldAxis = Unit
        }, (math.clamp(math_floor_ret, 6, 40)));
        v24.Color = ColorSequence_new_ret;
        v24.Thickness = p20;
        v24.MinRadius = 0;
        v24.MaxRadius = p22;
        v24.Frequency = 2;
        v24.AnimationSpeed = 9;
        v24.MinThicknessMultiplier = 0.4;
        v24.MaxThicknessMultiplier = 1;
        v24.FadeLength = 0.3;
        v24.PulseLength = 1.2;
        v24.PulseSpeed = 1.2 / math.max(0.05, p21) * GameSpeed.Get();

        return v24;
    end;
end;

local function lampsOf(p25) -- Line: 105
    local v26 = {};

    for _, descendant in ipairs(p25:GetDescendants()) do
        local v27 = descendant:IsA("BasePart") and descendant:GetAttribute("LampStage");

        if v27 then
            v26[v27] = v26[v27] or {};
            table.insert(v26[v27], descendant);
        end;
    end;

    return v26;
end;

function v1.EelBurst(p28, p29, p30, p31, p32) -- Line: 117
    -- upvalues: FX (copy), paint (copy), TweenService (copy), GameSpeed (copy)
    local Eel = FX:FindFirstChild("Eel");

    if Eel then
        Eel = Eel:FindFirstChild(p29);
    end;

    if not (Eel and p30) then
        return nil;
    end;

    local CFrame_new_ret = CFrame.new(p30);

    if p31 and p31.Magnitude > 0.01 then
        CFrame_new_ret = CFrame.lookAt(p30, p30 + p31.Unit) * CFrame.Angles(-1.5707963267948966, 0, 0);
    end;

    if p32 then
        Eel = Eel:Clone();
        paint(Eel, p32);
    end;

    local v33 = p28:SpawnEffect(Eel, workspace.Terrain, CFrame_new_ret);

    for _, descendant in ipairs(v33:GetDescendants()) do
        if descendant:IsA("Light") and descendant:GetAttribute("Fade") then
            TweenService:Create(descendant, GameSpeed.TweenInfo(descendant:GetAttribute("Fade"), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
        end;
    end;

    return v33;
end;

local function boltPath(p34, p35, p36, p37) -- Line: 137
    -- upvalues: Random_new_ret (copy)
    local v38 = p35 - p34;
    local v39 = v38:Cross(Vector3.new(0, 1, 0));
    local v40 = v39.Magnitude > 0.01 and v39.Unit or Vector3.new(1, 0, 0);
    local Unit = v40:Cross(v38).Unit;
    local v41 = { p34 };

    for i = 1, p37 - 1 do
        local v42 = i / p37;
        local math_sin_ret = math.sin(v42 * 3.141592653589793);
        local v43 = p34 + v38 * v42 + (v40 * Random_new_ret:NextNumber(-1, 1) + Unit * Random_new_ret:NextNumber(-1, 1)) * p36 * math_sin_ret;
        table.insert(v41, v43);
        local _ = i;
    end;

    table.insert(v41, p35);

    return v41;
end;

function v1.EelBolt(p44, u45, u46, p47, u48, p49) -- Line: 152
    -- upvalues: FX (copy), boltPath (copy), Random_new_ret (copy), GameSpeed (copy), RunService (copy)
    if not (u45 and u46) then
        return;
    end;

    local math_floor_ret = math.floor((u46 - u45).Magnitude / 2.2);
    local math_clamp_ret = math.clamp(math_floor_ret, 4, 12);
    local u50 = {};

    for _, v in ipairs({ { "Arc", 0.7 }, { "ArcThin", 1.15 }, { "ArcGlow", 0, true } }) do
        local v51 = v[1];
        local Eel = FX:FindFirstChild("Eel");

        if Eel then
            Eel = Eel:FindFirstChild(v51);
        end;

        local v52 = v[3] and u50[1];

        if Eel and (v52 or not v[3]) then
            local v53 = {
                Points = v52 and (v52.Points or {}) or {},
                Beams = {},
                Jitter = v[2] * p47,
                Base = Eel.Transparency.Keypoints[1].Value,
                Follows = v52 ~= nil
            };

            for i = 0, v52 and -1 or math_clamp_ret do
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "EelBoltPoint";
                Attachment.Archivable = false;
                Attachment.Parent = workspace.Terrain;
                table.insert(v53.Points, Attachment);
                local _ = i;
            end;

            for i = 1, v52 and 1 or math_clamp_ret do
                local v54 = Eel:Clone();
                v54.Width0 = v54.Width0 * p47;
                v54.Width1 = v54.Width1 * p47;

                if p49 then
                    v54.Color = ColorSequence.new(p49);
                end;

                v54.Attachment0 = v53.Points[i];
                v54.Attachment1 = v52 and v53.Points[#v53.Points] or v53.Points[i + 1];
                v54.Parent = v53.Points[i];
                table.insert(v53.Beams, v54);
                local _ = i;
            end;

            table.insert(u50, v53);
        end;
    end;

    local u55 = -1;

    local function u61(p56) -- Line: 184
        -- upvalues: u48 (copy), u55 (ref), u50 (copy), boltPath (ref), u45 (copy), u46 (copy), math_clamp_ret (copy), Random_new_ret (ref)
        local v57 = p56 * u48;

        if u55 <= v57 then
            u55 = v57 + 0.045;

            for _, v in ipairs(u50) do
                local v58;

                if v.Follows then
                    v58 = v;
                else
                    local v59 = boltPath(u45, u46, v.Jitter, math_clamp_ret);
                    v58 = v;

                    for i, v2 in ipairs(v.Points) do
                        v2.WorldPosition = v59[i];
                    end;
                end;

                for _, v2 in ipairs(v58.Beams) do
                    v2.TextureSpeed = Random_new_ret:NextNumber(-3, 3);
                end;
            end;
        end;

        local v60 = p56 < 0.55 and 0 or (p56 - 0.55) / 0.45;

        for _, v in ipairs(u50) do
            local NumberSequence_new_ret = NumberSequence.new(v.Base + (1 - v.Base) * v60);

            for _, v2 in ipairs(v.Beams) do
                v2.Transparency = NumberSequence_new_ret;
            end;
        end;
    end;

    local function u62() -- Line: 207
        -- upvalues: u50 (copy)
        for _, v in ipairs(u50) do
            if not v.Follows then
                for _, v2 in ipairs(v.Points) do
                    v2:Destroy();
                end;
            end;
        end;
    end;

    local u63 = GameSpeed.Clock();
    local u64 = nil;
    u64 = RunService.Heartbeat:Connect(function() -- Line: 35
        -- upvalues: GameSpeed (ref), u63 (copy), u48 (copy), u61 (copy), u64 (ref), u62 (copy)
        local v65 = (GameSpeed.Clock() - u63) / u48;
        local math_clamp_ret2 = math.clamp(v65, 0, 1);
        local v66 = u61(math_clamp_ret2);

        if math_clamp_ret2 >= 1 or v66 == false then
            u64:Disconnect();

            if u62 then
                u62();
            end;
        end;
    end);
end;

function v1.EelArc(p67, p68, p69) -- Line: 218
    -- upvalues: mouthPoint (copy)
    local v70 = mouthPoint(p68);

    if p69 then
        p69 = p69:FindFirstChild("Torso") or (p69:FindFirstChild("UpperTorso") or p69:FindFirstChild("HumanoidRootPart"));
    end;

    if p69 then
        p69 = p69.Position;
    end;

    if not (v70 and p69) then
        return;
    end;

    p67:EelBurst("Mouth", v70, p69 - v70);
    p67:EelBolt(v70, p69, 1, 0.36);
    p67:EelBurst("Hit", p69, p69 - v70);

    if p67.CameraShake then
        p67:CameraShake(0.18, 0.2);
    end;

    if p68 then
        p68 = p68:FindFirstChild("HumanoidRootPart") or p68.PrimaryPart;
    end;

    p67:PlaySound("EelArcRelease", p68);
end;

function v1.EelArcJump(p71, p72, p73) -- Line: 230
    if p72 then
        p72 = p72:FindFirstChild("Torso") or (p72:FindFirstChild("UpperTorso") or p72:FindFirstChild("HumanoidRootPart"));
    end;

    if p72 then
        p72 = p72.Position;
    end;

    local v74;

    if p73 then
        v74 = p73:FindFirstChild("Torso") or (p73:FindFirstChild("UpperTorso") or p73:FindFirstChild("HumanoidRootPart"));
    else
        v74 = p73;
    end;

    if v74 then
        v74 = v74.Position;
    end;

    if not (p72 and v74) then
        return;
    end;

    p71:EelBolt(p72, v74, 0.65, 0.24);
    p71:EelBurst("Hit", v74, v74 - p72);

    if p71.CameraShake then
        p71:CameraShake(0.1, 0.14);
    end;

    if p73 then
        p73 = p73:FindFirstChild("HumanoidRootPart") or p73.PrimaryPart;
    end;

    p71:PlaySound("EelArcJump", p73);
end;

function v1.StormEelArc(u75, p76, u77) -- Line: 241
    -- upvalues: mouthPoint (copy), Color3_fromRGB_ret (copy), stormStrand (copy), GameSpeed (copy), Random_new_ret (copy)
    local u78 = mouthPoint(p76);
    local u79;

    if u77 then
        u79 = u77:FindFirstChild("Torso") or (u77:FindFirstChild("UpperTorso") or u77:FindFirstChild("HumanoidRootPart"));
    else
        u79 = u77;
    end;

    if u79 then
        u79 = u79.Position;
    end;

    if not (u78 and u79) then
        return;
    end;

    u75:EelBurst("Mouth", u78, u79 - u78, Color3_fromRGB_ret);
    u75:EelBolt(u78, u79, 1.1, 0.36, Color3_fromRGB_ret);
    stormStrand(u78, u79, 0.3, 0.36, 1);
    GameSpeed.Delay(0.08, function() -- Line: 247
        -- upvalues: u79 (copy), Random_new_ret (ref), stormStrand (ref), u75 (copy), u78 (copy), Color3_fromRGB_ret (ref), u77 (copy)
        local v80 = Random_new_ret:NextNumber(-6, 6);
        local v81 = u79 + Vector3.new(v80, 42, Random_new_ret:NextNumber(-6, 6));
        stormStrand(v81, u79, 0.6, 0.3, 2.5);
        stormStrand(v81, u79, 0.2, 0.22, 1.2);
        u75:EelBurst("Hit", u79, u79 - u78, Color3_fromRGB_ret);
        local v82 = u77;

        if v82 then
            v82 = v82:FindFirstChild("HumanoidRootPart") or v82.PrimaryPart;
        end;

        u75:PlaySound("StormStrike", v82);

        if u75.CameraShake then
            u75:CameraShake(0.28, 0.25);
        end;
    end);

    if p76 then
        p76 = p76:FindFirstChild("HumanoidRootPart") or p76.PrimaryPart;
    end;

    u75:PlaySound("EelArcRelease", p76);
end;

function v1.StormEelArcJump(p83, p84, p85) -- Line: 260
    -- upvalues: Color3_fromRGB_ret (copy), stormStrand (copy)
    if p84 then
        p84 = p84:FindFirstChild("Torso") or (p84:FindFirstChild("UpperTorso") or p84:FindFirstChild("HumanoidRootPart"));
    end;

    if p84 then
        p84 = p84.Position;
    end;

    local v86;

    if p85 then
        v86 = p85:FindFirstChild("Torso") or (p85:FindFirstChild("UpperTorso") or p85:FindFirstChild("HumanoidRootPart"));
    else
        v86 = p85;
    end;

    if v86 then
        v86 = v86.Position;
    end;

    if not (p84 and v86) then
        return;
    end;

    p83:EelBolt(p84, v86, 0.7, 0.24, Color3_fromRGB_ret);
    stormStrand(p84, v86, 0.18, 0.24, 0.8);
    p83:EelBurst("Hit", v86, v86 - p84, Color3_fromRGB_ret);

    if p83.CameraShake then
        p83:CameraShake(0.12, 0.15);
    end;

    if p85 then
        p85 = p85:FindFirstChild("HumanoidRootPart") or p85.PrimaryPart;
    end;

    p83:PlaySound("EelArcJump", p85);
end;

function v1.EelSplash(p87, p88) -- Line: 272
    local v89;

    if p88 then
        v89 = p88:FindFirstChild("HumanoidRootPart") or p88.PrimaryPart;
    else
        v89 = p88;
    end;

    if not v89 then
        return;
    end;

    local Position = p87:GroundCFrame(v89, { p88 }).Position;
    p87:EelBurst("SplashSpray", Position + Vector3.new(0, 3.5, 0));
    p87:EelBurst("SplashDrops", Position + Vector3.new(0, 0.6, 0));
end;

function v1.EelSteam(p90, p91) -- Line: 280
    local v92;

    if p91 then
        v92 = p91:FindFirstChild("Torso") or (p91:FindFirstChild("UpperTorso") or p91:FindFirstChild("HumanoidRootPart"));
    else
        v92 = p91;
    end;

    if v92 then
        v92 = v92.Position;
    end;

    if not v92 then
        return;
    end;

    if p91 then
        p91 = p91:FindFirstChild("HumanoidRootPart") or p91.PrimaryPart;
    end;

    p90:PlaySound("EelSteam", p91);
    p90:EelBurst("Steam", v92 + Vector3.new(0, 0.5, 0));
end;

function v1.EelShortCircuit(u93, u94) -- Line: 287
    -- upvalues: lampsOf (copy), GameSpeed (copy), Color3_fromRGB_ret (copy)
    if not u94 then
        return;
    end;

    local v95;

    if u94 then
        v95 = u94:FindFirstChild("HumanoidRootPart") or u94.PrimaryPart;
    else
        v95 = u94;
    end;

    u93:PlaySound("EelShortCircuit", v95);
    local v96 = lampsOf(u94);
    local v97 = 0;

    for i in pairs(v96) do
        v97 = math.max(v97, i);
    end;

    for i, v in pairs(v96) do
        GameSpeed.Delay((v97 - i) * 0.07, function() -- Line: 296
            -- upvalues: v (copy), u93 (copy), u94 (copy), Color3_fromRGB_ret (ref)
            for _, v2 in ipairs(v) do
                if v2.Parent then
                    local v98 = u94;
                    u93:EelBurst("Blowout", v2.Position, nil, v98 and (v98:GetAttribute("StormEel") and Color3_fromRGB_ret) or nil);
                end;
            end;
        end);
    end;
end;

function v1.EelCrawlStop(p99, p100) -- Line: 306
    if p100.Crawl then
        p100.Crawl:Disconnect();
        p100.Crawl = nil;
    end;

    for _, v in pairs(p100.Beams or {}) do
        v:Destroy();
    end;

    p100.Beams = {};
end;

function v1.EelCrawlStart(p101, u102, u103) -- Line: 317
    -- upvalues: FX (copy), RunService (copy), GameSpeed (copy), Random_new_ret (copy), paint (copy), Color3_fromRGB_ret (copy)
    if u103.Crawl then
        return;
    end;

    local Eel = FX:FindFirstChild("Eel");
    local u104 = Eel and Eel:FindFirstChild("Crawl");

    if not u104 then
        return;
    end;

    u103.Beams = {};
    local u105 = 0;
    u103.Crawl = RunService.Heartbeat:Connect(function() -- Line: 323
        -- upvalues: GameSpeed (ref), u105 (ref), u103 (copy), Random_new_ret (ref), u102 (copy), u104 (copy), paint (ref), Color3_fromRGB_ret (ref)
        local v106 = GameSpeed.Clock();

        if v106 < u105 then
            return;
        end;

        u105 = v106 + 0.07;
        local v107 = u103.Stage or 0;

        for _, v in ipairs({ "L", "R" }) do
            local v108 = v;

            for i = 1, 4 do
                local v109 = i .. v108;
                local v110 = u103.Beams[v109];
                local v111;

                if i + 1 <= v107 then
                    v111 = Random_new_ret:NextNumber() < 0.55;
                else
                    v111 = false;
                end;

                if v111 and not v110 then
                    local v112 = u102:FindFirstChild("LampGlow" .. i .. v108, true);
                    local v113 = u102:FindFirstChild("LampGlow" .. i + 1 .. v108, true);

                    if v112 and v113 then
                        v110 = u104:Clone();
                        local v114 = u102;
                        paint(v110, v114 and (v114:GetAttribute("StormEel") and Color3_fromRGB_ret) or nil);
                        v110.Attachment0 = v112;
                        v110.Attachment1 = v113;
                        v110.Parent = v112;
                        u103.Beams[v109] = v110;
                    end;
                end;

                local v115;

                if v110 then
                    v110.Enabled = v111;

                    if v111 then
                        v110.CurveSize0 = Random_new_ret:NextNumber(-0.5, 0.5);
                        v110.CurveSize1 = Random_new_ret:NextNumber(-0.5, 0.5);
                        v110.TextureSpeed = Random_new_ret:NextNumber(-4, 4);
                        v115 = i;
                    else
                        v115 = i;
                    end;
                else
                    v115 = i;
                end;
            end;
        end;
    end);
end;

function v1.EelLamps(p116, p117, p118) -- Line: 358
    -- upvalues: lampsOf (copy), Color3_fromRGB_ret (copy), FX (copy), TweenService (copy)
    local v119 = p117:GetAttribute("EelLamps") or 0;
    local v120 = p118.Stage or 0;
    p118.Stage = v119;

    if v120 < v119 then
        p118.Lamps = p118.Lamps or lampsOf(p117);

        for i = v120 + 1, v119 do
            local _ = i;

            for _, v in ipairs(p118.Lamps[i] or {}) do
                if v.Parent then
                    local Position = v.Position;
                    local v121;

                    if p117 and p117:GetAttribute("StormEel") then
                        v121 = Color3_fromRGB_ret or nil;
                    else
                        v121 = nil;
                    end;

                    p116:EelBurst("LampPop", Position, nil, v121);
                end;
            end;
        end;
    end;

    if v119 > 0 and not p118.Hum then
        local v122;

        if p117 then
            v122 = p117:FindFirstChild("HumanoidRootPart") or p117.PrimaryPart;
        else
            v122 = p117;
        end;

        local EelChargeHold = FX.Sounds:FindFirstChild("EelChargeHold");

        if v122 and EelChargeHold then
            local v123 = EelChargeHold:Clone();
            local Volume = v123.Volume;
            v123.Volume = 0;
            v123.Parent = v122;
            v123:Play();
            TweenService:Create(v123, TweenInfo.new(0.4), {
                Volume = Volume
            }):Play();
            p118.Hum = v123;
        end;
    elseif v119 == 0 and p118.Hum then
        local Hum = p118.Hum;
        p118.Hum = nil;

        if Hum.Parent then
            TweenService:Create(Hum, TweenInfo.new(0.25), {
                Volume = 0
            }):Play();
            game.Debris:AddItem(Hum, 0.3);
        end;
    end;

    if v119 >= 2 then
        p116:EelCrawlStart(p117, p118);

        return;
    end;

    p116:EelCrawlStop(p118);
end;

function v1.EelWatchEnemy(u124, u125) -- Line: 399
    u124.EelEntries = u124.EelEntries or {};

    if u124.EelEntries[u125] or not u125:IsA("Model") then
        return;
    end;

    task.defer(function() -- Line: 402
        -- upvalues: u124 (copy), u125 (copy)
        if u124.EelEntries[u125] or not u125:FindFirstChild("Lamp1L", true) then
            return;
        end;

        local u126 = {
            Stage = 0
        };
        u124.EelEntries[u125] = u126;
        u125:GetAttributeChangedSignal("EelLamps"):Connect(function() -- Line: 406
            -- upvalues: u124 (ref), u125 (ref), u126 (copy)
            u124:EelLamps(u125, u126);
        end);
        u125.AncestryChanged:Connect(function() -- Line: 409
            -- upvalues: u125 (ref), u124 (ref), u126 (copy)
            if not u125.Parent then
                u124:EelCrawlStop(u126);

                if u126.Hum then
                    u126.Hum:Destroy();
                    u126.Hum = nil;
                end;

                u124.EelEntries[u125] = nil;
            end;
        end);

        if u125:GetAttribute("EelLamps") then
            u124:EelLamps(u125, u126);
        end;
    end);
end;

function v1.EelWatch(u127) -- Line: 425
    local Enemies = workspace:WaitForChild("Enemies");
    Enemies.ChildAdded:Connect(function(p128) -- Line: 427
        -- upvalues: u127 (copy)
        u127:EelWatchEnemy(p128);
    end);

    for _, child in ipairs(Enemies:GetChildren()) do
        u127:EelWatchEnemy(child);
    end;
end;

return v1;
-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(255, 172, 78);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 226, 170);
local Color3_fromRGB_ret3 = Color3.fromRGB(235, 180, 110);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 236, 210);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 140, 66);
local u1 = {
    Jab = { "Right Arm", "Left Arm" }
};
local CFrame_Angles_ret = CFrame.Angles(-1.5707963267948966, 0, 0);
local CFrame_Angles_ret2 = CFrame.Angles(0, 0, 0);
local CFrame_Angles_ret3 = CFrame.Angles(0, 0, 0);
local v2 = {};

local function skills(p3) -- Line: 20
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild(p3);
end;

local function template(p4, p5) -- Line: 24
    -- upvalues: FX (copy)
    local v6 = FX.Skills:FindFirstChild(p4);

    if v6 then
        v6 = v6:FindFirstChild(p5);
    end;

    return v6;
end;

local function scaleEffect(p7, p8, p9) -- Line: 29
    for _, descendant in ipairs(p7:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v10;

            if p8 and p8 ~= 1 then
                v10 = descendant;
                local v11 = {};

                for _, v in ipairs(descendant.Size.Keypoints) do
                    table.insert(v11, NumberSequenceKeypoint.new(v.Time, v.Value * p8, v.Envelope * p8));
                end;

                v10.Size = NumberSequence.new(v11);
            else
                v10 = descendant;
            end;

            local Attribute = v10:GetAttribute("EmitCount");

            if Attribute and (p9 and p9 ~= 1) then
                local math_round_ret = math.round(Attribute * p9);
                v10:SetAttribute("EmitCount", (math.max(1, math_round_ret)));
            end;
        end;
    end;

    return p7;
end;

local function setEmitters(p12, p13) -- Line: 48
    for _, descendant in ipairs(p12:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p13;
        end;
    end;
end;

local function tilted(p14, p15, p16) -- Line: 56
    local v17 = (p15 - p14) * Vector3.new(1, 0, 1);
    local v18 = v17.Magnitude <= 0.01 and Vector3.new(0, 1, 0) or (Vector3.new(0, 1, 0) + v17.Unit * p16).Unit;
    local v19 = v18:Cross(Vector3.new(0, 0, 1));

    if v19.Magnitude < 0.01 then
        v19 = v18:Cross(Vector3.new(1, 0, 0));
    end;

    return CFrame.fromMatrix(p14, v19.Unit, v18);
end;

function v2.FistPosition(p20, p21, p22) -- Line: 70
    local v23;

    if p21 then
        v23 = p21:FindFirstChild(p22);
    else
        v23 = p21;
    end;

    if v23 and v23:IsA("BasePart") then
        return (v23.CFrame * CFrame.new(0, -v23.Size.Y / 2, 0)).Position;
    end;

    local v24 = p20:BodyPart(p21);

    if v24 then
        v24 = v24.Position;
    end;

    return v24;
end;

function v2.HeadTop(p25, p26) -- Line: 79
    local v27;

    if p26 then
        v27 = p26:FindFirstChild("Head");
    else
        v27 = p26;
    end;

    if v27 and v27:IsA("BasePart") then
        return v27.Position + Vector3.new(0, v27.Size.Y / 2 + 0.45, 0);
    end;

    local BoundingBox, v28 = p26:GetBoundingBox();

    return BoundingBox.Position + Vector3.new(0, v28.Y / 2 + 0.3, 0);
end;

function v2.FlashLight(p29, p30, p31, p32, p33) -- Line: 88
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p30;
    Attachment.Parent = workspace.Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = p31;
    PointLight.Brightness = p32;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p33, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, p33 + 0.1);
end;

function v2.FollowEffect(p34, p35, u36, u37, p38, p39, p40, p41) -- Line: 102
    -- upvalues: scaleEffect (copy), GameSpeed (copy), RunService (copy)
    local v42 = u36();

    if not (p35 and v42) then
        return nil;
    end;

    local u43 = p35:Clone();

    if p41 then
        for _, descendant in ipairs(u43:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                if p41.Only and not p41.Only[descendant.Name] then
                    descendant:Destroy();
                elseif p41.Hold and descendant:GetAttribute("EmitDuration") then
                    descendant:SetAttribute("EmitDuration", p41.Hold);
                end;
            end;
        end;
    end;

    u43.Parent = workspace.Terrain;
    u43.WorldCFrame = CFrame.new(v42);
    scaleEffect(u43, p38, p39);

    if p40 and p40 ~= 1 then
        for _, descendant in ipairs(u43:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Rate = descendant.Rate * p40;
            end;
        end;
    end;

    p34:TriggerEmitters(u43);
    local u44 = GameSpeed.Clock();
    local u45 = nil;
    u45 = RunService.Heartbeat:Connect(function() -- Line: 130
        -- upvalues: u36 (copy), u43 (copy), GameSpeed (ref), u44 (copy), u37 (copy), u45 (ref)
        local v46 = u36();

        if v46 and u43.Parent then
            u43.WorldCFrame = CFrame.new(v46);
        end;

        if u37 <= GameSpeed.Clock() - u44 or not u43.Parent then
            u45:Disconnect();
        end;
    end);
    game.Debris:AddItem(u43, u37 + (u43:GetAttribute("Lifetime") or 1.5));

    return u43;
end;

function v2.PunchStreak(p47, p48, p49, p50) -- Line: 143
    -- upvalues: FX (copy)
    local Brawler = FX.Skills:FindFirstChild("Brawler");

    if Brawler then
        Brawler = Brawler:FindFirstChild("Streak");
    end;

    local v51 = p47:FistPosition(p48, p50);
    local v52 = p47:BodyPart(p49);

    if not (Brawler and (v51 and v52)) then
        return;
    end;

    p47:TriggerEmitters(p47:PlaceEffect(Brawler, workspace.Terrain, CFrame.lookAt(v51, v52.Position)));
end;

function v2.BrawlerSwing(u53, u54, u55, p56, p57) -- Line: 151
    -- upvalues: u1 (copy), GameSpeed (copy)
    local v58 = u1[p56] or { "Right Arm" };

    for i, v in ipairs(p57 or {}) do
        local u59 = v58[math.min(i, #v58)];
        GameSpeed.Delay(math.max(0, v - 0.1), function() -- Line: 155
            -- upvalues: u54 (copy), u59 (copy), u53 (copy)
            local v60 = u54 and u54:FindFirstChild(u59);

            if v60 then
                u53:PlaySound("BrawlWhoosh", v60);
            end;
        end);
        GameSpeed.Delay(math.max(0, v - 0.05), function() -- Line: 161
            -- upvalues: u53 (copy), u54 (copy), u55 (copy), u59 (copy)
            u53:PunchStreak(u54, u55, u59);
        end);
    end;
end;

local u61 = {};

function v2.SoundOr(p62, p63, p64, p65) -- Line: 169
    -- upvalues: FX (copy)
    if FX.Sounds:FindFirstChild(p63) then
        p62:PlaySound(p63, p65);

        return;
    end;

    if p64 then
        p62:PlaySound(p64, p65);
    end;
end;

function v2.FistTrail(p66, p67, p68, p69) -- Line: 177
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "ArcTop";
    Attachment.Position = Vector3.new(0, -0.1, 0);
    Attachment.Parent = p67;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "ArcTip";
    Attachment2.Position = Vector3.new(0, -p67.Size.Y / 2, 0);
    Attachment2.Parent = p67;
    local u70 = p68:Clone();
    u70.Attachment0 = Attachment;
    u70.Attachment1 = Attachment2;
    u70.Enabled = true;
    u70.Parent = p67;
    GameSpeed.Delay(p69, function() -- Line: 191
        -- upvalues: u70 (copy)
        u70.Enabled = false;
    end);
    local v71 = GameSpeed.Time(p69) + u70.Lifetime + 0.1;

    for _, v in { u70, Attachment, Attachment2 } do
        game.Debris:AddItem(v, v71);
    end;
end;

function v2.BrawlerUppercut(u72, u73, u74, p75, p76) -- Line: 200
    -- upvalues: FX (copy), GameSpeed (copy), CFrame_Angles_ret (copy), u61 (copy)
    local v77 = p75 or 0.58;
    local u78;

    if u73 then
        u78 = u73:FindFirstChild("HumanoidRootPart");
    else
        u78 = u73;
    end;

    local u79;

    if u73 then
        u79 = u73:FindFirstChild("Right Arm");
    else
        u79 = u73;
    end;

    if not (u78 and u79) then
        return;
    end;

    local Uppercut = FX.Skills:FindFirstChild("Uppercut");
    local u80 = { u73, u74 };
    local u81 = Uppercut and Uppercut:FindFirstChild("Forge") and Uppercut.Forge:FindFirstChild("BrawlerUppercut");
    local Y = u78.Position.Y;

    if u81 then
        GameSpeed.Delay(v77, function() -- Line: 211
            -- upvalues: u78 (copy), u74 (copy), Y (copy), u72 (copy), u81 (copy), CFrame_Angles_ret (ref)
            if not u78.Parent then
                return;
            end;

            local v82 = u74 and u74:FindFirstChild("HumanoidRootPart");
            local v83 = v82 and (v82.Position - u78.Position) * Vector3.new(1, 0, 1) or u78.CFrame.LookVector * Vector3.new(1, 0, 1);

            if v83.Magnitude < 0.01 then
                v83 = u78.CFrame.LookVector;
            end;

            local Vector3_new_ret = Vector3.new(u78.Position.X, Y, u78.Position.Z);
            u72:WarriorForgeEmit(u81, CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v83.Unit) * CFrame_Angles_ret, 3);
        end);
    end;

    local UppercutWhoosh = FX.Sounds:FindFirstChild("UppercutWhoosh");
    local v84 = UppercutWhoosh and UppercutWhoosh:GetAttribute("Lead") or 0.12;
    local task_delay = task.delay;
    local v85 = GameSpeed.Time(v77) - v84;
    task_delay(math.max(0, v85), function() -- Line: 222
        -- upvalues: u79 (copy), u72 (copy)
        if u79.Parent then
            u72:SoundOr("UppercutWhoosh", "BrawlWhoosh", u79);
        end;
    end);
    u61[u73] = nil;
    GameSpeed.Delay(p76 or 1.22, function() -- Line: 228
        -- upvalues: u61 (ref), u73 (copy), u78 (copy), Uppercut (copy), u72 (copy), u80 (copy)
        local v86 = u61[u73] or 0;
        u61[u73] = nil;
        task.delay(v86, function() -- Line: 231
            -- upvalues: u78 (ref), Uppercut (ref), u72 (ref), u80 (ref)
            if not u78.Parent then
                return;
            end;

            local v87 = Uppercut and Uppercut:FindFirstChild("Land");

            if v87 then
                u72:TriggerEmitters(u72:PlaceEffect(v87, workspace.Terrain, u72:GroundCFrame(u78, u80) * v87.CFrame));
            end;

            u72:SoundOr("UppercutLand", nil, u78);
        end);
    end);
end;

function v2.BrawlerUppercutImpact(p88, p89, p90, p91, p92) -- Line: 242
    -- upvalues: FX (copy), u61 (copy), GameSpeed (copy)
    local v93 = p88:BodyPart(p90);

    if not v93 then
        return;
    end;

    local v94 = p88:AttackDirection(p90, p89);
    local v95 = p88:FistPosition(p89, "Right Arm") or v93.Position;
    local CFrame_lookAt_ret = CFrame.lookAt(v95, v95 + (Vector3.new(0, 1, 0) + v94 * 0.35).Unit);
    local Uppercut = FX.Skills:FindFirstChild("Uppercut");

    if p91 then
        if Uppercut then
            Uppercut = Uppercut:FindFirstChild("Launch");
        end;
    else
        Uppercut = p91;
    end;

    if Uppercut then
        p88:TriggerEmitters(p88:PlaceEffect(Uppercut, workspace.Terrain, CFrame_lookAt_ret));
    end;

    local v96 = p91 and 0.1 or (p92 and 0.08 or 0.06);
    u61[p89] = GameSpeed.Impact(v96);

    if not p91 then
        p88:SoundOr("UppercutHit", "BrawlPunchHeavy", v93);
        p88:HitStop({ p89, p90 }, v96);
        p88:CameraShake(p92 and 0.36 or 0.28, 0.28);
        p88:FlashLight(v95, 11, 3, 0.28);

        return;
    end;

    p88:SoundOr("UppercutLaunch", "BrawlPunchHeavy", v93);
    p88:HitStop({ p89, p90 }, v96);
    p88:CameraShake(0.45, 0.4);
    p88:FlashLight(v95, 16, 4.5, 0.35);
    p88:ImpactFrame(FX.Combat.CritCorrection);
end;

function v2.BrawlerWindup(u97, u98, p99, p100, p101) -- Line: 270
    -- upvalues: FX (copy), GameSpeed (copy)
    local u102 = p100 or 0;
    local u103 = p101 or 0.6;
    local u104;

    if u98 then
        u104 = u98:FindFirstChild("HumanoidRootPart");
    else
        u104 = u98;
    end;

    local Haymaker = FX.Skills:FindFirstChild("Haymaker");

    if Haymaker then
        Haymaker = Haymaker:FindFirstChild("Coil");
    end;

    if not (u104 and Haymaker) then
        return;
    end;

    local v105 = { "Right Arm" };
    local u106 = 1 + 0.06 * u102;
    local math_max_ret = math.max(0.05, u103 - 0.6);

    if u102 > 0 then
        u97:PlaySound("BrawlKnuckleCrack", u104);
    end;

    for _, v in ipairs(v105) do
        local function fist() -- Line: 284
            -- upvalues: u97 (copy), u98 (copy), v (copy)
            return u97:FistPosition(u98, v);
        end;

        GameSpeed.Delay(0.05, function() -- Line: 287
            -- upvalues: u97 (copy), Haymaker (copy), fist (copy), u103 (ref), u106 (copy), u102 (ref)
            u97:FollowEffect(Haymaker, fist, math.max(0.1, u103 - 0.05), u106, 1, 1 + 0.3 * u102, {
                Only = {
                    Heat = true
                },
                Hold = math.max(0.1, u103 - 0.05 - 0.05)
            });
        end);
        GameSpeed.Delay(math_max_ret, function() -- Line: 290
            -- upvalues: u97 (copy), Haymaker (copy), fist (copy), u103 (ref), math_max_ret (copy), u106 (copy)
            u97:FollowEffect(Haymaker, fist, math.max(0.1, u103 - math_max_ret), u106, 1, 1, {
                Only = {
                    Glow = true
                }
            });
        end);
    end;

    GameSpeed.Delay(math.max(0, u103 - 0.11), function() -- Line: 294
        -- upvalues: u104 (copy), u97 (copy)
        if u104.Parent then
            u97:PlaySound("BrawlWhoosh", u104);
        end;
    end);
end;

function v2.BrawlerHeavyImpact(p107, p108, p109, p110, p111) -- Line: 301
    -- upvalues: FX (copy), CFrame_Angles_ret2 (copy)
    local v112 = p111 or 0;
    local v113 = FX.Skills:FindFirstChild(p110);

    if v113 then
        v113 = v113:FindFirstChild("Forge");
    end;

    if v113 then
        v113 = v113:FindFirstChild("Brawler" .. p110);
    end;

    local v114 = p107:BodyPart(p109);

    if not (v113 and v114) then
        return;
    end;

    local v115 = p107:AttackDirection(p109, p108);
    local v116 = 1 + 0.05 * v112;
    local Attachment = v113:FindFirstChild("Attachment");
    local v117 = Attachment and (Attachment.Position.Z * v116 or 0) or 0;
    p107:WarriorForgeEmit(v113, CFrame.lookAt(v114.Position, v114.Position + v115) * CFrame_Angles_ret2 * CFrame.new(0, 0, -v117), 4, v116);
    p107:PlaySound("BrawlPunchHeavy", v114);
    p107:HitStop({ p108, p109 }, 0.06 + 0.01 * v112);
    p107:CameraShake(0.32 * (1 + 0.15 * v112), 0.3);
    p107:FlashLight(v114.Position, 12 + v112, 3 + 0.4 * v112, 0.3);

    if v112 >= 3 then
        p107:ImpactFrame(FX.Combat.CritCorrection);
    end;
end;

function v2.BrawlerGroundPound(u118, p119, p120, p121, p122) -- Line: 321
    -- upvalues: FX (copy), GameSpeed (copy), CFrame_Angles_ret3 (copy)
    local GroundPound = FX.Skills:FindFirstChild("GroundPound");
    local v123;

    if p119 then
        v123 = p119:FindFirstChild("HumanoidRootPart");
    else
        v123 = p119;
    end;

    if not (GroundPound and v123) then
        return;
    end;

    local v124 = { p119 };

    for _, v in ipairs(p120 or {}) do
        table.insert(v124, v);
    end;

    local u125 = u118:GroundCFrame(v123, v124);

    if p122 then
        u125 = CFrame.new(p122.X, u125.Position.Y, p122.Z) * u125.Rotation or u125;
    end;

    local u126 = GroundPound:FindFirstChild("Forge") and GroundPound.Forge:FindFirstChild("BrawlerSlam");
    GameSpeed.Delay(0, function() -- Line: 334
        -- upvalues: u126 (copy), u118 (copy), u125 (copy), CFrame_Angles_ret3 (ref)
        if u126 then
            u118:WarriorForgeEmit(u126, u125 * CFrame_Angles_ret3, 5);
        end;

        u118:CameraShake(0.45, 0.35);
    end);
    GameSpeed.Delay(0.05, function() -- Line: 334
        -- upvalues: u126 (copy), u118 (copy), u125 (copy), CFrame_Angles_ret3 (ref)
        if u126 then
            u118:WarriorForgeEmit(u126, u125 * CFrame_Angles_ret3, 5);
        end;

        u118:CameraShake(0.45, 0.35);
    end);
    u118:PlaySound("BrawlGroundPound", v123);
    u118:FlashLight(u125.Position + Vector3.new(0, 1, 0), 16, 3, 0.35);
end;

function v2.BrawlerLimitbreak(u127, u128, p129, p130) -- Line: 345
    -- upvalues: FX (copy), GameSpeed (copy)
    local v131 = p129 or 0.75;
    local u132 = p130 or {};
    local Limitbreaker = FX.Skills:FindFirstChild("Limitbreaker");
    local u133;

    if u128 then
        u133 = u128:FindFirstChild("HumanoidRootPart");
    else
        u133 = u128;
    end;

    if not (Limitbreaker and u133) then
        return;
    end;

    local u134 = { u128 };

    local function bodyPosition() -- Line: 352
        -- upvalues: u127 (copy), u128 (copy)
        local v135 = u127:BodyPart(u128);

        if v135 then
            v135 = v135.Position;
        end;

        return v135;
    end;

    local function charge(p136, p137, p138) -- Line: 356
        -- upvalues: GameSpeed (ref), u127 (copy)
        local v139 = p136:Clone();
        local v140 = 0;

        for _, descendant in ipairs(v139:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local v141 = descendant.Lifetime.Max + (descendant:GetAttribute("EmitDelay") or 0);
                v140 = math.max(v140, v141);

                if descendant:GetAttribute("EmitDuration") then
                    descendant:SetAttribute("EmitDuration", p138);
                end;
            end;
        end;

        local v142 = v139:GetAttribute("Lifetime") or 2;
        local v143 = GameSpeed.Time(p138) + v140 + 0.3;
        v139:SetAttribute("Lifetime", (math.max(v142, v143)));
        u127:TriggerEmitters(u127:PlaceEffect(v139, workspace.Terrain, p137));
        v139:Destroy();
    end;

    local math_max_ret = math.max(0.1, v131 - 0.05);
    local Gather = Limitbreaker:FindFirstChild("Gather");

    if Gather then
        local CFrame_new = CFrame.new;
        local v144 = u127:BodyPart(u128);

        if v144 then
            v144 = v144.Position;
        end;

        charge(Gather, CFrame_new(v144 or u133.Position), math_max_ret);
    end;

    local Draw = Limitbreaker:FindFirstChild("Draw");

    if Draw then
        local math_min_ret = math.min(math_max_ret, 0.75);
        GameSpeed.Delay(v131 - math_min_ret, function() -- Line: 379
            -- upvalues: u133 (copy), charge (copy), Draw (copy), u127 (copy), u134 (copy), math_min_ret (copy)
            if u133.Parent then
                charge(Draw, u127:GroundCFrame(u133, u134) * Draw.CFrame, (math.max(0.1, math_min_ret - 0.05)));
            end;
        end);
    end;

    for _, v in ipairs(u132.Clench or {}) do
        GameSpeed.Delay(v, function() -- Line: 386
            -- upvalues: u128 (copy), u127 (copy), FX (ref)
            local v145 = u128:FindFirstChild("Right Arm");

            if v145 then
                v145 = u127:PlaySkillSound(FX.Sounds:FindFirstChild("BrawlPunchLight"), v145);
            end;

            if v145 then
                v145.Volume = v145.Volume * 0.75;
            end;
        end);
    end;

    if u132.Swing then
        GameSpeed.Delay(u132.Swing, function() -- Line: 395
            -- upvalues: u128 (copy), u127 (copy)
            local v146 = u128:FindFirstChild("Left Arm");

            if v146 then
                u127:PlaySound("BrawlWhoosh", v146);
            end;
        end);
    end;

    u127:PlaySoundOnBeat("LimitSurge", u133, v131);
    GameSpeed.Delay(v131, function() -- Line: 403
        -- upvalues: u133 (copy), Limitbreaker (copy), u127 (copy), u134 (copy), u132 (ref), u128 (copy)
        if not u133.Parent then
            return;
        end;

        local Release = Limitbreaker:FindFirstChild("Release");

        if Release then
            local v147 = u127:GroundCFrame(u133, u134);
            local v148 = u132.Foot and u128:FindFirstChild(u132.Foot);

            if v148 and v148:IsA("BasePart") then
                local Position = (v148.CFrame * CFrame.new(0, -v148.Size.Y / 2, 0)).Position;
                local Vector3_new_ret = Vector3.new(Position.X, v147.Position.Y, Position.Z);
                v147 = CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v147.LookVector);
            end;

            u127:TriggerEmitters(u127:PlaceEffect(Release, workspace.Terrain, v147 * Release.CFrame));
        end;

        local v149 = u127:BodyPart(u128);

        if v149 then
            v149 = v149.Position;
        end;

        local v150 = v149 or u133.Position;
        local Burst = Limitbreaker:FindFirstChild("Burst");

        if Burst then
            u127:TriggerEmitters(u127:PlaceEffect(Burst, workspace.Terrain, CFrame.new(v150)));
        end;

        u127:PlaySound("LimitBurst", u133);
        u127:CameraShake(Release and (Release:GetAttribute("Shake") or 0.5) or 0.5, Release and Release:GetAttribute("ShakeDuration") or 0.4);
        u127:FlashLight(v150 + Vector3.new(0, 1, 0), 20, 5, 0.5);
    end);
end;

function v2.LimitlessAura(u151, u152) -- Line: 427
    -- upvalues: FX (copy), setEmitters (copy), Color3_fromRGB_ret5 (copy), GameSpeed (copy), RunService (copy)
    u151.LimitlessAuras = u151.LimitlessAuras or {};

    if u151.LimitlessAuras[u152] then
        return;
    end;

    local Limitbreaker = FX.Skills:FindFirstChild("Limitbreaker");

    if Limitbreaker then
        Limitbreaker = Limitbreaker:FindFirstChild("Aura");
    end;

    local v153 = u151:BodyPart(u152);

    if not (Limitbreaker and v153) then
        return;
    end;

    local u154 = {
        Fists = {}
    };
    u151.LimitlessAuras[u152] = u154;
    local u155 = Limitbreaker:Clone();
    u155.Parent = v153;
    setEmitters(u155, true);
    local Limitbreaker2 = FX.Skills:FindFirstChild("Limitbreaker");

    if Limitbreaker2 then
        Limitbreaker2 = Limitbreaker2:FindFirstChild("Fist");
    end;

    if Limitbreaker2 then
        for _, v in ipairs({ "Right Arm", "Left Arm" }) do
            local v156 = Limitbreaker2:Clone();
            v156.Parent = workspace.Terrain;
            setEmitters(v156, true);
            u154.Fists[v] = v156;
        end;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3_fromRGB_ret5;
    Highlight.FillTransparency = 0.9;
    Highlight.OutlineColor = Color3_fromRGB_ret5;
    Highlight.OutlineTransparency = 0.35;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = u152;
    Highlight.Parent = u152;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret5;
    PointLight.Range = 10;
    PointLight.Brightness = 0.8;
    PointLight.Shadows = false;
    PointLight.Parent = v153;
    local u157 = GameSpeed.Clock();
    local u158 = false;
    local u159 = nil;
    u159 = RunService.Heartbeat:Connect(function() -- Line: 464
        -- upvalues: u152 (copy), u158 (ref), u154 (copy), u151 (copy), PointLight (copy), Highlight (copy), GameSpeed (ref), u157 (copy), u159 (ref), setEmitters (ref), u155 (copy)
        local v160 = u152.Parent and u152:GetAttribute("Limitless") and true or false;

        if v160 then
            u158 = true;
        end;

        for i, v in pairs(u154.Fists) do
            local v161 = u151:FistPosition(u152, i);

            if v161 then
                v.WorldCFrame = CFrame.new(v161);
            end;
        end;

        local v162 = os.clock() * 5;
        local v163 = math.sin(v162) * 0.5 + 0.5;
        PointLight.Brightness = v163 * 0.5 + 0.6;
        Highlight.OutlineTransparency = v163 * 0.25 + 0.25;

        if not (u152.Parent and (v160 or not u158 and GameSpeed.Clock() - u157 <= 2)) then
            u159:Disconnect();
            setEmitters(u155, false);
            game.Debris:AddItem(u155, 1.5);

            for _, v in pairs(u154.Fists) do
                setEmitters(v, false);
                game.Debris:AddItem(v, 1.5);
            end;

            Highlight:Destroy();
            PointLight:Destroy();
            u151.LimitlessAuras[u152] = nil;
        end;
    end);
end;

function v2.BrawlerCrash(p164, p165, p166) -- Line: 493
    -- upvalues: FX (copy)
    local Limitbreaker = FX.Skills:FindFirstChild("Limitbreaker");

    if Limitbreaker then
        Limitbreaker = Limitbreaker:FindFirstChild("Crash");
    end;

    local v167 = p164:BodyPart(p165);

    if not v167 then
        return;
    end;

    if Limitbreaker then
        p164:TriggerEmitters(p164:PlaceEffect(Limitbreaker, workspace.Terrain, CFrame.new(v167.Position)));
    end;

    p164:PlaySound("LimitCrash", v167);
end;

function v2.BrawlerCounter(u168, u169, u170, p171) -- Line: 503
    -- upvalues: GameSpeed (copy), FX (copy)
    local v172 = p171 or 0.22;
    GameSpeed.Delay(math.max(0, v172 - 0.1), function() -- Line: 505
        -- upvalues: u169 (copy), u168 (copy)
        local v173 = u169 and u169:FindFirstChild("Right Arm");

        if v173 then
            u168:PlaySound("BrawlWhoosh", v173);
        end;
    end);
    GameSpeed.Delay(math.max(0, v172 - 0.05), function() -- Line: 511
        -- upvalues: u168 (copy), u169 (copy), u170 (copy)
        u168:PunchStreak(u169, u170, "Right Arm");
    end);
    GameSpeed.Delay(v172, function() -- Line: 514
        -- upvalues: u168 (copy), u170 (copy), FX (ref), u169 (copy)
        local v174 = u168:BodyPart(u170);
        local SlipCounter = FX.Skills:FindFirstChild("SlipCounter");

        if SlipCounter then
            SlipCounter = SlipCounter:FindFirstChild("Counter");
        end;

        if not v174 then
            return;
        end;

        if SlipCounter then
            local v175 = u168:AttackDirection(u170, u169);
            u168:TriggerEmitters(u168:PlaceEffect(SlipCounter, workspace.Terrain, CFrame.lookAt(v174.Position, v174.Position + v175)));
            u168:CameraShake(SlipCounter:GetAttribute("Shake") or 0.3, SlipCounter:GetAttribute("ShakeDuration") or 0.25);
        end;

        u168:PlaySound("BrawlPunchHeavy", v174);
        u168:HitStop({ u169, u170 }, 0.08);
    end);
end;

function v2.SlipEffect(u176, u177, p178) -- Line: 528
    -- upvalues: FX (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), GameSpeed (copy)
    local v179 = u176:BodyPart(u177);
    local v180;

    if u177 then
        v180 = u177:FindFirstChild("HumanoidRootPart");
    else
        v180 = u177;
    end;

    if not (v179 and v180) then
        return;
    end;

    local Combat = FX.Combat;
    local v181 = u176:AttackDirection(u177, p178);
    local v182 = u176:PlaceEffect(Combat.Dodge, workspace.Terrain, CFrame.new(v179.Position));

    for _, child in ipairs(v182:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Color = ColorSequence.new(Color3_fromRGB_ret4);
        end;
    end;

    u176:AimEffect(v182, v179.Position, v181);
    u176:TriggerEmitters(v182);
    u176:TriggerEmitters(u176:PlaceEffect(Combat.DodgeDust, workspace.Terrain, CFrame.new(v180.Position) * Combat.DodgeDust.CFrame));
    u176:PlaySound("BrawlSlip", v179);
    u176:Afterimage(u177, Color3_fromRGB_ret3);
    GameSpeed.Delay(0.07, function() -- Line: 545
        -- upvalues: u177 (copy), u176 (copy), Color3_fromRGB_ret3 (ref)
        if u177.Parent then
            u176:Afterimage(u177, Color3_fromRGB_ret3);
        end;
    end);
end;

function v2.MomentumAura(u183, u184) -- Line: 552
    -- upvalues: FX (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), RunService (copy), setEmitters (copy)
    u183.MomentumAuras = u183.MomentumAuras or {};

    if u183.MomentumAuras[u184] then
        return;
    end;

    local Momentum = FX.Skills:FindFirstChild("Momentum");

    if Momentum then
        Momentum = Momentum:FindFirstChild("Aura");
    end;

    local Momentum2 = FX.Skills:FindFirstChild("Momentum");

    if Momentum2 then
        Momentum2 = Momentum2:FindFirstChild("Body");
    end;

    local v185 = u183:BodyPart(u184);

    if not (Momentum and v185) then
        return;
    end;

    local u186 = {
        Fists = {}
    };
    u183.MomentumAuras[u184] = u186;

    for _, v in ipairs({ "Right Arm", "Left Arm" }) do
        local v187 = Momentum:Clone();
        v187.Parent = workspace.Terrain;
        u186.Fists[v] = v187;
    end;

    if Momentum2 then
        Momentum2 = Momentum2:Clone();
    end;

    if Momentum2 then
        Momentum2.Parent = v185;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 8;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = v185;
    local u188 = GameSpeed.Clock();
    local u189 = false;
    local u190 = nil;
    u190 = RunService.Heartbeat:Connect(function() -- Line: 579
        -- upvalues: u184 (copy), u189 (ref), u186 (copy), u183 (copy), Momentum2 (copy), PointLight (copy), GameSpeed (ref), u188 (copy), u190 (ref), setEmitters (ref)
        local v191 = u184.Parent and (u184:GetAttribute("Momentum") or 0) or 0;

        if v191 > 0 then
            u189 = true;
        end;

        for i, v in pairs(u186.Fists) do
            local v192 = u183:FistPosition(u184, i);

            if v192 then
                v.WorldCFrame = CFrame.new(v192);
            end;

            for _, child in ipairs(v:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    local v193;

                    if child.Name == "Heat" then
                        v193 = v191 > 0 and (4 + 3 * v191 or 0) or 0;
                    else
                        v193 = v191 >= 4 and (2 * (v191 - 3) or 0) or 0;
                    end;

                    child.Rate = v193;
                    child.Enabled = v193 > 0;
                end;
            end;
        end;

        if Momentum2 then
            for _, child in ipairs(Momentum2:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    local v194 = v191 >= 5 and (3 + 2 * (v191 - 4) or 0) or 0;
                    child.Rate = v194;
                    child.Enabled = v194 > 0;
                end;
            end;
        end;

        PointLight.Brightness = 0.12 * v191;

        if not (u184.Parent and (v191 ~= 0 or not u189 and GameSpeed.Clock() - u188 <= 2)) then
            u190:Disconnect();

            for _, v in pairs(u186.Fists) do
                setEmitters(v, false);
                game.Debris:AddItem(v, 1.5);
            end;

            if Momentum2 then
                setEmitters(Momentum2, false);
                game.Debris:AddItem(Momentum2, 1.5);
            end;

            PointLight:Destroy();
            u183.MomentumAuras[u184] = nil;
        end;
    end);
end;

function v2.MomentumGain(p195, p196, p197, p198) -- Line: 623
    -- upvalues: FX (copy), scaleEffect (copy)
    local v199 = p198 or 1;
    p195:MomentumAura(p196);
    local Momentum = FX.Skills:FindFirstChild("Momentum");

    if Momentum then
        Momentum = Momentum:FindFirstChild("Gain");
    end;

    local v200 = p195:BodyPart(p196);

    if not v200 then
        return;
    end;

    if Momentum then
        p195:TriggerEmitters((scaleEffect(p195:PlaceEffect(Momentum, workspace.Terrain, CFrame.new(v200.Position)), 1, v199)));
    end;

    p195:PlaySound("BrawlMomentum", v200);
end;

function v2.MomentumSpend(p201, p202, p203) -- Line: 635
    -- upvalues: FX (copy), scaleEffect (copy)
    local v204 = p203 or 0;
    local Momentum = FX.Skills:FindFirstChild("Momentum");

    if Momentum then
        Momentum = Momentum:FindFirstChild("Spend");
    end;

    local v205 = p201:FistPosition(p202, "Right Arm");

    if Momentum and (v205 and v204 > 0) then
        p201:TriggerEmitters((scaleEffect(p201:PlaceEffect(Momentum, workspace.Terrain, CFrame.new(v205)), 1 + 0.12 * v204, 0.6 + 0.2 * v204)));
    end;

    if v204 > 0 then
        p201:PlaySound("MomentumSpend", p201:BodyPart(p202));
    end;
end;

function v2.MomentumFade(p206, p207, p208) -- Line: 647
    -- upvalues: FX (copy), scaleEffect (copy)
    local v209 = p208 or 0;
    local Momentum = FX.Skills:FindFirstChild("Momentum");

    if Momentum then
        Momentum = Momentum:FindFirstChild("Fade");
    end;

    local v210 = p206:BodyPart(p207);

    if Momentum and (v210 and v209 > 0) then
        p206:TriggerEmitters((scaleEffect(p206:PlaceEffect(Momentum, workspace.Terrain, CFrame.new(v210.Position)), 1, 0.6 + 0.2 * v209)));
        p206:PlaySound("MomentumFade", v210);
    end;
end;

function v2.CounteringAura(u211, u212) -- Line: 657
    -- upvalues: FX (copy), Color3_fromRGB_ret2 (copy), setEmitters (copy), GameSpeed (copy), RunService (copy)
    u211.CounterAuras = u211.CounterAuras or {};

    if u211.CounterAuras[u212] then
        return;
    end;

    local SlipCounter = FX.Skills:FindFirstChild("SlipCounter");

    if SlipCounter then
        SlipCounter = SlipCounter:FindFirstChild("Aura");
    end;

    if not SlipCounter then
        return;
    end;

    local u213 = {
        Fists = {}
    };
    u211.CounterAuras[u212] = u213;
    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3_fromRGB_ret2;
    Highlight.FillTransparency = 0.9;
    Highlight.OutlineColor = Color3_fromRGB_ret2;
    Highlight.OutlineTransparency = 0.45;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = u212;
    Highlight.Parent = u212;

    for _, v in ipairs({ "Right Arm", "Left Arm" }) do
        local v214 = SlipCounter:Clone();
        v214.Parent = workspace.Terrain;
        setEmitters(v214, true);
        u213.Fists[v] = v214;
    end;

    local u215 = GameSpeed.Clock();
    local u216 = false;
    local u217 = nil;
    u217 = RunService.Heartbeat:Connect(function() -- Line: 681
        -- upvalues: u212 (copy), u216 (ref), u213 (copy), u211 (copy), GameSpeed (ref), u215 (copy), u217 (ref), setEmitters (ref), Highlight (copy)
        local v218 = u212.Parent and u212:GetAttribute("Countering") and true or false;

        if v218 then
            u216 = true;
        end;

        for i, v in pairs(u213.Fists) do
            local v219 = u211:FistPosition(u212, i);

            if v219 then
                v.WorldCFrame = CFrame.new(v219);
            end;
        end;

        if not (u212.Parent and (v218 or not u216 and GameSpeed.Clock() - u215 <= 2)) then
            u217:Disconnect();

            for _, v in pairs(u213.Fists) do
                setEmitters(v, false);
                game.Debris:AddItem(v, 1);
            end;

            Highlight:Destroy();
            u211.CounterAuras[u212] = nil;
        end;
    end);
end;

function v2.DazedAura(u220, u221) -- Line: 704
    -- upvalues: FX (copy), scaleEffect (copy), setEmitters (copy), GameSpeed (copy), RunService (copy), tilted (copy)
    u220.DazedAuras = u220.DazedAuras or {};

    if u220.DazedAuras[u221] or not u221 then
        return;
    end;

    local Dazed = FX.Skills:FindFirstChild("Dazed");

    if Dazed then
        Dazed = Dazed:FindFirstChild("Halo");
    end;

    local Dazed2 = FX.Skills:FindFirstChild("Dazed");

    if Dazed2 then
        Dazed2 = Dazed2:FindFirstChild("Applied");
    end;

    if not Dazed then
        return;
    end;

    local _, v222 = u221:GetBoundingBox();
    local v223 = math.max(v222.X, v222.Z) / 4;
    local math_clamp_ret = math.clamp(v223, 1, 2.5);

    if Dazed2 then
        u220:TriggerEmitters((scaleEffect(u220:PlaceEffect(Dazed2, workspace.Terrain, CFrame.new(u220:HeadTop(u221))), math_clamp_ret, 1)));
    end;

    u220:PlaySound("DazedRing", u221:FindFirstChild("Head") or u220:BodyPart(u221));
    local u224 = scaleEffect(Dazed:Clone(), math_clamp_ret, 1);
    u224.Parent = workspace.Terrain;
    setEmitters(u224, true);
    u220.DazedAuras[u221] = u224;
    local u225 = GameSpeed.Clock();
    local u226 = false;
    local u227 = nil;
    u227 = RunService.Heartbeat:Connect(function() -- Line: 723
        -- upvalues: u221 (copy), u226 (ref), u224 (copy), tilted (ref), u220 (copy), GameSpeed (ref), u225 (copy), u227 (ref), setEmitters (ref)
        local v228 = u221.Parent and u221:GetAttribute("Dazed") and true or false;

        if v228 then
            u226 = true;
        end;

        if u221.Parent then
            u224.WorldCFrame = tilted(u220:HeadTop(u221), workspace.CurrentCamera.CFrame.Position, 0.55);
        end;

        if not (u221.Parent and (v228 or not u226 and GameSpeed.Clock() - u225 <= 2)) then
            u227:Disconnect();
            setEmitters(u224, false);
            game.Debris:AddItem(u224, 1.2);
            u220.DazedAuras[u221] = nil;
        end;
    end);
end;

function v2.BrawlerStatus(p229, p230, p231) -- Line: 740
    if p231 == "Dazed" then
        p229:DazedAura(p230);

        return;
    end;

    if p231 == "Countering" then
        p229:CounteringAura(p230);

        return;
    end;

    if p231 == "Momentum" then
        p229:MomentumAura(p230);

        return;
    end;

    if p231 == "Limitless" then
        p229:LimitlessAura(p230);
    end;
end;

return v2;
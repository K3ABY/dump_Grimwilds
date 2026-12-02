-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local Color3_fromRGB_ret = Color3.fromRGB(255, 226, 110);
local Color3_fromRGB_ret2 = Color3.fromRGB(118, 116, 112);
local Color3_fromRGB_ret3 = Color3.fromRGB(196, 158, 72);
local Color3_fromRGB_ret4 = Color3.fromRGB(150, 128, 98);
local v1 = {};

local function holder() -- Line: 12
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function partOf(p2, p3) -- Line: 16
    if p2 then
        p2 = p2:FindFirstChild(p3);
    end;

    if not (p2 and (p2:IsA("BasePart") and p2)) then
        p2 = nil;
    end;

    return p2;
end;

local function root(p4) -- Line: 21
    local v5;

    if p4 then
        v5 = p4:FindFirstChild("HumanoidRootPart");
    else
        v5 = p4;
    end;

    if not (v5 and (v5:IsA("BasePart") and v5)) then
        v5 = nil;
    end;

    if v5 then
        p4 = v5;
    else
        if p4 then
            p4 = p4:FindFirstChild("Torso");
        end;

        if not (p4 and (p4:IsA("BasePart") and p4)) then
            p4 = nil;
        end;
    end;

    return p4;
end;

local function later(p6, p7) -- Line: 25
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(p6, p7);
end;

local function sound(u8, u9, u10, p11) -- Line: 29
    -- upvalues: GameSpeed (copy)
    if not u10 then
        return;
    end;

    if p11 and p11 > 0 then
        GameSpeed.Delay(p11, function() -- Line: 32
            -- upvalues: u10 (copy), u8 (copy), u9 (copy)
            if u10.Parent then
                u8:PlaySound(u9, u10);
            end;
        end);

        return;
    end;

    u8:PlaySound(u9, u10);
end;

local function block(p12, p13, p14, p15, p16) -- Line: 42
    local Part = Instance.new("Part");
    Part.Name = p12;
    Part.Size = p13;
    Part.Color = p14;
    Part.Material = p15 or Enum.Material.Metal;

    if p16 then
        Part.Shape = p16;
    end;

    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;

    return Part;
end;

local function burst(p17, p18, p19, p20, p21) -- Line: 59
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p17;
    Attachment.Parent = workspace.Terrain;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Color = ColorSequence.new(p18);
    ParticleEmitter.LightEmission = 0.2;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p20), NumberSequenceKeypoint.new(1, p20 * 2.4) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(0.3, 0.55);
    ParticleEmitter.Speed = NumberRange.new(p21 * 0.6, p21);
    ParticleEmitter.SpreadAngle = Vector2.new(70, 70);
    ParticleEmitter.Drag = 5;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter:Emit(p19);
    game.Debris:AddItem(Attachment, 1.2);
end;

local function stars(u22, u23) -- Line: 78
    -- upvalues: Color3_fromRGB_ret (copy), RunService (copy)
    if u22 then
        u22 = u22:FindFirstChild("Head");
    end;

    if not (u22 and (u22:IsA("BasePart") and u22)) then
        u22 = nil;
    end;

    if not u22 then
        return;
    end;

    local Model = Instance.new("Model");
    Model.Name = "GobStars";
    local u24 = {};

    for i = 1, 5 do
        local Neon = Enum.Material.Neon;
        local Part = Instance.new("Part");
        Part.Name = "Star";
        Part.Size = Vector3.new(0.22, 0.22, 0.22);
        Part.Color = Color3_fromRGB_ret;
        Part.Material = Neon or Enum.Material.Metal;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = Model;
        u24[i] = Part;
        local _ = i;
    end;

    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local os_clock_ret = os.clock();
    local u25 = nil;
    u25 = RunService.Heartbeat:Connect(function() -- Line: 92
        -- upvalues: os_clock_ret (copy), u23 (copy), u22 (copy), u25 (ref), Model (copy), u24 (copy)
        local v26 = os.clock() - os_clock_ret;

        if u23 < v26 or not u22.Parent then
            u25:Disconnect();
            Model:Destroy();

            return;
        end;

        local v27 = u22.Position + Vector3.new(0, u22.Size.Y * 0.75, 0);
        local v28 = u22.Size.X * 0.75;

        for i, v in ipairs(u24) do
            local v29 = v26 * 5 + i * 3.141592653589793 * 2 / #u24;
            local CFrame_new = CFrame.new;
            local v30 = math.cos(v29) * v28;
            local v31 = math.sin(v29 * 2) * 0.08;
            local v32 = math.sin(v29) * v28;
            v.CFrame = CFrame_new(v27 + Vector3.new(v30, v31, v32)) * CFrame.Angles(v26 * 6, v26 * 4, 0);
            v.Transparency = math.max(0, (v26 - u23 + 0.3) / 0.3);
        end;
    end);
end;

local function makeJunk(p33) -- Line: 109
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
    local Model = Instance.new("Model");
    Model.Name = "GobJunk";
    local v34;

    if p33 == "Bell" then
        local Metal = Enum.Material.Metal;
        local Cylinder = Enum.PartType.Cylinder;
        v34 = Instance.new("Part");
        v34.Name = "Main";
        v34.Size = Vector3.new(0.7, 0.6, 0.7);
        v34.Color = Color3_fromRGB_ret3;
        v34.Material = Metal or Enum.Material.Metal;

        if Cylinder then
            v34.Shape = Cylinder;
        end;

        v34.Anchored = true;
        v34.CanCollide = false;
        v34.CanQuery = false;
        v34.CanTouch = false;
        v34.CastShadow = false;
        v34.Parent = Model;
        local Metal2 = Enum.Material.Metal;
        local Ball = Enum.PartType.Ball;
        local Part = Instance.new("Part");
        Part.Name = "Clapper";
        Part.Size = Vector3.new(0.22, 0.22, 0.22);
        Part.Color = Color3_fromRGB_ret2;
        Part.Material = Metal2 or Enum.Material.Metal;

        if Ball then
            Part.Shape = Ball;
        end;

        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = Model;
    elseif p33 == "Fork" then
        v34 = Instance.new("Part");
        v34.Name = "Main";
        v34.Size = Vector3.new(0.1, 0.06, 1);
        v34.Color = Color3_fromRGB_ret2;
        v34.Material = Enum.Material.Metal;
        v34.Anchored = true;
        v34.CanCollide = false;
        v34.CanQuery = false;
        v34.CanTouch = false;
        v34.CastShadow = false;
        v34.Parent = Model;

        for i = -1, 1 do
            local Part = Instance.new("Part");
            Part.Name = "Tine";
            Part.Size = Vector3.new(0.05, 0.05, 0.35);
            Part.Color = Color3_fromRGB_ret2;
            Part.Material = Enum.Material.Metal;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part:SetAttribute("Offset", i);
            Part.Parent = Model;
            local _ = i;
        end;
    else
        v34 = Instance.new("Part");
        v34.Name = "Main";
        v34.Size = Vector3.new(0.1, 0.06, 1);
        v34.Color = Color3_fromRGB_ret2;
        v34.Material = Enum.Material.Metal;
        v34.Anchored = true;
        v34.CanCollide = false;
        v34.CanQuery = false;
        v34.CanTouch = false;
        v34.CastShadow = false;
        v34.Parent = Model;
        local Metal = Enum.Material.Metal;
        local Ball = Enum.PartType.Ball;
        local Part = Instance.new("Part");
        Part.Name = "Bowl";
        Part.Size = Vector3.new(0.3, 0.08, 0.38);
        Part.Color = Color3_fromRGB_ret2;
        Part.Material = Metal or Enum.Material.Metal;

        if Ball then
            Part.Shape = Ball;
        end;

        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = Model;
    end;

    Model.PrimaryPart = v34;

    return Model;
end;

local function placeJunk(p35, p36, p37) -- Line: 136
    local PrimaryPart = p35.PrimaryPart;
    PrimaryPart.CFrame = p36;

    for _, child in ipairs(p35:GetChildren()) do
        if child ~= PrimaryPart and child:IsA("BasePart") then
            if child.Name == "Tine" then
                child.CFrame = p36 * CFrame.new((child:GetAttribute("Offset") or 0) * 0.07, 0, -0.65);
            elseif child.Name == "Bowl" then
                child.CFrame = p36 * CFrame.new(0, 0, -0.62);
            elseif child.Name == "Clapper" then
                child.CFrame = p36 * CFrame.new(0.3, 0, 0);
            end;
        end;
    end;
end;

local function flyJunk(u38, p39, u40, u41, u42) -- Line: 152
    -- upvalues: makeJunk (copy), placeJunk (copy), burst (copy), Color3_fromRGB_ret4 (copy), RunService (copy), GameSpeed (copy), stars (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), TweenService (copy)
    local v43;

    if p39 then
        v43 = p39:FindFirstChild("PotGob_Pan_Iron");
    else
        v43 = p39;
    end;

    if not (v43 and (v43:IsA("BasePart") and v43)) then
        v43 = nil;
    end;

    if v43 then
        p39 = v43;
    else
        local v44;

        if p39 then
            v44 = p39:FindFirstChild("RightGrip");
        else
            v44 = p39;
        end;

        if not (v44 and (v44:IsA("BasePart") and v44)) then
            v44 = nil;
        end;

        if v44 then
            p39 = v44;
        else
            local v45;

            if p39 then
                v45 = p39:FindFirstChild("HumanoidRootPart");
            else
                v45 = p39;
            end;

            if not (v45 and (v45:IsA("BasePart") and v45)) then
                v45 = nil;
            end;

            if v45 then
                p39 = v45;
            else
                if p39 then
                    p39 = p39:FindFirstChild("Torso");
                end;

                if not (p39 and (p39:IsA("BasePart") and p39)) then
                    p39 = nil;
                end;
            end;
        end;
    end;

    local u46;

    if u40 then
        u46 = u40:FindFirstChild("Torso");
    else
        u46 = u40;
    end;

    if not (u46 and (u46:IsA("BasePart") and u46)) then
        u46 = nil;
    end;

    if not u46 then
        if u40 then
            u46 = u40:FindFirstChild("HumanoidRootPart");
        else
            u46 = u40;
        end;

        if not (u46 and (u46:IsA("BasePart") and u46)) then
            u46 = nil;
        end;

        if not u46 then
            if u40 then
                u46 = u40:FindFirstChild("Torso");
            else
                u46 = u40;
            end;

            if not (u46 and (u46:IsA("BasePart") and u46)) then
                u46 = nil;
            end;
        end;
    end;

    if not (p39 and u46) then
        return;
    end;

    local Position = p39.Position;
    local u47 = makeJunk(u41);
    placeJunk(u47, CFrame.new(Position), u41);
    u47.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    burst(Position, Color3_fromRGB_ret4, 6, 0.3, 4);
    local u48 = 0;
    local u49 = nil;
    u49 = RunService.Heartbeat:Connect(function(p50) -- Line: 163
        -- upvalues: u48 (ref), GameSpeed (ref), u42 (copy), u46 (copy), Position (copy), placeJunk (ref), u47 (copy), u41 (copy), u49 (ref), u38 (copy), stars (ref), u40 (copy), burst (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref), TweenService (ref)
        u48 = u48 + p50 * GameSpeed.Get();
        local v51 = u48 / math.max(u42, 0.05);
        local math_min_ret = math.min(1, v51);
        local v52 = u46.Parent and u46.Position or Position;
        local v53 = Position:Lerp(v52, math_min_ret);
        local v54 = math.sin(math_min_ret * 3.141592653589793) * 2.2;
        local v55 = v53 + Vector3.new(0, v54, 0);
        placeJunk(u47, CFrame.new(v55) * CFrame.Angles(math_min_ret * 14, math_min_ret * 9, math_min_ret * 5), u41);

        if math_min_ret >= 1 then
            u49:Disconnect();

            if u41 == "Bell" then
                u38:PlaySound("DazedRing", u46);
                stars(u40, 1.1);
            else
                u38:PlaySound("BluntThud", u46);
            end;

            burst(v52, u41 == "Bell" and Color3_fromRGB_ret3 or Color3_fromRGB_ret2, 8, 0.18, 7);

            for _, child in ipairs(u47:GetChildren()) do
                if child:IsA("BasePart") then
                    TweenService:Create(child, TweenInfo.new(0.25), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            game.Debris:AddItem(u47, 0.3);
        end;
    end);
    task.delay(5, function() -- Line: 186
        -- upvalues: u49 (ref), u47 (copy)
        if u49.Connected then
            u49:Disconnect();
            u47:Destroy();
        end;
    end);
end;

v1.SkillHooks = {
    SnatchGobSnipAndRun = function(u56, u57) -- Line: 195, Name: SnatchGobSnipAndRun
        -- upvalues: GameSpeed (copy)
        local v58;

        if u57 then
            v58 = u57:FindFirstChild("HumanoidRootPart");
        else
            v58 = u57;
        end;

        if not (v58 and (v58:IsA("BasePart") and v58)) then
            v58 = nil;
        end;

        if v58 then
            u57 = v58;
        else
            if u57 then
                u57 = u57:FindFirstChild("Torso");
            end;

            if not (u57 and (u57:IsA("BasePart") and u57)) then
                u57 = nil;
            end;
        end;

        if u57 then
            local u59 = "DaggerSwing";
            GameSpeed.Delay(0.2, function() -- Line: 32
                -- upvalues: u57 (copy), u56 (copy), u59 (copy)
                if u57.Parent then
                    u56:PlaySound(u59, u57);
                end;
            end);
        end;

        if not u57 then
            return;
        end;

        local u60 = "Dodge";
        GameSpeed.Delay(0.7333333333333333, function() -- Line: 32
            -- upvalues: u57 (copy), u56 (copy), u60 (copy)
            if u57.Parent then
                u56:PlaySound(u60, u57);
            end;
        end);
    end,

    SnatchGobPickpocket = function(u61, u62) -- Line: 200, Name: SnatchGobPickpocket
        -- upvalues: GameSpeed (copy)
        local v63;

        if u62 then
            v63 = u62:FindFirstChild("HumanoidRootPart");
        else
            v63 = u62;
        end;

        if not (v63 and (v63:IsA("BasePart") and v63)) then
            v63 = nil;
        end;

        if v63 then
            u62 = v63;
        else
            if u62 then
                u62 = u62:FindFirstChild("Torso");
            end;

            if not (u62 and (u62:IsA("BasePart") and u62)) then
                u62 = nil;
            end;
        end;

        if not u62 then
            return;
        end;

        local u64 = "DaggerSwing";
        GameSpeed.Delay(0.16666666666666666, function() -- Line: 32
            -- upvalues: u62 (copy), u61 (copy), u64 (copy)
            if u62.Parent then
                u61:PlaySound(u64, u62);
            end;
        end);
    end,

    SnatchGobDuck = function(u65, u66, p67, p68) -- Line: 203, Name: SnatchGobDuck
        -- upvalues: GameSpeed (copy), burst (copy), Color3_fromRGB_ret4 (copy)
        local v69;

        if u66 then
            v69 = u66:FindFirstChild("HumanoidRootPart");
        else
            v69 = u66;
        end;

        if not (v69 and (v69:IsA("BasePart") and v69)) then
            v69 = nil;
        end;

        if v69 then
            u66 = v69;
        else
            if u66 then
                u66 = u66:FindFirstChild("Torso");
            end;

            if not (u66 and (u66:IsA("BasePart") and u66)) then
                u66 = nil;
            end;
        end;

        if p68 == "Out" then
            if not u66 then
                return;
            end;

            u65:PlaySound("BrawlWhoosh", u66);

            return;
        end;

        if u66 then
            local u70 = "BrawlWhoosh";
            GameSpeed.Delay(0.1, function() -- Line: 32
                -- upvalues: u66 (copy), u65 (copy), u70 (copy)
                if u66.Parent then
                    u65:PlaySound(u70, u66);
                end;
            end);
        end;

        GameSpeed.Delay(0.3333333333333333, function() -- Line: 210
            -- upvalues: u66 (copy), burst (ref), Color3_fromRGB_ret4 (ref)
            if u66 and u66.Parent then
                burst(u66.Position - Vector3.new(0, 1.2, 0), Color3_fromRGB_ret4, 10, 0.4, 3);
            end;
        end);
    end,

    PotGobPanSmack = function(u71, u72, u73) -- Line: 216, Name: PotGobPanSmack
        -- upvalues: GameSpeed (copy), burst (copy), Color3_fromRGB_ret (copy)
        local v74;

        if u72 then
            v74 = u72:FindFirstChild("HumanoidRootPart");
        else
            v74 = u72;
        end;

        if not (v74 and (v74:IsA("BasePart") and v74)) then
            v74 = nil;
        end;

        if v74 then
            u72 = v74;
        else
            if u72 then
                u72 = u72:FindFirstChild("Torso");
            end;

            if not (u72 and (u72:IsA("BasePart") and u72)) then
                u72 = nil;
            end;
        end;

        if u72 then
            local u75 = "BaseSwing";
            GameSpeed.Delay(0.3, function() -- Line: 32
                -- upvalues: u72 (copy), u71 (copy), u75 (copy)
                if u72.Parent then
                    u71:PlaySound(u75, u72);
                end;
            end);
        end;

        GameSpeed.Delay(0.4666666666666667, function() -- Line: 219
            -- upvalues: u73 (copy), u71 (copy), burst (ref), Color3_fromRGB_ret (ref)
            local v76 = u73;

            if v76 then
                v76 = v76:FindFirstChild("Head");
            end;

            if not (v76 and (v76:IsA("BasePart") and v76)) then
                v76 = nil;
            end;

            if not v76 then
                v76 = u73;
                local v77;

                if v76 then
                    v77 = v76:FindFirstChild("HumanoidRootPart");
                else
                    v77 = v76;
                end;

                if not (v77 and (v77:IsA("BasePart") and v77)) then
                    v77 = nil;
                end;

                if v77 then
                    v76 = v77;
                else
                    if v76 then
                        v76 = v76:FindFirstChild("Torso");
                    end;

                    if not (v76 and (v76:IsA("BasePart") and v76)) then
                        v76 = nil;
                    end;
                end;
            end;

            if v76 then
                u71:PlaySound("DeadfallBonk", v76);
                burst(v76.Position, Color3_fromRGB_ret, 7, 0.15, 6);
            end;

            if u71.CameraShake then
                u71:CameraShake(0.1, 0.15);
            end;
        end);
    end,

    PotGobPotHead = function(u78, u79, u80) -- Line: 230, Name: PotGobPotHead
        -- upvalues: GameSpeed (copy), burst (copy), Color3_fromRGB_ret (copy), stars (copy)
        local u81;

        if u79 then
            u81 = u79:FindFirstChild("HumanoidRootPart");
        else
            u81 = u79;
        end;

        if not (u81 and (u81:IsA("BasePart") and u81)) then
            u81 = nil;
        end;

        if not u81 then
            if u79 then
                u81 = u79:FindFirstChild("Torso");
            else
                u81 = u79;
            end;

            if not (u81 and (u81:IsA("BasePart") and u81)) then
                u81 = nil;
            end;
        end;

        if u81 then
            local u82 = "StaffWhoosh";
            GameSpeed.Delay(0.23333333333333334, function() -- Line: 32
                -- upvalues: u81 (copy), u78 (copy), u82 (copy)
                if u81.Parent then
                    u78:PlaySound(u82, u81);
                end;
            end);
        end;

        GameSpeed.Delay(0.4, function() -- Line: 233
            -- upvalues: u80 (copy), u78 (copy), burst (ref), Color3_fromRGB_ret (ref), stars (ref)
            local v83 = u80;

            if v83 then
                v83 = v83:FindFirstChild("Head");
            end;

            if not (v83 and (v83:IsA("BasePart") and v83)) then
                v83 = nil;
            end;

            if not v83 then
                v83 = u80;
                local v84;

                if v83 then
                    v84 = v83:FindFirstChild("HumanoidRootPart");
                else
                    v84 = v83;
                end;

                if not (v84 and (v84:IsA("BasePart") and v84)) then
                    v84 = nil;
                end;

                if v84 then
                    v83 = v84;
                else
                    if v83 then
                        v83 = v83:FindFirstChild("Torso");
                    end;

                    if not (v83 and (v83:IsA("BasePart") and v83)) then
                        v83 = nil;
                    end;
                end;
            end;

            if v83 then
                u78:PlaySound("DeadfallBonk", v83);
                burst(v83.Position, Color3_fromRGB_ret, 10, 0.18, 7);
                stars(u80, 1.2);
            end;

            if u78.CameraShake then
                u78:CameraShake(0.16, 0.2);
            end;
        end);
        GameSpeed.Delay(0.5333333333333333, function() -- Line: 244
            -- upvalues: u79 (copy), u78 (copy), stars (ref)
            local v85 = u79;

            if v85 then
                v85 = v85:FindFirstChild("Head");
            end;

            if not (v85 and (v85:IsA("BasePart") and v85)) then
                v85 = nil;
            end;

            if v85 then
                u78:PlaySound("DazedRing", v85);
                stars(u79, 1.6);
            end;
        end);
    end,

    PotGobJunkToss = function(u86, u87) -- Line: 252, Name: PotGobJunkToss
        -- upvalues: GameSpeed (copy)
        local v88;

        if u87 then
            v88 = u87:FindFirstChild("HumanoidRootPart");
        else
            v88 = u87;
        end;

        if not (v88 and (v88:IsA("BasePart") and v88)) then
            v88 = nil;
        end;

        if v88 then
            u87 = v88;
        else
            if u87 then
                u87 = u87:FindFirstChild("Torso");
            end;

            if not (u87 and (u87:IsA("BasePart") and u87)) then
                u87 = nil;
            end;
        end;

        if u87 then
            local u89 = "FortLogSwing";
            GameSpeed.Delay(0.16666666666666666, function() -- Line: 32
                -- upvalues: u87 (copy), u86 (copy), u89 (copy)
                if u87.Parent then
                    u86:PlaySound(u89, u87);
                end;
            end);
        end;

        if not u87 then
            return;
        end;

        local u90 = "UppercutWhoosh";
        GameSpeed.Delay(0.55, function() -- Line: 32
            -- upvalues: u87 (copy), u86 (copy), u90 (copy)
            if u87.Parent then
                u86:PlaySound(u90, u87);
            end;
        end);
    end,

    PotGobJunkFly = function(p91, p92, p93, p94) -- Line: 257, Name: PotGobJunkFly
        -- upvalues: flyJunk (copy)
        local string_match_ret, v95 = string.match(tostring(p94 or ""), "(%a+)|([%d%.]+)");
        flyJunk(p91, p92, p93, string_match_ret or "Spoon", tonumber(v95) or 0.4);
    end,

    PotGobPotHelmet = function(p96, p97) -- Line: 261, Name: PotGobPotHelmet
        -- upvalues: burst (copy), Color3_fromRGB_ret (copy)
        if p97 then
            p97 = p97:FindFirstChild("Head");
        end;

        if not (p97 and (p97:IsA("BasePart") and p97)) then
            p97 = nil;
        end;

        if p97 then
            p96:PlaySound("DeadfallBonk", p97);
            burst(p97.Position + Vector3.new(0, p97.Size.Y * 0.6, 0), Color3_fromRGB_ret, 12, 0.16, 8);
        end;
    end
};

return v1;
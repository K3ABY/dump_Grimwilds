-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local FX = game.ReplicatedStorage.Storage.FX;
local v1 = {};

local function forge() -- Line: 25
    -- upvalues: FX (copy)
    local Mistwalker = FX.Skills:FindFirstChild("Mistwalker");

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("Forge");
    end;

    return Mistwalker;
end;

local function stream(p2, p3, p4, p5) -- Line: 30
    -- upvalues: GameSpeed (copy)
    for _, v in ipairs(p2) do
        if v.Parent then
            p3[v] = p3[v] + v.Rate * (p5 or 1) * p4 * GameSpeed.Get();
            local math_floor_ret = math.floor(p3[v]);

            if math_floor_ret > 0 then
                v:Emit(math_floor_ret);
                p3[v] = p3[v] - math_floor_ret;
            end;
        end;
    end;
end;

local function hasEffect(p6, p7) -- Line: 43
    -- upvalues: HttpService (copy)
    if p6 then
        p6 = p6:GetAttribute("Effects");
    end;

    if type(p6) ~= "string" then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p6);

    if success then
        if type(result) == "table" then
            success = result[p7] ~= nil;
        else
            success = false;
        end;
    end;

    return success;
end;

function v1.MistFlicker(p8, p9, p10, p11, p12) -- Line: 51
    -- upvalues: FX (copy)
    local v13;

    if p9 then
        v13 = p9:FindFirstChild("HumanoidRootPart");
    else
        v13 = p9;
    end;

    if p10 then
        p10 = p8:BodyPart(p10);
    end;

    local Mistwalker = FX.Skills:FindFirstChild("Mistwalker");

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("Forge");
    end;

    if v13 and p8.PlaySound then
        p8:PlaySound(p11 and "MistRiposteCounter" or "MistFlickerThrust", v13);
    end;

    if not (v13 and (p10 and (Mistwalker and p8.WarriorForgeEmit))) then
        return;
    end;

    local v14 = p9:GetAttribute("Mist") or 0;
    local v15 = math.clamp(v14, 0, 100) * 0.75 / 100 + 0.25;
    local v16 = Mistwalker.Flicker:Clone();
    local Mist = v16:FindFirstChild("Mist");

    for _, v in ipairs(Mist and Mist:GetDescendants() or {}) do
        if v:IsA("ParticleEmitter") then
            local Attribute = v:GetAttribute("EmitCount");

            if Attribute then
                local math_round_ret = math.round(Attribute * v15);
                v:SetAttribute("EmitCount", (math.max(1, math_round_ret)));
            end;
        end;
    end;

    local v17 = p10.Position - v13.Position;
    local Vector3_new_ret = Vector3.new(v17.X, 0, v17.Z);

    if Vector3_new_ret.Magnitude < 0.1 then
        Vector3_new_ret = v13.CFrame.LookVector * Vector3.new(1, 0, 1);
    end;

    local Unit = Vector3_new_ret.Unit;
    local v18 = Unit:Cross(Vector3.new(0, 1, 0));
    local v19 = v13.Position + Vector3.new(0, 0.5, 0) + Unit * 1.5;
    local TrailAttach2 = p9:FindFirstChild("TrailAttach2", true);

    if TrailAttach2 and TrailAttach2:IsA("Attachment") then
        local v20 = TrailAttach2.WorldPosition - v13.Position;
        local v21 = v13.Position + Unit * 1.5;
        local v22 = v20:Dot(v18);
        v19 = v21 + v18 * math.clamp(v22, -0.5, 0.5) + Vector3.new(0, 1, 0) * math.clamp(v20.Y, -0.5, 1);
    end;

    local v23 = ({ { 0.3, 0.25, 43.5 }, { -0.3, -0.1, -35 }, { 0.05, 0.05, 95 } })[p12 or 0];

    if v23 then
        v19 = v19 + (v18 * v23[1] + Vector3.new(0, 1, 0) * v23[2]);
        p11 = math.rad(v23[3]);
    end;

    p8:WarriorForgeEmit(v16, CFrame.lookAt(v19, v19 + Unit) * CFrame.Angles(0, 0, p11 or 0.7592182246175333), 3, 0.8);
    v16:Destroy();
end;

function v1.MistHauntCast(p24, p25, u26, p27) -- Line: 98
    -- upvalues: FX (copy), RunService (copy), GameSpeed (copy), HttpService (copy), stream (copy)
    if p25 then
        p25 = p25:FindFirstChild("HumanoidRootPart");
    end;

    local u28;

    if u26 then
        u28 = p24:BodyPart(u26);
    else
        u28 = u26;
    end;

    local Mistwalker = FX.Skills:FindFirstChild("Mistwalker");

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("Forge");
    end;

    if not (p25 and (u28 and Mistwalker)) then
        return;
    end;

    if p24.PlaySound then
        p24:PlaySound("MistHauntCast", p25);
    end;

    local Part = Instance.new("Part");
    Part.Name = "HauntWisp";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.3, 0.3, 0.3);
    local u29 = {};
    local u30 = {};

    for _, child in ipairs(Mistwalker.EnshroudedAura:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            local v31 = child:Clone();
            v31.Enabled = false;
            v31.Parent = Part;
            table.insert(u29, v31);
            u30[v31] = 0;
        end;
    end;

    local u32 = p25.Position + p25.CFrame.LookVector * 1.5 + Vector3.new(0, 1, 0);
    Part.Position = u32;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local math_max_ret = math.max(p27 or 0.5, 0.05);
    local u33 = 0;
    local u34 = 0;
    local u35 = 0;
    local u36 = true;
    local os_clock_ret = os.clock();
    local u37 = nil;
    u37 = RunService.Heartbeat:Connect(function(p38) -- Line: 132
        -- upvalues: Part (copy), u26 (copy), u28 (copy), os_clock_ret (copy), u37 (ref), GameSpeed (ref), u33 (ref), u34 (ref), math_max_ret (ref), u32 (copy), u35 (ref), u36 (ref), HttpService (ref), stream (ref), u29 (copy), u30 (copy)
        if not (Part.Parent and (u26.Parent and (u28.Parent and os.clock() - os_clock_ret <= 40))) then
            u37:Disconnect();
            game.Debris:AddItem(Part, 2);

            return;
        end;

        local v39 = p38 * GameSpeed.Get();
        u33 = u33 + v39;
        u34 = u34 + 2.6 * v39;
        local Position = u28.Position;
        local v40 = math.cos(u34) * 2.4;
        local v41 = math.sin(u34 * 2) * 0.3 + 0.6;
        local v42 = math.sin(u34) * 2.4;
        local v43 = Position + Vector3.new(v40, v41, v42);

        if u33 < math_max_ret then
            local v44 = u33 / math_max_ret;
            local v45 = math.sin(v44 * 3.141592653589793) * 2.5;
            local Vector3_new_ret = Vector3.new(0, v45, 0);
            Part.Position = u32:Lerp(v43, v44 * v44 * (3 - 2 * v44)) + Vector3_new_ret;
        else
            Part.Position = v43;

            if u33 > math_max_ret + 1 and u33 - u35 > 0.3 then
                u35 = u33;
                local v46 = u26;

                if v46 then
                    v46 = v46:GetAttribute("Effects");
                end;

                local v47;

                if type(v46) == "string" then
                    local v48;
                    v47, v48 = pcall(HttpService.JSONDecode, HttpService, v46);

                    if v47 then
                        if type(v48) == "table" then
                            v47 = v48.Haunted ~= nil;
                        else
                            v47 = false;
                        end;
                    end;
                else
                    v47 = false;
                end;

                u36 = v47;
            end;
        end;

        if u36 then
            stream(u29, u30, p38, 0.6);

            return;
        end;

        u37:Disconnect();
        game.Debris:AddItem(Part, 2);
    end);
end;

function v1.MistHauntProc(u49, u50) -- Line: 164
    -- upvalues: FX (copy), GameSpeed (copy)
    if u50 then
        u50 = u49:BodyPart(u50);
    end;

    local Mistwalker = FX.Skills:FindFirstChild("Mistwalker");

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("Forge");
    end;

    if not (u50 and (Mistwalker and u49.WarriorForgeEmit)) then
        return;
    end;

    if u49.PlaySound then
        u49:PlaySound("MistHauntProc", u50);
    end;

    u49:WarriorForgeEmit(Mistwalker.HauntProc, CFrame.new(u50.Position), 3);
    GameSpeed.Delay(0.025, function() -- Line: 172
        -- upvalues: u50 (copy), u49 (copy), Mistwalker (copy)
        if u50.Parent then
            u49:WarriorForgeEmit(Mistwalker.HauntProc, CFrame.new(u50.Position), 3);
        end;
    end);
end;

function v1.MistEnshroudPop(p51, p52, p53) -- Line: 181
    -- upvalues: FX (copy)
    if p52 then
        p52 = p52:FindFirstChild("HumanoidRootPart");
    end;

    local Mistwalker = FX.Skills:FindFirstChild("Mistwalker");

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("Forge");
    end;

    if Mistwalker then
        Mistwalker = Mistwalker.EnshroudedPop:FindFirstChild("Smoke");
    end;

    if p52 and p51.PlaySound then
        p51:PlaySound(typeof(p53) == "CFrame" and "MistReform" or "MistPuff", p52);
    end;

    if p52 and (Mistwalker and p51.WarriorForgeEmit) then
        p51:WarriorForgeEmit(Mistwalker, (typeof(p53) == "CFrame" and p53 and p53 or p52.CFrame) * CFrame.new(0, -1.2, 0), 3, 1.3);
    end;
end;

function v1.MistEnshroud(u54, u55) -- Line: 193
    -- upvalues: FX (copy), RunService (copy), stream (copy), GameSpeed (copy)
    local v56;

    if u55 then
        v56 = u55:FindFirstChild("HumanoidRootPart");
    else
        v56 = u55;
    end;

    local Mistwalker = FX.Skills:FindFirstChild("Mistwalker");

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("Forge");
    end;

    if not (v56 and Mistwalker) then
        return;
    end;

    u54.MistShrouds = u54.MistShrouds or {};

    if u54.MistShrouds[u55] then
        return;
    end;

    if u54.PlaySound then
        u54:PlaySound("MistShroudVeil", v56);
    end;

    local u57 = {};
    local u58 = {};
    local u59 = {};

    for _, v in ipairs({ "Torso", "Head", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }) do
        local v60 = u55:FindFirstChild(v);

        if v60 and v60:IsA("BasePart") then
            for _, child in ipairs(Mistwalker.EnshroudedAura:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    local v61 = child:Clone();
                    v61.Enabled = false;
                    v61.Lifetime = NumberRange.new(v61.Lifetime.Min * 1.7, v61.Lifetime.Max * 1.7);
                    v61.Parent = v60;
                    table.insert(u57, v61);
                    table.insert(u58, v61);
                    u59[v61] = 0;
                end;
            end;
        end;
    end;

    u54.MistShrouds[u55] = u57;
    local u62 = true;
    local u64 = RunService.Heartbeat:Connect(function(p63) -- Line: 221
        -- upvalues: u62 (ref), stream (ref), u58 (copy), u59 (copy)
        if u62 then
            stream(u58, u59, p63, 0.18);
        end;
    end);
    task.spawn(function() -- Line: 226
        -- upvalues: GameSpeed (ref), u55 (copy), u62 (ref), u64 (copy), u58 (copy), u57 (copy), u54 (copy)
        local v65 = GameSpeed.Clock();

        while u55.Parent and (not u55:GetAttribute("Enshrouded") and GameSpeed.Clock() - v65 < 3) do
            GameSpeed.Wait(0.1);
        end;

        while u55.Parent and u55:GetAttribute("Enshrouded") do
            GameSpeed.Wait(0.1);
        end;

        u62 = false;
        u64:Disconnect();
        local v66 = 0;

        for _, v in ipairs(u58) do
            v66 = math.max(v66, v.Lifetime.Max);
        end;

        for _, v in ipairs(u57) do
            game.Debris:AddItem(v, v66 + 0.5);
        end;

        u54.MistShrouds[u55] = nil;
    end);
end;

function v1.MistRequiemCharge(p67, p68, u69) -- Line: 247
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy), stream (copy)
    local Mistwalker = FX.Skills:FindFirstChild("Mistwalker");

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("Forge");
    end;

    local u70;

    if p68 then
        u70 = p68:FindFirstChild("Blade", true);
    else
        u70 = p68;
    end;

    local v71 = Mistwalker and Mistwalker:FindFirstChild("PaleRequiem") and Mistwalker.PaleRequiem:FindFirstChild("Mist");

    if p68 then
        p68 = p68:FindFirstChild("HumanoidRootPart");
    end;

    if p68 and p67.PlaySoundOnBeat then
        p67:PlaySoundOnBeat("MistRequiemCharge", p68, u69 or 2);
        p67:PlaySoundOnBeat("MistRequiemPierce", p68, (u69 or 2) + 0.07);
    end;

    if not (u70 and v71) then
        return;
    end;

    local u72 = {};
    local u73 = {};

    for _, child in ipairs(v71:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            local v74 = child:Clone();
            v74.Enabled = false;
            v74.Speed = NumberRange.new(0.1);
            v74.Acceleration = Vector3.new(0, 0, 0);
            v74.Parent = u70;
            table.insert(u72, v74);
            u73[v74] = 0;
        end;
    end;

    local u75 = GameSpeed.Clock();
    local u76 = nil;
    u76 = RunService.Heartbeat:Connect(function(p77) -- Line: 271
        -- upvalues: GameSpeed (ref), u75 (copy), u69 (copy), u70 (copy), u76 (ref), u72 (copy), stream (ref), u73 (copy)
        local v78 = (GameSpeed.Clock() - u75) / u69;

        if v78 < 1 and u70.Parent then
            stream(u72, u73, p77, 0.06 * (0.25 + 0.75 * v78));

            return;
        end;

        u76:Disconnect();

        for _, v in ipairs(u72) do
            game.Debris:AddItem(v, v.Lifetime.Max + 0.2);
        end;
    end);
end;

function v1.MistRequiemPierce(p79, p80, p81, p82) -- Line: 284
    -- upvalues: FX (copy), GameSpeed (copy)
    local Mistwalker = FX.Skills:FindFirstChild("Mistwalker");

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("Forge");
    end;

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("PaleRequiem");
    end;

    local v83;

    if p81 then
        v83 = p79:BodyPart(p81);
    else
        v83 = p81;
    end;

    if not (Mistwalker and (v83 and p79.WarriorForgeEmit)) then
        return;
    end;

    if typeof(p82) ~= "Vector3" or p82.Magnitude < 0.1 then
        local v84;

        if p80 then
            v84 = p80:FindFirstChild("HumanoidRootPart");
        else
            v84 = p80;
        end;

        p82 = v84 and v84.CFrame.LookVector or Vector3.new(0, 0, 1);
    end;

    local Unit = Vector3.new(p82.X, 0, p82.Z).Unit;
    local v85;

    if p80 then
        v85 = p80:FindFirstChild("HumanoidRootPart");
    else
        v85 = p80;
    end;

    local v86 = v83.Position - Unit * 2.5;

    if v85 then
        v86 = Vector3.new(v86.X, v85.Position.Y + -1, v86.Z);
    end;

    p79:WarriorForgeEmit(Mistwalker, CFrame.lookAt(v86, v86 + Unit) * CFrame.Angles(0, 0, 0.7592182246175333), 3);
    local SettingsData = require(game.ReplicatedStorage.Data.SettingsData);
    local v87 = SettingsData.FlashScale[SettingsData.Get(game.Players.LocalPlayer, "Flashes")] or 1;

    if v87 > 0 then
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        ColorCorrectionEffect.Name = "RequiemImpact";
        ColorCorrectionEffect.Saturation = -v87;
        ColorCorrectionEffect.Contrast = 0.9 * v87;
        ColorCorrectionEffect.Brightness = 0.05 * v87;
        ColorCorrectionEffect.Parent = game:GetService("Lighting");
        local Highlight = Instance.new("Highlight");
        Highlight.Name = "RequiemImpact";
        Highlight.Adornee = p81;
        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
        Highlight.FillColor = Color3.new(1, 1, 1);
        Highlight.FillTransparency = 0;
        Highlight.OutlineColor = Color3.new(0, 0, 0);
        Highlight.OutlineTransparency = 0;
        Highlight.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        GameSpeed.Delay(0.14, function() -- Line: 318
            -- upvalues: GameSpeed (ref), ColorCorrectionEffect (copy), Highlight (copy)
            local v88 = GameSpeed.TweenInfo(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            game:GetService("TweenService"):Create(ColorCorrectionEffect, v88, {
                Saturation = 0,
                Contrast = 0,
                Brightness = 0
            }):Play();
            game:GetService("TweenService"):Create(Highlight, v88, {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
            game.Debris:AddItem(ColorCorrectionEffect, 0.4);
            game.Debris:AddItem(Highlight, 0.4);
        end);
    end;

    if p79.HitStop then
        p79:HitStop({ p81, p80 }, 0.1);
    end;

    if p79.CameraShake then
        p79:CameraShake(0.6, 0.3);
    end;
end;

function v1.MistRequiemFlick(u89, p90) -- Line: 334
    -- upvalues: FX (copy)
    local Mistwalker = FX.Skills:FindFirstChild("Mistwalker");

    if Mistwalker then
        Mistwalker = Mistwalker:FindFirstChild("Forge");
    end;

    local u91 = Mistwalker and Mistwalker:FindFirstChild("PaleRequiem") and Mistwalker.PaleRequiem:FindFirstChild("Mist");
    local u92;

    if p90 then
        u92 = p90:FindFirstChild("Blade", true);
    else
        u92 = p90;
    end;

    local v93 = p90 and p90:FindFirstChildWhichIsA("Humanoid") and p90:FindFirstChildWhichIsA("Humanoid"):FindFirstChildOfClass("Animator");

    if not (u91 and (u92 and v93)) then
        return;
    end;

    local u94 = nil;

    for _, v in ipairs(v93:GetPlayingAnimationTracks()) do
        if v.Animation and v.Animation.AnimationId:find("80337280780148") then
            u94 = v;
        end;
    end;

    if not u94 then
        return;
    end;

    task.spawn(function() -- Line: 347
        -- upvalues: u94 (ref), u89 (copy), u92 (copy), u91 (copy)
        local os_clock_ret = os.clock();
        local v95 = false;

        while u94.IsPlaying and (u94.TimePosition < 3.78 and os.clock() - os_clock_ret < 6) do
            if not (v95 or (u94.TimePosition < 3.78 - math.max(u94.Speed, 0.1) * 0.1 or not u89.PlaySound)) then
                u89:PlaySound("MistRequiemFlick", u92);
                v95 = true;
            end;

            task.wait();
        end;

        if not (u94.IsPlaying and u92.Parent) then
            return;
        end;

        if not v95 and u89.PlaySound then
            u89:PlaySound("MistRequiemFlick", u92);
        end;

        for _, child in ipairs(u91:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                local v96 = child:Clone();
                v96.Enabled = false;
                v96.Parent = u92;
                local v97 = (child:GetAttribute("EmitCount") or 10) * 0.6;
                local math_round_ret = math.round(v97);
                v96:Emit((math.max(1, math_round_ret)));
                game.Debris:AddItem(v96, v96.Lifetime.Max + 0.2);
            end;
        end;
    end);
end;

return v1;
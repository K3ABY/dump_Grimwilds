-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local u1 = { { "Torso", Vector3.new(0.45, 0.35, -0.5), Vector3.new(0.3, 0.2, -1), 1.45 }, { "Torso", Vector3.new(-0.5, -0.6, -0.5), Vector3.new(-0.35, -0.15, -1), 1.3 }, { "Torso", Vector3.new(1, 0.7, 0), Vector3.new(1, 0.7, -0.2), 1.35 }, { "Torso", Vector3.new(-0.95, 0.9, 0.1), Vector3.new(-0.6, 1, 0.2), 1.1 }, { "Torso", Vector3.new(-0.3, 0.5, 0.5), Vector3.new(-0.2, 0.3, 1), 1.3 }, { "Left Arm", Vector3.new(-0.5, 0.1, 0), Vector3.new(-1, 0.2, -0.2), 1.2 }, { "Right Arm", Vector3.new(0.5, -0.5, -0.2), Vector3.new(1, -0.15, -0.4), 1.15 }, { "Left Leg", Vector3.new(-0.2, -0.4, -0.5), Vector3.new(-0.4, 0, -1), 1.15 }, { "Right Leg", Vector3.new(0.5, 0.3, 0), Vector3.new(1, 0.1, -0.3), 1.1 } };
local u2 = {
    Amber = { Color3.fromRGB(255, 160, 50), 0.3 },
    AmberLight = { Color3.fromRGB(255, 196, 110), 0.15 }
};
local u3 = {
    [30] = 5,
    [60] = 11
};
local v4 = {};

local function kit(p5) -- Line: 37
    -- upvalues: FX (copy)
    local Thrall = FX:FindFirstChild("Thrall");

    if Thrall then
        Thrall = Thrall:FindFirstChild(p5);
    end;

    return Thrall;
end;

local function piece(p6) -- Line: 42
    -- upvalues: FX (copy)
    local Thrall = FX:FindFirstChild("Thrall");

    if Thrall then
        Thrall = Thrall:FindFirstChild("Parts");
    end;

    if Thrall then
        Thrall = Thrall:FindFirstChild(p6);
    end;

    return Thrall;
end;

local function rootOf(p7) -- Line: 47
    if p7 then
        p7 = p7:FindFirstChild("HumanoidRootPart") or p7.PrimaryPart;
    end;

    return p7;
end;

local function bodyOf(p8) -- Line: 51
    if p8 then
        p8 = p8:FindFirstChild("Torso") or p8:FindFirstChild("UpperTorso") or (p8:FindFirstChild("MainBody") or p8:FindFirstChild("HumanoidRootPart"));
    end;

    return p8;
end;

local function socket(p9, p10) -- Line: 55
    if p9 then
        p9 = p9:FindFirstChild(p10, true);
    end;

    if not (p9 and (p9:IsA("Attachment") and p9)) then
        p9 = nil;
    end;

    return p9;
end;

local function chestPoint(p11) -- Line: 60
    local v12;

    if p11 then
        v12 = p11:FindFirstChild("Chest", true);
    else
        v12 = p11;
    end;

    if not (v12 and (v12:IsA("Attachment") and v12)) then
        v12 = nil;
    end;

    if v12 then
        return v12.WorldPosition;
    end;

    if p11 then
        p11 = p11:FindFirstChild("Torso") or p11:FindFirstChild("UpperTorso") or (p11:FindFirstChild("MainBody") or p11:FindFirstChild("HumanoidRootPart"));
    end;

    if p11 then
        p11 = p11.Position;
    end;

    return p11;
end;

local function toward(p13, p14) -- Line: 69
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (p13 and (workspace_CurrentCamera and p14)) then
        return p13;
    end;

    local v15 = workspace_CurrentCamera.CFrame.Position - p13;

    if v15.Magnitude < 0.01 then
        return p13;
    end;

    return p13 + v15.Unit * math.min(p14, v15.Magnitude * 0.5);
end;

local function upFrame(p16) -- Line: 77
    local Unit = p16.Unit;
    local v17 = Unit:Cross(Vector3.new(0, 1, 0));

    if v17.Magnitude < 0.1 then
        v17 = Unit:Cross(Vector3.new(1, 0, 0));
    end;

    return CFrame.fromMatrix(Vector3.new(0, 0, 0), v17.Unit, Unit);
end;

local function backOut(p18) -- Line: 86
    local v19 = p18 - 1;

    return 1 + 2.70158 * v19 * v19 * v19 + 1.70158 * v19 * v19;
end;

local function isThrall(p20) -- Line: 91
    local v21;

    if p20:FindFirstChild("Crack1", true) == nil then
        v21 = false;
    else
        v21 = p20:FindFirstChild("Chest", true) ~= nil;
    end;

    return v21;
end;

local function fadeLights(p22) -- Line: 95
    -- upvalues: TweenService (copy), GameSpeed (copy)
    for _, descendant in ipairs(p22:GetDescendants()) do
        if descendant:IsA("Light") and descendant:GetAttribute("Fade") then
            TweenService:Create(descendant, GameSpeed.TweenInfo(descendant:GetAttribute("Fade"), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
        end;
    end;
end;

local function animate(u23, u24, u25) -- Line: 103
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u26 = GameSpeed.Clock();
    local u27 = nil;
    u27 = RunService.Heartbeat:Connect(function() -- Line: 106
        -- upvalues: GameSpeed (ref), u26 (copy), u23 (copy), u24 (copy), u27 (ref), u25 (copy)
        local v28 = (GameSpeed.Clock() - u26) / u23;
        local math_clamp_ret = math.clamp(v28, 0, 1);
        local v29 = u24(math_clamp_ret);

        if math_clamp_ret >= 1 or v29 == false then
            u27:Disconnect();

            if u25 then
                u25();
            end;
        end;
    end);

    return u27;
end;

function v4.ThrallBurst(p30, p31, p32, p33) -- Line: 119
    -- upvalues: FX (copy), fadeLights (copy)
    local Thrall = FX:FindFirstChild("Thrall");

    if Thrall then
        Thrall = Thrall:FindFirstChild(p31);
    end;

    if not (Thrall and p32) then
        return nil;
    end;

    local workspace_Terrain = workspace.Terrain;
    local CFrame_new = CFrame.new;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if p32 and (workspace_CurrentCamera and p33) then
        local v34 = workspace_CurrentCamera.CFrame.Position - p32;

        if v34.Magnitude >= 0.01 then
            p32 = p32 + v34.Unit * math.min(p33, v34.Magnitude * 0.5);
        end;
    end;

    local v35 = p30:SpawnEffect(Thrall, workspace_Terrain, CFrame_new(p32));
    fadeLights(v35);

    return v35;
end;

function v4.ThrallSwipeHit(p36, p37, p38) -- Line: 127
    if p38 then
        p38 = p38:FindFirstChild("Torso") or p38:FindFirstChild("UpperTorso") or (p38:FindFirstChild("MainBody") or p38:FindFirstChild("HumanoidRootPart"));
    end;

    if not p38 then
        return;
    end;

    p36:ThrallBurst("SwipeHit", p38.Position, 1);

    if p36.CameraShake then
        p36:CameraShake(0.15, 0.18);
    end;
end;

function v4.ThrallCrack(p39, p40, p41, p42) -- Line: 136
    if not p40 then
        return;
    end;

    for i = p41 or 1, p42 or (p41 or 1) do
        local v43 = "Crack" .. i;
        local v44;

        if p40 then
            v44 = p40:FindFirstChild(v43, true);
        else
            v44 = p40;
        end;

        if not (v44 and (v44:IsA("Attachment") and v44)) then
            v44 = nil;
        end;

        local v45;

        if v44 then
            p39:ThrallBurst("CrackBurst", v44.WorldPosition, 3);
            v45 = i;
        else
            v45 = i;
        end;
    end;

    if p40 then
        p40 = p40:FindFirstChild("HumanoidRootPart") or p40.PrimaryPart;
    end;

    p39:PlaySound("ThrallCrack", p40);

    if p39.CameraShake then
        p39:CameraShake(0.1, 0.14);
    end;
end;

function v4.ThrallShatter(p46, p47) -- Line: 150
    if not p47 then
        return;
    end;

    local v48;

    if p47 then
        v48 = p47:FindFirstChild("Chest", true);
    else
        v48 = p47;
    end;

    if not (v48 and (v48:IsA("Attachment") and v48)) then
        v48 = nil;
    end;

    local v49;

    if v48 then
        v49 = v48.WorldPosition;
    else
        if p47 then
            v49 = p47:FindFirstChild("Torso") or p47:FindFirstChild("UpperTorso") or (p47:FindFirstChild("MainBody") or p47:FindFirstChild("HumanoidRootPart"));
        else
            v49 = p47;
        end;

        if v49 then
            v49 = v49.Position;
        end;
    end;

    p46:ThrallBurst("Shatter", v49, 5.5);

    for i = 1, 3 do
        local v50 = "Crack" .. i;
        local v51;

        if p47 then
            v51 = p47:FindFirstChild(v50, true);
        else
            v51 = p47;
        end;

        if not (v51 and (v51:IsA("Attachment") and v51)) then
            v51 = nil;
        end;

        local v52;

        if v51 then
            p46:ThrallBurst("CrackBurst", v51.WorldPosition, 3);
            v52 = i;
        else
            v52 = i;
        end;
    end;

    if p47 then
        p47 = p47:FindFirstChild("HumanoidRootPart") or p47.PrimaryPart;
    end;

    p46:PlaySound("ThrallShatter", p47);

    if p46.CameraShake then
        p46:CameraShake(0.35, 0.3);
    end;
end;

function v4.ThrallReform(u53, u54) -- Line: 165
    -- upvalues: GameSpeed (copy)
    if not u54 then
        return;
    end;

    local v55;

    if u54 then
        v55 = u54:FindFirstChild("HumanoidRootPart") or u54.PrimaryPart;
    else
        v55 = u54;
    end;

    u53:PlaySound("ThrallReform", v55);

    for i = 1, 3 do
        GameSpeed.Delay((i - 1) * 0.12, function() -- Line: 169
            -- upvalues: u54 (copy), i (copy), u53 (copy)
            local v56 = u54;
            local v57 = "Crack" .. i;

            if v56 then
                v56 = v56:FindFirstChild(v57, true);
            end;

            if not (v56 and (v56:IsA("Attachment") and v56)) then
                v56 = nil;
            end;

            if v56 and u54.Parent then
                u53:ThrallBurst("Reform", v56.WorldPosition, 3);
            end;
        end);
        local _ = i;
    end;
end;

function v4.ThrallLink(p58, p59, p60) -- Line: 178
    if p60 then
        p60 = p60:FindFirstChild("Torso") or p60:FindFirstChild("UpperTorso") or (p60:FindFirstChild("MainBody") or p60:FindFirstChild("HumanoidRootPart"));
    end;

    if p60 then
        p58:ThrallBurst("LinkPulse", p60.Position, 1);
    end;

    if p59 then
        p59 = p59:FindFirstChild("Maul", true);
    end;

    if not (p59 and (p59:IsA("Attachment") and p59)) then
        p59 = nil;
    end;

    if p59 then
        p58:ThrallBurst("LinkPulse", p59.WorldPosition, 0.5);
    end;
end;

function v4.ThrallGlob(u61, u62, u63) -- Line: 189
    -- upvalues: FX (copy), Random_new_ret (copy), GameSpeed (copy), RunService (copy)
    if u63 then
        u63 = u63:FindFirstChild("Torso") or u63:FindFirstChild("UpperTorso") or (u63:FindFirstChild("MainBody") or u63:FindFirstChild("HumanoidRootPart"));
    end;

    local Thrall = FX:FindFirstChild("Thrall");

    if Thrall then
        Thrall = Thrall:FindFirstChild("Parts");
    end;

    if Thrall then
        Thrall = Thrall:FindFirstChild("Glob");
    end;

    local Thrall2 = FX:FindFirstChild("Thrall");

    if Thrall2 then
        Thrall2 = Thrall2:FindFirstChild("Parts");
    end;

    if Thrall2 then
        Thrall2 = Thrall2:FindFirstChild("GlobDrips");
    end;

    if not (u62 and (u63 and (Thrall and Thrall2))) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "ThrallGlob";
    Attachment.Archivable = false;
    Attachment.WorldPosition = u62;
    Attachment.Parent = workspace.Terrain;
    local u64 = Thrall:Clone();
    u64.Parent = Attachment;
    local u65 = Thrall2:Clone();
    u65.Parent = Attachment;
    u64:Emit(1);
    u65.Enabled = true;
    local v66 = 3.2 + Random_new_ret:NextNumber(-0.4, 0.4);
    local Vector3_new_ret = Vector3.new(0, v66, 0);

    local function u70(p67) -- Line: 205
        -- upvalues: u63 (copy), u62 (copy), Vector3_new_ret (copy), Attachment (copy)
        local v68 = u63.Parent and u63.Position or u62;
        local v69 = (u62 + v68) / 2 + Vector3_new_ret;
        Attachment.WorldPosition = u62:Lerp(v69, p67):Lerp(v69:Lerp(v68, p67), p67);
    end;

    local function u71() -- Line: 211
        -- upvalues: u64 (copy), u65 (copy), Attachment (copy), GameSpeed (ref), u63 (copy), u61 (copy)
        u64:Clear();
        u65.Enabled = false;
        game.Debris:AddItem(Attachment, GameSpeed.Time(0.8));

        if not u63.Parent then
            return;
        end;

        u61:ThrallBurst("Splat", u63.Position, 1);
        u61:PlaySound("ThrallResinSplat", u63);
    end;

    local u72 = GameSpeed.Clock();
    local u73 = nil;
    local u74 = 0.3;
    u73 = RunService.Heartbeat:Connect(function() -- Line: 106
        -- upvalues: GameSpeed (ref), u72 (copy), u74 (copy), u70 (copy), u73 (ref), u71 (copy)
        local v75 = (GameSpeed.Clock() - u72) / u74;
        local math_clamp_ret = math.clamp(v75, 0, 1);
        local v76 = u70(math_clamp_ret);

        if math_clamp_ret >= 1 or v76 == false then
            u73:Disconnect();

            if u71 then
                u71();
            end;
        end;
    end);
end;

function v4.ThrallResin(p77, p78, p79) -- Line: 221
    local v80;

    if p78 then
        v80 = p78:FindFirstChild("Maul", true);
    else
        v80 = p78;
    end;

    if not (v80 and (v80:IsA("Attachment") and v80)) then
        v80 = nil;
    end;

    if not v80 then
        if p78 then
            v80 = p78:FindFirstChild("MawTip", true);
        else
            v80 = p78;
        end;

        if not (v80 and (v80:IsA("Attachment") and v80)) then
            v80 = nil;
        end;
    end;

    local v81 = v80 and v80.WorldPosition;

    if v81 then
        p78 = v81;
    else
        local v82;

        if p78 then
            v82 = p78:FindFirstChild("Chest", true);
        else
            v82 = p78;
        end;

        if not (v82 and (v82:IsA("Attachment") and v82)) then
            v82 = nil;
        end;

        if v82 then
            p78 = v82.WorldPosition;
        else
            if p78 then
                p78 = p78:FindFirstChild("Torso") or p78:FindFirstChild("UpperTorso") or (p78:FindFirstChild("MainBody") or p78:FindFirstChild("HumanoidRootPart"));
            end;

            if p78 then
                p78 = p78.Position;
            end;
        end;
    end;

    for _, v in ipairs(p79 or {}) do
        p77:ThrallGlob(p78, v);
    end;
end;

function v4.ThrallFlareCharge(p83, p84) -- Line: 229
    local v85;

    if p84 then
        v85 = p84:FindFirstChild("Chest", true);
    else
        v85 = p84;
    end;

    if not (v85 and (v85:IsA("Attachment") and v85)) then
        v85 = nil;
    end;

    if v85 then
        p84 = v85.WorldPosition;
    else
        if p84 then
            p84 = p84:FindFirstChild("Torso") or p84:FindFirstChild("UpperTorso") or (p84:FindFirstChild("MainBody") or p84:FindFirstChild("HumanoidRootPart"));
        end;

        if p84 then
            p84 = p84.Position;
        end;
    end;

    p83:ThrallBurst("FlareCharge", p84, 5.5);
end;

function v4.ThrallFlare(p86, p87, p88) -- Line: 233
    local v89;

    if p87 then
        v89 = p87:FindFirstChild("Chest", true);
    else
        v89 = p87;
    end;

    if not (v89 and (v89:IsA("Attachment") and v89)) then
        v89 = nil;
    end;

    if v89 then
        p87 = v89.WorldPosition;
    else
        if p87 then
            p87 = p87:FindFirstChild("Torso") or p87:FindFirstChild("UpperTorso") or (p87:FindFirstChild("MainBody") or p87:FindFirstChild("HumanoidRootPart"));
        end;

        if p87 then
            p87 = p87.Position;
        end;
    end;

    if p87 then
        p86:ThrallBurst("FlareBurst", p87, 5.5);
    end;

    for _, v in ipairs(p88 or {}) do
        local v90;

        if v then
            v90 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("MainBody") or v:FindFirstChild("HumanoidRootPart"));
        else
            v90 = v;
        end;

        if v90 then
            p86:ThrallBurst("FlareHit", v90.Position, 1);
            p86:ThrallWatchHero(v);
        end;
    end;

    if p86.CameraShake then
        p86:CameraShake(0.3, 0.25);
    end;
end;

function v4.ThrallFlareFizzle(p91, p92) -- Line: 250
    local v93;

    if p92 then
        v93 = p92:FindFirstChild("Chest", true);
    else
        v93 = p92;
    end;

    if not (v93 and (v93:IsA("Attachment") and v93)) then
        v93 = nil;
    end;

    local v94;

    if v93 then
        v94 = v93.WorldPosition;
    else
        if p92 then
            v94 = p92:FindFirstChild("Torso") or p92:FindFirstChild("UpperTorso") or (p92:FindFirstChild("MainBody") or p92:FindFirstChild("HumanoidRootPart"));
        else
            v94 = p92;
        end;

        if v94 then
            v94 = v94.Position;
        end;
    end;

    if not v94 then
        return;
    end;

    p91:ThrallBurst("Fizzle", v94, 5.5);

    if p92 then
        p92 = p92:FindFirstChild("HumanoidRootPart") or p92.PrimaryPart;
    end;

    p91:PlaySound("ThrallFizzle", p92);
end;

function v4.ThrallUnglaze(p95, p96) -- Line: 257
    if p96 then
        p96 = p96:FindFirstChild("Torso") or p96:FindFirstChild("UpperTorso") or (p96:FindFirstChild("MainBody") or p96:FindFirstChild("HumanoidRootPart"));
    end;

    if not p96 then
        return;
    end;

    p95:ThrallBurst("Unglaze", p96.Position, 1);
    p95:PlaySound("ThrallCrack", p96);
end;

function v4.ThrallFlaring(p97, p98, p99) -- Line: 264
    -- upvalues: FX (copy), TweenService (copy), GameSpeed (copy)
    local v100 = p98:GetAttribute("AmberFlaring") == true;

    if v100 and not p99.Gathers then
        local Thrall = FX:FindFirstChild("Thrall");

        if Thrall then
            Thrall = Thrall:FindFirstChild("Parts");
        end;

        if Thrall then
            Thrall = Thrall:FindFirstChild("Gather");
        end;

        if not Thrall then
            return;
        end;

        p99.Gathers = {};

        for i, v in ipairs({ "Chest", "Crack1", "Crack2", "Crack3" }) do
            local v101;

            if p98 then
                v101 = p98:FindFirstChild(v, true);
            else
                v101 = p98;
            end;

            if not (v101 and (v101:IsA("Attachment") and v101)) then
                v101 = nil;
            end;

            if v101 then
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "ThrallGatherSpot";
                Attachment.Archivable = false;
                Attachment.Parent = v101.Parent;
                local WorldPosition = v101.WorldPosition;
                local v102 = i == 1 and 5.5 or 3;
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if WorldPosition and (workspace_CurrentCamera and v102) then
                    local v103 = workspace_CurrentCamera.CFrame.Position - WorldPosition;

                    if v103.Magnitude >= 0.01 then
                        WorldPosition = WorldPosition + v103.Unit * math.min(v102, v103.Magnitude * 0.5);
                    end;
                end;

                Attachment.WorldPosition = WorldPosition;
                local v104 = Thrall:Clone();

                if i > 1 then
                    v104.Size = NumberSequence.new(0.9);
                    v104.Rate = 1.6;
                end;

                v104.Parent = Attachment;
                v104.Enabled = true;
                table.insert(p99.Gathers, Attachment);
            end;
        end;

        if p98 then
            p98 = p98:FindFirstChild("Chest", true);
        end;

        if not (p98 and (p98:IsA("Attachment") and p98)) then
            p98 = nil;
        end;

        if p98 then
            local PointLight = Instance.new("PointLight");
            PointLight.Name = "ThrallFlareLight";
            PointLight.Color = Color3.fromRGB(255, 204, 96);
            PointLight.Range = 14;
            PointLight.Brightness = 0;
            PointLight.Shadows = false;
            PointLight.Parent = p98;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 3
            }):Play();
            table.insert(p99.Gathers, PointLight);
        end;
    elseif not v100 and p99.Gathers then
        for _, v in ipairs(p99.Gathers) do
            local v105 = v:FindFirstChildOfClass("ParticleEmitter");

            if v105 then
                v105.Enabled = false;
                game.Debris:AddItem(v, 1);
            else
                v:Destroy();
            end;
        end;

        p99.Gathers = nil;
    end;
end;

function v4.ThrallBeamStop(p106, p107) -- Line: 315
    -- upvalues: GameSpeed (copy), RunService (copy)
    local Beam = p107.Beam;
    p107.Beam = nil;

    if not Beam then
        return;
    end;

    for _, v in ipairs(Beam.Beams) do
        local Transparency = v.Transparency;

        local function u110(p108) -- Line: 321
            -- upvalues: v (copy), Transparency (copy)
            if not v.Parent then
                return false;
            end;

            local v109 = {};

            for _, v2 in ipairs(Transparency.Keypoints) do
                table.insert(v109, NumberSequenceKeypoint.new(v2.Time, v2.Value + (1 - v2.Value) * p108));
            end;

            v.Transparency = NumberSequence.new(v109);
        end;

        local function u111() -- Line: 328
            -- upvalues: v (copy)
            v:Destroy();
        end;

        local u112 = GameSpeed.Clock();
        local u113 = nil;
        local u114 = 0.25;
        u113 = RunService.Heartbeat:Connect(function() -- Line: 106
            -- upvalues: GameSpeed (ref), u112 (copy), u114 (copy), u110 (copy), u113 (ref), u111 (copy)
            local v115 = (GameSpeed.Clock() - u112) / u114;
            local math_clamp_ret = math.clamp(v115, 0, 1);
            local v116 = u110(math_clamp_ret);

            if math_clamp_ret >= 1 or v116 == false then
                u113:Disconnect();

                if u111 then
                    u111();
                end;
            end;
        end);
    end;

    game.Debris:AddItem(Beam.End, 0.4);
end;

function v4.ThrallBeam(p117, p118, p119) -- Line: 335
    -- upvalues: FX (copy)
    local AmberLinkTarget = p118:FindFirstChild("AmberLinkTarget");
    local v120 = AmberLinkTarget and AmberLinkTarget:IsA("ObjectValue") and AmberLinkTarget.Value;

    if p119.Beam and p119.Beam.Ally == v120 then
        return;
    end;

    p117:ThrallBeamStop(p119);
    local v121;

    if v120 and v120 then
        v121 = v120:FindFirstChild("Torso") or v120:FindFirstChild("UpperTorso") or (v120:FindFirstChild("MainBody") or v120:FindFirstChild("HumanoidRootPart"));
    else
        v121 = v120;
    end;

    local v122;

    if p118 then
        v122 = p118:FindFirstChild("Maul", true);
    else
        v122 = p118;
    end;

    if not (v122 and (v122:IsA("Attachment") and v122)) then
        v122 = nil;
    end;

    if v122 then
        p118 = v122;
    else
        if p118 then
            p118 = p118:FindFirstChild("Chest", true);
        end;

        if not (p118 and (p118:IsA("Attachment") and p118)) then
            p118 = nil;
        end;
    end;

    if not (v121 and p118) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "ThrallLinkEnd";
    Attachment.Archivable = false;
    Attachment.Parent = v121;
    local v123 = {};

    for _, v in ipairs({ "ThreadGlow", "Thread" }) do
        local Thrall = FX:FindFirstChild("Thrall");

        if Thrall then
            Thrall = Thrall:FindFirstChild("Parts");
        end;

        if Thrall then
            Thrall = Thrall:FindFirstChild(v);
        end;

        if Thrall then
            local v124 = Thrall:Clone();
            v124.Attachment0 = p118;
            v124.Attachment1 = Attachment;
            v124.Parent = Attachment;
            table.insert(v123, v124);
        end;
    end;

    p119.Beam = {
        Ally = v120,
        End = Attachment,
        Beams = v123
    };
end;

function v4.ThrallMotes(p125, p126, p127) -- Line: 361
    -- upvalues: FX (copy), u3 (copy)
    local Attribute = p126:GetAttribute("AmberShelter");

    if not Attribute or Attribute <= 0 then
        if p127.Motes then
            p127.Motes.Enabled = false;
            game.Debris:AddItem(p127.Motes, 2);
            p127.Motes = nil;
        end;

        return;
    end;

    if p126 then
        p126 = p126:FindFirstChild("Torso") or p126:FindFirstChild("UpperTorso") or (p126:FindFirstChild("MainBody") or p126:FindFirstChild("HumanoidRootPart"));
    end;

    local Thrall = FX:FindFirstChild("Thrall");

    if Thrall then
        Thrall = Thrall:FindFirstChild("Parts");
    end;

    if Thrall then
        Thrall = Thrall:FindFirstChild("Motes");
    end;

    if not (p126 and Thrall) then
        return;
    end;

    if not p127.Motes then
        p127.Motes = Thrall:Clone();
        p127.Motes.Parent = p126;
        p127.Motes.Enabled = true;
    end;

    p127.Motes.Rate = u3[Attribute] or (Attribute >= 60 and 11 or 5);
end;

function v4.ThrallGlazeOn(p128, p129, p130) -- Line: 382
    -- upvalues: FX (copy), u1 (copy), Random_new_ret (copy), u2 (copy), GameSpeed (copy), RunService (copy)
    local Thrall = FX:FindFirstChild("Thrall");

    if Thrall then
        Thrall = Thrall:FindFirstChild("Parts");
    end;

    if Thrall then
        Thrall = Thrall:FindFirstChild("Glaze");
    end;

    if not Thrall then
        return;
    end;

    local Children = Thrall:GetChildren();

    if #Children == 0 then
        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "ThrallGlaze";
    Folder.Archivable = false;
    Folder.Parent = p129;
    local v131 = {};

    for i, v in ipairs(u1) do
        local v132 = p129:FindFirstChild(v[1]);

        if v132 and v132:IsA("BasePart") then
            local v133 = Children[Random_new_ret:NextInteger(1, #Children)];
            local u134 = Random_new_ret:NextNumber(0.9, 1.1) * v[4] / (v133:GetAttribute("Height") or 2);
            local CFrame_new_ret = CFrame.new(v[2]);
            local Unit = v[3].Unit;
            local v135 = Unit:Cross(Vector3.new(0, 1, 0));

            if v135.Magnitude < 0.1 then
                v135 = Unit:Cross(Vector3.new(1, 0, 0));
            end;

            local v136 = CFrame_new_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), v135.Unit, Unit);
            local CFrame_Angles = CFrame.Angles;
            local v137 = Random_new_ret:NextNumber(-15, 15);
            local math_rad_ret = math.rad(v137);
            local v138 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v139 = Random_new_ret:NextNumber(-15, 15);
            local u140 = v136 * CFrame_Angles(math_rad_ret, v138, (math.rad(v139))) * CFrame.new(0, -0.1, 0);
            local u141 = {};

            for _, child in ipairs(v133:GetChildren()) do
                if child:IsA("BasePart") then
                    local v142 = child:Clone();
                    local v143 = u2[string.match(child.Name, "_(%w+)$") or ""];

                    if v143 then
                        v142.Material = Enum.Material.Glass;
                        v142.Color = v143[1];
                        v142.Transparency = v143[2];
                    end;

                    v142.Size = child.Size * u134 * 0.02;
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v132;
                    Weld.Part1 = v142;
                    Weld.C0 = u140 * CFrame.new(child.CFrame.Position * u134 * 0.02) * child.CFrame.Rotation;
                    Weld.Parent = v142;
                    v142.Parent = Folder;
                    table.insert(u141, {
                        Part = v142,
                        Weld = Weld,
                        Offset = child.CFrame,
                        Size = child.Size,
                        Base = v142.Transparency
                    });
                end;
            end;

            table.insert(v131, {
                Host = v132,
                Pieces = u141
            });
            GameSpeed.Delay((i - 1) * 0.035, function() -- Line: 419
                -- upvalues: Folder (copy), u141 (copy), u134 (copy), u140 (copy), GameSpeed (ref), RunService (ref)
                local function u146(p144) -- Line: 420
                    -- upvalues: Folder (ref), u141 (ref), u134 (ref), u140 (ref)
                    if not Folder.Parent then
                        return false;
                    end;

                    local v145 = p144 - 1;
                    local math_max_ret = math.max(1 + 2.70158 * v145 * v145 * v145 + 1.70158 * v145 * v145, 0.02);

                    for _, v2 in ipairs(u141) do
                        if v2.Weld.Parent then
                            v2.Part.Size = v2.Size * u134 * math_max_ret;
                            v2.Weld.C0 = u140 * CFrame.new(v2.Offset.Position * u134 * math_max_ret) * v2.Offset.Rotation;
                        end;
                    end;
                end;

                local u147 = GameSpeed.Clock();
                local u148 = nil;
                local u149 = 0.4;
                local u150 = nil;
                u148 = RunService.Heartbeat:Connect(function() -- Line: 106
                    -- upvalues: GameSpeed (ref), u147 (copy), u149 (copy), u146 (copy), u148 (ref), u150 (copy)
                    local v151 = (GameSpeed.Clock() - u147) / u149;
                    local math_clamp_ret = math.clamp(v151, 0, 1);
                    local v152 = u146(math_clamp_ret);

                    if math_clamp_ret >= 1 or v152 == false then
                        u148:Disconnect();

                        if u150 then
                            u150();
                        end;
                    end;
                end);
            end);
        end;
    end;

    local Thrall2 = FX:FindFirstChild("Thrall");

    if Thrall2 then
        Thrall2 = Thrall2:FindFirstChild("Parts");
    end;

    if Thrall2 then
        Thrall2 = Thrall2:FindFirstChild("Glints");
    end;

    if p129 then
        p129 = p129:FindFirstChild("Torso") or p129:FindFirstChild("UpperTorso") or (p129:FindFirstChild("MainBody") or p129:FindFirstChild("HumanoidRootPart"));
    end;

    if Thrall2 then
        if p129 then
            Thrall2 = Thrall2:Clone();
        else
            Thrall2 = p129;
        end;
    end;

    if Thrall2 then
        Thrall2.Parent = p129;
        Thrall2.Enabled = true;
    end;

    p130.Glaze = {
        Holder = Folder,
        Shards = v131,
        Glints = Thrall2
    };
end;

function v4.ThrallGlazeOff(p153, p154) -- Line: 443
    -- upvalues: Random_new_ret (copy), GameSpeed (copy), RunService (copy)
    local Glaze = p154.Glaze;
    p154.Glaze = nil;

    if not Glaze then
        return;
    end;

    if Glaze.Glints then
        Glaze.Glints.Enabled = false;
        game.Debris:AddItem(Glaze.Glints, 1);
    end;

    local u155 = {};

    for _, v in ipairs(Glaze.Shards) do
        local Position = v.Host.Position;

        for _, v2 in ipairs(v.Pieces) do
            local Part = v2.Part;

            if Part.Parent then
                v2.Weld:Destroy();
                local v156 = Part.Position - Position;
                local v157 = (v156.Magnitude > 0.01 and v156.Unit or Vector3.new(0, 1, 0)) * Random_new_ret:NextNumber(6, 11);
                local v158 = Random_new_ret:NextNumber(5, 9);
                Part.AssemblyLinearVelocity = v157 + Vector3.new(0, v158, 0);
                local v159 = Random_new_ret:NextNumber(-8, 8);
                local v160 = Random_new_ret:NextNumber(-8, 8);
                Part.AssemblyAngularVelocity = Vector3.new(v159, v160, Random_new_ret:NextNumber(-8, 8));
                table.insert(u155, v2);
            end;
        end;
    end;

    local function u162(p161) -- Line: 466
        -- upvalues: u155 (copy)
        for _, v in ipairs(u155) do
            if v.Part.Parent then
                v.Part.Transparency = v.Base + (1 - v.Base) * p161;
            end;
        end;
    end;

    local function u163() -- Line: 472
        -- upvalues: Glaze (copy)
        Glaze.Holder:Destroy();
    end;

    local u164 = GameSpeed.Clock();
    local u165 = nil;
    local u166 = 0.5;
    u165 = RunService.Heartbeat:Connect(function() -- Line: 106
        -- upvalues: GameSpeed (ref), u164 (copy), u166 (copy), u162 (copy), u165 (ref), u163 (copy)
        local v167 = (GameSpeed.Clock() - u164) / u166;
        local math_clamp_ret = math.clamp(v167, 0, 1);
        local v168 = u162(math_clamp_ret);

        if math_clamp_ret >= 1 or v168 == false then
            u165:Disconnect();

            if u163 then
                u163();
            end;
        end;
    end);
end;

function v4.ThrallCrust(p169, p170, p171) -- Line: 477
    local v172 = p170:GetAttribute("Amberglazed") == true;

    if v172 and not p171.Glaze then
        p169:ThrallGlazeOn(p170, p171);

        return;
    end;

    if not v172 and p171.Glaze then
        p169:ThrallGlazeOff(p171);
    end;
end;

function v4.ThrallWatchHero(u173, u174) -- Line: 486
    u173.ThrallHeroes = u173.ThrallHeroes or setmetatable({}, {
        __mode = "k"
    });

    if not (u174 and (u174:IsA("Model") and not u173.ThrallHeroes[u174])) then
        return;
    end;

    local u175 = {};
    u173.ThrallHeroes[u174] = u175;
    u174:GetAttributeChangedSignal("Amberglazed"):Connect(function() -- Line: 491
        -- upvalues: u173 (copy), u174 (copy), u175 (copy)
        u173:ThrallCrust(u174, u175);
    end);

    if u174:GetAttribute("Amberglazed") then
        u173:ThrallCrust(u174, u175);
    end;
end;

function v4.ThrallWatchEnemy(u176, u177) -- Line: 499
    u176.ThrallEnemies = u176.ThrallEnemies or {};

    if not u177:IsA("Model") or u176.ThrallEnemies[u177] then
        return;
    end;

    local u178 = {};
    u176.ThrallEnemies[u177] = u178;
    u177:GetAttributeChangedSignal("AmberShelter"):Connect(function() -- Line: 504
        -- upvalues: u176 (copy), u177 (copy), u178 (copy)
        u176:ThrallMotes(u177, u178);
    end);
    u176:ThrallMotes(u177, u178);
    task.defer(function() -- Line: 508
        -- upvalues: u177 (copy), u176 (copy), u178 (copy)
        if u177.Parent then
            local v179 = u177;
            local v180;

            if v179:FindFirstChild("Crack1", true) == nil then
                v180 = false;
            else
                v180 = v179:FindFirstChild("Chest", true) ~= nil;
            end;

            if v180 then
                u177:GetAttributeChangedSignal("AmberFlaring"):Connect(function() -- Line: 510
                    -- upvalues: u176 (ref), u177 (ref), u178 (ref)
                    u176:ThrallFlaring(u177, u178);
                end);
                u177.ChildAdded:Connect(function(p181) -- Line: 513
                    -- upvalues: u176 (ref), u177 (ref), u178 (ref)
                    if p181.Name == "AmberLinkTarget" then
                        u176:ThrallBeam(u177, u178);
                    end;
                end);
                u177.ChildRemoved:Connect(function(p182) -- Line: 518
                    -- upvalues: u176 (ref), u178 (ref)
                    if p182.Name == "AmberLinkTarget" then
                        u176:ThrallBeamStop(u178);
                    end;
                end);
                u176:ThrallFlaring(u177, u178);
                u176:ThrallBeam(u177, u178);
            end;
        end;
    end);
    u177.AncestryChanged:Connect(function() -- Line: 526
        -- upvalues: u177 (copy), u176 (copy), u178 (copy)
        if u177.Parent then
            return;
        end;

        u176:ThrallBeamStop(u178);

        if u178.Motes then
            u178.Motes:Destroy();
            u178.Motes = nil;
        end;

        if u178.Gathers then
            for _, v in ipairs(u178.Gathers) do
                v:Destroy();
            end;

            u178.Gathers = nil;
        end;

        u176.ThrallEnemies[u177] = nil;
    end);
end;

function v4.ThrallWatch(u183) -- Line: 543
    -- upvalues: Players (copy)
    task.spawn(function() -- Line: 544
        -- upvalues: u183 (copy)
        local Enemies = workspace:WaitForChild("Enemies");
        Enemies.ChildAdded:Connect(function(p184) -- Line: 546
            -- upvalues: u183 (ref)
            u183:ThrallWatchEnemy(p184);
        end);

        for _, child in ipairs(Enemies:GetChildren()) do
            u183:ThrallWatchEnemy(child);
        end;
    end);
    task.spawn(function() -- Line: 553
        -- upvalues: u183 (copy)
        local Players2 = workspace:WaitForChild("Players", 30);

        if not Players2 then
            return;
        end;

        Players2.ChildAdded:Connect(function(p185) -- Line: 556
            -- upvalues: u183 (ref)
            u183:ThrallWatchHero(p185);
        end);

        for _, child in ipairs(Players2:GetChildren()) do
            u183:ThrallWatchHero(child);
        end;
    end);

    for _, v in ipairs(Players:GetPlayers()) do
        if v.Character then
            u183:ThrallWatchHero(v.Character);
        end;

        v.CharacterAdded:Connect(function(p186) -- Line: 567
            -- upvalues: u183 (copy)
            u183:ThrallWatchHero(p186);
        end);
    end;

    Players.PlayerAdded:Connect(function(p187) -- Line: 571
        -- upvalues: u183 (copy)
        p187.CharacterAdded:Connect(function(p188) -- Line: 572
            -- upvalues: u183 (ref)
            u183:ThrallWatchHero(p188);
        end);
    end);
end;

return v4;
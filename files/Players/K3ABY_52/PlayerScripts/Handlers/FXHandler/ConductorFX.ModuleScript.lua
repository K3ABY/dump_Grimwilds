-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(96, 170, 150);
local Color3_fromRGB_ret2 = Color3.fromRGB(232, 255, 248);
local Color3_fromRGB_ret3 = Color3.fromRGB(70, 150, 128);
local Color3_fromRGB_ret4 = Color3.fromRGB(196, 255, 236);
local u1 = { 0.8, 1.3, 1.9, 2.6, 3.4 };
local u2 = { 0, 0.45, 0.65, 0.85, 1 };
local u3 = { 0.3, 0.6 };
local v4 = {};

local function rootOf(p5) -- Line: 22
    if p5 then
        p5 = p5:FindFirstChild("HumanoidRootPart") or p5.PrimaryPart;
    end;

    return p5;
end;

local function point(p6, p7) -- Line: 26
    if p6 then
        p6 = p6:FindFirstChild(p7, true);
    end;

    return p6 and (p6:IsA("Attachment") and p6.WorldPosition) or nil;
end;

local function corePoint(p8) -- Line: 31
    local v9;

    if p8 then
        v9 = p8:FindFirstChild("BulbCore", true);
    else
        v9 = p8;
    end;

    local v10 = v9 and (v9:IsA("Attachment") and v9.WorldPosition) or nil;

    if not v10 then
        if p8 then
            v10 = p8:FindFirstChild("HumanoidRootPart") or p8.PrimaryPart;
        else
            v10 = p8;
        end;

        if v10 then
            if p8 then
                p8 = p8:FindFirstChild("HumanoidRootPart") or p8.PrimaryPart;
            end;

            v10 = p8.Position + Vector3.new(0, 4.2, 0);
        end;
    end;

    return v10;
end;

local function bodyPoint(p11) -- Line: 35
    if p11 then
        p11 = p11:FindFirstChild("Torso") or (p11:FindFirstChild("UpperTorso") or p11:FindFirstChild("HumanoidRootPart"));
    end;

    if p11 then
        p11 = p11.Position;
    end;

    return p11;
end;

local function mouthPoint(p12) -- Line: 40
    local v13;

    if p12 then
        v13 = p12:FindFirstChild("Mouth", true);
    else
        v13 = p12;
    end;

    if v13 and v13:IsA("Attachment") then
        return v13.WorldPosition;
    end;

    if p12 then
        p12 = p12:FindFirstChild("Torso") or (p12:FindFirstChild("UpperTorso") or p12:FindFirstChild("HumanoidRootPart"));
    end;

    if p12 then
        p12 = p12.Position;
    end;

    return p12;
end;

local function loopSound(p14, p15, p16) -- Line: 48
    -- upvalues: FX (copy), TweenService (copy)
    local v17 = FX.Sounds:FindFirstChild(p14);

    if not (v17 and p15) then
        return nil;
    end;

    local v18 = v17:Clone();
    v18.Looped = true;
    v18:SetAttribute("BaseVolume", v18.Volume);
    v18.Volume = 0;
    v18.Parent = p15;
    v18:Play();
    TweenService:Create(v18, TweenInfo.new(0.4), {
        Volume = v17.Volume * (p16 or 1)
    }):Play();

    return v18;
end;

local function fadeSound(p19, p20) -- Line: 61
    -- upvalues: TweenService (copy)
    if not (p19 and p19.Parent) then
        return;
    end;

    TweenService:Create(p19, TweenInfo.new(p20 or 0.3), {
        Volume = 0
    }):Play();
    game.Debris:AddItem(p19, (p20 or 0.3) + 0.1);
end;

function v4.BulbSkins(p21, p22) -- Line: 67
    local v23 = {};

    for i = 1, 6 do
        local v24 = p22:FindFirstChild("BulbSkin" .. i, true);
        local v25;

        if v24 then
            table.insert(v23, v24);
            v25 = i;
        else
            v25 = i;
        end;
    end;

    return v23;
end;

function v4.BulbStopCrawl(p26, p27) -- Line: 78
    for _, v in ipairs(p27.Beams or {}) do
        v:Destroy();
    end;

    p27.Beams = {};
end;

function v4.BulbStop(p28, p29) -- Line: 85
    -- upvalues: fadeSound (copy)
    if p29.Loop then
        p29.Loop:Disconnect();
        p29.Loop = nil;
    end;

    p28:BulbStopCrawl(p29);
    fadeSound(p29.Hum, 0.4);
    fadeSound(p29.Crackle, 0.25);
    p29.Hum = nil;
    p29.Crackle = nil;
end;

function v4.BulbCrawl(p30, p31, p32, p33) -- Line: 97
    -- upvalues: FX (copy), Random_new_ret (copy)
    local Crawl = FX.Eel:FindFirstChild("Crawl");

    if not Crawl then
        return;
    end;

    local v34;

    if p33 >= 2 then
        v34 = p33 - 1 or 0;
    else
        v34 = 0;
    end;

    while v34 < #p32.Beams do
        table.remove(p32.Beams):Destroy();
    end;

    local Skins = p32.Skins;
    local BulbCore = p31:FindFirstChild("BulbCore", true);

    if #Skins < 2 or not BulbCore then
        return;
    end;

    while #p32.Beams < v34 do
        local v35 = Crawl:Clone();
        v35.Width0 = v35.Width0 * 1.6;
        v35.Width1 = v35.Width1 * 1.6;
        v35.Parent = BulbCore;
        table.insert(p32.Beams, v35);
    end;

    for i, v in ipairs(p32.Beams) do
        local v36;

        if p33 >= 4 and (i == 1 and BulbCore) then
            v36 = BulbCore;
        else
            v36 = Skins[Random_new_ret:NextInteger(1, #Skins)];
        end;

        local v37 = Skins[Random_new_ret:NextInteger(1, #Skins)];

        if v37 == v36 then
            v37 = BulbCore;
        end;

        v.Attachment0 = v36;
        v.Attachment1 = v37;
        v.CurveSize0 = Random_new_ret:NextNumber(-1.4, 1.4);
        v.CurveSize1 = Random_new_ret:NextNumber(-1.4, 1.4);
        v.TextureSpeed = Random_new_ret:NextNumber(-4, 4);
        v.Enabled = Random_new_ret:NextNumber() < 0.75;
    end;
end;

function v4.BulbStage(p38, p39, p40) -- Line: 129
    -- upvalues: loopSound (copy), u2 (copy), TweenService (copy), fadeSound (copy)
    local v41 = p39:GetAttribute("BulbCharge") or 0;
    local math_clamp_ret = math.clamp(v41, 0, 4);
    p40.Stage = math_clamp_ret;

    if p39 then
        p39 = p39:FindFirstChild("HumanoidRootPart") or p39.PrimaryPart;
    end;

    if math_clamp_ret > 0 and not p40.Hum then
        p40.Hum = loopSound("BulbHum", p39, u2[math_clamp_ret]);
    elseif p40.Hum then
        local v42 = p40.Hum:GetAttribute("BaseVolume") or p40.Hum.Volume;
        TweenService:Create(p40.Hum, TweenInfo.new(0.4), {
            Volume = v42 * u2[math_clamp_ret],
            PlaybackSpeed = math_clamp_ret * 0.06 + 1
        }):Play();

        if math_clamp_ret == 0 then
            fadeSound(p40.Hum, 0.4);
            p40.Hum = nil;
        end;
    end;

    if math_clamp_ret >= 4 and not p40.Crackle then
        p40.Crackle = loopSound("BulbOverload", p39, 1);

        return;
    end;

    if math_clamp_ret < 4 and p40.Crackle then
        fadeSound(p40.Crackle, 0.25);
        p40.Crackle = nil;
    end;
end;

function v4.BulbLoop(u43, u44, u45) -- Line: 151
    -- upvalues: RunService (copy), GameSpeed (copy), Random_new_ret (copy), u1 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), u3 (copy)
    local BulbLight = u44:FindFirstChild("BulbLight", true);
    local Core = u44:FindFirstChild("Core");
    local Veins = u44:FindFirstChild("Veins");
    local u46 = 0;
    local u47 = 0;
    u45.Loop = RunService.Heartbeat:Connect(function() -- Line: 156
        -- upvalues: u44 (copy), u43 (copy), u45 (copy), GameSpeed (ref), Random_new_ret (ref), BulbLight (copy), u1 (ref), Core (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), Veins (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), u46 (ref), u47 (ref), u3 (ref)
        if u44:GetAttribute("BulbPopped") or not u44.Parent then
            u43:BulbStop(u45);

            return;
        end;

        local v48 = GameSpeed.Clock();
        local v49 = u45.Stage or 0;
        local math_sin_ret = math.sin(v48 * (1.2 + v49 * 0.9) * 3.141592653589793);
        local v50 = v49 >= 4 and Random_new_ret:NextNumber(-0.25, 0.25) or 0;
        local math_clamp_ret = math.clamp(v49 / 4 + math_sin_ret * (0.05 + v49 * 0.025) + v50 * 0.3, 0, 1);

        if BulbLight then
            BulbLight.Brightness = (u1[v49] or 1) * (1 + math_sin_ret * (0.12 + v49 * 0.05) + v50) + (u45.Flash or 0);
        end;

        if Core and Core.Material == Enum.Material.Neon then
            Core.Color = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, math_clamp_ret);
        end;

        if Veins and Veins.Material == Enum.Material.Neon then
            Veins.Color = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret4, (math.clamp(math_clamp_ret * 1.1, 0, 1)));
        end;

        if u45.Flash and u45.Flash > 0 then
            u45.Flash = math.max(0, u45.Flash - 0.4);
        end;

        if u46 <= v48 then
            u46 = v48 + 0.08;
            u43:BulbCrawl(u44, u45, v49);
        end;

        if v49 >= 4 and u47 <= v48 then
            u47 = v48 + Random_new_ret:NextNumber(u3[1], u3[2]);
            local v51 = u45.Skins[Random_new_ret:NextInteger(1, (math.max(1, #u45.Skins)))];

            if v51 and u43.EelBurst then
                u43:EelBurst("LampPop", v51.WorldPosition);
            end;
        end;
    end);
end;

function v4.BulbWatchEnemy(u52, u53) -- Line: 192
    u52.BulbEntries = u52.BulbEntries or {};

    if u52.BulbEntries[u53] or not u53:IsA("Model") then
        return;
    end;

    task.defer(function() -- Line: 195
        -- upvalues: u52 (copy), u53 (copy)
        if u52.BulbEntries[u53] then
            return;
        end;

        local HumanoidRootPart = u53:WaitForChild("HumanoidRootPart", 5);

        if HumanoidRootPart then
            HumanoidRootPart = HumanoidRootPart:WaitForChild("BulbCore", 1);
        end;

        if not HumanoidRootPart then
            return;
        end;

        local u54 = {
            Stage = 0,
            Beams = {},
            Skins = u52:BulbSkins(u53)
        };
        u52.BulbEntries[u53] = u54;
        u53:GetAttributeChangedSignal("BulbCharge"):Connect(function() -- Line: 202
            -- upvalues: u52 (ref), u53 (ref), u54 (copy)
            u52:BulbStage(u53, u54);
        end);
        u53.AncestryChanged:Connect(function() -- Line: 205
            -- upvalues: u53 (ref), u52 (ref), u54 (copy)
            if not u53.Parent then
                u52:BulbStop(u54);
                u52.BulbEntries[u53] = nil;
            end;
        end);
        u52:BulbStage(u53, u54);
        u52:BulbLoop(u53, u54);
    end);
end;

function v4.ConductorWatch(u55) -- Line: 216
    local Enemies = workspace:WaitForChild("Enemies");
    Enemies.ChildAdded:Connect(function(p56) -- Line: 218
        -- upvalues: u55 (copy)
        u55:BulbWatchEnemy(p56);
    end);

    for _, child in ipairs(Enemies:GetChildren()) do
        u55:BulbWatchEnemy(child);
    end;
end;

function v4.BulbFlash(p57, p58, p59) -- Line: 226
    local v60 = p57.BulbEntries and p57.BulbEntries[p58];

    if v60 then
        v60.Flash = math.max(v60.Flash or 0, p59);
    end;
end;

function v4.BulbCharge(u61, u62, p63, u64) -- Line: 233
    -- upvalues: GameSpeed (copy), Random_new_ret (copy)
    local v65;

    if u62 then
        v65 = u62:FindFirstChild("BulbCore", true);
    else
        v65 = u62;
    end;

    local u66 = v65 and (v65:IsA("Attachment") and v65.WorldPosition) or nil;

    if not u66 then
        if u62 then
            u66 = u62:FindFirstChild("HumanoidRootPart") or u62.PrimaryPart;
        else
            u66 = u62;
        end;

        if u66 then
            local v67;

            if u62 then
                v67 = u62:FindFirstChild("HumanoidRootPart") or u62.PrimaryPart;
            else
                v67 = u62;
            end;

            u66 = v67.Position + Vector3.new(0, 4.2, 0);
        end;
    end;

    if not u66 then
        return;
    end;

    if p63 then
        local v68;

        if p63 then
            v68 = p63:FindFirstChild("Mouth", true);
        else
            v68 = p63;
        end;

        if v68 and v68:IsA("Attachment") then
            p63 = v68.WorldPosition;
        else
            if p63 then
                p63 = p63:FindFirstChild("Torso") or (p63:FindFirstChild("UpperTorso") or p63:FindFirstChild("HumanoidRootPart"));
            end;

            if p63 then
                p63 = p63.Position;
            end;
        end;

        if p63 and u61.EelBolt then
            u61:EelBolt(p63, u66, 0.85, 0.34);
        end;
    else
        local v69;

        if u62 then
            v69 = u62:FindFirstChild("BulbBase", true);
        else
            v69 = u62;
        end;

        local v70 = v69 and (v69:IsA("Attachment") and v69.WorldPosition) or nil;

        if v70 and u61.EelBolt then
            u61:EelBolt(v70, u66, 0.55, 0.3);
            u61:EelBurst("SplashDrops", v70);
        end;
    end;

    GameSpeed.Delay(0.12, function() -- Line: 248
        -- upvalues: u61 (copy), u66 (copy), u62 (copy), Random_new_ret (ref), u64 (copy)
        if u61.EelBurst then
            u61:EelBurst("Hit", u66);

            for _, v in ipairs(u61:BulbSkins(u62)) do
                if Random_new_ret:NextNumber() < 0.5 then
                    u61:EelBurst("LampPop", v.WorldPosition);
                end;
            end;
        end;

        u61:BulbFlash(u62, 2 + (u64 or 1));
        local v71 = u62;

        if v71 then
            v71 = v71:FindFirstChild("HumanoidRootPart") or v71.PrimaryPart;
        end;

        u61:PlaySound("BulbChargeUp", v71);
    end);
end;

function v4.BulbBurst(u72, u73, p74) -- Line: 262
    -- upvalues: GameSpeed (copy)
    local v75;

    if u73 then
        v75 = u73:FindFirstChild("BulbCore", true);
    else
        v75 = u73;
    end;

    local u76 = v75 and (v75:IsA("Attachment") and v75.WorldPosition) or nil;

    if not u76 then
        if u73 then
            u76 = u73:FindFirstChild("HumanoidRootPart") or u73.PrimaryPart;
        else
            u76 = u73;
        end;

        if u76 then
            local v77;

            if u73 then
                v77 = u73:FindFirstChild("HumanoidRootPart") or u73.PrimaryPart;
            else
                v77 = u73;
            end;

            u76 = v77.Position + Vector3.new(0, 4.2, 0);
        end;
    end;

    if not u76 then
        return;
    end;

    local v78;

    if u73 then
        v78 = u73:FindFirstChild("HumanoidRootPart") or u73.PrimaryPart;
    else
        v78 = u73;
    end;

    u72:PlaySound("BulbBurst", v78);
    u72:BulbFlash(u73, 10);

    if u72.EelBurst then
        u72:EelBurst("Blowout", u76);
        u72:EelBurst("Hit", u76);
        local v79;

        if u73 then
            v79 = u73:FindFirstChild("BulbBase", true);
        else
            v79 = u73;
        end;

        local v80 = v79 and (v79:IsA("Attachment") and v79.WorldPosition) or nil;

        if v80 then
            for i = 1, 6 do
                local v81 = i / 6 * 3.141592653589793 * 2;
                local v82 = math.cos(v81) * 3.2;
                local v83 = math.sin(v81) * 3.2;
                u72:EelBurst("SplashDrops", v80 + Vector3.new(v82, 0, v83));
                local _ = i;
            end;

            u72:EelBurst("SplashSpray", v80 + Vector3.new(0, 3, 0));
        end;
    end;

    if u72.CameraShake then
        u72:CameraShake(0.35, 0.3);
    end;

    for i, v in ipairs(p74 or {}) do
        GameSpeed.Delay(0.45 + (i - 1) * 0.12 - 0.06, function() -- Line: 284
            -- upvalues: v (copy), u73 (copy), u76 (copy), u72 (copy)
            local v84 = v;

            if v84 then
                v84 = v84:FindFirstChild("Torso") or (v84:FindFirstChild("UpperTorso") or v84:FindFirstChild("HumanoidRootPart"));
            end;

            if v84 then
                v84 = v84.Position;
            end;

            local v85 = u73;
            local v86;

            if v85 then
                v86 = v85:FindFirstChild("BulbCore", true);
            else
                v86 = v85;
            end;

            local v87 = v86 and (v86:IsA("Attachment") and v86.WorldPosition) or nil;

            if not v87 then
                if v85 then
                    v87 = v85:FindFirstChild("HumanoidRootPart") or v85.PrimaryPart;
                else
                    v87 = v85;
                end;

                if v87 then
                    if v85 then
                        v85 = v85:FindFirstChild("HumanoidRootPart") or v85.PrimaryPart;
                    end;

                    v87 = v85.Position + Vector3.new(0, 4.2, 0);
                end;
            end;

            local v88 = v87 or u76;

            if not (v84 and u72.EelBolt) then
                return;
            end;

            u72:EelBolt(v88, v84, 1.25, 0.42);
            u72:EelBurst("Hit", v84, v84 - v88);
            local v89 = v;

            if v89 then
                v89 = v89:FindFirstChild("HumanoidRootPart") or v89.PrimaryPart;
            end;

            if v89 and u72.GroundCFrame then
                u72:EelBurst("SplashSpray", u72:GroundCFrame(v89, { v }).Position + Vector3.new(0, 3.2, 0));
            end;

            u72:PlaySound("EelArcJump", v89);
        end);
    end;
end;

function v4.BulbPop(u90, p91, p92, u93) -- Line: 299
    -- upvalues: GameSpeed (copy)
    local v94;

    if p91 then
        v94 = p91:FindFirstChild("BulbCore", true);
    else
        v94 = p91;
    end;

    local u95 = v94 and (v94:IsA("Attachment") and v94.WorldPosition) or nil;

    if not u95 then
        if p91 then
            u95 = p91:FindFirstChild("HumanoidRootPart") or p91.PrimaryPart;
        else
            u95 = p91;
        end;

        if u95 then
            local v96;

            if p91 then
                v96 = p91:FindFirstChild("HumanoidRootPart") or p91.PrimaryPart;
            else
                v96 = p91;
            end;

            u95 = v96.Position + Vector3.new(0, 4.2, 0);
        end;
    end;

    if not u95 then
        return;
    end;

    local v97;

    if p91 then
        v97 = p91:FindFirstChild("HumanoidRootPart") or p91.PrimaryPart;
    else
        v97 = p91;
    end;

    local v98 = u90.BulbEntries and u90.BulbEntries[p91];

    if v98 then
        u90:BulbStop(v98);
    end;

    u90:PlaySound("BulbPop", v97);

    if u90.EelBurst then
        u90:EelBurst("Blowout", u95);
        u90:EelBurst("Steam", u95);

        if p91 then
            p91 = p91:FindFirstChild("BulbBase", true);
        end;

        local v99 = p91 and (p91:IsA("Attachment") and p91.WorldPosition) or nil;

        if v99 then
            u90:EelBurst("SplashSpray", v99 + Vector3.new(0, 2.5, 0));
        end;
    end;

    if u90.CameraShake then
        u90:CameraShake(0.15 + 0.05 * (u93 or 0), 0.22);
    end;

    if (u93 or 0) <= 0 then
        return;
    end;

    for i, v in ipairs(p92 or {}) do
        GameSpeed.Delay(0.3 + (i - 1) * 0.05, function() -- Line: 321
            -- upvalues: v (copy), u90 (copy), u95 (copy), u93 (copy)
            local v100 = v;

            if v100 then
                v100 = v100:FindFirstChild("Torso") or (v100:FindFirstChild("UpperTorso") or v100:FindFirstChild("HumanoidRootPart"));
            end;

            if v100 then
                v100 = v100.Position;
            end;

            if not (v100 and u90.EelBolt) then
                return;
            end;

            u90:EelBolt(u95, v100, 0.45 + 0.15 * u93, 0.3);
            u90:EelBurst("Hit", v100, v100 - u95);
        end);
    end;
end;

function v4.BulbFizzle(p101, u102) -- Line: 330
    -- upvalues: GameSpeed (copy)
    local v103;

    if u102 then
        v103 = u102:FindFirstChild("BulbCore", true);
    else
        v103 = u102;
    end;

    local v104 = v103 and (v103:IsA("Attachment") and v103.WorldPosition) or nil;

    if not v104 then
        if u102 then
            v104 = u102:FindFirstChild("HumanoidRootPart") or u102.PrimaryPart;
        else
            v104 = u102;
        end;

        if v104 then
            local v105;

            if u102 then
                v105 = u102:FindFirstChild("HumanoidRootPart") or u102.PrimaryPart;
            else
                v105 = u102;
            end;

            v104 = v105.Position + Vector3.new(0, 4.2, 0);
        end;
    end;

    local v106 = p101.BulbEntries and p101.BulbEntries[u102];

    if v106 then
        p101:BulbStop(v106);
    end;

    local v107;

    if u102 then
        v107 = u102:FindFirstChild("HumanoidRootPart") or u102.PrimaryPart;
    else
        v107 = u102;
    end;

    p101:PlaySound("BulbFizzle", v107);

    if u102 then
        u102 = u102:FindFirstChild("BulbLight", true);
    end;

    if u102 then
        for i, v in ipairs({ 2.5, 0.4, 1.6, 0.2, 0.8, 0 }) do
            GameSpeed.Delay(i * 0.09, function() -- Line: 340
                -- upvalues: u102 (copy), v (copy)
                if u102.Parent then
                    u102.Brightness = v;
                end;
            end);
        end;
    end;

    if v104 and p101.EelBurst then
        p101:EelBurst("Steam", v104);
    end;
end;

return v4;
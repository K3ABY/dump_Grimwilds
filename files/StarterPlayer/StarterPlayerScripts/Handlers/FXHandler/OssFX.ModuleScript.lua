-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(176, 140, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(232, 220, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(236, 226, 255);
local u1 = {};

local function hitFlash(p2) -- Line: 15
    -- upvalues: Color3_fromRGB_ret3 (copy), TweenService (copy), GameSpeed (copy)
    local Lighting = game:GetService("Lighting");
    local OssHitFlash = Lighting:FindFirstChild("OssHitFlash");

    if not OssHitFlash then
        OssHitFlash = Instance.new("ColorCorrectionEffect");
        OssHitFlash.Name = "OssHitFlash";
        OssHitFlash.Brightness = 0;
        OssHitFlash.TintColor = Color3.new(1, 1, 1);
        OssHitFlash.Parent = Lighting;
    end;

    OssHitFlash.Brightness = 0.22 * p2;
    OssHitFlash.TintColor = Color3.new(1, 1, 1):Lerp(Color3_fromRGB_ret3, (math.clamp(p2, 0, 1)));
    TweenService:Create(OssHitFlash, GameSpeed.TweenInfo(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play();
end;

local function kit() -- Line: 30
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild("Maw");
end;

local function scytheHead(p3) -- Line: 34
    local v4;

    if p3 then
        v4 = p3:FindFirstChild("Ossarch Scythe");
    else
        v4 = p3;
    end;

    if v4 then
        v4 = v4:FindFirstChild("WRune") or v4:FindFirstChild("WBone");
    end;

    if v4 then
        p3 = v4;
    elseif p3 then
        p3 = p3:FindFirstChild("RightGrip") or p3:FindFirstChild("HumanoidRootPart");
    end;

    return p3;
end;

local function setEmitters(p5, p6) -- Line: 40
    for _, descendant in ipairs(p5:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p6;
        end;
    end;
end;

local function hold(p7, p8, p9) -- Line: 48
    -- upvalues: setEmitters (copy), GameSpeed (copy)
    if not (p7 and p8) then
        return;
    end;

    local u10 = p8:Clone();
    u10.Parent = p7;
    u10.CFrame = CFrame.new();
    setEmitters(u10, true);
    GameSpeed.Delay(p9, function() -- Line: 54
        -- upvalues: setEmitters (ref), u10 (copy)
        setEmitters(u10, false);
        game.Debris:AddItem(u10, 1.2);
    end);
end;

function u1.OssSigilOn(p11, p12) -- Line: 60
    -- upvalues: Color3_fromRGB_ret2 (copy), TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret (copy)
    local Head = p12:FindFirstChild("Head");

    if not Head then
        return nil;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "OssSentenceSigil";
    BillboardGui.Size = UDim2.fromScale(3.6, 3.6);
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 2.9, 0);
    BillboardGui.LightInfluence = 0;
    BillboardGui.AlwaysOnTop = false;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(0.2, 0.2);
    ImageLabel.Image = "rbxassetid://107426926357899";
    ImageLabel.ImageColor3 = Color3_fromRGB_ret2;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.Parent = BillboardGui;
    BillboardGui.Parent = Head;
    TweenService:Create(ImageLabel, GameSpeed.TweenInfo(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        ImageTransparency = 0.1,
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = Color3_fromRGB_ret
    }):Play();

    return {
        Spin = 0,
        Gui = BillboardGui,
        Image = ImageLabel
    };
end;

function u1.OssSigilOff(p13, p14) -- Line: 83
    -- upvalues: TweenService (copy)
    if not (p14 and p14.Gui.Parent) then
        return;
    end;

    TweenService:Create(p14.Image, TweenInfo.new(0.3), {
        ImageTransparency = 1,
        Size = UDim2.fromScale(1.4, 1.4)
    }):Play();
    game.Debris:AddItem(p14.Gui, 0.35);
end;

function u1.OssWatch(p15) -- Line: 89
    -- upvalues: u1 (copy), RunService (copy), GameSpeed (copy)
    local v16 = getmetatable(p15) or {};
    local v17 = rawget(v16, "SkillHooks") or p15.SkillHooks;

    if not v17 then
        v17 = {};
        local v18 = getmetatable(p15);

        if v18 then
            v18.SkillHooks = v17;
        else
            p15.SkillHooks = v17;
        end;
    end;

    for i, v in pairs(u1.SkillHooks) do
        v17[i] = v;
    end;

    local u19 = {};
    RunService.Heartbeat:Connect(function(p20) -- Line: 104
        -- upvalues: GameSpeed (ref), u19 (copy)
        local v21 = p20 * GameSpeed.Get();

        for _, v in pairs(u19) do
            if v.Image.Parent then
                v.Spin = (v.Spin + v21 * 40) % 360;
                v.Image.Rotation = v.Spin;
            end;
        end;
    end);

    while true do
        local v22 = {};
        local Players = workspace:FindFirstChild("Players");

        if Players then
            for _, child in ipairs(Players:GetChildren()) do
                if child:GetAttribute("Sentenced") then
                    v22[child] = true;

                    if not u19[child] then
                        u19[child] = p15:OssSigilOn(child);
                    end;
                end;
            end;
        end;

        for i, v in pairs(u19) do
            if not v22[i] then
                p15:OssSigilOff(v);
                u19[i] = nil;
            end;
        end;

        task.wait(0.15);
    end;
end;

u1.SkillHooks = {
    OssReap = function(p23, p24, p25, p26) -- Line: 137, Name: OssReap
        -- upvalues: GameSpeed (copy), hitFlash (copy)
        if p26 == "Start" then
            GameSpeed.Delay(1.3, function() -- Line: 139
                -- upvalues: hitFlash (ref)
                hitFlash(0.7);
            end);
        end;
    end,

    OssWideReap = function(p27, p28, p29, p30) -- Line: 144, Name: OssWideReap
        -- upvalues: GameSpeed (copy), hitFlash (copy)
        if p30 == "Start" then
            GameSpeed.Delay(1.78, function() -- Line: 146
                -- upvalues: hitFlash (ref)
                hitFlash(0.6);
            end);
        end;
    end,

    OssSentence = function(p31, p32, p33, p34) -- Line: 151, Name: OssSentence
        -- upvalues: FX (copy), hold (copy), scytheHead (copy), GameSpeed (copy), hitFlash (copy)
        if p34 ~= "Start" then
            if p34 == "Mark" then
                p31:CameraShake(0.15, 0.25);

                return;
            end;

            if p34 == "Fall" then
                GameSpeed.Delay(0.12, function() -- Line: 158
                    -- upvalues: hitFlash (ref)
                    hitFlash(1);
                end);
            end;

            return;
        end;

        local Maw = FX.Skills:FindFirstChild("Maw");
        local v35 = scytheHead(p32);

        if Maw then
            Maw = Maw:FindFirstChild("Charge");
        end;

        hold(v35, Maw, 2.5);
    end,

    OssRaiseChant = function(p36, p37, p38, p39) -- Line: 163, Name: OssRaiseChant
        -- upvalues: FX (copy), hold (copy), scytheHead (copy)
        if p39 == "Start" then
            local Maw = FX.Skills:FindFirstChild("Maw");
            local v40 = scytheHead(p37);

            if Maw then
                Maw = Maw:FindFirstChild("LanternGlow");
            end;

            hold(v40, Maw, 0.8500000000000001);
        end;
    end,

    OssMaskSplits = function(p41, p42, p43, p44) -- Line: 169, Name: OssMaskSplits
        -- upvalues: GameSpeed (copy), hitFlash (copy)
        if p44 == "Split" then
            GameSpeed.Delay(0.1, function() -- Line: 171
                -- upvalues: hitFlash (ref)
                hitFlash(0.5);
            end);
        end;
    end
};

return u1;
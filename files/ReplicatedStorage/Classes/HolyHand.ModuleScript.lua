-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ContentProvider = game:GetService("ContentProvider");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local u1 = {};
local TweenInfo_new_ret = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u2 = {};
u2.__index = u2;
local u3 = nil;

local function getTemplate() -- Line: 15
    -- upvalues: ReplicatedStorage (copy)
    local Storage = ReplicatedStorage:FindFirstChild("Storage");

    if Storage then
        Storage = Storage:FindFirstChild("FX");
    end;

    if Storage then
        Storage = Storage:FindFirstChild("Skills");
    end;

    if Storage then
        Storage = Storage:FindFirstChild("Priest");
    end;

    if Storage then
        Storage = Storage:FindFirstChild("HolyHand");
    end;

    return Storage;
end;

local function aspectName(p4) -- Line: 23
    return p4 == "Wrath" and "Wrath" or "Mercy";
end;

local function applyAspect(p5, p6) -- Line: 27
    for _, descendant in ipairs(p5:GetDescendants()) do
        local v7 = descendant;

        for i, v in pairs(descendant:GetAttributes()) do
            if string.sub(i, 1, #p6) == p6 then
                local string_sub_ret = string.sub(i, #p6 + 1);

                if string_sub_ret ~= "Enabled" and (string_sub_ret ~= "EmitCount" and not v7:IsA("Light")) then
                    v7[string_sub_ret] = v;
                end;
            end;
        end;
    end;
end;

local function colourAt(p8, p9) -- Line: 40
    local Keypoints = p8.Keypoints;

    for i = 1, #Keypoints - 1 do
        local v10 = Keypoints[i];
        local v11 = Keypoints[i + 1];

        if p9 <= v11.Time then
            local v12 = v11.Time - v10.Time;

            return v10.Value:Lerp(v11.Value, v12 > 0 and (p9 - v10.Time) / v12 or 0);
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

local function numberAt(p13, p14) -- Line: 52
    local Keypoints = p13.Keypoints;

    for i = 1, #Keypoints - 1 do
        local v15 = Keypoints[i];
        local v16 = Keypoints[i + 1];

        if p14 <= v16.Time then
            local v17 = v16.Time - v15.Time;

            return v15.Value + (v16.Value - v15.Value) * (v17 > 0 and (p14 - v15.Time) / v17 or 0);
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

local function squarePoint(p18, p19, p20) -- Line: 64
    local math_cos_ret = math.cos(p18);
    local math_sin_ret = math.sin(p18);
    local v21 = p19 / (math.abs(math_cos_ret) ^ p20 + math.abs(math_sin_ret) ^ p20) ^ (1 / p20);

    return v21 * math_cos_ret, v21 * math_sin_ret;
end;

local function threadPath(p22, p23) -- Line: 70
    local v24 = p22:GetAttribute("ThreadTurns") or 1.25;
    local v25 = p22:GetAttribute("ThreadTop") or 0.2;
    local v26 = p22:GetAttribute("ThreadBottom") or -0.92;
    local v27 = p22:GetAttribute("ThreadRadius") or 0.62;
    local v28 = p22:GetAttribute("ThreadSquare") or 4;
    local v29 = {};
    local v30 = { 0 };

    for i = 0, 240 do
        local v31 = i / 240;
        local v32 = p23 + v31 * v24 * 3.141592653589793 * 2;
        local math_cos_ret = math.cos(v32);
        local math_sin_ret = math.sin(v32);
        local v33 = v27 / (math.abs(math_cos_ret) ^ v28 + math.abs(math_sin_ret) ^ v28) ^ (1 / v28);
        v29[i + 1] = Vector3.new(v33 * math_cos_ret, v25 + (v26 - v25) * v31, v33 * math_sin_ret);
        local v34;

        if i > 0 then
            v30[i + 1] = v30[i] + (v29[i + 1] - v29[i]).Magnitude;
            v34 = i;
        else
            v34 = i;
        end;
    end;

    return v29, v30, v24;
end;

local function sampleAt(p35, p36, p37) -- Line: 89
    local v38 = #p36;
    local v39 = 1;

    while v38 - v39 > 1 do
        local v40 = (v39 + v38) // 2;

        if p36[v40] < p37 then
            v39 = v40;
            v40 = v38;
        end;

        v38 = v40;
    end;

    local v41 = p36[v38] - p36[v39];

    return p35[v39]:Lerp(p35[v38], v41 > 0 and ((p37 - p36[v39]) / v41 or 0) or 0), (p35[v38] - p35[v39]).Unit;
end;

local function frameAlong(p42, p43) -- Line: 104
    return CFrame.lookAt(p42, p42 + p43) * CFrame.Angles(0, 1.5707963267948966, 0);
end;

local function step() -- Line: 108
    -- upvalues: u1 (copy), u3 (ref)
    for i in pairs(u1) do
        local Arm = i.Arm;

        if Arm.Parent and i.Palm.Parent then
            i.Palm.CFrame = CFrame.new(i.Offset) * Arm.CFrame.Rotation:Inverse();
        else
            i:Destroy();
        end;
    end;

    if next(u1) == nil and u3 then
        u3:Disconnect();
        u3 = nil;
    end;
end;

function u2.Template() -- Line: 123
    -- upvalues: getTemplate (copy)
    return getTemplate();
end;

function u2.Preload() -- Line: 127
    -- upvalues: getTemplate (copy), ContentProvider (copy)
    local u44 = getTemplate();

    if u44 then
        task.spawn(function() -- Line: 130
            -- upvalues: ContentProvider (ref), u44 (copy)
            pcall(ContentProvider.PreloadAsync, ContentProvider, { u44 });
        end);
    end;
end;

function u2.Attach(p45, p46) -- Line: 136
    -- upvalues: getTemplate (copy), u2 (copy), u1 (copy), u3 (ref), RunService (copy), step (copy)
    local v47 = getTemplate();
    local v48;

    if p45 then
        v48 = p45:FindFirstChild("Right Arm");
    else
        v48 = p45;
    end;

    if not (v47 and v48) then
        return nil;
    end;

    local v49 = setmetatable({}, u2);
    v49.Character = p45;
    v49.Arm = v48;
    v49.Template = v47;
    v49.Offset = v47:GetAttribute("PalmOffset") or Vector3.new(0, -1.15, 0);
    v49.Active = true;
    v49.Beams = {};
    v49.Joints = {};
    v49.Palm = v47.Palm:Clone();
    v49.Palm.Name = "HolyHandPalm";
    v49.Palm.CFrame = CFrame.new(v49.Offset);
    v49.Palm.Parent = v48;
    v49.Light = v49.Palm:FindFirstChildWhichIsA("Light");
    v49:SetAspect(p46);
    u1[v49] = true;

    if not u3 then
        u3 = RunService.RenderStepped:Connect(step);
    end;

    return v49;
end;

function u2.SetAspect(p50, p51) -- Line: 163
    -- upvalues: applyAspect (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local v52 = p51 == "Wrath" and "Wrath" or "Mercy";

    if p50.Aspect == v52 then
        return;
    end;

    local v53 = p50.Aspect == nil;
    p50.Aspect = v52;
    applyAspect(p50.Palm, v52);
    local Light = p50.Light;

    if Light then
        local v54 = {
            Color = Light:GetAttribute(v52 .. "Color") or Light.Color,
            Brightness = Light:GetAttribute(v52 .. "Brightness") or Light.Brightness
        };

        if v53 then
            Light.Color = v54.Color;
            Light.Brightness = v54.Brightness;
        else
            TweenService:Create(Light, TweenInfo_new_ret, v54):Play();
        end;
    end;

    p50:BuildThreads();
    p50:Refresh();
end;

function u2.ClearThreads(p55) -- Line: 185
    for _, v in ipairs(p55.Beams) do
        v:Destroy();
    end;

    for _, v in ipairs(p55.Joints) do
        v:Destroy();
    end;

    p55.Beams = {};
    p55.Joints = {};
end;

function u2.Joint(p56, p57) -- Line: 196
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "HolyThread";
    Attachment.CFrame = p57;
    Attachment.Parent = p56.Arm;
    table.insert(p56.Joints, Attachment);

    return Attachment;
end;

function u2.BuildThreads(u58) -- Line: 205
    -- upvalues: colourAt (copy), numberAt (copy), threadPath (copy), sampleAt (copy)
    u58:ClearThreads();
    local Template = u58.Template;
    local Thread = Template:FindFirstChild("Thread");

    if not Thread then
        return;
    end;

    local Aspect = u58.Aspect;
    local v59 = Template:GetAttribute(Aspect .. "Threads") or 2;
    local v60 = Template:GetAttribute("ThreadSegments") or 8;
    local u61 = Thread:GetAttribute(Aspect .. "Width") or Thread.Width0;
    local u62 = Thread:GetAttribute(Aspect .. "Speed") or Thread.TextureSpeed;
    local u63 = Thread:GetAttribute(Aspect .. "Brightness") or Thread.Brightness;
    local u64 = Thread:GetAttribute(Aspect .. "Base") or 0;
    local u65 = Thread:GetAttribute(Aspect .. "Gradient") or Thread.Color;
    local u66 = Thread:GetAttribute("Fade") or NumberSequence.new(0);
    local v67 = u58.Offset + Vector3.new(0, 0.08, 0);

    local function addBeam(p68, p69, p70, p71, p72, p73, p74) -- Line: 222
        -- upvalues: Thread (copy), u61 (copy), u62 (copy), u63 (copy), colourAt (ref), u65 (copy), numberAt (ref), u66 (copy), u64 (copy), u58 (copy)
        local v75 = Thread:Clone();
        v75.Attachment0 = p68;
        v75.Attachment1 = p69;
        v75.CurveSize0 = p72;
        v75.CurveSize1 = p73;
        v75.Width0 = u61;
        v75.Width1 = p74 or u61;
        v75.TextureSpeed = u62;
        v75.Brightness = u63;
        v75.Color = ColorSequence.new(colourAt(u65, p70), colourAt(u65, p71));
        local v76 = 1 - (1 - numberAt(u66, p70)) * (1 - u64);
        local v77 = 1 - (1 - numberAt(u66, p71)) * (1 - u64);
        v75.Transparency = NumberSequence.new(v76, v77);
        v75:SetAttribute("BaseBrightness", u63);
        v75.Parent = u58.Arm;
        table.insert(u58.Beams, v75);
    end;

    for i = 1, v59 do
        local v78, v79, v80 = threadPath(Template, (i - 1) / v59 * 3.141592653589793 * 2 + 0.35);
        local v81 = v79[#v79];
        local math_round_ret = math.round(v80 * v60);
        local math_max_ret = math.max(1, math_round_ret);
        local v82 = v81 / math_max_ret;
        local Magnitude = (v67 - v78[#v78]).Magnitude;
        local v83 = v81 + Magnitude;
        local _ = i;
        local v84 = nil;

        for i2 = 0, math_max_ret do
            local v85, v86 = sampleAt(v78, v79, (math.min(i2 * v82, v81)));
            local v87 = u58:Joint(CFrame.lookAt(v85, v85 + v86) * CFrame.Angles(0, 1.5707963267948966, 0));

            if v84 then
                addBeam(v84, v87, (i2 - 1) * v82 / v83, i2 * v82 / v83, v82 / 3, v82 / 3);
            end;

            local _ = i2;
            v84 = v87;
        end;

        addBeam(v84, u58:Joint(CFrame.lookAt(v67, v67 + ((v67 - v84.Position).Unit + Vector3.new(0, -1, 0)).Unit) * CFrame.Angles(0, 1.5707963267948966, 0)), v81 / v83, 1, Magnitude * 0.45, Magnitude * 0.3, u61 * 0.6);
    end;
end;

function u2.Refresh(p88) -- Line: 264
    local Active = p88.Active;
    local Aspect = p88.Aspect;

    for _, descendant in ipairs(p88.Palm:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute(Aspect .. "Enabled");

            if Attribute == nil then
                Attribute = descendant.Rate > 0;
            end;

            descendant.Enabled = Active and Attribute;
        elseif descendant:IsA("Light") then
            descendant.Enabled = Active;
        end;
    end;

    for _, v in ipairs(p88.Beams) do
        v.Enabled = Active;
    end;
end;

function u2.SetActive(p89, p90) -- Line: 283
    local v91 = p90 and true or false;

    if p89.Active == v91 then
        return;
    end;

    p89.Active = v91;
    p89:Refresh();
end;

function u2.Flare(p92, p93) -- Line: 292
    -- upvalues: applyAspect (copy), GameSpeed (copy), TweenService (copy)
    if not (p92.Active and p92.Arm.Parent) then
        return;
    end;

    local Flare = p92.Template:FindFirstChild("Flare");

    if not Flare then
        return;
    end;

    local Aspect = p92.Aspect;
    local v94 = Flare:Clone();
    applyAspect(v94, Aspect);
    v94.Parent = p92.Arm;
    v94.WorldCFrame = CFrame.new(p92.Palm.WorldPosition);
    local v95 = p93 or 1;

    for _, descendant in ipairs(v94:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local u96;

            if v95 == 1 then
                u96 = descendant;
            else
                u96 = descendant;
                local v97 = {};

                for _, v in ipairs(descendant.Size.Keypoints) do
                    table.insert(v97, NumberSequenceKeypoint.new(v.Time, v.Value * v95, v.Envelope * v95));
                end;

                u96.Size = NumberSequence.new(v97);
                u96.Speed = NumberRange.new(u96.Speed.Min * v95, u96.Speed.Max * v95);
            end;

            local u98 = u96:GetAttribute(Aspect .. "EmitCount") or (u96:GetAttribute("EmitCount") or 0);
            local v99 = u96:GetAttribute("EmitDelay") or 0;

            if u98 > 0 then
                if v99 > 0 then
                    GameSpeed.Delay(v99, function() -- Line: 320
                        -- upvalues: u96 (copy), u98 (copy)
                        if u96.Parent then
                            u96:Emit(u98);
                        end;
                    end);
                else
                    u96:Emit(u98);
                end;
            end;
        elseif descendant:IsA("Light") then
            descendant.Color = descendant:GetAttribute(Aspect .. "Color") or descendant.Color;
            descendant.Brightness = (descendant:GetAttribute("Peak") or 4) * v95;
            TweenService:Create(descendant, GameSpeed.TweenInfo(descendant:GetAttribute("Fade") or 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
        end;
    end;

    for _, v in ipairs(p92.Beams) do
        local v100 = v:GetAttribute("BaseBrightness") or v.Brightness;
        v.Brightness = v100 * 2.4;
        TweenService:Create(v, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = v100
        }):Play();
    end;

    game.Debris:AddItem(v94, v94:GetAttribute("Lifetime") or 1.4);
end;

function u2.Destroy(p101) -- Line: 343
    -- upvalues: u1 (copy)
    u1[p101] = nil;
    p101:ClearThreads();

    if p101.Palm then
        p101.Palm:Destroy();
    end;
end;

return u2;
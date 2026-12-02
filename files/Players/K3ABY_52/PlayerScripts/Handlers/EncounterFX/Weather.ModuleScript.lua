-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local SoundService = game:GetService("SoundService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local WeatherData = require(game.ReplicatedStorage.Data.WeatherData);
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local v1 = {};
local u2 = nil;
local u3 = {
    Saturation = 0,
    Contrast = 0,
    Brightness = 0,
    TintColor = Color3.new(1, 1, 1)
};
local TweenInfo_new_ret = TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
local TweenInfo_new_ret3 = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
local u4 = {
    Saturation = 0.04,
    Contrast = 0.06,
    Brightness = -0.02,
    TintColor = Color3.fromRGB(255, 196, 188)
};
local u5 = {
    Saturation = 0.02,
    Contrast = 0.1,
    Brightness = -0.03,
    TintColor = Color3.fromRGB(255, 176, 166)
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 120, 104);
local u6 = {
    Vector2.new(0.78, 0.11),
    Vector2.new(0.22, 0.11),
    Vector2.new(0.86, 0.14),
    Vector2.new(0.14, 0.14)
};
local Color3_fromRGB_ret2 = Color3.fromRGB(190, 130, 255);
local u7 = nil;
local u8 = {};

local function bloodMoon() -- Line: 38
    -- upvalues: ReplicatedStorage (copy)
    if workspace:GetAttribute("TimeOfDay") ~= "Night" then
        return false;
    end;

    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local success, result = pcall(function() -- Line: 41
        -- upvalues: GameFolder (copy)
        return game:GetService("HttpService"):JSONDecode(GameFolder and GameFolder:GetAttribute("OmenInfo") or "[]");
    end);

    if not success or type(result) ~= "table" then
        return false;
    end;

    for _, v in result do
        if v.Key == "BloodMoon" then
            return true;
        end;
    end;

    return false;
end;

local function bloodVariant(p9, p10) -- Line: 53
    -- upvalues: u5 (copy), Color3_fromRGB_ret (copy)
    local table_clone_ret = table.clone(p9);

    if not p10 then
        table_clone_ret.Tag = "BLOOD MOON";
    end;

    table_clone_ret.Grade = u5;
    table_clone_ret.Particles = {};

    for i, v in ipairs(p9.Particles or {}) do
        local table_clone_ret2 = table.clone(v);
        table_clone_ret2.Color = Color3_fromRGB_ret;
        table_clone_ret.Particles[i] = table_clone_ret2;
    end;

    return table_clone_ret;
end;

local function roundLabel() -- Line: 68
    -- upvalues: Players (copy)
    local v11 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v11 then
        return nil;
    end;

    for _, descendant in v11:GetDescendants() do
        if descendant.Name == "Round" and (descendant:IsA("TextLabel") and (descendant.Parent and descendant.Parent.Name == "Channel")) then
            return descendant;
        end;
    end;

    return nil;
end;

local function suffix(p12) -- Line: 79
    return "<font color=\"#a8a090\">  ·  </font>" .. p12;
end;

local function stripTag(p13, p14) -- Line: 83
    local Text = p13.Text;
    local string_find_ret = string.find(Text, "<font color=\"#a8a090\">  ·  </font>" .. p14, 1, true);

    if string_find_ret then
        p13.Text = string.sub(Text, 1, string_find_ret - 1);
    end;
end;

local function watchLabel(u15) -- Line: 92
    -- upvalues: roundLabel (copy), u2 (ref)
    local u16 = roundLabel();

    if not u16 then
        return;
    end;

    u15.Label = u16;
    local u17 = false;

    local function apply() -- Line: 97
        -- upvalues: u17 (ref), u2 (ref), u15 (copy), u16 (copy)
        if u17 or u2 ~= u15 then
            return;
        end;

        if not string.find(u16.Text, "<font color=\"#a8a090\">  ·  </font>" .. u15.Def.Tag, 1, true) then
            u17 = true;
            local v18 = u16;
            v18.Text = v18.Text .. "<font color=\"#a8a090\">  ·  </font>" .. u15.Def.Tag;
            u17 = false;
        end;
    end;

    u15.LabelConnection = u16:GetPropertyChangedSignal("Text"):Connect(apply);
    apply();
end;

local function range(p19) -- Line: 109
    return NumberRange.new(p19[1], p19[2] or p19[1]);
end;

local function volumePart(p20, p21, p22) -- Line: 113
    local Part = Instance.new("Part");
    Part.Name = p20;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = p22;
    Part.CFrame = p21;

    return Part;
end;

local function buildParticles(p23, p24) -- Line: 126
    -- upvalues: ReplicatedStorage (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v25;

    if GameFolder then
        v25 = GameFolder:GetAttribute("WeatherFrame");
    else
        v25 = GameFolder;
    end;

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("WeatherSize");
    end;

    if typeof(v25) ~= "CFrame" or typeof(GameFolder) ~= "Vector3" then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "WeatherVolume";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = GameFolder;
    Part.CFrame = v25;

    for i, v in ipairs(p24.Particles or {}) do
        local v26;

        if v.Lift then
            local v27 = v25 + Vector3.new(0, v.Lift, 0);
            v26 = Instance.new("Part");
            v26.Name = "WeatherLift" .. i;
            v26.Anchored = true;
            v26.CanCollide = false;
            v26.CanQuery = false;
            v26.CanTouch = false;
            v26.Transparency = 1;
            v26.Size = GameFolder;
            v26.CFrame = v27;
            v26.Parent = Part;
        else
            v26 = Part;
        end;

        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Name = "Weather" .. i;
        ParticleEmitter.Texture = v.Texture;

        if string.find(v.Texture, "104048734112598") then
            ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
            ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
        end;

        ParticleEmitter.Color = ColorSequence.new(v.Color);
        ParticleEmitter.LightEmission = v.LightEmission or 0;
        ParticleEmitter.LightInfluence = v.LightEmission and v.LightEmission > 0 and 0 or 1;
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, v.Size[1]), NumberSequenceKeypoint.new(1, v.Size[2]) });
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.25, v.Transparency[1]),
            NumberSequenceKeypoint.new(0.7, v.Transparency[2]),
            NumberSequenceKeypoint.new(1, v.Transparency[3])
        });
        local Lifetime = v.Lifetime;
        ParticleEmitter.Lifetime = NumberRange.new(Lifetime[1], Lifetime[2] or Lifetime[1]);
        ParticleEmitter.Rate = v.Rate;
        local Speed = v.Speed;
        ParticleEmitter.Speed = NumberRange.new(Speed[1], Speed[2] or Speed[1]);

        if v.Direction then
            ParticleEmitter.EmissionDirection = Enum.NormalId[v.Direction];
            ParticleEmitter.SpreadAngle = Vector2.new(v.Spread or 30, v.Spread or 30);
        else
            ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
        end;

        ParticleEmitter.Acceleration = Vector3.new(0, v.Rise or 0, 0);
        ParticleEmitter.Rotation = NumberRange.new(-180, 180);
        ParticleEmitter.RotSpeed = NumberRange.new(-12, 12);
        ParticleEmitter.Drag = v.Drag or 0.4;
        ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
        ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
        ParticleEmitter.Parent = v26;
        ParticleEmitter:Emit((math.floor(v.Rate * (v.Lifetime[2] or v.Lifetime[1]) * 0.6)));
    end;

    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    p23.Volume = Part;
end;

local function sunLayer(p28, p29, p30, p31, p32) -- Line: 178
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Layer" .. p32;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(p30, p30);
    ImageLabel.Image = p29;
    ImageLabel.ImageColor3 = p31;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.ZIndex = p32;
    ImageLabel.Parent = p28;

    return ImageLabel;
end;

local function sunRadius(p33) -- Line: 193
    local v34 = math.rad(p33.FieldOfView) / 2;

    return 0.09628904819753861 / math.tan(v34) * p33.ViewportSize.Y / 2;
end;

local function unitRects(p35) -- Line: 198
    local v36 = {};

    for _, v in { "Enemies", "Players", "Allies" } do
        local v37 = workspace:FindFirstChild(v);

        for _, v2 in v37 and v37:GetChildren() or {} do
            if v2:IsA("Model") then
                local v38, v39, v40 = pcall(v2.GetBoundingBox, v2);

                if v38 then
                    local v41 = (1 / 0);
                    local v42 = (-1 / 0);
                    local v43 = (-1 / 0);
                    local v44 = false;

                    for _, v3 in { -0.5, 0.5 } do
                        local v45 = v3;

                        for _, v4 in { -0.5, 0.5 } do
                            local v46 = v4;

                            for _, v5 in { -0.5, 0.5 } do
                                local v47 = p35:WorldToViewportPoint(v39 * Vector3.new(v40.X * v45, v40.Y * v46, v40.Z * v5));

                                if v47.Z > 0 then
                                    v41 = math.min(v41, v47.X);
                                    v42 = math.max(v42, v47.X);
                                    v43 = math.max(v43, v47.Y);
                                    v44 = true;
                                end;
                            end;
                        end;
                    end;

                    local v48 = p35:WorldToViewportPoint(v39.Position + Vector3.new(0, v40.Y / 2 + 2.5, 0));
                    local v49 = v48.Z > 0 and v48.Y or (-1 / 0);

                    if v44 then
                        table.insert(v36, {
                            v41,
                            v49,
                            v42,
                            v43
                        });
                    end;
                end;
            end;
        end;
    end;

    return v36;
end;

local function overlaps(p50, p51, p52) -- Line: 231
    for _, v in p50 do
        if p51.X + p52 > v[1] and (p51.X - p52 < v[3] and (p51.Y + p52 > v[2] and p51.Y - p52 < v[4])) then
            return true;
        end;
    end;

    return false;
end;

local function pickSun(p53) -- Line: 240
    -- upvalues: unitRects (copy), u6 (copy), overlaps (copy)
    local ViewportSize = p53.ViewportSize;
    local v54 = math.rad(p53.FieldOfView) / 2;
    local v55 = 0.09628904819753861 / math.tan(v54) * p53.ViewportSize.Y / 2 * 1.15;
    local v56 = unitRects(p53);

    for _, v in u6 do
        local Vector2_new_ret = Vector2.new(v.X * ViewportSize.X, v.Y * ViewportSize.Y);

        if not overlaps(v56, Vector2_new_ret, v55) then
            return p53:ViewportPointToRay(Vector2_new_ret.X, Vector2_new_ret.Y).Direction.Unit;
        end;
    end;

    return nil;
end;

local function skyOpen() -- Line: 253
    -- upvalues: ReplicatedStorage (copy), WeatherData (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v57;

    if GameFolder == nil or WeatherData.SkyZones == nil then
        v57 = false;
    else
        v57 = WeatherData.SkyZones[GameFolder:GetAttribute("ZoneKey")] == true;
    end;

    return v57;
end;

local function buildSun(u58) -- Line: 258
    -- upvalues: ReplicatedStorage (copy), WeatherData (copy), sunLayer (copy), RunService (copy), GameSpeed (copy), pickSun (copy), overlaps (copy), unitRects (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v59;

    if GameFolder == nil or WeatherData.SkyZones == nil then
        v59 = false;
    else
        v59 = WeatherData.SkyZones[GameFolder:GetAttribute("ZoneKey")] == true;
    end;

    if not v59 then
        return;
    end;

    local CFrame_new_ret = CFrame.new(0, -100000, 0);
    local Part = Instance.new("Part");
    Part.Name = "WeatherSun";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 1);
    Part.CFrame = CFrame_new_ret;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "BlackSun";
    BillboardGui.Size = UDim2.fromScale(17.332028675556952, 17.332028675556952);
    BillboardGui.LightInfluence = 0;
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.ResetOnSpawn = false;
    BillboardGui.Adornee = Part;
    BillboardGui.Parent = Part;
    local u60 = sunLayer(BillboardGui, "rbxassetid://78783538695714", 1, Color3.fromRGB(120, 90, 210), 2);
    local u61 = sunLayer(BillboardGui, "rbxassetid://119037817561106", 1, Color3.fromRGB(200, 184, 255), 4);
    local v62 = sunLayer(BillboardGui, "rbxassetid://102736043860052", 0.545, Color3.new(1, 1, 1), 5);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    u58.Sun = Part;
    u58.SunLayers = { u60, u61, v62 };
    u58.SunBase = {
        [u60] = 0,
        [u61] = 0,
        [v62] = 0
    };
    u58.SunShown = 0;
    u58.SunWant = 1;
    local u63 = os.clock() + 1.2;
    local u64 = 0;
    local u65 = 0;
    local u66 = nil;
    u58.SunConnection = RunService.Heartbeat:Connect(function(p67) -- Line: 281
        -- upvalues: GameSpeed (ref), u61 (copy), u60 (copy), u58 (copy), u66 (ref), u63 (copy), u64 (ref), pickSun (ref), u65 (ref), Part (copy), overlaps (ref), unitRects (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not workspace_CurrentCamera then
            return;
        end;

        local v68 = p67 * GameSpeed.Get();
        u61.Rotation = (u61.Rotation + v68 * 3) % 360;
        u60.Rotation = (u60.Rotation - v68 * 1.8) % 360;
        local os_clock_ret = os.clock();
        local LookVector = workspace_CurrentCamera.CFrame.LookVector;

        if u58.SunLook and LookVector:Dot(u58.SunLook) < 0.9781476007338057 then
            u66 = u66 or os_clock_ret;

            if os_clock_ret - u66 > 1.2 then
                u58.SunDirection = nil;
                u58.SunLook = nil;
                u66 = nil;
            end;
        else
            u66 = nil;
        end;

        if not (u58.SunDirection or (u63 > os_clock_ret or u64 > os_clock_ret)) then
            u64 = os_clock_ret + 0.5;
            u58.SunDirection = pickSun(workspace_CurrentCamera);
            u58.SunLook = u58.SunDirection and LookVector and LookVector or nil;
            u65 = 0;
        end;

        local v69;

        if u58.SunDirection then
            local v70 = workspace_CurrentCamera.CFrame.Position + u58.SunDirection * 90;
            Part.CFrame = CFrame.new(v70);

            if u65 <= os_clock_ret then
                u65 = os_clock_ret + 0.1;
                local v71 = workspace_CurrentCamera:WorldToViewportPoint(v70);
                local v72;

                if v71.Z <= 0 then
                    v72 = true;
                else
                    local v73 = unitRects(workspace_CurrentCamera);
                    local Vector2_new_ret = Vector2.new(v71.X, v71.Y);
                    local v74 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
                    v72 = overlaps(v73, Vector2_new_ret, 0.09628904819753861 / math.tan(v74) * workspace_CurrentCamera.ViewportSize.Y / 2 * 1.05);
                end;

                u58.SunBlocked = v72;
            end;

            v69 = u58.SunBlocked == true;
        else
            v69 = true;
        end;

        local v75 = u58.SunShown + math.clamp((u58.SunWant > 0 and not v69 and 1 or 0) - u58.SunShown, -p67 * 3, p67 * 0.9);
        u58.SunShown = math.clamp(v75, 0, 1);

        for _, v in u58.SunLayers do
            v.ImageTransparency = 1 - (1 - u58.SunBase[v]) * u58.SunShown;
        end;
    end);
end;

local function gradeFor(p76, p77) -- Line: 322
    local DeepGrade = p76.DeepGrade;

    if not (DeepGrade and (p77 and p77 > 0)) then
        return p76.Grade;
    end;

    local math_clamp_ret = math.clamp(p77 / (p76.MaxStep or 1), 0, 1);
    local Grade = p76.Grade;

    return {
        TintColor = Grade.TintColor:Lerp(DeepGrade.TintColor, math_clamp_ret),
        Saturation = Grade.Saturation + (DeepGrade.Saturation - Grade.Saturation) * math_clamp_ret,
        Contrast = Grade.Contrast + (DeepGrade.Contrast - Grade.Contrast) * math_clamp_ret,
        Brightness = Grade.Brightness + (DeepGrade.Brightness - Grade.Brightness) * math_clamp_ret
    };
end;

local function refreshStep() -- Line: 338
    -- upvalues: u2 (ref), ReplicatedStorage (copy), TweenService (copy), TweenInfo_new_ret3 (copy), gradeFor (copy)
    local v78 = u2;

    if not (v78 and (v78.Grade and v78.Def.DeepGrade)) then
        return;
    end;

    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v79 = GameFolder and GameFolder:GetAttribute("WeatherStep") or 0;

    if v78.Step == v79 then
        return;
    end;

    v78.Step = v79;
    TweenService:Create(v78.Grade, TweenInfo_new_ret3, (gradeFor(v78.Def, v79))):Play();

    if v78.SunLayers then
        local math_clamp_ret = math.clamp(v79 / (v78.Def.MaxStep or 1), 0, 1);
        v78.SunBase[v78.SunLayers[1]] = (1 - math_clamp_ret) * 0.5;
    end;
end;

local function clear() -- Line: 352
    -- upvalues: u2 (ref), TweenService (copy), TweenInfo_new_ret2 (copy), u3 (copy)
    local u80 = u2;
    u2 = nil;

    if not u80 then
        return;
    end;

    if u80.LabelConnection then
        u80.LabelConnection:Disconnect();
    end;

    if u80.Label and u80.Label.Parent then
        local Label = u80.Label;
        local Text = Label.Text;
        local string_find_ret = string.find(Text, "<font color=\"#a8a090\">  ·  </font>" .. u80.Def.Tag, 1, true);

        if string_find_ret then
            Label.Text = string.sub(Text, 1, string_find_ret - 1);
        end;
    end;

    if u80.Grade then
        local Grade = u80.Grade;
        local v81 = TweenService:Create(Grade, TweenInfo_new_ret2, u3);
        v81:Play();
        v81.Completed:Connect(function() -- Line: 366
            -- upvalues: Grade (copy)
            Grade:Destroy();
        end);
    end;

    if u80.Volume then
        local Volume = u80.Volume;

        for _, descendant in Volume:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        task.delay(6, function() -- Line: 377
            -- upvalues: Volume (copy)
            Volume:Destroy();
        end);
    end;

    if u80.Sun then
        local Sun = u80.Sun;
        u80.SunWant = 0;
        task.delay(1, function() -- Line: 384
            -- upvalues: u80 (copy), Sun (copy)
            if u80.SunConnection then
                u80.SunConnection:Disconnect();
            end;

            Sun:Destroy();
        end);
    end;
end;

local function u87(p82) -- Line: 393
    -- upvalues: clear (copy), ReplicatedStorage (copy), WeatherData (copy), bloodMoon (copy), bloodVariant (copy), u2 (ref), u3 (copy), Lighting (copy), TweenService (copy), TweenInfo_new_ret (copy), gradeFor (copy), buildParticles (copy), buildSun (copy), watchLabel (copy)
    clear();
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v83;

    if GameFolder == nil then
        v83 = false;
    else
        v83 = GameFolder:GetAttribute("WeatherDread") == true;
    end;

    local v84 = WeatherData.Resolve(p82, v83 and (1 / 0) or -1);

    if not v84 then
        return;
    end;

    if p82 == "FullMoon" and bloodMoon() then
        v84 = bloodVariant(v84, v83);
    end;

    local v85 = {
        Key = p82,
        Def = v84,
        Dreaded = v83
    };
    u2 = v85;
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "WeatherGrade";

    for i, v in pairs(u3) do
        ColorCorrectionEffect[i] = v;
    end;

    ColorCorrectionEffect.Parent = Lighting;
    local v86 = GameFolder and GameFolder:GetAttribute("WeatherStep") or 0;
    v85.Step = v86;
    TweenService:Create(ColorCorrectionEffect, TweenInfo_new_ret, (gradeFor(v84, v86))):Play();
    v85.Grade = ColorCorrectionEffect;
    buildParticles(v85, v84);

    if v84.Eclipse then
        buildSun(v85);
    end;

    watchLabel(v85);
end;

local function refreshOmen() -- Line: 421
    -- upvalues: bloodMoon (copy), u2 (ref), u7 (ref), u3 (copy), Lighting (copy), TweenService (copy), TweenInfo_new_ret (copy), u4 (copy), TweenInfo_new_ret2 (copy)
    local v88 = bloodMoon();

    if v88 then
        v88 = not (u2 and u2.Key == "FullMoon");
    end;

    if not v88 or u7 then
        if not v88 and u7 then
            local u89 = u7;
            u7 = nil;
            local v90 = TweenService:Create(u89, TweenInfo_new_ret2, u3);
            v90:Play();
            v90.Completed:Connect(function() -- Line: 437
                -- upvalues: u89 (copy)
                u89:Destroy();
            end);
        end;

        return;
    end;

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "BloodMoonGrade";

    for i, v in pairs(u3) do
        ColorCorrectionEffect[i] = v;
    end;

    ColorCorrectionEffect.Parent = Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo_new_ret, u4):Play();
    u7 = ColorCorrectionEffect;
end;

local function veil(p91, p92) -- Line: 443
    -- upvalues: u8 (copy), TweenService (copy), GameSpeed (copy), Debris (copy)
    local v93 = u8[p91];

    if p92 and not v93 then
        local v94 = {
            Parts = {}
        };
        u8[p91] = v94;

        for _, descendant in p91:GetDescendants() do
            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                v94.Parts[descendant] = descendant.LocalTransparencyModifier;
                TweenService:Create(descendant, GameSpeed.TweenInfo(0.6), {
                    LocalTransparencyModifier = math.max(descendant.LocalTransparencyModifier, 0.6)
                }):Play();
            end;
        end;

        local v95 = p91:FindFirstChild("HumanoidRootPart") or p91.PrimaryPart;

        if v95 then
            local ParticleEmitter = Instance.new("ParticleEmitter");
            ParticleEmitter.Name = "WeatherVeil";
            ParticleEmitter.Texture = "rbxassetid://104048734112598";
            ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
            ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
            ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(222, 228, 234));
            ParticleEmitter.LightInfluence = 1;
            ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 4), NumberSequenceKeypoint.new(1, 7) });
            ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.72), NumberSequenceKeypoint.new(1, 1) });
            ParticleEmitter.Lifetime = NumberRange.new(GameSpeed.Time(3), GameSpeed.Time(4.5));
            ParticleEmitter.Rate = 4;
            ParticleEmitter.Speed = NumberRange.new(0.2, 0.6);
            ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
            ParticleEmitter.Rotation = NumberRange.new(-180, 180);
            ParticleEmitter.RotSpeed = NumberRange.new(-10, 10);
            ParticleEmitter:SetAttribute("SpeedScaled", true);
            ParticleEmitter.Parent = v95;
            ParticleEmitter:Emit(6);
            v94.Mist = ParticleEmitter;
        end;
    elseif not p92 and v93 then
        u8[p91] = nil;

        for i, v in pairs(v93.Parts) do
            if i.Parent then
                TweenService:Create(i, GameSpeed.TweenInfo(0.5), {
                    LocalTransparencyModifier = v
                }):Play();
            end;
        end;

        if v93.Mist then
            v93.Mist.Enabled = false;
            Debris:AddItem(v93.Mist, GameSpeed.Time(5));
        end;
    end;
end;

local function watchFoe(u96) -- Line: 490
    -- upvalues: veil (copy)
    if not u96:IsA("Model") then
        return;
    end;

    u96:GetAttributeChangedSignal("Fogbound"):Connect(function() -- Line: 492
        -- upvalues: veil (ref), u96 (copy)
        veil(u96, u96:GetAttribute("Fogbound") == true);
    end);

    if u96:GetAttribute("Fogbound") then
        veil(u96, true);
    end;
end;

function v1.Start() -- Line: 500
    -- upvalues: ReplicatedStorage (copy), u87 (copy), clear (copy), refreshOmen (copy), u2 (ref), refreshStep (copy), watchFoe (copy)
    local GameFolder = ReplicatedStorage:WaitForChild("GameFolder");

    local function refresh() -- Line: 502
        -- upvalues: GameFolder (copy), u87 (ref), clear (ref), refreshOmen (ref)
        local Attribute = GameFolder:GetAttribute("Weather");

        if Attribute then
            u87(Attribute);
        else
            clear();
        end;

        refreshOmen();
    end;

    GameFolder:GetAttributeChangedSignal("Weather"):Connect(refresh);
    GameFolder:GetAttributeChangedSignal("WeatherDread"):Connect(function() -- Line: 512
        -- upvalues: u2 (ref), GameFolder (copy), u87 (ref), clear (ref), refreshOmen (ref)
        if u2 and u2.Dreaded ~= (GameFolder:GetAttribute("WeatherDread") == true) then
            local Attribute = GameFolder:GetAttribute("Weather");

            if Attribute then
                u87(Attribute);
            else
                clear();
            end;

            refreshOmen();
        end;
    end);
    GameFolder:GetAttributeChangedSignal("WeatherStep"):Connect(refreshStep);
    GameFolder:GetAttributeChangedSignal("OmenInfo"):Connect(refresh);
    workspace:GetAttributeChangedSignal("TimeOfDay"):Connect(refresh);
    local Attribute = GameFolder:GetAttribute("Weather");

    if Attribute then
        u87(Attribute);
    else
        clear();
    end;

    refreshOmen();
    local Enemies = workspace:WaitForChild("Enemies", 30);

    if Enemies then
        Enemies.ChildAdded:Connect(watchFoe);

        for _, child in Enemies:GetChildren() do
            watchFoe(child);
        end;
    end;
end;

function v1.Enrage(p97) -- Line: 530
    if p97 then
        p97 = p97:FindFirstChild("HumanoidRootPart");
    end;

    if not p97 or p97:FindFirstChild("MoonEnrage") then
        return;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Name = "MoonEnrage";
    PointLight.Color = Color3.fromRGB(255, 70, 60);
    PointLight.Brightness = 1.4;
    PointLight.Range = 7;
    PointLight.Shadows = false;
    PointLight.Parent = p97;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "MoonEnrageEmbers";
    ParticleEmitter.Texture = "rbxassetid://126550609346300";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 96, 70));
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Rate = 6;
    ParticleEmitter.Lifetime = NumberRange.new(0.6, 1.1);
    ParticleEmitter.Speed = NumberRange.new(0.6, 1.4);
    ParticleEmitter.SpreadAngle = Vector2.new(60, 60);
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.12), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Parent = p97;
end;

local function emberSound(p98, p99) -- Line: 556
    -- upvalues: ReplicatedStorage (copy), SoundService (copy), Debris (copy)
    local v100 = ReplicatedStorage:FindFirstChild("Storage") and ReplicatedStorage.Storage.FX:FindFirstChild("Sounds");

    if v100 then
        v100 = v100:FindFirstChild(p98);
    end;

    if not (v100 and v100:IsA("Sound")) then
        return;
    end;

    local v101 = v100:Clone();
    v101.SoundGroup = SoundService:FindFirstChild("Effects") or v101.SoundGroup;
    v101.Parent = p99;
    v101:Play();
    Debris:AddItem(v101, math.max(v101.TimeLength, 2) + 1);
end;

function v1.WeatherEmbers(u102, u103) -- Line: 567
    -- upvalues: Color3_fromRGB_ret2 (copy), GameSpeed (copy), emberSound (copy), Debris (copy)
    if u102 then
        u102 = u102:FindFirstChild("HumanoidRootPart");
    end;

    if not u102 then
        return;
    end;

    local Position = u102.Position;
    local CFrame_new_ret = CFrame.new(Position + Vector3.new(0, 11, 0));
    local Part = Instance.new("Part");
    Part.Name = "WeatherEmberFall";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(3, 0.5, 3);
    Part.CFrame = CFrame_new_ret;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "Fall";
    ParticleEmitter.Texture = "rbxassetid://109421161871902";
    ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret2, Color3.fromRGB(236, 196, 255));
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 0.15) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(0.2, 0), NumberSequenceKeypoint.new(1, 0.4) });
    ParticleEmitter.Lifetime = NumberRange.new(GameSpeed.Time(0.42), GameSpeed.Time(0.5));
    ParticleEmitter.Speed = NumberRange.new(20 * GameSpeed.Get(), 24 * GameSpeed.Get());
    ParticleEmitter.EmissionDirection = Enum.NormalId.Bottom;
    ParticleEmitter.SpreadAngle = Vector2.new(8, 8);
    ParticleEmitter.Drag = 0;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    ParticleEmitter:SetAttribute("SpeedScaled", true);
    ParticleEmitter.Parent = Part;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    ParticleEmitter:Emit(40);
    emberSound("StaffWhoosh", u102);
    GameSpeed.Delay(0.45, function() -- Line: 593
        -- upvalues: Color3_fromRGB_ret2 (ref), GameSpeed (ref), u103 (copy), u102 (copy), Position (copy), emberSound (ref), Debris (ref)
        local ParticleEmitter2 = Instance.new("ParticleEmitter");
        ParticleEmitter2.Name = "Burst";
        ParticleEmitter2.Texture = "rbxassetid://109421161871902";
        ParticleEmitter2.Color = ColorSequence.new(Color3_fromRGB_ret2);
        ParticleEmitter2.LightEmission = 1;
        ParticleEmitter2.LightInfluence = 0;
        ParticleEmitter2.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.38), NumberSequenceKeypoint.new(1, 0) });
        ParticleEmitter2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter2.Lifetime = NumberRange.new(GameSpeed.Time(0.4), GameSpeed.Time(0.8));
        ParticleEmitter2.Speed = NumberRange.new(5 * GameSpeed.Get(), (u103 and 12 or 8) * GameSpeed.Get());
        ParticleEmitter2.EmissionDirection = Enum.NormalId.Top;
        ParticleEmitter2.SpreadAngle = Vector2.new(u103 and 80 or 55, u103 and 80 or 55);
        local v104 = -14 * GameSpeed.Get() * GameSpeed.Get();
        ParticleEmitter2.Acceleration = Vector3.new(0, v104, 0);
        ParticleEmitter2.Rate = 0;
        ParticleEmitter2:SetAttribute("SpeedScaled", true);
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "WeatherEmberHit";
        Attachment.Parent = u102;
        Attachment.WorldPosition = Position + Vector3.new(0, 1.6, 0);
        ParticleEmitter2.Parent = Attachment;
        ParticleEmitter2:Emit(u103 and 22 or 16);
        emberSound(u103 and "HedgeWitchfireImpact" or "HellswornIgnite", u102);
        Debris:AddItem(Attachment, GameSpeed.Time(1.5));
    end);
    Debris:AddItem(Part, GameSpeed.Time(1.5));
end;

return v1;
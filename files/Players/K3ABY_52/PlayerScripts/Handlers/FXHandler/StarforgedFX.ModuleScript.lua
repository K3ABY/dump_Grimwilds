-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local StarforgedLook = require(ReplicatedStorage.Classes.StarforgedLook);

local function rgb(p1, p2, p3) -- Line: 21
    return Color3.fromRGB(p1, p2, p3);
end;

local u4 = {
    Black = {
        Tint = Color3.fromRGB(225, 232, 255),
        White = Color3.fromRGB(255, 255, 255),
        BlueWhite = Color3.fromRGB(215, 225, 255),
        Violet = Color3.fromRGB(180, 192, 230),
        Deep = Color3.fromRGB(95, 105, 150),
        Ink = Color3.fromRGB(12, 12, 20),
        Light = Color3.fromRGB(210, 220, 255),
        Sheath0 = Color3.fromRGB(205, 215, 245),
        Sheath1 = Color3.fromRGB(120, 132, 180),
        Glow = Color3.fromRGB(200, 212, 255)
    },
    Blue = {
        Tint = Color3.fromRGB(150, 195, 255),
        White = Color3.fromRGB(232, 242, 255),
        BlueWhite = Color3.fromRGB(180, 212, 255),
        Violet = Color3.fromRGB(95, 150, 255),
        Deep = Color3.fromRGB(35, 75, 200),
        Ink = Color3.fromRGB(5, 12, 34),
        Light = Color3.fromRGB(150, 190, 255),
        Sheath0 = Color3.fromRGB(140, 185, 255),
        Sheath1 = Color3.fromRGB(55, 105, 230),
        Glow = Color3.fromRGB(85, 145, 255)
    },
    Purple = {
        Tint = Color3.fromRGB(255, 140, 155),
        White = Color3.fromRGB(255, 238, 240),
        BlueWhite = Color3.fromRGB(255, 198, 207),
        Violet = Color3.fromRGB(255, 125, 142),
        Deep = Color3.fromRGB(200, 57, 69),
        Ink = Color3.fromRGB(34, 9, 11),
        Light = Color3.fromRGB(255, 172, 184),
        Sheath0 = Color3.fromRGB(255, 165, 178),
        Sheath1 = Color3.fromRGB(230, 82, 98),
        Glow = Color3.fromRGB(255, 118, 136)
    },
    Violet = {
        Tint = Color3.fromRGB(215, 160, 245),
        White = Color3.fromRGB(250, 239, 252),
        BlueWhite = Color3.fromRGB(240, 204, 244),
        Violet = Color3.fromRGB(223, 146, 233),
        Deep = Color3.fromRGB(167, 88, 177),
        Ink = Color3.fromRGB(28, 14, 30),
        Light = Color3.fromRGB(234, 184, 240),
        Sheath0 = Color3.fromRGB(232, 177, 239),
        Sheath1 = Color3.fromRGB(195, 111, 206),
        Glow = Color3.fromRGB(221, 139, 231)
    }
};
local u5 = { "Black", "Blue", "Purple", "Violet" };
local Black = u4.Black;
local u6 = setmetatable({}, {
    __mode = "k"
});
local u7 = nil;
local CFrame_Angles_ret = CFrame.Angles(-0.22689280275926285, 0, -0.15707963267948966);
local FX = ReplicatedStorage:WaitForChild("Storage"):WaitForChild("FX");
local u8 = { 0.85, 3.4 };
local v9 = {};
local u10 = {};

local function folder() -- Line: 44
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function newPart(p11, p12, p13) -- Line: 48
    local Part = Instance.new("Part");
    Part.Name = p11;
    Part.Size = p12;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;

    if p13 then
        Part.Shape = p13;
    end;

    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Part;
end;

local function newBillboard(p14, p15, p16, p17) -- Line: 65
    -- upvalues: Black (ref)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromScale(p16, p16);
    BillboardGui.LightInfluence = 0;
    BillboardGui.Brightness = 1.4;
    BillboardGui.Adornee = p14;
    BillboardGui.Parent = p14;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = p15;
    ImageLabel.ImageColor3 = p17 or Black.Tint;
    ImageLabel.Parent = BillboardGui;

    return BillboardGui, ImageLabel;
end;

local function newDisc(p18, p19, p20) -- Line: 81
    -- upvalues: Black (ref)
    local Vector3_new_ret = Vector3.new(p19, 0.02, p19);
    local Part = Instance.new("Part");
    Part.Name = p18;
    Part.Size = Vector3_new_ret;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local Decal = Instance.new("Decal");
    Decal.Face = Enum.NormalId.Top;
    Decal.Texture = p20 or "rbxassetid://111773565306329";
    Decal.Color3 = Black.Tint;
    Decal.Parent = Part;
    local v21 = Decal:Clone();
    v21.Face = Enum.NormalId.Bottom;
    v21.Parent = Part;

    return Part, Decal, v21;
end;

local function newMote(p22, p23, p24, p25) -- Line: 94
    -- upvalues: Black (ref), newBillboard (copy)
    local Part = Instance.new("Part");
    Part.Name = "SFMote";
    Part.Size = Vector3.new(0.05, 0.05, 0.05);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    Attachment.Position = Vector3.new(p23 / 2, 0, 0);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = Part;
    Attachment2.Position = Vector3.new(-p23 / 2, 0, 0);
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Lifetime = p24;
    Trail.FaceCamera = true;
    Trail.MinLength = 0;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.Brightness = 1.6;
    Trail.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p25), ColorSequenceKeypoint.new(0.45, Black.Violet), ColorSequenceKeypoint.new(1, Black.Deep) });
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.35, 0.45), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new(1, 0);
    Trail.Parent = Part;
    local v26, v27 = newBillboard(Part, "rbxassetid://106477648747863", 0.1, p25);
    v26.Brightness = 1.6;

    return {
        Part = Part,
        Trail = Trail,
        A0 = Attachment,
        A1 = Attachment2,
        Billboard = v26,
        Image = v27,
        SizeFrac = p22,
        Width = p23
    };
end;

local function rootOf(p28) -- Line: 120
    local v29 = p28 and p28.Parent and p28:FindFirstChild("HumanoidRootPart");

    return v29;
end;

local function bodyOf(p30) -- Line: 124
    local v31 = p30 and p30.Parent and (p30:FindFirstChild("Torso") or (p30:FindFirstChild("UpperTorso") or p30:FindFirstChild("HumanoidRootPart")));

    return v31;
end;

local function scaleOf(u32) -- Line: 128
    local success, result = pcall(function() -- Line: 129
        -- upvalues: u32 (copy)
        return u32:GetScale();
    end);

    return success and result and result or 1;
end;

local function skins() -- Line: 135
    -- upvalues: u7 (ref), ReplicatedStorage (copy)
    if u7 == nil then
        u7 = false;
        local success, result = pcall(require, ReplicatedStorage.Data.RaceData);

        if success then
            if type(result) == "table" then
                success = result.Races and result.Races.Starforged;
            else
                success = false;
            end;
        end;

        if success and type(success.Skin) == "table" then
            u7 = success.Skin;
        end;
    end;

    return u7 or nil;
end;

local function paletteOf(p33) -- Line: 147
    -- upvalues: u4 (copy), u6 (copy), StarforgedLook (copy), u7 (ref), ReplicatedStorage (copy), u5 (copy)
    local v34;

    if p33 then
        v34 = u4[p33:GetAttribute("StarColour") or ""];
    else
        v34 = p33;
    end;

    if v34 then
        return v34;
    end;

    local v35;

    if p33 then
        v35 = u6[p33];
    else
        v35 = p33;
    end;

    if v35 then
        return v35;
    end;

    local v36 = u4[StarforgedLook.ColourOf(p33) or ""];
    local v37;

    if p33 then
        v37 = p33:FindFirstChild("Head");
    else
        v37 = p33;
    end;

    if not v36 and (v37 and v37:IsA("BasePart")) then
        if u7 == nil then
            u7 = false;
            local success, result = pcall(require, ReplicatedStorage.Data.RaceData);

            if success then
                if type(result) == "table" then
                    success = result.Races and result.Races.Starforged;
                else
                    success = false;
                end;
            end;

            if success and type(success.Skin) == "table" then
                u7 = success.Skin;
            end;
        end;

        local v38 = u7 or nil;

        if v38 then
            local Color = v37.Color;
            local v39 = (1 / 0);
            local v40 = nil;

            for i, v in v38 do
                local v41 = (Color.R - v.R) ^ 2 + (Color.G - v.G) ^ 2 + (Color.B - v.B) ^ 2;

                if v41 < v39 then
                    v40 = i;
                    v39 = v41;
                end;
            end;

            if v40 and v39 < 0.02 then
                v36 = u4[u5[v40]];
            end;
        end;
    end;

    if v36 and p33 then
        u6[p33] = v36;
    end;

    return v36 or u4.Black;
end;

local function use(p42) -- Line: 180
    -- upvalues: Black (ref), paletteOf (copy)
    Black = paletteOf(p42);

    return Black;
end;

local function shoulderOffset(p43) -- Line: 185
    return Vector3.new(1.6 + p43, 1.55 + 0.7 * p43, 0.12 + 0.15 * p43);
end;

local function shoulderCFrame(u44, p45, p46) -- Line: 192
    -- upvalues: u10 (copy)
    local v47 = u44 and u44.Parent and u44:FindFirstChild("HumanoidRootPart");

    if not v47 then
        return nil;
    end;

    local v48 = u10[u44];
    local v49 = p46 or (v48 and (v48.D and v48.D > 0.05) and (v48.D or 0.35) or 0.35);
    local v50 = p45 == nil and (v48 and (v48.Hole and v48.Hole.Clock) or 0) or p45;
    local success, result = pcall(function() -- Line: 129
        -- upvalues: u44 (copy)
        return u44:GetScale();
    end);
    local v51 = success and result and result or 1;
    local Vector3_new_ret = Vector3.new(1.6 + v49, 1.55 + 0.7 * v49, 0.12 + 0.15 * v49);
    local math_sqrt_ret = math.sqrt(Vector3_new_ret.X * Vector3_new_ret.X + Vector3_new_ret.Z * Vector3_new_ret.Z);
    local v52 = math.atan2(Vector3_new_ret.Z, Vector3_new_ret.X) - v50 * 2 * 3.141592653589793 / 60;

    return v47.CFrame * CFrame.new(math_sqrt_ret * math.cos(v52) * v51, (Vector3_new_ret.Y + math.sin(v50 * 1.1) * 0.06) * v51, math_sqrt_ret * math.sin(v52) * v51);
end;

local function emitTimed(p53) -- Line: 211
    -- upvalues: GameSpeed (copy)
    p53.TimeScale = GameSpeed.Get();
end;

local u54 = {};
u54.__index = u54;

function u54.new(p55, p56, p57) -- Line: 218
    -- upvalues: u54 (copy), Black (ref), newBillboard (copy), newDisc (copy), newMote (copy)
    local v58 = setmetatable({}, u54);
    v58.D = p55;
    v58.DiscD = p56;
    v58.Clock = math.random() * 10;
    v58.Fade = 0;
    v58.Spin = 1;
    v58.Gulp = 0;
    v58.JetAcc = 1;
    local Ball = Enum.PartType.Ball;
    local Part = Instance.new("Part");
    Part.Name = "SFHorizon";
    Part.Size = Vector3.new(1, 1, 1) * p55;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;

    if Ball then
        Part.Shape = Ball;
    end;

    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    v58.Horizon = Part;
    v58.Horizon.Material = Enum.Material.Neon;
    v58.Horizon.Color = Color3.new(0, 0, 0);
    v58.Light = Instance.new("PointLight");
    v58.P = Black;
    v58.Light.Color = Black.Light;
    v58.Light.Shadows = false;
    v58.Light.Brightness = 0;
    v58.Light.Parent = v58.Horizon;
    local v59, v60 = newBillboard(v58.Horizon, "rbxassetid://94706372669257", p55 * 3.2);
    v58.HaloBB = v59;
    v58.HaloImage = v60;
    local v61, v62 = newBillboard(v58.Horizon, "rbxassetid://90877294998048", p55 * 1.72);
    v58.LensBB = v61;
    v58.LensImage = v62;
    local v63, v64 = newBillboard(v58.Horizon, "rbxassetid://135344465401263", p55 * 1.95);
    v58.RingBB = v63;
    v58.RingImage = v64;
    local v65, v66, v67 = newDisc("SFDisc", p56);
    v58.Disc = v65;
    v58.DiscTop = v66;
    v58.DiscBottom = v67;
    local v68, v69, v70 = newDisc("SFInner", p56 * 0.62);
    v58.Inner = v68;
    v58.InnerTop = v69;
    v58.InnerBottom = v70;
    v58.Orbiters = {};

    for i = 1, p57 or 0 do
        local math_random_ret = math.random();
        local v71 = math_random_ret < 0.45 and Black.White or (math_random_ret < 0.8 and Black.BlueWhite or Black.Violet);
        local v72 = 0.5 + math.random() * 0.25;
        local v73 = newMote(0.16 + math.random() * 0.12, 0.04, v72, v71);
        v73.Trail:Destroy();
        v73.Life = v72;
        local Part2 = Instance.new("Part");
        Part2.Name = "SFMoteTail";
        Part2.Size = Vector3.new(0.05, 0.05, 0.05);
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Transparency = 1;
        Part2.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        v73.Tail = Part2;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = v73.Tail;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Parent = v73.Part;
        v73.Beam = Instance.new("Beam");
        v73.Beam.Attachment0 = Attachment2;
        v73.Beam.Attachment1 = Attachment;
        v73.Beam.FaceCamera = true;
        v73.Beam.Segments = 4;
        v73.Beam.LightEmission = 1;
        v73.Beam.LightInfluence = 0;
        v73.Beam.Brightness = 1.6;
        v73.Beam.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v71), ColorSequenceKeypoint.new(0.45, Black.Violet), ColorSequenceKeypoint.new(1, Black.Deep) });
        v73.Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.35, 0.45), NumberSequenceKeypoint.new(1, 1) });
        v73.Beam.Parent = v73.Part;
        v73.R = 0.5 + math.random() * 0.5;
        v73.A = math.random() * 2 * 3.141592653589793;
        v73.Age = math.random() * 2;
        v73.Decay = 0.06 + math.random() * 0.08;
        table.insert(v58.Orbiters, v73);
        local _ = i;
    end;

    v58.Jets = {};

    return v58;
end;

function u54.SetJets(p74, p75) -- Line: 275
    -- upvalues: Black (ref)
    local v76 = p74.P or Black;

    if p75 and #p74.Jets == 0 then
        for _, v in { 1, -1 } do
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = p74.Horizon;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Parent = p74.Horizon;
            local Beam = Instance.new("Beam");
            Beam.Attachment0 = Attachment;
            Beam.Attachment1 = Attachment2;
            Beam.FaceCamera = true;
            Beam.Segments = 1;
            Beam.Width0 = 0.07;
            Beam.Width1 = 0;
            Beam.LightEmission = 1;
            Beam.LightInfluence = 0;
            Beam.Brightness = 3;
            Beam.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v76.White), ColorSequenceKeypoint.new(0.6, v76.BlueWhite), ColorSequenceKeypoint.new(1, v76.Violet) });
            Beam.Parent = p74.Horizon;
            local v77 = Beam:Clone();
            v77.Width0 = 0.26;
            v77.Width1 = 0.05;
            v77.Brightness = 1.2;
            v77.Color = ColorSequence.new(v76.Sheath0, v76.Sheath1);
            v77.Parent = p74.Horizon;
            local Jets = p74.Jets;
            local v78 = {
                A0 = Attachment,
                A1 = Attachment2,
                Core = Beam,
                Sheath = v77,
                Sign = v,
                Seed = math.random() * 10
            };
            table.insert(Jets, v78);
        end;

        return;
    end;

    if not p75 and #p74.Jets > 0 then
        for _, v in p74.Jets do
            v.Core:Destroy();
            v.Sheath:Destroy();
            v.A0:Destroy();
            v.A1:Destroy();
        end;

        p74.Jets = {};
    end;
end;

function u54.Render(p79, p80, p81, p82) -- Line: 314
    -- upvalues: GameSpeed (copy), CFrame_Angles_ret (copy)
    local v83 = p82 or 1;
    local v84 = p81 * GameSpeed.Get();
    p79.Clock = p79.Clock + v84;
    p79.Gulp = math.max(0, p79.Gulp - v84 * 0.5);
    local Clock = p79.Clock;
    local v85 = p79.D * v83;
    local v86 = p79.DiscD * v83;
    local Fade = p79.Fade;
    local v87 = 1 - Fade;
    p79.Horizon.Size = Vector3.new(1, 1, 1) * math.max(v85, 0.01);
    p79.Horizon.CFrame = p80;
    p79.Horizon.Transparency = v87;
    local v88 = math.sin(Clock * 2.3) * 0.05 + 1 + math.sin(Clock * 5.1) * 0.03 + p79.Gulp;
    p79.HaloBB.Size = UDim2.fromScale(v85 * 3.2, v85 * 3.2);
    local v89 = v85 * 1.72 * (math.sin(Clock * 1.7) * 0.02 + 1 + p79.Gulp * 0.5);
    p79.LensBB.Size = UDim2.fromScale(v89, v89);
    p79.LensImage.Rotation = math.sin(Clock * 0.4) * 3;
    p79.RingBB.Size = UDim2.fromScale(v85 * 1.95 * v88, v85 * 1.95 * v88);
    p79.HaloImage.ImageTransparency = v87;
    p79.LensImage.ImageTransparency = v87;
    p79.RingImage.ImageTransparency = v87;
    local v90 = p80 * CFrame_Angles_ret;
    p79.Disc.Size = Vector3.new(v86, 0.02, v86);
    p79.Disc.CFrame = v90 * CFrame.Angles(0, -Clock * 0.9 * p79.Spin, 0);
    p79.Inner.Size = Vector3.new(v86 * 0.62, 0.02, v86 * 0.62);
    p79.Inner.CFrame = v90 * CFrame.new(0, 0.002, 0) * CFrame.Angles(0, -Clock * 2.1 * p79.Spin + 1.3, 0);
    local v91 = math.sin(Clock * 1.9) * 0.06 + 0.04;
    local v92 = v91 + (1 - v91) * v87;
    local v93 = v91 + 0.35 + (0.65 - v91) * v87;
    p79.DiscTop.Transparency = v92;
    p79.DiscBottom.Transparency = v92;
    p79.InnerTop.Transparency = v93;
    p79.InnerBottom.Transparency = v93;
    p79.Light.Range = math.clamp(v85 * 9, 2, 14);
    p79.Light.Brightness = (math.sin(Clock * 2.3) * 0.3 + 1.1 + p79.Gulp * 6) * Fade;
    p79.JetAcc = p79.JetAcc + v84;

    for _, v in p79.Jets do
        v.A0.CFrame = CFrame_Angles_ret * CFrame.new(0, v.Sign * v85 * 0.35, 0);
        v.A1.CFrame = CFrame_Angles_ret * CFrame.new(0, v.Sign * (v85 * 1.7 + math.sin(Clock * 1.3 + v.Seed) * 0.2), 0);
    end;

    if p79.JetAcc >= 0.05 then
        p79.JetAcc = 0;

        for _, v in p79.Jets do
            local v94 = math.sin(Clock * 11 + v.Seed) * 0.5 * math.sin(Clock * 3.7 + v.Seed) + 0.5;
            v.Core.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v94 * 0.15 + 0.05 + v87))), NumberSequenceKeypoint.new(0.5, (math.min(1, v94 * 0.15 + 0.35 + v87))), NumberSequenceKeypoint.new(1, 1) });
            v.Sheath.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (math.min(1, v94 * 0.15 + 0.55 + v87))), NumberSequenceKeypoint.new(0.6, 0.85), NumberSequenceKeypoint.new(1, 1) });
        end;
    end;

    local v95 = v86 * 0.46;
    local v96 = v95 > 0 and (v85 * 0.52 / v95 or 0.5) or 0.5;

    for _, v in p79.Orbiters do
        v.Age = v.Age + v84;
        v.A = v.A - 1.6 * (1 / v.R) ^ 1.5 * v84 * p79.Spin;
        v.R = v.R - v.Decay * v84 * (1 / v.R) ^ 0.7;

        if v.R <= v96 then
            v.R = 0.85 + math.random() * 0.15;
            v.A = math.random() * 2 * 3.141592653589793;
            v.Age = 0;
        end;

        v.Part.CFrame = v90 * CFrame.new(v.R * v95 * math.cos(v.A), 0, v.R * v95 * math.sin(v.A));
        local math_clamp_ret = math.clamp(1.6 * (1 / v.R) ^ 1.5 * v.Life * 0.5 * p79.Spin, -1.1, 1.1);
        v.Tail.CFrame = v90 * CFrame.new(v.R * v95 * math.cos(v.A + math_clamp_ret), 0, v.R * v95 * math.sin(v.A + math_clamp_ret));
        local v97 = math.min(1, v.Age / 0.4) * math.clamp((v.R - v96) / (v96 * 0.5 + 0.01), 0, 1) * Fade;
        v.Beam.Width0 = v85 * v.Width;
        v.Beam.Width1 = 0;
        v.Beam.Enabled = v97 > 0.1;
        v.Image.ImageTransparency = 1 - v97 * (math.sin(Clock * 7 + v.A) * 0.25 + 0.75);
        local v98 = v85 * v.SizeFrac * (0.7 + 0.3 * v97);
        v.Billboard.Size = UDim2.fromScale(v98, v98);
    end;
end;

function u54.Destroy(p99) -- Line: 388
    for _, v in p99.Orbiters do
        v.Part:Destroy();
        v.Tail:Destroy();
    end;

    p99.Horizon:Destroy();
    p99.Disc:Destroy();
    p99.Inner:Destroy();
end;

local function flash(p100, u101, u102, p103, p104, p105) -- Line: 398
    -- upvalues: newBillboard (copy), RunService (copy), GameSpeed (copy)
    local Part = Instance.new("Part");
    Part.Name = "SFFlash";
    Part.Size = Vector3.new(0.05, 0.05, 0.05);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    Part.CFrame = CFrame.new(p100);
    local u106, u107 = newBillboard(Part, p103, 0.1, p104);
    u106.Brightness = p105 or 2;
    u107.Rotation = math.random() * 360;
    local u108 = 0;
    local u109 = nil;
    u109 = RunService.Heartbeat:Connect(function(p110) -- Line: 406
        -- upvalues: u108 (ref), GameSpeed (ref), u102 (copy), Part (copy), u109 (ref), u101 (copy), u106 (copy), u107 (copy)
        u108 = u108 + p110 * GameSpeed.Get();
        local v111 = u108 / u102;

        if v111 >= 1 or not Part.Parent then
            u109:Disconnect();
            Part:Destroy();

            return;
        end;

        local v112 = u101 * ((1 - (1 - math.min(1, v111 / 0.22)) ^ 3) * 0.75 + 0.25);
        u106.Size = UDim2.fromScale(v112, v112);
        u107.ImageTransparency = v111 < 0.3 and 0 or (v111 - 0.3) / 0.7;
    end);
end;

local function groundRing(p113, u114, u115, u116) -- Line: 421
    -- upvalues: newDisc (copy), RunService (copy), GameSpeed (copy)
    local u117, u118, u119 = newDisc("SFShock", u114, "rbxassetid://98871676206820");
    u117.CFrame = CFrame.new(p113);
    local u120 = 0;
    local u121 = nil;
    u121 = RunService.Heartbeat:Connect(function(p122) -- Line: 426
        -- upvalues: u120 (ref), GameSpeed (ref), u116 (copy), u117 (copy), u121 (ref), u114 (copy), u115 (copy), u118 (copy), u119 (copy)
        u120 = u120 + p122 * GameSpeed.Get();
        local v123 = u120 / u116;

        if v123 >= 1 or not u117.Parent then
            u121:Disconnect();
            u117:Destroy();

            return;
        end;

        local v124 = u114 + (u115 - u114) * (1 - (1 - v123) ^ 3);
        u117.Size = Vector3.new(v124, 0.02, v124);
        u118.Transparency = v123 ^ 1.5;
        u119.Transparency = v123 ^ 1.5;
    end);
end;

local function burstEmitter(p125, p126, p127, p128, p129, p130, p131, p132, p133) -- Line: 442
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p125;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = p126;
    ParticleEmitter.LightEmission = p132 or 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Brightness = 2;
    ParticleEmitter.Color = p131;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p129), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Speed = p128;
    ParticleEmitter.Drag = p133 or 6;
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
    ParticleEmitter.Lifetime = NumberRange.new(p130 * 0.55, p130);
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-200, 200);
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter.TimeScale = GameSpeed.Get();
    ParticleEmitter:Emit(p127);
    game.Debris:AddItem(Attachment, GameSpeed.Time(p130 + 0.4));
end;

local function lightFlash(p134, p135, p136, p137) -- Line: 466
    -- upvalues: Black (ref), TweenService (copy), GameSpeed (copy)
    local Part = Instance.new("Part");
    Part.Name = "SFLight";
    Part.Size = Vector3.new(0.05, 0.05, 0.05);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    Part.CFrame = CFrame.new(p134);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Black.Light;
    PointLight.Range = p135;
    PointLight.Brightness = p136;
    PointLight.Shadows = false;
    PointLight.Parent = Part;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p137, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Part, GameSpeed.Time(p137 + 0.1));
end;

local function kp(p138, p139) -- Line: 479
    return typeof(p139) == "Color3" and ColorSequenceKeypoint.new(p138, p139) or NumberSequenceKeypoint.new(p138, p139);
end;

local function holder(p140, p141) -- Line: 483
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p140;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p141));

    return Attachment;
end;

local function emitter(p142, p143) -- Line: 491
    -- upvalues: GameSpeed (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Rate = 0;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);

    for i, v in p143 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = p142;
    ParticleEmitter.TimeScale = GameSpeed.Get();

    return ParticleEmitter;
end;

local function spherePart(p144, p145, p146) -- Line: 504
    -- upvalues: GameSpeed (copy)
    local Ball = Enum.PartType.Ball;
    local Part = Instance.new("Part");
    Part.Name = "SFField";
    Part.Size = Vector3.new(1, 1, 1) * p145;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;

    if Ball then
        Part.Shape = Ball;
    end;

    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    Part.CFrame = CFrame.new(p144);
    game.Debris:AddItem(Part, GameSpeed.Time(p146));

    return Part;
end;

local function pop(p147, p148, p149) -- Line: 511
    -- upvalues: GameSpeed (copy), Black (ref)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p147;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p149 + 0.3));
    local v150 = {
        Texture = "rbxassetid://94706372669257",
        LightEmission = 1,
        Brightness = 3,
        Color = ColorSequence.new(Black.White, Black.Glow)
    };
    local NumberSequence_new = NumberSequence.new;
    local v151 = {};
    local v152 = p148 * 0.2;
    local v153 = typeof(v152) == "Color3" and ColorSequenceKeypoint.new(0, v152) or NumberSequenceKeypoint.new(0, v152);
    local v154 = typeof(p148) == "Color3" and ColorSequenceKeypoint.new(0.3, p148) or NumberSequenceKeypoint.new(0.3, p148);
    local v155 = p148 * 1.2;
    v151[1], v151[2], v151[3] = v153, v154, typeof(v155) == "Color3" and ColorSequenceKeypoint.new(1, v155) or NumberSequenceKeypoint.new(1, v155);
    v150.Size = NumberSequence_new(v151);
    v150.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, 0.3), (NumberSequenceKeypoint.new(1, 1)) });
    v150.Lifetime = NumberRange.new(p149);
    v150.Speed = NumberRange.new(0);
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Rate = 0;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);

    for i, v in v150 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    ParticleEmitter.TimeScale = GameSpeed.Get();
    ParticleEmitter:Emit(1);
end;

local function streakRing(p156, p157, p158, p159, p160) -- Line: 524
    -- upvalues: GameSpeed (copy), Black (ref)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p156;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p160 + 0.5));
    local v161 = {
        Texture = "rbxassetid://87368720430504",
        LightEmission = 1,
        Brightness = 3,
        Drag = 4,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Color = ColorSequence.new(Black.White, Black.Glow)
    };
    local NumberSequence_new = NumberSequence.new;
    local v162 = {};
    local v163 = typeof(p158) == "Color3" and ColorSequenceKeypoint.new(0, p158) or NumberSequenceKeypoint.new(0, p158);
    local v164 = p158 * 0.3;
    v162[1], v162[2] = v163, typeof(v164) == "Color3" and ColorSequenceKeypoint.new(1, v164) or NumberSequenceKeypoint.new(1, v164);
    v161.Size = NumberSequence_new(v162);
    v161.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.6, 0.3), (NumberSequenceKeypoint.new(1, 1)) });
    v161.Lifetime = NumberRange.new(p160 * 0.7, p160);
    v161.Speed = NumberRange.new(p157 * 0.8, p157);
    v161.EmissionDirection = Enum.NormalId.Front;
    v161.SpreadAngle = Vector2.new(3, 3);
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Rate = 0;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);

    for i, v in v161 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    ParticleEmitter.TimeScale = GameSpeed.Get();

    for i = 1, p159 do
        Attachment.CFrame = CFrame.Angles(0, i / p159 * 3.141592653589793 * 2, 0);
        ParticleEmitter:Emit(1);
        local _ = i;
    end;
end;

local function spaceBurst(p165, p166, p167) -- Line: 546
    -- upvalues: GameSpeed (copy), Black (ref), streakRing (copy), lightFlash (copy)
    local v168 = p167 and 1 or 0.35;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p165;
    game.Debris:AddItem(Attachment, GameSpeed.Time(4));
    local v169 = {
        Texture = "rbxassetid://94706372669257",
        LightEmission = 1,
        ZOffset = 1,
        Color = ColorSequence.new(Black.White, Black.Glow),
        Brightness = p167 and 4 or 3
    };
    local NumberSequence_new = NumberSequence.new;
    local v170 = {};
    local v171 = 2 * v168 * p166;
    local v172 = typeof(v171) == "Color3" and ColorSequenceKeypoint.new(0, v171) or NumberSequenceKeypoint.new(0, v171);
    local v173 = 16 * v168 * p166;
    local v174 = typeof(v173) == "Color3" and ColorSequenceKeypoint.new(0.25, v173) or NumberSequenceKeypoint.new(0.25, v173);
    local v175 = 22 * v168 * p166;
    v170[1], v170[2], v170[3] = v172, v174, typeof(v175) == "Color3" and ColorSequenceKeypoint.new(1, v175) or NumberSequenceKeypoint.new(1, v175);
    v169.Size = NumberSequence_new(v170);
    v169.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.2), (NumberSequenceKeypoint.new(1, 1)) });
    v169.Lifetime = NumberRange.new(p167 and 0.5 or 0.35);
    v169.Speed = NumberRange.new(0);
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Rate = 0;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);

    for i, v in v169 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    ParticleEmitter.TimeScale = GameSpeed.Get();
    ParticleEmitter:Emit(p167 and 3 or 2);
    local v176 = {
        Texture = "rbxassetid://76734384611728",
        LightEmission = 0.7,
        Brightness = 2,
        Drag = 3.5
    };
    local ColorSequence_new = ColorSequence.new;
    local v177 = {};
    local White = Black.White;
    local v178 = typeof(White) == "Color3" and ColorSequenceKeypoint.new(0, White) or NumberSequenceKeypoint.new(0, White);
    local Glow = Black.Glow;
    local v179 = typeof(Glow) == "Color3" and ColorSequenceKeypoint.new(0.25, Glow) or NumberSequenceKeypoint.new(0.25, Glow);
    local Deep = Black.Deep;
    v177[1], v177[2], v177[3] = v178, v179, typeof(Deep) == "Color3" and ColorSequenceKeypoint.new(1, Deep) or NumberSequenceKeypoint.new(1, Deep);
    v176.Color = ColorSequence_new(v177);
    local NumberSequence_new2 = NumberSequence.new;
    local v180 = {};
    local v181 = 2.5 * v168 * p166;
    local v182 = typeof(v181) == "Color3" and ColorSequenceKeypoint.new(0, v181) or NumberSequenceKeypoint.new(0, v181);
    local v183 = 11 * v168 * p166;
    v180[1], v180[2] = v182, typeof(v183) == "Color3" and ColorSequenceKeypoint.new(1, v183) or NumberSequenceKeypoint.new(1, v183);
    v176.Size = NumberSequence_new2(v180);
    v176.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.6, 0.45), (NumberSequenceKeypoint.new(1, 1)) });
    v176.Lifetime = NumberRange.new(p167 and 1.4 or 0.8, p167 and 2.2 or 1.2);
    v176.Speed = NumberRange.new(6 * v168 * p166, 20 * v168 * p166);
    v176.RotSpeed = NumberRange.new(-25, 25);
    v176.SpreadAngle = Vector2.new(180, 180);
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Rate = 0;
    ParticleEmitter2.LightInfluence = 0;
    ParticleEmitter2.Rotation = NumberRange.new(0, 360);

    for i, v in v176 do
        ParticleEmitter2[i] = v;
    end;

    ParticleEmitter2.Parent = Attachment;
    ParticleEmitter2.TimeScale = GameSpeed.Get();
    ParticleEmitter2:Emit(p167 and 46 or 14);
    local v184 = {
        Texture = "rbxassetid://76734384611728",
        LightEmission = 0,
        Brightness = 1,
        Drag = 3,
        Color = ColorSequence.new(Black.Ink)
    };
    local NumberSequence_new3 = NumberSequence.new;
    local v185 = {};
    local v186 = 3 * v168 * p166;
    local v187 = typeof(v186) == "Color3" and ColorSequenceKeypoint.new(0, v186) or NumberSequenceKeypoint.new(0, v186);
    local v188 = 9 * v168 * p166;
    v185[1], v185[2] = v187, typeof(v188) == "Color3" and ColorSequenceKeypoint.new(1, v188) or NumberSequenceKeypoint.new(1, v188);
    v184.Size = NumberSequence_new3(v185);
    v184.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.5, 0.55), (NumberSequenceKeypoint.new(1, 1)) });
    v184.Lifetime = NumberRange.new(p167 and 1.6 or 0.9, p167 and 2.4 or 1.3);
    v184.Speed = NumberRange.new(4 * v168 * p166, 12 * v168 * p166);
    v184.RotSpeed = NumberRange.new(-15, 15);
    v184.SpreadAngle = Vector2.new(180, 180);
    local ParticleEmitter3 = Instance.new("ParticleEmitter");
    ParticleEmitter3.Rate = 0;
    ParticleEmitter3.LightInfluence = 0;
    ParticleEmitter3.Rotation = NumberRange.new(0, 360);

    for i, v in v184 do
        ParticleEmitter3[i] = v;
    end;

    ParticleEmitter3.Parent = Attachment;
    ParticleEmitter3.TimeScale = GameSpeed.Get();
    ParticleEmitter3:Emit(p167 and 18 or 6);
    local v189 = {
        Texture = "rbxassetid://119216672039821",
        LightEmission = 1,
        Brightness = 2,
        Drag = 4,
        Color = ColorSequence.new(Black.BlueWhite, Black.Violet)
    };
    local NumberSequence_new4 = NumberSequence.new;
    local v190 = {};
    local v191 = 4 * v168 * p166;
    local v192 = typeof(v191) == "Color3" and ColorSequenceKeypoint.new(0, v191) or NumberSequenceKeypoint.new(0, v191);
    local v193 = 16 * v168 * p166;
    v190[1], v190[2] = v192, typeof(v193) == "Color3" and ColorSequenceKeypoint.new(1, v193) or NumberSequenceKeypoint.new(1, v193);
    v189.Size = NumberSequence_new4(v190);
    v189.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.5, 0.5), (NumberSequenceKeypoint.new(1, 1)) });
    v189.Lifetime = NumberRange.new(p167 and 1 or 0.6, p167 and 1.6 or 0.9);
    v189.Speed = NumberRange.new(10 * v168 * p166, 30 * v168 * p166);
    v189.RotSpeed = NumberRange.new(-40, 40);
    v189.SpreadAngle = Vector2.new(180, 180);
    local ParticleEmitter4 = Instance.new("ParticleEmitter");
    ParticleEmitter4.Rate = 0;
    ParticleEmitter4.LightInfluence = 0;
    ParticleEmitter4.Rotation = NumberRange.new(0, 360);

    for i, v in v189 do
        ParticleEmitter4[i] = v;
    end;

    ParticleEmitter4.Parent = Attachment;
    ParticleEmitter4.TimeScale = GameSpeed.Get();
    ParticleEmitter4:Emit(p167 and 20 or 6);
    local v194 = {
        Texture = "rbxassetid://106477648747863",
        LightEmission = 1,
        Brightness = 3,
        Drag = 4,
        Color = ColorSequence.new(Black.White, Black.Violet)
    };
    local NumberSequence_new5 = NumberSequence.new;
    local v195 = {};
    local v196 = 0.5 * p166;
    local v197 = typeof(v196) == "Color3" and ColorSequenceKeypoint.new(0, v196) or NumberSequenceKeypoint.new(0, v196);
    local v198 = 0.35 * p166;
    v195[1], v195[2], v195[3] = v197, typeof(v198) == "Color3" and ColorSequenceKeypoint.new(0.5, v198) or NumberSequenceKeypoint.new(0.5, v198), NumberSequenceKeypoint.new(1, 0);
    v194.Size = NumberSequence_new5(v195);
    v194.Transparency = NumberSequence.new(0);
    v194.Lifetime = NumberRange.new(p167 and 0.9 or 0.5, p167 and 1.6 or 0.9);
    v194.Speed = NumberRange.new(20 * v168 * p166, 60 * v168 * p166);
    v194.SpreadAngle = Vector2.new(180, 180);
    local ParticleEmitter5 = Instance.new("ParticleEmitter");
    ParticleEmitter5.Rate = 0;
    ParticleEmitter5.LightInfluence = 0;
    ParticleEmitter5.Rotation = NumberRange.new(0, 360);

    for i, v in v194 do
        ParticleEmitter5[i] = v;
    end;

    ParticleEmitter5.Parent = Attachment;
    ParticleEmitter5.TimeScale = GameSpeed.Get();
    ParticleEmitter5:Emit(p167 and 110 or 30);
    streakRing(p165, 40 * v168 * p166, 1.8 * v168 * p166, p167 and 36 or 14, p167 and 0.8 or 0.45);
    lightFlash(p165, (p167 and 40 or 14) * p166, p167 and 7 or 3, p167 and 1 or 0.45);
end;

local function impact(p199, p200, p201, p202) -- Line: 615
    -- upvalues: spaceBurst (copy)
    spaceBurst(p200, p201 or 1, p202);
end;

local function swallowStars(p203, u204, p205, u206, u207) -- Line: 619
    -- upvalues: newMote (copy), Black (ref), RunService (copy), GameSpeed (copy)
    local u208 = {};

    for i = 1, p205 do
        local v209 = newMote(1, 0.07, 0.5, i % 3 == 0 and Black.Violet or Black.White);
        v209.Billboard.Size = UDim2.fromScale(0.34, 0.34);
        local v210;

        if typeof(p203) == "function" then
            v210 = p203(i) or p203;
        else
            v210 = p203;
        end;

        v209.From = v210;
        local v211 = math.random() - 0.5;
        local v212 = math.random() * 0.8;
        local v213 = math.random() - 0.5;
        v209.Side = Vector3.new(v211, v212, v213) * 1.6;
        v209.Delay = (i - 1) / p205 * u206 * 0.4;
        v209.Trail.Enabled = false;
        v209.Part.CFrame = CFrame.new(v209.From);
        table.insert(u208, v209);
        local _ = i;
    end;

    local u214 = 0;
    local u215 = nil;
    u215 = RunService.Heartbeat:Connect(function(p216) -- Line: 633
        -- upvalues: u214 (ref), GameSpeed (ref), u204 (copy), u208 (copy), u206 (copy), u215 (ref), u207 (copy)
        u214 = u214 + p216 * GameSpeed.Get();
        local v217 = typeof(u204) == "function" and u204() or u204;
        local v218 = 0;

        for _, v in u208 do
            local v219 = (u214 - v.Delay) / (u206 * 0.6);

            if v219 < 0 then
                v.Part.CFrame = CFrame.new(v.From);
                v.Image.ImageTransparency = 1;
                v218 = v218 + 1;
            elseif v219 < 1 then
                if not v.Trail.Enabled then
                    v.Trail:Clear();
                    v.Trail.Enabled = true;
                end;

                local v220 = v219 * v219;
                local v221 = v.From:Lerp(v217, 0.5) + v.Side;
                local v222 = v.From:Lerp(v221, v220):Lerp(v221:Lerp(v217, v220), v220);
                v.Part.CFrame = CFrame.new(v222);
                v.Image.ImageTransparency = v219 > 0.85 and (v219 - 0.85) / 0.15 or 0;
                v218 = v218 + 1;
            elseif v.Part.Parent then
                v.Part:Destroy();
            end;
        end;

        if v218 == 0 or u214 > u206 * 2 then
            u215:Disconnect();

            for _, v in u208 do
                if v.Part.Parent then
                    v.Part:Destroy();
                end;
            end;

            if u207 then
                u207();
            end;
        end;
    end);
end;

local function setBodyFade(p223, p224) -- Line: 672
    for _, descendant in p223:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = p224;
        end;
    end;
end;

local u225 = {
    Nascent = {
        D = 0.22,
        Disc = 0.95,
        Orbit = 3
    },
    Stellar = {
        D = 0.46,
        Disc = 1.9,
        Orbit = 6
    },
    Supermassive = {
        D = 0.85,
        Disc = 3.4,
        Orbit = 10,
        Jets = true
    }
};

local function tierOf(p226) -- Line: 686
    -- upvalues: u225 (copy)
    if p226:GetAttribute("Race") == "Starforged" then
        return u225[p226:GetAttribute("RaceVariant") or (p226:GetAttribute("LookVariant") or "")] or u225.Nascent;
    end;

    return nil;
end;

local function goalFor(p227, p228) -- Line: 693
    -- upvalues: u8 (copy)
    local v229 = p227:GetAttribute("Mass") or 0;

    if p227:GetAttribute("EventHorizon") then
        local math_max_ret = math.max(u8[1], (p228 and p228.D or 0) * 1.35);

        return math_max_ret, math_max_ret * 4, true;
    end;

    if p228 then
        local v230 = 1 + 0.6 * v229;

        return p228.D * v230, p228.Disc * v230, p228.Jets == true;
    end;

    if v229 <= 0.02 then
        return nil;
    end;

    local v231 = 0.16 + 0.32 * v229;

    return v231, v231 * 4.2, false;
end;

function v9.StarforgedWatch(p232) -- Line: 712
    -- upvalues: StarforgedLook (copy), u10 (copy), RunService (copy), u225 (copy), goalFor (copy), GameSpeed (copy), Black (ref), paletteOf (copy), u54 (copy), shoulderCFrame (copy)
    StarforgedLook.Start();
    local Players = workspace:WaitForChild("Players");

    local function hook(u233) -- Line: 715
        -- upvalues: u10 (ref)
        if u10[u233] then
            return;
        end;

        local function check() -- Line: 719
            -- upvalues: u233 (copy), u10 (ref)
            if u233:GetAttribute("Race") == "Starforged" then
                u10[u233] = u10[u233] or {
                    D = 0,
                    DiscD = 0
                };
            end;
        end;

        if u233:GetAttribute("Race") == "Starforged" then
            u10[u233] = u10[u233] or {
                D = 0,
                DiscD = 0
            };
        end;

        u233:GetAttributeChangedSignal("Race"):Connect(check);
    end;

    for _, child in Players:GetChildren() do
        if not u10[child] then
            local function v234() -- Line: 719
                -- upvalues: child (copy), u10 (ref)
                if child:GetAttribute("Race") == "Starforged" then
                    u10[child] = u10[child] or {
                        D = 0,
                        DiscD = 0
                    };
                end;
            end;

            if child:GetAttribute("Race") == "Starforged" then
                u10[child] = u10[child] or {
                    D = 0,
                    DiscD = 0
                };
            end;

            child:GetAttributeChangedSignal("Race"):Connect(v234);
        end;
    end;

    Players.ChildAdded:Connect(hook);
    RunService.Heartbeat:Connect(function(p235) -- Line: 731
        -- upvalues: u10 (ref), u225 (ref), goalFor (ref), GameSpeed (ref), Black (ref), paletteOf (ref), u54 (ref), StarforgedLook (ref), shoulderCFrame (ref)
        if next(u10) == nil then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v236 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0);

        for i, v in u10 do
            local v237 = i and i.Parent and i:FindFirstChild("HumanoidRootPart");

            if v237 then
                if not v.Suspended then
                    local v238;

                    if i:GetAttribute("Race") == "Starforged" then
                        v238 = u225[i:GetAttribute("RaceVariant") or (i:GetAttribute("LookVariant") or "")] or u225.Nascent;
                    else
                        v238 = nil;
                    end;

                    local v239, v240, v241 = goalFor(i, v238);
                    local v242 = p235 * GameSpeed.Get() * 3;
                    local math_min_ret = math.min(1, v242);

                    if v239 then
                        if not v.Hole then
                            Black = paletteOf(i);
                            v.Hole = u54.new(0.05, 0.2, StarforgedLook.IsLow() and 0 or (v238 and v238.Orbit or 10));
                        end;

                        v.D = v.D + (v239 - v.D) * math_min_ret;
                        v.DiscD = v.DiscD + (v240 - v.DiscD) * math_min_ret;
                        local Hole = v.Hole;
                        local v243 = v.Hole.Fade + p235 * GameSpeed.Get() * 2;
                        Hole.Fade = math.min(1, v243);
                        v.Hole:SetJets(v241);
                    elseif v.Hole then
                        v.D = v.D + (0 - v.D) * math_min_ret;
                        v.DiscD = v.DiscD + (0 - v.DiscD) * math_min_ret;
                        local Hole = v.Hole;
                        local v244 = v.Hole.Fade - p235 * GameSpeed.Get() * 2;
                        Hole.Fade = math.max(0, v244);

                        if v.Hole.Fade <= 0 then
                            v.Hole:Destroy();
                            v.Hole = nil;
                            v.D = 0;
                            v.DiscD = 0;
                        end;
                    end;

                    local Hole = v.Hole;

                    if Hole and (v237.Position - v236).Magnitude <= 70 then
                        Hole.D = math.max(v.D, 0.02);
                        Hole.DiscD = math.max(v.DiscD, 0.05);
                        local v245 = shoulderCFrame(i, Hole.Clock, Hole.D);
                        local success, result = pcall(function() -- Line: 129
                            -- upvalues: i (copy)
                            return i:GetScale();
                        end);
                        Hole:Render(v245, p235, success and result and result or 1);
                    end;
                end;
            else
                if v.Hole then
                    v.Hole:Destroy();
                end;

                u10[i] = nil;
            end;
        end;
    end);
end;

local function holeOf(p246) -- Line: 781
    -- upvalues: u10 (copy)
    local v247 = u10[p246];

    if v247 then
        v247 = v247.Hole;
    end;

    return v247;
end;

function v9.StarforgedMassFull(p248, u249) -- Line: 786
    -- upvalues: Black (ref), paletteOf (copy), shoulderCFrame (copy), u10 (copy), flash (copy), burstEmitter (copy)
    Black = paletteOf(u249);
    local v250 = shoulderCFrame(u249);

    if not v250 then
        return;
    end;

    local v251 = u10[u249];

    if v251 then
        v251 = v251.Hole;
    end;

    if v251 then
        v251.Gulp = 0.35;
    end;

    local Position = v250.Position;
    local success, result = pcall(function() -- Line: 129
        -- upvalues: u249 (copy)
        return u249:GetScale();
    end);
    flash(Position, 1.6 * (success and result and result or 1), 0.35, "rbxassetid://135344465401263", Black.Tint, 2);
    burstEmitter(v250.Position, "rbxassetid://106477648747863", 10, NumberRange.new(3, 7), 0.3, 0.5, ColorSequence.new(Black.White, Black.Violet), 1, 4);
    local v252 = u249 and u249.Parent and u249:FindFirstChild("HumanoidRootPart");
    p248:PlaySound("StarforgedMassFull", v252);
end;

function v9.StarforgedHorizon(p253, u254) -- Line: 801
    -- upvalues: Black (ref), paletteOf (copy), shoulderCFrame (copy), u10 (copy), flash (copy), groundRing (copy), burstEmitter (copy), lightFlash (copy)
    Black = paletteOf(u254);
    local v255 = shoulderCFrame(u254);
    local v256 = u254 and u254.Parent and u254:FindFirstChild("HumanoidRootPart");

    if not (v255 and v256) then
        return;
    end;

    local success, result = pcall(function() -- Line: 129
        -- upvalues: u254 (copy)
        return u254:GetScale();
    end);
    local v257 = success and result and result or 1;
    local v258 = u10[u254];

    if v258 then
        v258 = v258.Hole;
    end;

    if v258 then
        v258.Gulp = 0.6;
    end;

    flash(v255.Position, 4 * v257, 0.4, "rbxassetid://114035022888691", Black.Tint, 1);
    flash(v255.Position, 3.2 * v257, 0.32, "rbxassetid://117909921684572", Black.Tint, 2.2);
    flash(v255.Position, 7 * v257, 0.55, "rbxassetid://98871676206820", Black.Tint, 1.6);
    flash(v255.Position, 4.5 * v257, 0.9, "rbxassetid://124498614474220", Black.Tint, 1.4);
    groundRing(v256.Position - Vector3.new(0, 2.95 * v257, 0), 1 * v257, 9 * v257, 0.7);
    burstEmitter(v255.Position, "rbxassetid://106477648747863", 34, NumberRange.new(14, 34), 0.45 * v257, 0.6, ColorSequence.new(Black.White, Black.Violet), 1, 8);
    lightFlash(v255.Position, 14, 3.5, 0.6);
    p253:CameraShake(0.25, 0.3);
    p253:PlaySound("StarforgedHorizon", v256);
end;

function v9.StarforgedSingularity(u259, u260, u261, p262) -- Line: 824
    -- upvalues: Black (ref), paletteOf (copy), shoulderCFrame (copy), u10 (copy), u54 (copy), GameSpeed (copy), RunService (copy), pop (copy), spaceBurst (copy)
    Black = paletteOf(u260);
    local u263 = Black;
    local u264 = u260 and u260.Parent and u260:FindFirstChild("HumanoidRootPart");

    if not (u264 and shoulderCFrame(u260)) then
        return;
    end;

    local v265 = p262 or 0.7;
    local u266 = v265 * 0.62;
    local u267 = v265 * 0.38;
    local success, result = pcall(function() -- Line: 129
        -- upvalues: u260 (copy)
        return u260:GetScale();
    end);
    local u268 = success and result or 1;
    local u269 = u10[u260];
    local u270, u271, u272;

    if u269 and u269.Hole then
        u270 = u269.Hole;
        u269.Hole = nil;
        u269.Suspended = true;
        u271 = u270.D;
        u272 = u270.DiscD;
    else
        u270 = u54.new(0.05, 0.2, 5);
        u271 = 0.3;
        u272 = 1.2;
    end;

    u270:SetJets(false);

    local function release() -- Line: 846
        -- upvalues: u269 (copy)
        if u269 then
            u269.D = 0;
            u269.DiscD = 0;
            u269.Suspended = nil;
        end;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = u270.Horizon;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://106477648747863";
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Sphere;
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
    ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward;
    ParticleEmitter.Color = ColorSequence.new(Black.White, Black.Violet);
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.22), NumberSequenceKeypoint.new(1, 0.04) });
    ParticleEmitter.Speed = NumberRange.new(4.5);
    ParticleEmitter.Lifetime = NumberRange.new(0.32, 0.36);
    ParticleEmitter.Rate = 60;
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter.TimeScale = GameSpeed.Get();
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = u270.Horizon;
    Attachment2.Position = Vector3.new(0, 0.25, 0);
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Parent = u270.Horizon;
    Attachment3.Position = Vector3.new(0, -0.25, 0);
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment2;
    Trail.Attachment1 = Attachment3;
    Trail.FaceCamera = true;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.Brightness = 1.6;
    Trail.Lifetime = 0.25;
    Trail.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Black.White), ColorSequenceKeypoint.new(0.4, Black.Violet), ColorSequenceKeypoint.new(1, Black.Deep) });
    Trail.Transparency = NumberSequence.new(0.1, 1);
    Trail.WidthScale = NumberSequence.new(1, 0);
    Trail.Enabled = false;
    Trail.Parent = u270.Horizon;
    u259:PlaySound("StarforgedCharge", u264);
    local u273 = 0;
    local u274 = false;
    local u275 = false;
    local u276 = nil;
    local u277 = nil;
    u277 = RunService.Heartbeat:Connect(function(p278) -- Line: 890
        -- upvalues: u273 (ref), GameSpeed (ref), Black (ref), u263 (copy), u264 (copy), u277 (ref), u270 (ref), u269 (copy), u266 (copy), u271 (ref), u272 (ref), shoulderCFrame (ref), u260 (copy), u268 (copy), u274 (ref), u276 (ref), ParticleEmitter (copy), Trail (copy), pop (ref), u259 (copy), u261 (copy), u267 (copy), u275 (ref), spaceBurst (ref)
        u273 = u273 + p278 * GameSpeed.Get();
        Black = u263;

        if not u264.Parent then
            u277:Disconnect();
            u270:Destroy();

            if u269 then
                u269.D = 0;
                u269.DiscD = 0;
                u269.Suspended = nil;
            end;

            return;
        end;

        if u273 >= u266 then
            if not u274 then
                u274 = true;
                u276 = u270.Horizon.Position;
                ParticleEmitter.Enabled = false;
                Trail.Enabled = true;
                pop(u276, 2.6 * u268, 0.25);
                u259:PlaySound("StarforgedThrow", u264);
            end;

            local v279 = u261 and u261.Parent;

            if v279 then
                local v280 = u261;
                v279 = v280 and v280.Parent and (v280:FindFirstChild("Torso") or (v280:FindFirstChild("UpperTorso") or v280:FindFirstChild("HumanoidRootPart")));
            end;

            local v281 = v279 and v279.Position or u276;
            local math_clamp_ret = math.clamp((u273 - u266) / u267, 0, 1);

            if not u275 then
                local v282 = u276:Lerp(v281, math_clamp_ret) + Vector3.new(0, 1.2 * u268 * 4 * math_clamp_ret * (1 - math_clamp_ret), 0);
                u270.Spin = 5;
                u270:Render(CFrame.new(v282), p278, u268);
            end;

            if math_clamp_ret >= 1 and not u275 then
                u275 = true;
                Trail.Enabled = false;
                u270:Destroy();
                spaceBurst(v281, u268 or 1, false);
                u259:CameraShake(0.3, 0.25);
                u259:PlaySound("StarforgedImpact", v279 or u264);

                if u269 then
                    u269.D = 0;
                    u269.DiscD = 0;
                    u269.Suspended = nil;
                end;

                u277:Disconnect();
            end;

            return;
        end;

        local v283 = u273 / u266;
        local v284 = v283 * v283 * (3 - 2 * v283);
        u270.D = u271 * (1 + 0.35 * v284);
        u270.DiscD = u272 * (1 + 0.5 * v284);
        local v285 = u270.Fade + p278 * GameSpeed.Get() * 5;
        u270.Fade = math.min(1, v285);
        u270.Spin = 1 + 4 * v283;
        u270.Gulp = 0.3 * v283;
        u270:Render(shoulderCFrame(u260, u270.Clock, u271), p278, u268);
    end);
end;

function v9.StarforgedTear(p286, u287, p288) -- Line: 939
    -- upvalues: Black (ref), paletteOf (copy), u10 (copy), shoulderCFrame (copy), flash (copy), swallowStars (copy)
    Black = paletteOf(u287);
    local u289 = u287 and u287.Parent and u287:FindFirstChild("HumanoidRootPart");

    if not u289 or type(p288) ~= "table" then
        return;
    end;

    local function goal() -- Line: 945
        -- upvalues: u287 (copy), u10 (ref), shoulderCFrame (ref), u289 (copy)
        local v290 = u10[u287];

        if v290 then
            v290 = v290.Hole;
        end;

        if v290 and v290.Horizon.Parent then
            return v290.Horizon.Position;
        end;

        local v291 = shoulderCFrame(u287);

        return v291 and v291.Position or u289.Position;
    end;

    for _, v in p288 do
        local u292 = v and v.Parent and (v:FindFirstChild("Torso") or (v:FindFirstChild("UpperTorso") or v:FindFirstChild("HumanoidRootPart")));

        if u292 then
            flash(u292.Position, 2.4, 0.3, "rbxassetid://124498614474220", Black.Tint, 1.4);
            swallowStars(function() -- Line: 957
                -- upvalues: u292 (copy)
                local Position = u292.Position;
                local v293 = math.random() - 0.5;
                local v294 = math.random() - 0.3;
                local v295 = math.random() - 0.5;

                return Position + Vector3.new(v293, v294, v295) * 1.6;
            end, goal, 6, 0.75, nil);
        end;
    end;

    local v296 = u10[u287];

    if v296 then
        v296 = v296.Hole;
    end;

    if v296 then
        v296.Gulp = 0.5;
    end;

    p286:PlaySound("StarforgedTear", u289);
end;

function v9.StarforgedSupernova(u297, u298, p299, p300) -- Line: 969
    -- upvalues: Black (ref), paletteOf (copy), u10 (copy), u54 (copy), FX (copy), GameSpeed (copy), swallowStars (copy), RunService (copy), setBodyFade (copy), spaceBurst (copy)
    Black = paletteOf(u298);
    local u301 = Black;
    local u302 = u298 and u298.Parent and u298:FindFirstChild("HumanoidRootPart");
    local v303 = u298 and u298.Parent and (u298:FindFirstChild("Torso") or (u298:FindFirstChild("UpperTorso") or u298:FindFirstChild("HumanoidRootPart")));

    if not (u302 and v303) then
        return;
    end;

    local u304 = p299 or 0.9;
    local u305 = p300 or 0.8;
    local success, result = pcall(function() -- Line: 129
        -- upvalues: u298 (copy)
        return u298:GetScale();
    end);
    local u306 = success and result and result or 1;
    local u307 = u10[u298];

    if u307 then
        u307.Suspended = true;

        if u307.Hole then
            u307.Hole:Destroy();
            u307.Hole = nil;
            u307.D = 0;
            u307.DiscD = 0;
        end;
    end;

    local u308 = v303.Position + Vector3.new(0, 0.6 * u306, 0);
    local u309 = u54.new(0.05, 0.2, 12);
    u309:SetJets(false);
    local StarforgedSwallow = FX.Sounds:FindFirstChild("StarforgedSwallow");

    if StarforgedSwallow then
        local v310 = u297:PrepareSound(StarforgedSwallow, u302);
        local v311 = 1.7 - (u304 + u305) / math.max(0.1, GameSpeed.Get());
        v310.TimePosition = math.max(0, v311);
        v310:Play();
        game.Debris:AddItem(v310, 3);
    end;

    local u312 = {};

    for _, descendant in u298:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            table.insert(u312, descendant);
        end;
    end;

    swallowStars(function() -- Line: 1004
        -- upvalues: u312 (copy), u308 (copy)
        local v313 = u312[math.random(1, (math.max(1, #u312)))];

        return v313 and v313.Position or u308;
    end, u308, 16, u304, nil);
    local u314 = 0;
    local u315 = false;
    local u316 = false;
    local u317 = nil;
    local u318 = nil;
    u318 = RunService.Heartbeat:Connect(function(p319) -- Line: 1010
        -- upvalues: u314 (ref), GameSpeed (ref), Black (ref), u301 (copy), u304 (ref), u309 (copy), u308 (copy), u306 (copy), setBodyFade (ref), u298 (copy), u305 (ref), u317 (ref), u316 (ref), u315 (ref), spaceBurst (ref), u297 (copy), u302 (copy), u318 (ref), u307 (copy)
        u314 = u314 + p319 * GameSpeed.Get();
        Black = u301;

        if u314 < u304 then
            local v320 = u314 / u304;
            u309.D = 0.1 + 1.5 * (v320 * v320 * (3 - 2 * v320));
            u309.DiscD = u309.D * 4;
            u309.Fade = math.min(1, v320 * 2.5);
            u309.Spin = 1 + 2 * v320;
            u309:Render(CFrame.new(u308), p319, u306);
            setBodyFade(u298, (math.min(1, v320 * 1.15)));

            return;
        end;

        if u314 >= u304 + u305 then
            if not u315 then
                u315 = true;
                u309:Destroy();

                if u317 then
                    u317:Destroy();
                end;

                spaceBurst(u308, u306, true);
                u297:CameraShake(0.7, 0.55);
                u297:PlaySound("StarforgedSupernova", u302);
            end;

            if u314 > u304 + u305 + 0.8 then
                local math_clamp_ret = math.clamp((u314 - u304 - u305 - 0.8) / 0.6, 0, 1);
                setBodyFade(u298, 1 - math_clamp_ret);

                if math_clamp_ret >= 1 then
                    u318:Disconnect();

                    if u307 then
                        u307.Suspended = nil;
                    end;
                end;
            end;

            return;
        end;

        local v321 = (u314 - u304) / u305;
        u309:SetJets(true);

        if not u317 then
            local Ball = Enum.PartType.Ball;
            local Part = Instance.new("Part");
            Part.Name = "SFField";
            Part.Size = Vector3.new(1, 1, 1) * (12 * u306);
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Transparency = 1;

            if Ball then
                Part.Shape = Ball;
            end;

            Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            Part.CFrame = CFrame.new(u308);
            game.Debris:AddItem(Part, GameSpeed.Time(u305 + 0.5));
            u317 = Part;
            local v322 = {
                Texture = "rbxassetid://119216672039821",
                LightEmission = 1,
                Brightness = 2,
                Rate = 45,
                Shape = Enum.ParticleEmitterShape.Sphere,
                ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
                ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
                Color = ColorSequence.new(Black.Violet, Black.White)
            };
            local NumberSequence_new = NumberSequence.new;
            local v323 = {};
            local v324 = 3 * u306;
            local v325 = typeof(v324) == "Color3" and ColorSequenceKeypoint.new(0, v324) or NumberSequenceKeypoint.new(0, v324);
            local v326 = 0.6 * u306;
            v323[1], v323[2] = v325, typeof(v326) == "Color3" and ColorSequenceKeypoint.new(1, v326) or NumberSequenceKeypoint.new(1, v326);
            v322.Size = NumberSequence_new(v323);
            v322.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.4), (NumberSequenceKeypoint.new(1, 0.2)) });
            v322.Lifetime = NumberRange.new(0.4, 0.5);
            v322.Speed = NumberRange.new(13 * u306);
            v322.RotSpeed = NumberRange.new(-90, 90);
            local ParticleEmitter = Instance.new("ParticleEmitter");
            ParticleEmitter.Rate = 0;
            ParticleEmitter.LightInfluence = 0;
            ParticleEmitter.Rotation = NumberRange.new(0, 360);

            for i, v in v322 do
                ParticleEmitter[i] = v;
            end;

            ParticleEmitter.Parent = u317;
            ParticleEmitter.TimeScale = GameSpeed.Get();
        end;

        if v321 < 0.8 then
            u309.D = 1.6 + 0.7 * v321 + math.sin(u314 * 40) * 0.08 * v321;
        else
            local v327 = (v321 - 0.8) / 0.2;
            u309.D = (math.sin(u314 * 40) * 0.08 + 2.3) * (1 - 0.9 * v327 * v327);

            if not u316 then
                u316 = true;
                local Ball = Enum.PartType.Ball;
                local Part = Instance.new("Part");
                Part.Name = "SFField";
                Part.Size = Vector3.new(1, 1, 1) * (16 * u306);
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = false;
                Part.Transparency = 1;

                if Ball then
                    Part.Shape = Ball;
                end;

                Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
                Part.CFrame = CFrame.new(u308);
                game.Debris:AddItem(Part, GameSpeed.Time(1));
                local v328 = {
                    Texture = "rbxassetid://76734384611728",
                    LightEmission = 1,
                    Brightness = 2,
                    Shape = Enum.ParticleEmitterShape.Sphere,
                    ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
                    ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
                    Color = ColorSequence.new(Black.Glow, Black.White)
                };
                local NumberSequence_new = NumberSequence.new;
                local v329 = {};
                local v330 = 4 * u306;
                local v331 = typeof(v330) == "Color3" and ColorSequenceKeypoint.new(0, v330) or NumberSequenceKeypoint.new(0, v330);
                local v332 = 0.4 * u306;
                v329[1], v329[2] = v331, typeof(v332) == "Color3" and ColorSequenceKeypoint.new(1, v332) or NumberSequenceKeypoint.new(1, v332);
                v328.Size = NumberSequence_new(v329);
                v328.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), (NumberSequenceKeypoint.new(1, 0)) });
                v328.Lifetime = NumberRange.new(u305 * 0.2);
                v328.Speed = NumberRange.new(8 * u306 / (u305 * 0.2));
                v328.RotSpeed = NumberRange.new(-120, 120);
                local ParticleEmitter = Instance.new("ParticleEmitter");
                ParticleEmitter.Rate = 0;
                ParticleEmitter.LightInfluence = 0;
                ParticleEmitter.Rotation = NumberRange.new(0, 360);

                for i, v in v328 do
                    ParticleEmitter[i] = v;
                end;

                ParticleEmitter.Parent = Part;
                ParticleEmitter.TimeScale = GameSpeed.Get();
                ParticleEmitter:Emit(36);
            end;
        end;

        u309.DiscD = u309.D * (4 + 1.5 * v321);
        u309.Spin = 3 + 6 * v321;
        u309.Gulp = 0.2 * v321;
        u309:Render(CFrame.new(u308), p319, u306);
        setBodyFade(u298, 1);
    end);
end;

return v9;
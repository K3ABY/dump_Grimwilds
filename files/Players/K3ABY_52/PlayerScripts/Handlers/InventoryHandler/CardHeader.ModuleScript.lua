-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GearLookData = require(ReplicatedStorage.Data.GearLookData);
local DreadforgedData = require(ReplicatedStorage.Data.DreadforgedData);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 132, 52);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 214, 150);
local Color3_fromRGB_ret3 = Color3.fromRGB(132, 96, 236);
local Color3_fromRGB_ret4 = Color3.fromRGB(203, 182, 255);
local u1 = {};
local u2 = {};

local function make(p3, p4, p5) -- Line: 19
    local Instance_new_ret = Instance.new(p3);

    for i, v in p4 do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Parent = p5;

    return Instance_new_ret;
end;

function u1.Look(p6, p7) -- Line: 28
    -- upvalues: DreadforgedData (copy), GearLookData (copy)
    local v8;

    if p7 then
        v8 = p7.DreadAffix;
    else
        v8 = p7;
    end;

    local v9 = {};
    local v10;

    if type(v8) == "string" then
        v10 = DreadforgedData.Affixes[v8] ~= nil;
    else
        v10 = false;
    end;

    v9.Dread = v10;
    local v11;

    if p7 == nil then
        v11 = false;
    else
        v11 = p7.Tempered == true;
    end;

    v9.Tempered = v11;
    v9.Special = GearLookData.IsSpecial(p6);

    return v9;
end;

function u1.Stop(p12) -- Line: 37
    -- upvalues: u2 (copy)
    local v13 = u2[p12];
    u2[p12] = nil;

    if v13 and v13.Conn then
        v13.Conn:Disconnect();
    end;

    local v14 = p12 and p12:FindFirstChild("Band") and p12.Band:FindFirstChild("HeaderFX");

    if v14 then
        v14:Destroy();
    end;

    local v15 = p12 and p12:FindFirstChild("Band") and p12.Band:FindFirstChild("HeaderSun");

    if v15 then
        v15:Destroy();
    end;

    local v16 = p12 and p12:FindFirstChild("Body") and p12.Body.Head:FindFirstChild("Aura");

    if v16 and v16:GetAttribute("BaseTransparency") ~= nil then
        v16.ImageTransparency = v16:GetAttribute("BaseTransparency");
    end;
end;

local function spark(p17, p18, p19, p20, p21) -- Line: 57
    -- upvalues: TweenService (copy)
    local v22 = {
        Name = "Spark",
        BorderSizePixel = 0,
        BackgroundColor3 = p18,
        Size = UDim2.fromOffset(p19, p19),
        Position = UDim2.new(math.random(6, 94) / 100, 0, 1, math.random(-14, -2)),
        ZIndex = p21
    };
    local Frame = Instance.new("Frame");

    for i, v in v22 do
        Frame[i] = v;
    end;

    Frame.Parent = p17;
    local v23 = math.random(110, 190) / 100;
    TweenService:Create(Frame, TweenInfo.new(v23, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1,
        Position = Frame.Position + UDim2.fromOffset(math.random(-12, 12), -math.random(p20, p20 + 40))
    }):Play();
    task.delay(v23, function() -- Line: 71
        -- upvalues: Frame (copy)
        Frame:Destroy();
    end);
end;

function u1.Sun(p24, p25) -- Line: 76
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_new_ret (copy)
    local v26 = {
        Name = "HeaderSun",
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 1),
        ZIndex = p25
    };
    local Frame = Instance.new("Frame");

    for i, v in v26 do
        Frame[i] = v;
    end;

    Frame.Parent = p24;
    local v27 = {
        Name = "Holder",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(1, -30, 0, 2),
        Size = UDim2.fromOffset(300, 300),
        ZIndex = p25
    };
    local Frame2 = Instance.new("Frame");

    for i, v in v27 do
        Frame2[i] = v;
    end;

    Frame2.Parent = Frame;
    local v28 = {
        Name = "Halo",
        BackgroundTransparency = 1,
        Image = "rbxassetid://133481358746904",
        ImageTransparency = 0.6,
        ImageColor3 = Color3_fromRGB_ret3,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(250, 250),
        ZIndex = p25
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in v28 do
        ImageLabel[i] = v;
    end;

    ImageLabel.Parent = Frame2;
    local u29 = {};

    for i = 1, 28 do
        local v30 = i % 4 == 1 and 1 or (i % 2 == 1 and 2 or 3);
        local v31 = {
            Name = "Ray",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Rotation = (i - 1) * 360 / 28 + math.random(-3, 3),
            ZIndex = p25
        };
        local Frame3 = Instance.new("Frame");

        for i2, v in v31 do
            Frame3[i2] = v;
        end;

        Frame3.Parent = Frame2;
        local v32 = ({ 44, 30, 18 })[v30] + math.random(-4, 4);
        local v33 = {
            Name = "Beam",
            BorderSizePixel = 0,
            BackgroundColor3 = v30 == 1 and Color3_fromRGB_ret4 or Color3_fromRGB_ret3,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 0.5, -66),
            Size = UDim2.fromOffset(v30 == 1 and 3 or (v30 == 2 and 2 or 1), v32),
            ZIndex = p25
        };
        local Frame4 = Instance.new("Frame");

        for i2, v in v33 do
            Frame4[i2] = v;
        end;

        Frame4.Parent = Frame3;
        local v34 = {
            Rotation = 90,
            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.55, 0.45), NumberSequenceKeypoint.new(1, 0) })
        };
        local UIGradient = Instance.new("UIGradient");

        for i2, v in v34 do
            UIGradient[i2] = v;
        end;

        UIGradient.Parent = Frame4;
        table.insert(u29, {
            Spoke = Frame3,
            Beam = Frame4,
            Base = Frame3.Rotation,
            Length = v32,
            Width = Frame4.Size.X.Offset,
            Phase = i * 1.37
        });
    end;

    local v35 = {
        Name = "OuterRing",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(176, 176),
        ZIndex = p25
    };
    local Frame3 = Instance.new("Frame");

    for i, v in v35 do
        Frame3[i] = v;
    end;

    Frame3.Parent = Frame2;
    local v36 = {
        CornerRadius = UDim.new(0.5, 0)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in v36 do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame3;
    local v37 = {
        Thickness = 1,
        Transparency = 0,
        Color = Color3_fromRGB_ret4
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in v37 do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = Frame3;
    local v38 = {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(0.2, 1),
            NumberSequenceKeypoint.new(0.45, 0.55),
            NumberSequenceKeypoint.new(0.7, 1),
            NumberSequenceKeypoint.new(1, 0.35)
        })
    };
    local UIGradient = Instance.new("UIGradient");

    for i, v in v38 do
        UIGradient[i] = v;
    end;

    UIGradient.Parent = UIStroke;
    local v39 = {
        Name = "Disk",
        BackgroundColor3 = Color3_new_ret,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(132, 132),
        ZIndex = p25 + 1
    };
    local Frame4 = Instance.new("Frame");

    for i, v in v39 do
        Frame4[i] = v;
    end;

    Frame4.Parent = Frame2;
    local v40 = {
        CornerRadius = UDim.new(0.5, 0)
    };
    local UICorner2 = Instance.new("UICorner");

    for i, v in v40 do
        UICorner2[i] = v;
    end;

    UICorner2.Parent = Frame4;
    local v41 = {
        Rotation = 315,
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 25, 54)), ColorSequenceKeypoint.new(0.4, Color3.fromRGB(9, 7, 15)), ColorSequenceKeypoint.new(1, Color3.fromRGB(2, 2, 4)) })
    };
    local UIGradient2 = Instance.new("UIGradient");

    for i, v in v41 do
        UIGradient2[i] = v;
    end;

    UIGradient2.Parent = Frame4;
    local v42 = {
        Thickness = 3,
        Transparency = 0,
        Color = Color3_new_ret
    };
    local UIStroke2 = Instance.new("UIStroke");

    for i, v in v42 do
        UIStroke2[i] = v;
    end;

    UIStroke2.Parent = Frame4;
    local v43 = {
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret3), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(236, 226, 255)), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret3) }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, 0.65),
            NumberSequenceKeypoint.new(0.55, 0),
            NumberSequenceKeypoint.new(0.8, 0.7),
            NumberSequenceKeypoint.new(1, 0)
        })
    };
    local UIGradient3 = Instance.new("UIGradient");

    for i, v in v43 do
        UIGradient3[i] = v;
    end;

    UIGradient3.Parent = UIStroke2;
    local v44 = {
        Name = "Inner",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(108, 108),
        ZIndex = p25 + 1
    };
    local Frame5 = Instance.new("Frame");

    for i, v in v44 do
        Frame5[i] = v;
    end;

    Frame5.Parent = Frame4;
    local v45 = {
        CornerRadius = UDim.new(0.5, 0)
    };
    local UICorner3 = Instance.new("UICorner");

    for i, v in v45 do
        UICorner3[i] = v;
    end;

    UICorner3.Parent = Frame5;
    local v46 = {
        Thickness = 1,
        Transparency = 0.65,
        Color = Color3_fromRGB_ret3
    };
    local UIStroke3 = Instance.new("UIStroke");

    for i, v in v46 do
        UIStroke3[i] = v;
    end;

    UIStroke3.Parent = Frame5;
    local v47 = {
        Name = "Core",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(72, 72),
        ZIndex = p25 + 1
    };
    local Frame6 = Instance.new("Frame");

    for i, v in v47 do
        Frame6[i] = v;
    end;

    Frame6.Parent = Frame4;
    local v48 = {
        CornerRadius = UDim.new(0.5, 0)
    };
    local UICorner4 = Instance.new("UICorner");

    for i, v in v48 do
        UICorner4[i] = v;
    end;

    UICorner4.Parent = Frame6;
    local v49 = {
        Thickness = 1,
        Transparency = 0.85,
        Color = Color3_fromRGB_ret3
    };
    local UIStroke4 = Instance.new("UIStroke");

    for i, v in v49 do
        UIStroke4[i] = v;
    end;

    UIStroke4.Parent = Frame6;
    local v50 = {
        Name = "Bead",
        BackgroundTransparency = 1,
        Image = "rbxassetid://133481358746904",
        ImageTransparency = 0.1,
        ImageColor3 = Color3.fromRGB(240, 232, 255),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, -47, 0.5, 47),
        Size = UDim2.fromOffset(18, 18),
        ZIndex = p25 + 2
    };
    local ImageLabel2 = Instance.new("ImageLabel");

    for i, v in v50 do
        ImageLabel2[i] = v;
    end;

    ImageLabel2.Parent = Frame2;

    return {
        Holder = Frame,

        Step = function(p51) -- Line: 219, Name: Step
            -- upvalues: UIGradient3 (copy), UIGradient (copy), ImageLabel (copy), UIStroke3 (copy), UIStroke4 (copy), ImageLabel2 (copy), u29 (copy)
            UIGradient3.Rotation = p51 * 24 % 360;
            UIGradient.Rotation = -p51 * 11 % 360;
            ImageLabel.ImageTransparency = 0.6 - math.sin(p51 * 1.3) * 0.08;
            UIStroke3.Transparency = 0.65 - math.sin(p51 * 1.1) * 0.15;
            UIStroke4.Transparency = 0.85 - math.sin(p51 * 0.8 + 1) * 0.08;
            local v52 = math.sin(p51 * 2.2) * 0.5 + 0.5;
            ImageLabel2.ImageTransparency = (1 - v52) * 0.4 + 0.05;
            ImageLabel2.Size = UDim2.fromOffset(v52 * 10 + 14, v52 * 10 + 14);

            for _, v in u29 do
                v.Spoke.Rotation = v.Base + p51 * 4;
                local v53 = math.sin(p51 * 1.5 + v.Phase) * 0.28 + 0.72;
                v.Beam.Size = UDim2.fromOffset(v.Width, v.Length * v53);
            end;
        end
    };
end;

function u1.Apply(u54, p55, p56, p57) -- Line: 237
    -- upvalues: u1 (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), u2 (copy), RunService (copy), spark (copy)
    u1.Stop(u54);
    local u58 = u1.Look(p55, p56);

    if not (u58.Dread or (u58.Tempered or u58.Special)) then
        return;
    end;

    local Band = u54.Band;
    local u59 = Band.ZIndex + 1;
    local v60 = {
        Name = "HeaderFX",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = u59
    };
    local CanvasGroup = Instance.new("CanvasGroup");

    for i, v in v60 do
        CanvasGroup[i] = v;
    end;

    CanvasGroup.Parent = Band;
    Band:FindFirstChildOfClass("UIGradient");
    local v61 = {
        Rotation = 90,
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.25), NumberSequenceKeypoint.new(1, 1) })
    };
    local UIGradient = Instance.new("UIGradient");

    for i, v in v61 do
        UIGradient[i] = v;
    end;

    UIGradient.Parent = CanvasGroup;
    local v62 = p57:Lerp(Color3_new_ret, 0.2);
    local u63 = {};

    for i = 1, 3 do
        local v64 = {
            Name = "Drift",
            BackgroundTransparency = 1,
            Image = "rbxassetid://133481358746904",
            ImageTransparency = 0.4,
            ImageColor3 = v62,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(i * 0.1 + 0.85, 1.5),
            Position = UDim2.fromScale(i / 3, 0.45),
            ZIndex = u59
        };
        local ImageLabel = Instance.new("ImageLabel");
        local v65 = i;

        for i2, v in v64 do
            ImageLabel[i2] = v;
        end;

        ImageLabel.Parent = CanvasGroup;
        table.insert(u63, {
            Gui = ImageLabel,
            Speed = (v65 * 0.018 + 0.05) * (v65 % 2 == 0 and -1 or 1),
            Offset = v65 * 0.55
        });
    end;

    local u66;

    if u58.Tempered then
        local v67 = {
            Name = "Embers",
            BackgroundTransparency = 1,
            Image = "rbxassetid://133481358746904",
            ImageTransparency = 0.35,
            ImageColor3 = Color3_fromRGB_ret,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1.3, 1.1),
            Position = UDim2.fromScale(0.5, 0.95),
            ZIndex = u59
        };
        u66 = Instance.new("ImageLabel");

        for i, v in v67 do
            u66[i] = v;
        end;

        u66.Parent = CanvasGroup;
    else
        u66 = nil;
    end;

    local u68;

    if u58.Dread then
        u68 = u1.Sun(Band, u59) or nil;
    else
        u68 = nil;
    end;

    local v69 = u58.Tempered and Color3_fromRGB_ret2 or (u58.Dread and Color3_fromRGB_ret4 or p57:Lerp(Color3_new_ret, 0.55));
    local v70 = {
        Name = "Line",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(5, 5),
        Size = UDim2.new(1, -10, 1, -10),
        ZIndex = u59
    };
    local Frame = Instance.new("Frame");

    for i, v in v70 do
        Frame[i] = v;
    end;

    Frame.Parent = CanvasGroup;
    local UIStroke = Instance.new("UIStroke");

    for i, v in {
        Thickness = 1,
        Transparency = 0.4,
        Color = v69
    } do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = Frame;
    local Aura = u54.Body.Head:FindFirstChild("Aura");

    if Aura and Aura:GetAttribute("BaseTransparency") == nil then
        Aura:SetAttribute("BaseTransparency", Aura.ImageTransparency);
    end;

    local u71 = u58.Tempered and Color3_fromRGB_ret2 or (u58.Dread and Color3_fromRGB_ret4 or p57:Lerp(Color3_new_ret, 0.5));
    local u72 = u58.Tempered and 0.16 or 0.42;
    local u73 = {
        Clock = 0,
        NextSpark = 0,
        Pending = 0
    };
    u2[u54] = u73;
    u73.Conn = RunService.Heartbeat:Connect(function(p74) -- Line: 306
        -- upvalues: u2 (ref), u54 (copy), u73 (copy), CanvasGroup (copy), u1 (ref), u63 (copy), UIStroke (copy), u66 (ref), u68 (copy), Aura (copy), u72 (copy), spark (ref), u71 (copy), u58 (copy), u59 (copy)
        if u2[u54] ~= u73 or not (u54.Visible and CanvasGroup.Parent) then
            u1.Stop(u54);

            return;
        end;

        local v75 = u73;
        v75.Clock = v75.Clock + p74;
        local v76 = u73;
        v76.Pending = v76.Pending + p74;

        if u73.Pending < 0.03333333333333333 then
            return;
        end;

        u73.Pending = 0;
        local Clock = u73.Clock;

        for _, v in u63 do
            v.Gui.Position = UDim2.fromScale((v.Offset + Clock * v.Speed) % 1.6 - 0.3, math.sin(Clock * 0.7 + v.Offset) * 0.08 + 0.45);
        end;

        UIStroke.Transparency = 0.45 - math.sin(Clock * 2.3) * 0.3;

        if u66 then
            u66.ImageTransparency = 0.38 - math.sin(Clock * 1.9) * 0.14;
        end;

        if u68 then
            u68.Step(Clock);
        end;

        if Aura and Aura:GetAttribute("BaseTransparency") then
            local v77 = Aura:GetAttribute("BaseTransparency") - 0.12 - math.sin(Clock * 1.6) * 0.1;
            Aura.ImageTransparency = math.clamp(v77, 0, 1);
        end;

        if u73.NextSpark <= Clock then
            u73.NextSpark = Clock + u72 * (0.6 + math.random() * 0.8);
            spark(CanvasGroup, u71, math.random(2, u58.Tempered and 4 or 3), u58.Tempered and 50 or 30, u59);
        end;
    end);
end;

return u1;
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local SoundService = game:GetService("SoundService");
local Lighting = game:GetService("Lighting");
local Debris = game:GetService("Debris");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local InputMode = require(ReplicatedStorage.InputMode);
local FX = ReplicatedStorage.Storage.FX;
local LocalPlayer = Players.LocalPlayer;
local u1 = { "Game", "SkillPreview", "StatusPreview", "ItemActions", "PickupFeed" };
local u2 = { "Enemies", "Allies", "Players" };
local Color3_fromRGB_ret = Color3.fromRGB(150, 236, 206);
local Color3_fromRGB_ret2 = Color3.fromRGB(200, 186, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(178, 124, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(196, 255, 128);
local Color3_fromRGB_ret5 = Color3.fromRGB(248, 255, 226);
local u3 = { Vector3.new(-5.36, 2.14, -9.28), Vector3.new(5.36, 2.14, -9.28), Vector3.new(-5.87, 3.43, -5.53), Vector3.new(5.88, 3.43, -5.53) };
local Color3_fromRGB_ret6 = Color3.fromRGB(239, 230, 210);
local Color3_fromRGB_ret7 = Color3.fromRGB(80, 74, 64);
local Color3_new_ret = Color3.new(0, 0, 0);
local u4 = {
    BorderTop = -1,
    BorderBottom = 1
};
local u5 = {
    [Enum.KeyCode.X] = true,
    [Enum.KeyCode.ButtonX] = true
};
local u6 = { {
        Name = "UcSerpentRoar",
        Gain = 1,
        Pitch = 1
    }, {
        Name = "UcThroatSwell",
        Gain = 0.55,
        Pitch = 0.9
    } };
local u7 = {
    Follow = {
        From = Vector3.new(30, 26, -16),
        To = Vector3.new(22, 13, -8),
        LookTo = Vector3.new(-7, 16, 13),
        Fov = 54
    },
    Stare = {
        From = Vector3.new(27, 8, 11),
        To = Vector3.new(23, 9, 10.5),
        Fov = 50,
        SlowFov = 44
    }
};
local u8 = {
    Rise = {
        From = Vector3.new(5, -5.8, 15),
        To = Vector3.new(3.5, -4.6, 12.5),
        Look = Vector3.new(0, -1, 0),
        Fov = 56
    },
    Mask = {
        From = Vector3.new(1.4, 1.2, 7.2),
        To = Vector3.new(1, 1, 5.6),
        Fov = 40
    },
    Cast = {
        From = Vector3.new(-6.5, -1.8, 16.5),
        To = Vector3.new(-5.5, -1.2, 14.5),
        Look = Vector3.new(0, 0.8, 0),
        Fov = 48,
        SlowFov = 42
    }
};
local u9 = {};
local u10 = nil;

local function smooth(p11) -- Line: 71
    local math_clamp_ret = math.clamp(p11, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function warp(p12, p13, p14) -- Line: 76
    if p14 <= p12.Slow then
        return p14;
    end;

    if p14 <= p12.SlowEnd then
        return p12.Slow + (p14 - p12.Slow) * p13;
    end;

    return p12.Slow + (p12.SlowEnd - p12.Slow) * p13 + (p14 - p12.SlowEnd);
end;

local function span(p15, p16, p17, p18) -- Line: 86
    local Times = p15.Times;
    local Rate = p15.Rate;

    if p17 > Times.Slow then
        if p17 <= Times.SlowEnd then
            p17 = Times.Slow + (p17 - Times.Slow) * Rate;
        else
            p17 = Times.Slow + (Times.SlowEnd - Times.Slow) * Rate + (p17 - Times.SlowEnd);
        end;
    end;

    local Times2 = p15.Times;
    local Rate2 = p15.Rate;

    if p18 > Times2.Slow then
        if p18 <= Times2.SlowEnd then
            p18 = Times2.Slow + (p18 - Times2.Slow) * Rate2;
        else
            p18 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate2 + (p18 - Times2.SlowEnd);
        end;
    end;

    local Times3 = p15.Times;
    local Rate3 = p15.Rate;

    if p16 > Times3.Slow then
        if p16 <= Times3.SlowEnd then
            p16 = Times3.Slow + (p16 - Times3.Slow) * Rate3;
        else
            p16 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate3 + (p16 - Times3.SlowEnd);
        end;
    end;

    local v19 = (p16 - p17) / math.max(p18 - p17, 0.05);
    local math_clamp_ret = math.clamp(v19, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function stageClient() -- Line: 92
    -- upvalues: LocalPlayer (copy)
    local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts");

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("ClientHandler", true);
    end;

    local success, result = pcall(require, PlayerScripts);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    return result;
end;

local function stageCamera(p20) -- Line: 99
    if p20 and p20.GetStageCamera then
        local success, result = pcall(p20.GetStageCamera, p20);

        if success and typeof(result) == "CFrame" then
            return result;
        end;
    end;

    if p20 and typeof(p20.StageCamera) == "CFrame" then
        return p20.StageCamera;
    end;

    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("CameraPart", true);
    end;

    return Map and Map.CFrame or nil;
end;

local function fighterGui(p21) -- Line: 114
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2) do
        local v22 = workspace:FindFirstChild(v);

        if v22 and (p21:IsDescendantOf(v22) or p21.Adornee and p21.Adornee:IsDescendantOf(v22)) then
            return true;
        end;
    end;

    return false;
end;

local function hideHud() -- Line: 124
    -- upvalues: LocalPlayer (copy), u1 (copy), fighterGui (copy)
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local MainUI = PlayerGui:FindFirstChild("MainUI");

    if MainUI then
        MainUI = MainUI:FindFirstChild("UI");
    end;

    local v23 = {};

    for _, v in ipairs(u1) do
        local v24;

        if MainUI then
            v24 = MainUI:FindFirstChild(v);
        else
            v24 = MainUI;
        end;

        if v24 and (v24:IsA("GuiObject") and v24.Visible) then
            v24.Visible = false;
            table.insert(v23, v24);
        end;
    end;

    for _, v in ipairs({
        PlayerGui,
        workspace:FindFirstChild("Enemies"),
        workspace:FindFirstChild("Allies"),
        workspace:FindFirstChild("Players")
    }) do
        for _, v2 in ipairs(v and v:GetDescendants() or {}) do
            if v2:IsA("BillboardGui") and (v2.Enabled and fighterGui(v2)) then
                v2.Enabled = false;
                table.insert(v23, v2);
            end;
        end;
    end;

    return v23;
end;

local function restoreHud(p25) -- Line: 147
    for _, v in ipairs(p25 or {}) do
        if v.Parent then
            if v:IsA("BillboardGui") then
                v.Enabled = true;
            else
                v.Visible = true;
            end;
        end;
    end;
end;

local function hideParty(p26) -- Line: 159
    p26.PartyHidden = p26.PartyHidden or {};

    for _, v in { "Players", "Allies" } do
        local v27 = workspace:FindFirstChild(v);

        for _, v2 in ipairs(v27 and v27:GetDescendants() or {}) do
            if (v2:IsA("BasePart") or v2:IsA("Decal")) and v2.LocalTransparencyModifier < 1 then
                v2.LocalTransparencyModifier = 1;
                table.insert(p26.PartyHidden, v2);
            end;
        end;
    end;
end;

local function showParty(p28) -- Line: 172
    for _, v in p28.PartyHidden or {} do
        if v.Parent then
            v.LocalTransparencyModifier = 0;
        end;
    end;

    p28.PartyHidden = nil;
end;

local function requestServer(...) -- Line: 181
    -- upvalues: ReplicatedStorage (copy)
    local Remotes = ReplicatedStorage:FindFirstChild("Remotes");

    if Remotes then
        Remotes = Remotes:FindFirstChild("PlayerRequest");
    end;

    if Remotes then
        Remotes:FireServer(...);
    end;
end;

local function keepHudHidden(p29) -- Line: 189
    -- upvalues: LocalPlayer (copy), u1 (copy), u2 (copy)
    local MainUI = LocalPlayer.PlayerGui:FindFirstChild("MainUI");

    if MainUI then
        MainUI = MainUI:FindFirstChild("UI");
    end;

    for _, v in ipairs(u1) do
        local v30;

        if MainUI then
            v30 = MainUI:FindFirstChild(v);
        else
            v30 = MainUI;
        end;

        if v30 and (v30:IsA("GuiObject") and v30.Visible) then
            v30.Visible = false;

            if not table.find(p29.Hidden, v30) then
                table.insert(p29.Hidden, v30);
            end;
        end;
    end;

    if os.clock() - (p29.LastScan or 0) < 0.25 then
        return;
    end;

    p29.LastScan = os.clock();

    for _, v in ipairs(u2) do
        local v31 = workspace:FindFirstChild(v);

        for _, v2 in ipairs(v31 and v31:GetDescendants() or {}) do
            if v2:IsA("BillboardGui") and v2.Enabled then
                v2.Enabled = false;
                table.insert(p29.Hidden, v2);
            end;
        end;
    end;
end;

local u32 = {
    ThornRootsErupt = { "Skills", "ThornseerRoots", "Erupt" },
    ThornUprootTear = { "Skills", "ThornseerUproot", "Tear" },
    RootBurst = { "Skills", "Rootsnare", "Burst" },
    RootCoil = { "Foreman", "Sounds" },
    GloomFall = { "Skills", "GloomhangFall", "Fall" }
};

local function soundTemplate(p33) -- Line: 224
    -- upvalues: FX (copy), u32 (copy)
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    local v34 = u32[p33];

    if v34 then
        local v35 = FX;

        for _, v in v34 do
            if v35 then
                v35 = v35:FindFirstChild(v);
            end;
        end;

        Under = v35 or Under;
    end;

    return Under and Under:FindFirstChild(p33) or FX.Sounds:FindFirstChild(p33);
end;

local function sound(p36, p37, p38, p39) -- Line: 238
    -- upvalues: soundTemplate (copy), SoundService (copy), Debris (copy)
    local v40 = soundTemplate(p37);

    if not (v40 and v40:IsA("Sound")) then
        return nil;
    end;

    local v41 = v40:Clone();
    v41.Volume = v40.Volume * (p38 or 1);
    v41.PlaybackSpeed = p39 or 1;
    v41.SoundGroup = SoundService:FindFirstChild("Effects");
    v41.Parent = p36 and p36.Gui or workspace.CurrentCamera;
    v41:Play();
    Debris:AddItem(v41, v41.TimeLength / math.max(v41.PlaybackSpeed, 0.05) + 2);

    if p36 then
        table.insert(p36.Sounds, v41);
    end;

    return v41;
end;

local function point(p42, p43) -- Line: 256
    -- upvalues: Debris (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p42;
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, p43 or 4);

    return Attachment;
end;

local function burst(p44, p45, p46, p47, p48) -- Line: 264
    -- upvalues: FX (copy), Debris (copy)
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild(p44);
    end;

    if not (Under and (Under:IsA("ParticleEmitter") and p45)) then
        return nil;
    end;

    local v49 = Under:Clone();

    if p47 then
        v49.Color = ColorSequence.new(p47);
    end;

    if p48 then
        local v50 = {};

        for _, v in v49.Size.Keypoints do
            table.insert(v50, NumberSequenceKeypoint.new(v.Time, v.Value * p48, v.Envelope * p48));
        end;

        v49.Size = NumberSequence.new(v50);
    end;

    v49.Enabled = false;
    local v51 = v49.Lifetime.Max + 1;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p45;
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, v51 or 4);
    v49.Parent = Attachment;
    v49:Emit(p46 or 1);

    return v49;
end;

local function glow(p52, p53, p54, p55, p56, p57) -- Line: 288
    -- upvalues: Debris (copy), TweenService (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p53;
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, 60);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p54;
    PointLight.Range = p56;
    PointLight.Shadows = false;
    PointLight.Brightness = 0;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, TweenInfo.new(p57 or 0.3), {
        Brightness = p55
    }):Play();
    table.insert(p52.Lights, Attachment);

    return Attachment, PointLight;
end;

local function eyeOf(p58) -- Line: 301
    local v59;

    if p58 then
        v59 = p58:FindFirstChild("AimEyes", true);
    else
        v59 = p58;
    end;

    if v59 and v59:IsA("Attachment") then
        return v59.WorldPosition;
    end;

    if p58 then
        p58 = p58:FindFirstChild("Head");
    end;

    return p58 and p58.Position or nil;
end;

local function slitOf(p60) -- Line: 310
    if p60 then
        p60 = p60:FindFirstChild("Head");
    end;

    return p60 and p60.Position + p60.CFrame.LookVector * 0.7 + Vector3.new(0, 0.15, 0) or nil;
end;

local function scaleSize(p61, p62) -- Line: 315
    local v63 = {};

    for _, v in p61.Keypoints do
        table.insert(v63, NumberSequenceKeypoint.new(v.Time, v.Value * p62, v.Envelope * p62));
    end;

    return NumberSequence.new(v63);
end;

local function igniteEyes(p64, p65, p66) -- Line: 323
    -- upvalues: TweenService (copy), Color3_fromRGB_ret5 (copy), FX (copy), u3 (copy), Color3_fromRGB_ret4 (copy), scaleSize (copy)
    local v67;

    if p65 then
        v67 = p65:FindFirstChild("Head");
    else
        v67 = p65;
    end;

    if not v67 or p64.Eyes then
        return;
    end;

    local v68 = {
        Parts = {},
        Lights = {},
        Emitters = {},
        Trails = {},
        Holders = {}
    };
    p64.Eyes = v68;
    local TweenInfo_new_ret = TweenInfo.new(p66, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local Live_Eye = p65:FindFirstChild("Live_Eye");

    if Live_Eye and Live_Eye:IsA("BasePart") then
        table.insert(v68.Parts, {
            Part = Live_Eye,
            Colour = Live_Eye.Color
        });
        TweenService:Create(Live_Eye, TweenInfo_new_ret, {
            Color = Live_Eye.Color:Lerp(Color3_fromRGB_ret5, 0.25)
        }):Play();
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("GazeFlare");
    end;

    for i, v in u3 do
        local v69 = i <= 2;
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "RoarEye";
        Attachment.Position = v;
        Attachment.Parent = v67;
        table.insert(v68.Holders, Attachment);
        local v70 = v69 and 1.1 or 0.45;
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret4;
        PointLight.Range = v69 and 8 or 4;
        PointLight.Shadows = false;
        PointLight.Brightness = 0;
        PointLight.Parent = Attachment;
        TweenService:Create(PointLight, TweenInfo_new_ret, {
            Brightness = v70
        }):Play();
        table.insert(v68.Lights, {
            Light = PointLight,
            Base = v70
        });

        if v69 and (Under and Under:IsA("ParticleEmitter")) then
            local v71 = Under:Clone();
            v71.Color = ColorSequence.new(Color3_fromRGB_ret5, Color3_fromRGB_ret4);
            v71.Size = scaleSize(v71.Size, 0.45);
            v71.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.55), NumberSequenceKeypoint.new(1, 1) });
            v71.LockedToPart = true;
            v71.Rate = 1.5;
            v71.Enabled = true;
            v71.Parent = Attachment;
            table.insert(v68.Emitters, {
                Emitter = v71,
                Main = v69
            });
        end;

        if v69 then
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Position = v + Vector3.new(0, 0.18, 0);
            Attachment2.Parent = v67;
            local Attachment3 = Instance.new("Attachment");
            Attachment3.Position = v - Vector3.new(0, 0.18, 0);
            Attachment3.Parent = v67;
            table.insert(v68.Holders, Attachment2);
            table.insert(v68.Holders, Attachment3);
            local Trail = Instance.new("Trail");
            Trail.Attachment0 = Attachment2;
            Trail.Attachment1 = Attachment3;
            Trail.Color = ColorSequence.new(Color3_fromRGB_ret5, Color3_fromRGB_ret4);
            Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 1) });
            Trail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.2) });
            Trail.Lifetime = 0.2;
            Trail.LightEmission = 1;
            Trail.LightInfluence = 0;
            Trail.FaceCamera = true;
            Trail.MinLength = 0.05;
            Trail.Parent = v67;
            table.insert(v68.Trails, Trail);
        end;
    end;
end;

local function flareEyes(p72) -- Line: 391
    -- upvalues: TweenService (copy)
    local Eyes = p72.Eyes;

    if not Eyes then
        return;
    end;

    for _, v in Eyes.Lights do
        v.Light.Brightness = v.Base * 1.5;
        TweenService:Create(v.Light, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = v.Base
        }):Play();
    end;

    for _, v in Eyes.Emitters do
        v.Emitter:Emit(1);
    end;
end;

local function douseEyes(p73, p74) -- Line: 405
    -- upvalues: TweenService (copy), Debris (copy)
    local Eyes = p73.Eyes;

    if not Eyes then
        return;
    end;

    p73.Eyes = nil;
    local TweenInfo_new_ret = TweenInfo.new(p74, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

    for _, v in Eyes.Parts do
        if v.Part.Parent then
            TweenService:Create(v.Part, TweenInfo_new_ret, {
                Color = v.Colour
            }):Play();
        end;
    end;

    for _, v in Eyes.Lights do
        TweenService:Create(v.Light, TweenInfo_new_ret, {
            Brightness = 0
        }):Play();
    end;

    for _, v in Eyes.Emitters do
        v.Emitter.Enabled = false;
    end;

    for _, v in Eyes.Trails do
        v.Enabled = false;
        Debris:AddItem(v, p74 + 0.5);
    end;

    for _, v in Eyes.Holders do
        Debris:AddItem(v, p74 + 1.5);
    end;
end;

local function snapshot(p75, p76) -- Line: 432
    for _, descendant in p75:GetDescendants() do
        if not (p76 and descendant:IsDescendantOf(p76)) then
            if descendant:IsA("GuiObject") and descendant:GetAttribute("BaseBg") == nil then
                descendant:SetAttribute("BaseBg", descendant.BackgroundTransparency);

                if descendant:IsA("ImageLabel") then
                    descendant:SetAttribute("BaseImage", descendant.ImageTransparency);
                elseif descendant:IsA("TextLabel") then
                    descendant:SetAttribute("BaseText", descendant.TextTransparency);
                end;
            elseif descendant:IsA("UIStroke") and descendant:GetAttribute("BaseStroke") == nil then
                descendant:SetAttribute("BaseStroke", descendant.Transparency);
            end;
        end;
    end;
end;

local function fadeTo(p77, p78, p79, p80) -- Line: 450
    -- upvalues: TweenService (copy)
    for _, descendant in p77:GetDescendants() do
        if not (p80 and descendant:IsDescendantOf(p80)) then
            local v81 = {};

            if descendant:IsA("GuiObject") then
                local Attribute = descendant:GetAttribute("BaseBg");

                if Attribute then
                    v81.BackgroundTransparency = Attribute + (1 - Attribute) * p78;
                end;

                local Attribute2 = descendant:GetAttribute("BaseImage");

                if Attribute2 then
                    v81.ImageTransparency = Attribute2 + (1 - Attribute2) * p78;
                end;

                local Attribute3 = descendant:GetAttribute("BaseText");

                if Attribute3 then
                    v81.TextTransparency = Attribute3 + (1 - Attribute3) * p78;
                end;
            else
                local v82 = descendant:IsA("UIStroke") and descendant:GetAttribute("BaseStroke");

                if v82 then
                    v81.Transparency = v82 + (1 - v82) * p78;
                end;
            end;

            if next(v81) then
                if p79 then
                    TweenService:Create(descendant, p79, v81):Play();
                else
                    local v83 = descendant;

                    for i, v in v81 do
                        v83[i] = v;
                    end;
                end;
            end;
        end;
    end;
end;

local function tint(p84, p85, p86) -- Line: 487
    -- upvalues: Color3_new_ret (copy), u4 (copy), Color3_fromRGB_ret6 (copy)
    local Body = p84.Body;
    Body.Band.Grain.ImageColor3 = p85:Lerp(Color3_new_ret, 0.55);
    Body.Band.Glow.ImageColor3 = p85;

    for i in u4 do
        Body[i].Glow.ImageColor3 = p85;
    end;

    Body.Title.Edge.Color = p85:Lerp(Color3_new_ret, 0.35);
    Body.Title.Sheen.Color = ColorSequence.new(Color3_fromRGB_ret6, p85:Lerp(Color3_fromRGB_ret6, 0.55));
    local Seal = Body.Seal;
    Seal.Halo.ImageColor3 = p86;
    Seal.Ring.ImageColor3 = p85;
    Seal.Iris.Eye.ImageColor3 = p86;

    for _, child in Seal:GetChildren() do
        if child.Name == "Stud" then
            child.ImageColor3 = p85;
        end;
    end;

    Body.Motes.WispTemplate.ImageColor3 = p85;
    Body.Motes.MoteTemplate.ImageColor3 = p86;
end;

local function titleWidth(u87, u88) -- Line: 509
    -- upvalues: TextService (copy)
    local success, result = pcall(function() -- Line: 510
        -- upvalues: u88 (copy), u87 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u88;
        GetTextBoundsParams.Font = u87.FontFace;
        GetTextBoundsParams.Size = u87.TextSize;
        GetTextBoundsParams.Width = 4000;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);

    return (success and result.X or #u88 * 46) * 1.75;
end;

local function dress(p89, p90) -- Line: 521
    local BorderTop = p89.Body.BorderTop;
    local Attribute = BorderTop:GetAttribute(p90 .. "Image");
    local Attribute2 = BorderTop:GetAttribute(p90 .. "Glow");

    if Attribute and Attribute2 then
        BorderTop.Image = Attribute;
        BorderTop.Glow.Image = Attribute2;
    end;
end;

local function placeStuds(p91) -- Line: 531
    -- upvalues: TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p91.Text;
    GetTextBoundsParams.Font = p91.FontFace;
    GetTextBoundsParams.Size = p91.TextSize;
    GetTextBoundsParams.Width = 2000;
    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
    local v92 = (not (success and result) and 36 or result.X / 2) + 22;
    p91.Size = UDim2.fromOffset(math.max(300, v92 * 2 + 28), p91.Size.Y.Offset);
    local StudLeft = p91:FindFirstChild("StudLeft");
    local StudRight = p91:FindFirstChild("StudRight");

    if StudLeft then
        StudLeft.Position = UDim2.new(0.5, -v92, 0.5, 3);
    end;

    if StudRight then
        StudRight.Position = UDim2.new(0.5, v92, 0.5, 3);
    end;
end;

local function layout(p93, u94) -- Line: 554
    -- upvalues: TextService (copy)
    local Body = p93.Body;
    Body.Title.Text = u94;
    Body.Shadow.Text = u94;
    local Title = Body.Title;
    local success, result = pcall(function() -- Line: 510
        -- upvalues: u94 (copy), Title (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u94;
        GetTextBoundsParams.Font = Title.FontFace;
        GetTextBoundsParams.Size = Title.TextSize;
        GetTextBoundsParams.Width = 4000;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);
    local v95 = (success and result.X or #u94 * 46) * 1.75;
    Body.Seal.Position = UDim2.new(0.5, 50 - v95 / 2 - 84, 0.5, 0);
    Body.Motes.Size = UDim2.fromOffset(v95 + 120, 170);
    Body.Motes.Position = UDim2.new(0.5, p93:GetAttribute("Plain") and 0 or 50, 0.5, 0);
end;

local function plain(p96) -- Line: 564
    -- upvalues: u4 (copy)
    if p96:GetAttribute("Plain") then
        return;
    end;

    p96:SetAttribute("Plain", true);
    local Body = p96.Body;
    Body.Seal.Visible = false;

    for i in u4 do
        Body[i].Visible = false;
    end;

    for _, v in { "Title", "Shadow", "Eyebrow" } do
        local v97 = Body:FindFirstChild(v);

        if v97 then
            v97.Position = v97.Position - UDim2.fromOffset(50, 0);
        end;
    end;

    Body.Motes.Position = UDim2.new(0.5, 0, 0.5, 0);
end;

local function spawnMotes(p98, p99, p100) -- Line: 583
    local Motes = p98.Body.Motes;
    local Random_new_ret = Random.new();
    local v101 = {};

    for i = 1, p99 do
        local v102 = Motes.WispTemplate:Clone();
        v102.Name = "Wisp";
        v102.Visible = true;
        v102.Parent = Motes;
        local v103 = {
            Wisp = true,
            Alpha = 0.7,
            Image = v102,
            X = (i - Random_new_ret:NextNumber(0.1, 0.9)) / p99,
            Y = Random_new_ret:NextNumber(0.45, 0.85),
            Size = Random_new_ret:NextNumber(0.7, 1.1),
            Drift = Random_new_ret:NextNumber(-0.05, 0.05),
            Rise = Random_new_ret:NextNumber(0.12, 0.25),
            Spin = Random_new_ret:NextNumber(-20, 20),
            Phase = Random_new_ret:NextNumber(),
            Speed = Random_new_ret:NextNumber(0.22, 0.32)
        };
        table.insert(v101, v103);
        local _ = i;
    end;

    for i = 1, p100 do
        local v104 = Motes.MoteTemplate:Clone();
        v104.Name = "Mote";
        v104.Visible = true;
        v104.Parent = Motes;
        local v105 = {
            Wisp = false,
            Spin = 0,
            Alpha = 0.15,
            Image = v104,
            X = Random_new_ret:NextNumber(0.02, 0.98),
            Y = Random_new_ret:NextNumber(0.55, 0.95),
            Size = Random_new_ret:NextNumber(0.6, 1.2),
            Drift = Random_new_ret:NextNumber(-0.02, 0.02),
            Rise = Random_new_ret:NextNumber(0.5, 0.9),
            Phase = Random_new_ret:NextNumber(),
            Speed = Random_new_ret:NextNumber(0.4, 0.7)
        };
        table.insert(v101, v105);
        local _ = i;
    end;

    return v101;
end;

local function stepMotes(p106, p107, p108) -- Line: 604
    for _, v in p106 do
        local v109 = (p107 * v.Speed + v.Phase) % 1;
        local v110 = math.min(v109 / 0.25, 1) * math.min((1 - v109) / 0.35, 1);

        if v.Wisp then
            local v111 = 120 * v.Size * (0.8 + v109 * 0.6);
            v.Image.Size = UDim2.fromOffset(v111 * 1.6, v111);
            v.Image.Rotation = v.Spin * v109;
        else
            local v112 = 11 * v.Size * (1 - v109 * 0.5);
            v.Image.Size = UDim2.fromOffset(v112, v112);
        end;

        v.Image.Position = UDim2.fromScale(v.X + v.Drift * v109, v.Y - v.Rise * v109);
        v.Image.ImageTransparency = 1 - (1 - v.Alpha) * v110 * p108;
    end;
end;

local function fitScale(p113) -- Line: 621
    return math.max(workspace.CurrentCamera.ViewportSize.Y / 1080, p113 or 0);
end;

local function openCard(p114, p115) -- Line: 625
    -- upvalues: fadeTo (copy), TweenService (copy), u4 (copy)
    local Body = p114.Body;
    p114.Visible = true;
    p114.Fit.Scale = math.max(workspace.CurrentCamera.ViewportSize.Y / 1080, 0);
    fadeTo(p114, 1, nil, Body.Motes);
    local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    fadeTo(p114, 0, p115 and TweenInfo_new_ret and TweenInfo_new_ret or TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Body.Motes);

    if not p115 then
        Body.Slam.Scale = 0.94;

        for i, v in u4 do
            local v116 = Body[i];
            local Attribute = v116:GetAttribute("Home");
            v116.Position = Attribute + UDim2.fromOffset(0, v * 26);
            TweenService:Create(v116, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = Attribute
            }):Play();
        end;

        TweenService:Create(Body.Slam, TweenInfo.new(5.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Scale = 1.04
        }):Play();

        return;
    end;

    Body.Slam.Scale = 2.3;
    TweenService:Create(Body.Slam, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    Body.Band.Size = UDim2.new(0, 0, 0, 132);
    TweenService:Create(Body.Band, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, 0, 0, 132)
    }):Play();

    for i, v in u4 do
        local v117 = Body[i];
        local Attribute = v117:GetAttribute("Home");
        v117.Position = Attribute + UDim2.fromOffset(0, v * 26);
        TweenService:Create(v117, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = Attribute
        }):Play();
    end;

    Body.Seal.Iris.Size = UDim2.fromScale(0.78, 0.06);
    Body.Seal.Ring.Rotation = -90;
    TweenService:Create(Body.Seal.Ring, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Rotation = 0
    }):Play();
    task.delay(0.12, function() -- Line: 646
        -- upvalues: TweenService (ref), Body (copy)
        TweenService:Create(Body.Seal.Iris, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(0.78, 0.78)
        }):Play();
    end);
end;

local function closeCard(p118, p119) -- Line: 661
    -- upvalues: fadeTo (copy), TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(p119 or 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    fadeTo(p118, 1, TweenInfo_new_ret, p118.Body.Motes);
    TweenService:Create(p118.Body.Slam, TweenInfo_new_ret, {
        Scale = p118.Body.Slam.Scale * 1.08
    }):Play();
end;

local function makeGui(p120, p121) -- Line: 667
    -- upvalues: ReplicatedStorage (copy), snapshot (copy), LocalPlayer (copy)
    local BossCinematic = ReplicatedStorage.Storage.UI:FindFirstChild("BossCinematic");

    if not BossCinematic then
        return nil;
    end;

    local v122 = BossCinematic:Clone();
    v122.Name = p120;
    v122.DisplayOrder = p121;
    snapshot(v122.NameCard, v122.NameCard.Body.Motes);
    snapshot(v122.FallenCard, v122.FallenCard.Body.Motes);
    v122.Parent = LocalPlayer:WaitForChild("PlayerGui");

    return v122;
end;

local function refreshKey(p123) -- Line: 681
    -- upvalues: InputMode (copy)
    local Inner = p123.Inner;
    local Key = Inner.Key;
    local v124 = InputMode.IsTouch();
    local v125 = InputMode.IsGamepad() and InputMode.Glyph(Enum.KeyCode.ButtonX) or nil;
    Key.Visible = not v124;
    Key.Glyph.Image = v125 or "";
    Key.Glyph.Visible = v125 ~= nil;
    Key.Letter.Visible = v125 == nil;
    Inner.Label.Position = v124 and UDim2.new(0, 16, 0.5, 0) or UDim2.new(0, 46, 0.5, 0);
end;

local function setPips(p126, p127, p128) -- Line: 693
    -- upvalues: Color3_fromRGB_ret7 (copy)
    local Pips = p126.Gui.Skip.Inner.Pips;
    local math_clamp_ret = math.clamp(p128 or (p126.Need or 1), 1, 4);
    p126.Need = math_clamp_ret;
    Pips.Visible = math_clamp_ret > 1;

    for i = 1, 4 do
        local v129 = Pips:FindFirstChild("Pip" .. i);
        local v130;

        if v129 then
            v129.Visible = i <= math_clamp_ret;
            v129.ImageColor3 = i <= (p127 or 0) and p126.Accent or Color3_fromRGB_ret7;
            v130 = i;
        else
            v130 = i;
        end;
    end;
end;

local function setupSkip(u131) -- Line: 708
    -- upvalues: setPips (copy), refreshKey (copy), InputMode (copy), requestServer (ref), LocalPlayer (copy), UserInputService (copy), u5 (copy)
    local Skip = u131.Gui.Skip;
    Skip.Visible = true;
    Skip.Fit.Scale = math.max(workspace.CurrentCamera.ViewportSize.Y / 1080, 0.72);
    setPips(u131, 0, u131.Need);
    refreshKey(Skip);
    table.insert(u131.Connections, InputMode.OnChanged(function() -- Line: 714
        -- upvalues: refreshKey (ref), Skip (copy)
        refreshKey(Skip);
    end));

    local function vote() -- Line: 717
        -- upvalues: u131 (copy), Skip (copy), requestServer (ref)
        if u131.Voted or u131.Done then
            return;
        end;

        u131.Voted = true;
        Skip.Inner.Key.ImageColor3 = u131.Accent;
        Skip.Inner.Label.TextColor3 = u131.Accent;

        if u131.Preroll then
            u131.PendingVote = true;

            return;
        end;

        requestServer("SkipCutscene");
    end;

    local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts");

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("ButtonFX", true);
    end;

    local MainUI = LocalPlayer.PlayerGui:FindFirstChild("MainUI");
    local u132 = MainUI and MainUI:FindFirstChild("UI") and MainUI.UI:FindFirstChild("Voting");
    local success, result = pcall(require, PlayerScripts);

    if success and (type(result) == "table" and result.new) then
        pcall(function() -- Line: 736
            -- upvalues: result (copy), u132 (copy), Skip (copy)
            local new = result.new;
            local v133 = u132 and u132:FindFirstChild("ButtonSounds");
            new(v133):Attach(Skip, {
                Flash = Skip.Inner.Flash,
                Frames = { Skip.Inner.Frame }
            });
        end);
    end;

    table.insert(u131.Connections, Skip.Activated:Connect(vote));
    table.insert(u131.Connections, UserInputService.InputBegan:Connect(function(p134) -- Line: 741
        -- upvalues: u5 (ref), UserInputService (ref), u131 (copy), Skip (copy), requestServer (ref)
        if u5[p134.KeyCode] and not (UserInputService:GetFocusedTextBox() or u131.Voted) then
            if u131.Done then
                return;
            end;

            u131.Voted = true;
            Skip.Inner.Key.ImageColor3 = u131.Accent;
            Skip.Inner.Label.TextColor3 = u131.Accent;

            if u131.Preroll then
                u131.PendingVote = true;

                return;
            end;

            requestServer("SkipCutscene");
        end;
    end));
end;

local function begin(p135, p136, p137, p138, p139) -- Line: 748
    -- upvalues: u10 (ref), makeGui (copy), LocalPlayer (copy), hideHud (copy), Lighting (copy), tint (copy), layout (copy), spawnMotes (copy), setupSkip (copy)
    if u10 then
        return nil;
    end;

    local v140 = makeGui("UnderCinematic", 38);

    if not v140 then
        return nil;
    end;

    local v141 = {
        Shown = 0,
        Id = p135.Id,
        Need = p135.Need,
        Times = p135.Times,
        Rate = p135.Rate or 0.12,
        Gui = v140,
        Accent = p136,
        Sounds = {},
        Lights = {},
        Connections = {},
        Fired = {},
        Shake = {
            Until = 0,
            Power = 0
        },
        Cleanup = {}
    };
    u10 = v141;
    local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts");

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("ClientHandler", true);
    end;

    local success, result = pcall(require, PlayerScripts);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    v141.Client = result;

    if v141.Client and v141.Client.SetStageHold then
        pcall(v141.Client.SetStageHold, v141.Client, true);
    end;

    v141.Hidden = hideHud();
    v141.Fov = workspace.CurrentCamera.FieldOfView;
    v141.Grade = Instance.new("ColorCorrectionEffect");
    v141.Grade.Name = "UnderCinematicGrade";
    v141.Grade.Parent = Lighting;
    local NameCard = v140.NameCard;
    local BorderTop = NameCard.Body.BorderTop;
    local Attribute = BorderTop:GetAttribute("SerpentImage");
    local Attribute2 = BorderTop:GetAttribute("SerpentGlow");

    if Attribute and Attribute2 then
        BorderTop.Image = Attribute;
        BorderTop.Glow.Image = Attribute2;
    end;

    tint(NameCard, p136, p137);
    layout(NameCard, p135.Title or "");
    v141.Card = NameCard;
    v141.Motes = spawnMotes(NameCard, p138, p139);
    setupSkip(v141);
    workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;

    return v141;
end;

local function once(p142, p143, p144, p145) -- Line: 792
    if not p142.Fired[p143] and p144 <= workspace:GetServerTimeNow() then
        p142.Fired[p143] = true;
        local success, result = pcall(p145);

        if not success then
            warn("[UnderCinematic] " .. p143 .. ": " .. tostring(result));
        end;
    end;
end;

local function shake(p146, p147, p148) -- Line: 802
    p146.Shake.Power = p147;
    p146.Shake.Length = p148;
    p146.Shake.Until = os.clock() + p148;
end;

local function showName(p149) -- Line: 808
    -- upvalues: openCard (copy)
    p149.CardOpen = os.clock();
    openCard(p149.Card, true);
end;

local function slowIn(p150, p151, p152) -- Line: 813
    -- upvalues: TweenService (copy), openCard (copy), sound (copy)
    local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(p150.Grade, TweenInfo_new_ret, {
        Saturation = -0.4,
        Contrast = 0.22,
        TintColor = p151
    }):Play();

    for _, v in p150.Sounds do
        if v.Parent and v:GetAttribute("Slow") then
            TweenService:Create(v, TweenInfo_new_ret, {
                PlaybackSpeed = v.PlaybackSpeed * 0.4
            }):Play();
        end;
    end;

    p150.Shake.Power = 0.3;
    p150.Shake.Length = 0.35;
    p150.Shake.Until = os.clock() + 0.35;

    if not p152 then
        p150.CardOpen = os.clock();
        openCard(p150.Card, true);
    end;

    sound(p150, "HexMawSwell", 1);
    sound(p150, "HexMawBraam", 0.8, 0.92);
end;

local function slowOut(p153) -- Line: 829
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    TweenService:Create(p153.Grade, TweenInfo_new_ret, {
        Saturation = 0,
        Contrast = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play();

    for _, v in p153.Sounds do
        if v.Parent and v:GetAttribute("Slow") then
            TweenService:Create(v, TweenInfo_new_ret, {
                PlaybackSpeed = v.PlaybackSpeed / 0.4
            }):Play();
        end;
    end;
end;

local function finish(p154) -- Line: 839
    -- upvalues: douseEyes (copy), RunService (copy), restoreHud (copy), TweenService (copy), Debris (copy), u10 (ref)
    if p154.Done then
        return;
    end;

    p154.Done = true;
    p154.Preroll = false;
    douseEyes(p154, 0.3);

    for _, v in p154.Cleanup or {} do
        pcall(v);
    end;

    pcall(function() -- Line: 849
        -- upvalues: RunService (ref)
        RunService:UnbindFromRenderStep("UnderCinematicCamera");
    end);
    pcall(function() -- Line: 852
        -- upvalues: RunService (ref)
        RunService:UnbindFromRenderStep("UnderCinematicPreroll");
    end);

    for _, v in p154.Connections do
        v:Disconnect();
    end;

    restoreHud(p154.Hidden);

    for _, v in p154.PartyHidden or {} do
        if v.Parent then
            v.LocalTransparencyModifier = 0;
        end;
    end;

    p154.PartyHidden = nil;

    for _, v in p154.Sounds do
        if v.Parent and v.IsPlaying then
            TweenService:Create(v, TweenInfo.new(0.6), {
                Volume = 0
            }):Play();
        end;
    end;

    for _, v in p154.Lights do
        local v155 = v:FindFirstChildOfClass("PointLight");

        if v155 then
            TweenService:Create(v155, TweenInfo.new(0.4), {
                Brightness = 0
            }):Play();
        end;

        Debris:AddItem(v, 0.5);
    end;

    p154.Grade:Destroy();
    local Gui = p154.Gui;

    for _, v in { "BarTop", "BarBottom" } do
        TweenService:Create(Gui[v], TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1, 0)
        }):Play();
    end;

    Gui.Skip.Visible = false;
    task.delay(1, function() -- Line: 878
        -- upvalues: Gui (copy)
        Gui:Destroy();
    end);
    workspace.CurrentCamera.FieldOfView = p154.Fov;
    local Client = p154.Client;

    if Client and Client.SetStageHold then
        pcall(Client.SetStageHold, Client, false);
    end;

    if Client and Client.RefreshStageCamera then
        pcall(Client.RefreshStageCamera, Client, 0.3);
    end;

    if u10 == p154 then
        u10 = nil;
    end;
end;

local function drive(u156, u157) -- Line: 894
    -- upvalues: finish (copy), RunService (copy), keepHudHidden (copy), stepMotes (copy), closeCard (copy), slowOut (copy), stageCamera (copy)
    local Times = u156.Times;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local task_delay = task.delay;
    local v158 = Times.End - workspace:GetServerTimeNow();
    task_delay(math.max(v158, 0) + 1 + 6, function() -- Line: 897
        -- upvalues: finish (ref), u156 (copy)
        finish(u156);
    end);
    local os_clock_ret = os.clock();
    RunService:BindToRenderStep("UnderCinematicCamera", Enum.RenderPriority.Last.Value + 10, function() -- Line: 901
        -- upvalues: u156 (copy), keepHudHidden (ref), stepMotes (ref), os_clock_ret (copy), Times (copy), workspace_CurrentCamera (copy), closeCard (ref), slowOut (ref), stageCamera (ref), finish (ref), u157 (copy)
        if u156.Done then
            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        keepHudHidden(u156);

        if u156.CardOpen then
            local v159 = (os.clock() - u156.CardOpen) / 0.35;
            local math_clamp_ret = math.clamp(v159, 0, 1);

            if u156.CardClosed then
                local v160 = (os.clock() - u156.CardClosed) / 0.4;
                math_clamp_ret = 1 - math.clamp(v160, 0, 1);
            end;

            stepMotes(u156.Motes, os.clock() - os_clock_ret, math_clamp_ret);
        end;

        if u156.Skip or Times.End <= ServerTimeNow then
            if not u156.ReleaseFrom then
                u156.ReleaseFrom = workspace_CurrentCamera.CFrame;
                u156.ReleaseAt = os.clock();
                u156.ReleaseFor = u156.Skip and 0.45 or (u156.CutOut and 0.01 or 1);
                local v161 = u156;

                for _, v in v161.PartyHidden or {} do
                    if v.Parent then
                        v.LocalTransparencyModifier = 0;
                    end;
                end;

                v161.PartyHidden = nil;

                if not u156.CardClosed then
                    u156.CardClosed = os.clock();
                    closeCard(u156.Card, u156.Skip and 0.25 or 0.4);
                end;

                if u156.Skip then
                    slowOut(u156);
                end;
            end;

            local v162 = (os.clock() - u156.ReleaseAt) / u156.ReleaseFor;
            local math_clamp_ret = math.clamp(v162, 0, 1);
            local v163 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            local v164 = stageCamera(u156.Client);

            if v164 then
                workspace_CurrentCamera.CFrame = u156.ReleaseFrom:Lerp(v164, v163);
            end;

            workspace_CurrentCamera.FieldOfView = u156.LastFov and u156.LastFov + (u156.Fov - u156.LastFov) * v163 or u156.Fov;

            if v163 >= 1 then
                finish(u156);
            end;

            return;
        end;

        local v165, v166, v167 = u157(ServerTimeNow);

        if not (v165 and v166) then
            return;
        end;

        local v168 = os.clock() >= u156.Shake.Until and 0 or u156.Shake.Power * ((u156.Shake.Until - os.clock()) / math.max(u156.Shake.Length or 0.5, 0.05));
        local os_clock_ret2 = os.clock();
        local math_noise_ret = math.noise(os_clock_ret2 * 9, 0.3);
        local math_noise_ret2 = math.noise(os_clock_ret2 * 9, 4.1);
        local v169 = math.noise(os_clock_ret2 * 9, 8.7) * 0.5;
        local v170 = Vector3.new(math_noise_ret, math_noise_ret2, v169) * v168;
        workspace_CurrentCamera.CFrame = CFrame.lookAt(v165, v166) + v170;
        workspace_CurrentCamera.FieldOfView = v167;
        u156.LastFov = v167;
    end);
end;

local function lerpShot(p171, p172) -- Line: 955
    return p171.From:Lerp(p171.To, p172);
end;

local function followShot(p173, p174, p175, p176) -- Line: 959
    -- upvalues: u7 (copy), lerpShot (copy)
    local Follow = u7.Follow;
    local Times = p173.Times;
    local v177;

    if Times then
        local Arrive = Times.Arrive;
        local Roar = Times.Roar;
        local Times2 = p173.Times;
        local Rate = p173.Rate;

        if Arrive > Times2.Slow then
            if Arrive <= Times2.SlowEnd then
                Arrive = Times2.Slow + (Arrive - Times2.Slow) * Rate;
            else
                Arrive = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Arrive - Times2.SlowEnd);
            end;
        end;

        local Times3 = p173.Times;
        local Rate2 = p173.Rate;

        if Roar > Times3.Slow then
            if Roar <= Times3.SlowEnd then
                Roar = Times3.Slow + (Roar - Times3.Slow) * Rate2;
            else
                Roar = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Roar - Times3.SlowEnd);
            end;
        end;

        local Times4 = p173.Times;
        local Rate3 = p173.Rate;

        if p174 > Times4.Slow then
            if p174 <= Times4.SlowEnd then
                p174 = Times4.Slow + (p174 - Times4.Slow) * Rate3;
            else
                p174 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p174 - Times4.SlowEnd);
            end;
        end;

        local v178 = (p174 - Arrive) / math.max(Roar - Arrive, 0.05);
        local math_clamp_ret = math.clamp(v178, 0, 1);
        v177 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) or 0;
    else
        v177 = 0;
    end;

    local v179;

    if p176 then
        v179 = p176:FindFirstChild("AimEyes", true);
    else
        v179 = p176;
    end;

    local v180;

    if v179 and v179:IsA("Attachment") then
        v180 = v179.WorldPosition;
    else
        if p176 then
            p176 = p176:FindFirstChild("Head");
        end;

        v180 = p176 and p176.Position or nil;
    end;

    local v181 = v180 or p175:PointToWorldSpace(Follow.LookTo);

    if p173.Look then
        v181 = p173.Look:Lerp(v181, 0.12) or v181;
    end;

    p173.Look = v181;
    local v182 = p173.Look.Y - p175:PointToWorldSpace(Vector3.new(-7, 16, 13)).Y;
    local v183 = math.max(v182, 0) * 0.85;

    return p175:PointToWorldSpace(lerpShot(Follow, v177)) + Vector3.new(0, v183, 0), p173.Look, Follow.Fov;
end;

local function pendingBoss() -- Line: 969
    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        if v:GetAttribute("IntroPending") == true and typeof(v:GetAttribute("IntroPivot")) == "CFrame" then
            return v;
        end;
    end;

    return nil;
end;

local function preroll(u184) -- Line: 979
    -- upvalues: begin (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), LocalPlayer (copy), requestServer (ref), RunService (copy), keepHudHidden (copy), followShot (copy), finish (copy)
    local u185 = begin({
        Title = "The Undercoil"
    }, Color3_fromRGB_ret, Color3_fromRGB_ret2, 14, 8);

    if not u185 then
        return nil;
    end;

    u185.Preroll = true;
    u185.PrerollAt = os.clock();
    local Attribute = u184:GetAttribute("IntroPivot");
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local MainUI = LocalPlayer.PlayerGui:FindFirstChild("MainUI");
    local v186 = MainUI and MainUI:FindFirstChild("UI") and MainUI.UI:FindFirstChild("Voting");

    if not (v186 and v186.Visible) then
        requestServer("SetVote", 1);
    end;

    RunService:BindToRenderStep("UnderCinematicPreroll", Enum.RenderPriority.Last.Value + 10, function() -- Line: 993
        -- upvalues: u185 (copy), keepHudHidden (ref), workspace_CurrentCamera (copy), followShot (ref), Attribute (copy), u184 (copy)
        if not u185.Preroll then
            return;
        end;

        keepHudHidden(u185);
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        local v187, v188, v189 = followShot(u185, workspace:GetServerTimeNow(), Attribute, u184);
        workspace_CurrentCamera.CFrame = CFrame.lookAt(v187, v188);
        workspace_CurrentCamera.FieldOfView = v189;
        u185.LastFov = v189;
    end);
    task.delay(8, function() -- Line: 1004
        -- upvalues: u185 (copy), finish (ref)
        if u185.Preroll then
            finish(u185);
        end;
    end);

    return u185;
end;

function u9.UndercoilPreload(p190) -- Line: 1012
    -- upvalues: ReplicatedStorage (copy)
    if type(p190) ~= "table" or type(p190.Clips) ~= "table" then
        return;
    end;

    local v191 = {};

    for _, v in p190.Clips do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = tostring(v);
        table.insert(v191, Animation);
    end;

    local BossCinematic = ReplicatedStorage.Storage.UI:FindFirstChild("BossCinematic");

    if BossCinematic then
        for _, descendant in BossCinematic:GetDescendants() do
            if descendant:IsA("ImageLabel") and descendant.Image ~= "" then
                table.insert(v191, descendant.Image);
            end;
        end;

        for _, v in { "NameCard", "FallenCard" } do
            local BorderTop = BossCinematic[v].Body.BorderTop;

            for _, v2 in { "VaelImage", "VaelGlow" } do
                local Attribute = BorderTop:GetAttribute(v2);

                if Attribute then
                    table.insert(v191, Attribute);
                end;
            end;
        end;
    end;

    local ContentProvider = game:GetService("ContentProvider");
    pcall(ContentProvider.PreloadAsync, ContentProvider, v191);
end;

function u9.Start() -- Line: 1043
    -- upvalues: LocalPlayer (copy), u10 (ref), pendingBoss (copy), preroll (copy), u9 (copy)
    local Game = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainUI", (1 / 0)):WaitForChild("UI", (1 / 0)):WaitForChild("Game", (1 / 0));
    Game:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 1046
        -- upvalues: Game (copy), u10 (ref), pendingBoss (ref), preroll (ref), u9 (ref)
        if not Game.Visible or u10 then
            return;
        end;

        local v192 = pendingBoss();

        if v192 then
            preroll(v192);

            return;
        end;

        local Enemies = workspace:FindFirstChild("Enemies");

        for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
            if typeof(v:GetAttribute("TitheIntroPivot")) == "CFrame" then
                u9.TithePreroll(v);

                return;
            end;

            if v:GetAttribute("TwinsIntro") == true then
                u9.TwinsPreroll(v);

                return;
            end;
        end;
    end);
end;

function u9.UndercoilIntro(u193) -- Line: 1069
    -- upvalues: u10 (ref), RunService (copy), setPips (copy), layout (copy), requestServer (ref), begin (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), once (copy), sound (copy), burst (copy), hideParty (copy), igniteEyes (copy), GameSpeed (copy), u6 (copy), flareEyes (copy), slowIn (copy), slowOut (copy), closeCard (copy), douseEyes (copy), drive (copy), followShot (copy), u7 (copy)
    if type(u193) ~= "table" or (type(u193.Times) ~= "table" or (typeof(u193.Pivot) ~= "CFrame" or not u193.Boss)) then
        return;
    end;

    local u194 = u10;

    if u194 and u194.Preroll then
        pcall(function() -- Line: 1075
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("UnderCinematicPreroll");
        end);
        u194.Preroll = false;
        u194.Id = u193.Id;
        u194.Need = u193.Need;
        u194.Times = u193.Times;
        u194.Rate = u193.Rate or 0.12;
        setPips(u194, 0, u193.Need);
        layout(u194.Card, u193.Title or "The Undercoil");

        if u194.PendingVote then
            requestServer("SkipCutscene");
        end;
    else
        u194 = begin(u193, Color3_fromRGB_ret, Color3_fromRGB_ret2, 14, 8);
    end;

    if not u194 then
        return;
    end;

    local Times = u194.Times;
    local Pivot = u193.Pivot;
    local Boss = u193.Boss;

    local function world(p195) -- Line: 1097
        -- upvalues: Pivot (copy)
        return Pivot:PointToWorldSpace(p195);
    end;

    local math_max_ret = math.max(Times.Land - Times.Arrive, 0.1);

    if type(u193.Clips) == "table" then
        task.spawn(function() -- Line: 1102
            -- upvalues: u193 (copy)
            local v196 = {};

            for _, v in u193.Clips do
                local Animation = Instance.new("Animation");
                Animation.AnimationId = string.find(tostring(v), "rbxassetid") and tostring(v) or "rbxassetid://" .. tostring(v);
                table.insert(v196, Animation);
            end;

            local PreloadAsync = game:GetService("ContentProvider").PreloadAsync;
            local ContentProvider = game:GetService("ContentProvider");
            pcall(PreloadAsync, ContentProvider, v196);
        end);
    end;

    local function u202() -- Line: 1112
        -- upvalues: once (ref), u194 (ref), Times (copy), sound (ref), math_max_ret (copy), Pivot (copy), burst (ref), hideParty (ref), igniteEyes (ref), Boss (copy), GameSpeed (ref), u6 (ref), flareEyes (ref), Color3_fromRGB_ret2 (ref), slowIn (ref), slowOut (ref), closeCard (ref), douseEyes (ref)
        once(u194, "Drone", Times.Start, function() -- Line: 1113
            -- upvalues: sound (ref), u194 (ref)
            local v197 = sound(u194, "HexMawDrone", 0.8);

            if v197 then
                v197:SetAttribute("Slow", true);
            end;

            sound(u194, "UcCoilDrag", 0.4, 0.7);
        end);
        once(u194, "Arrive", Times.Arrive, function() -- Line: 1120
            -- upvalues: sound (ref), u194 (ref)
            sound(u194, "UcCoilDrag", 1, 0.9);
        end);
        once(u194, "Slither", Times.Arrive + math_max_ret * 0.35, function() -- Line: 1123
            -- upvalues: sound (ref), u194 (ref)
            sound(u194, "UcCoilDrag", 0.9, 0.82);
        end);
        once(u194, "Creak", Times.Arrive + math_max_ret * 0.5, function() -- Line: 1126
            -- upvalues: sound (ref), u194 (ref)
            sound(u194, "HexMawChain2", 0.7, 0.85);
        end);
        once(u194, "Rattle", Times.Arrive + math_max_ret * 0.65, function() -- Line: 1129
            -- upvalues: sound (ref), u194 (ref)
            sound(u194, "UcQuillRattle", 1.4, 0.85);
        end);
        once(u194, "Land", Times.Land, function() -- Line: 1132
            -- upvalues: sound (ref), u194 (ref), Pivot (ref), burst (ref)
            sound(u194, "UcConstrict", 0.8, 0.8);
            sound(u194, "HexMawChain3", 0.9, 0.9);
            sound(u194, "UcTailSlam", 0.7, 0.75);
            local v198 = Pivot:PointToWorldSpace(Vector3.new(-26, 46, 22));
            burst("BoneChips", v198, 14, nil, 1.6);
            burst("DarkWisp", v198, 8, nil, 2);
            local v199 = u194;
            v199.Shake.Power = 0.55;
            v199.Shake.Length = 0.5;
            v199.Shake.Until = os.clock() + 0.5;
        end);
        once(u194, "Riser", math.max(Times.Slow - 2.96, Times.Start), function() -- Line: 1141
            -- upvalues: sound (ref), u194 (ref)
            sound(u194, "HexMawRiser", 0.8);
        end);
        once(u194, "Roar", Times.Roar, function() -- Line: 1144
            -- upvalues: hideParty (ref), u194 (ref), igniteEyes (ref), Boss (ref), GameSpeed (ref)
            hideParty(u194);
            igniteEyes(u194, Boss, GameSpeed.Time(0.35));
        end);
        once(u194, "RoarBeat", Times.Slow - 0.14, function() -- Line: 1148
            -- upvalues: u6 (ref), sound (ref), u194 (ref), flareEyes (ref), Boss (ref), burst (ref), Color3_fromRGB_ret2 (ref)
            for _, v in u6 do
                local v200 = sound(u194, v.Name, v.Gain, v.Pitch);

                if v200 then
                    v200:SetAttribute("Slow", true);
                end;
            end;

            flareEyes(u194);
            local Mouth = Boss:FindFirstChild("Mouth", true);

            if Mouth and Mouth:IsA("Attachment") then
                burst("VenomCloud", Mouth.WorldPosition, 4, nil, 0.8);
                burst("Mote", Mouth.WorldPosition, 12, Color3_fromRGB_ret2, 1);
            end;

            local v201 = u194;
            v201.Shake.Power = 0.6;
            v201.Shake.Length = 0.6;
            v201.Shake.Until = os.clock() + 0.6;
        end);
        once(u194, "Slow", Times.Slow, function() -- Line: 1163
            -- upvalues: slowIn (ref), u194 (ref)
            slowIn(u194, Color3.fromRGB(214, 232, 236));
        end);
        once(u194, "SlowEnd", Times.SlowEnd, function() -- Line: 1166
            -- upvalues: slowOut (ref), u194 (ref)
            slowOut(u194);
        end);
        once(u194, "CardOut", Times.CardOut, function() -- Line: 1169
            -- upvalues: u194 (ref), closeCard (ref), douseEyes (ref)
            u194.CardClosed = os.clock();
            closeCard(u194.Card);
            douseEyes(u194, 0.6);
        end);
    end;

    drive(u194, function(p203) -- Line: 1175
        -- upvalues: u202 (copy), Times (copy), followShot (ref), u194 (ref), Pivot (copy), Boss (copy), u7 (ref)
        u202();

        if p203 < Times.Roar then
            return followShot(u194, p203, Pivot, Boss);
        end;

        local Stare = u7.Stare;
        local v204 = u194;
        local Roar = Times.Roar;
        local End = Times.End;
        local Times2 = v204.Times;
        local Rate = v204.Rate;

        if Roar > Times2.Slow then
            if Roar <= Times2.SlowEnd then
                Roar = Times2.Slow + (Roar - Times2.Slow) * Rate;
            else
                Roar = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Roar - Times2.SlowEnd);
            end;
        end;

        local Times3 = v204.Times;
        local Rate2 = v204.Rate;

        if End > Times3.Slow then
            if End <= Times3.SlowEnd then
                End = Times3.Slow + (End - Times3.Slow) * Rate2;
            else
                End = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End - Times3.SlowEnd);
            end;
        end;

        local Times4 = v204.Times;
        local Rate3 = v204.Rate;
        local v205;

        if p203 <= Times4.Slow then
            v205 = p203;
        elseif p203 <= Times4.SlowEnd then
            v205 = Times4.Slow + (p203 - Times4.Slow) * Rate3;
        else
            v205 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p203 - Times4.SlowEnd);
        end;

        local v206 = (v205 - Roar) / math.max(End - Roar, 0.05);
        local math_clamp_ret = math.clamp(v206, 0, 1);
        local v207 = Boss;
        local v208;

        if v207 then
            v208 = v207:FindFirstChild("AimEyes", true);
        else
            v208 = v207;
        end;

        local v209;

        if v208 and v208:IsA("Attachment") then
            v209 = v208.WorldPosition;
        else
            if v207 then
                v207 = v207:FindFirstChild("Head");
            end;

            v209 = v207 and v207.Position or nil;
        end;

        local v210 = v209 or Pivot:PointToWorldSpace(Vector3.new(-2.4, 7.9, 10.5));
        local v211 = u194;
        local Slow = Times.Slow;
        local v212 = Times.Slow + 0.25;
        local Times5 = v211.Times;
        local Rate4 = v211.Rate;

        if Slow > Times5.Slow then
            if Slow <= Times5.SlowEnd then
                Slow = Times5.Slow + (Slow - Times5.Slow) * Rate4;
            else
                Slow = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Slow - Times5.SlowEnd);
            end;
        end;

        local Times6 = v211.Times;
        local Rate5 = v211.Rate;

        if v212 > Times6.Slow then
            if v212 <= Times6.SlowEnd then
                v212 = Times6.Slow + (v212 - Times6.Slow) * Rate5;
            else
                v212 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v212 - Times6.SlowEnd);
            end;
        end;

        local Times7 = v211.Times;
        local Rate6 = v211.Rate;
        local v213;

        if p203 <= Times7.Slow then
            v213 = p203;
        elseif p203 <= Times7.SlowEnd then
            v213 = Times7.Slow + (p203 - Times7.Slow) * Rate6;
        else
            v213 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p203 - Times7.SlowEnd);
        end;

        local v214 = (v213 - Slow) / math.max(v212 - Slow, 0.05);
        local math_clamp_ret2 = math.clamp(v214, 0, 1);
        local v215 = u194;
        local SlowEnd = Times.SlowEnd;
        local CardOut = Times.CardOut;
        local Times8 = v215.Times;
        local Rate7 = v215.Rate;

        if SlowEnd > Times8.Slow then
            if SlowEnd <= Times8.SlowEnd then
                SlowEnd = Times8.Slow + (SlowEnd - Times8.Slow) * Rate7;
            else
                SlowEnd = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (SlowEnd - Times8.SlowEnd);
            end;
        end;

        local Times9 = v215.Times;
        local Rate8 = v215.Rate;

        if CardOut > Times9.Slow then
            if CardOut <= Times9.SlowEnd then
                CardOut = Times9.Slow + (CardOut - Times9.Slow) * Rate8;
            else
                CardOut = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (CardOut - Times9.SlowEnd);
            end;
        end;

        local Times10 = v215.Times;
        local Rate9 = v215.Rate;

        if p203 > Times10.Slow then
            if p203 <= Times10.SlowEnd then
                p203 = Times10.Slow + (p203 - Times10.Slow) * Rate9;
            else
                p203 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p203 - Times10.SlowEnd);
            end;
        end;

        local v216 = (p203 - SlowEnd) / math.max(CardOut - SlowEnd, 0.05);
        local math_clamp_ret3 = math.clamp(v216, 0, 1);

        return Pivot:PointToWorldSpace((Stare.From:Lerp(Stare.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)))), v210 + Vector3.new(0, -0.6, 0), Stare.Fov + (Stare.SlowFov - Stare.Fov) * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
    end);
end;

function u9.VaelIntro(p217) -- Line: 1188
    -- upvalues: begin (copy), Color3_fromRGB_ret3 (copy), once (copy), sound (copy), burst (copy), glow (copy), GameSpeed (copy), slowIn (copy), slowOut (copy), closeCard (copy), drive (copy), u8 (copy)
    if type(p217) ~= "table" or (type(p217.Times) ~= "table" or (typeof(p217.Home) ~= "CFrame" or not p217.Magister)) then
        return;
    end;

    local u218 = begin(p217, Color3_fromRGB_ret3, Color3_fromRGB_ret3, 5, 22);

    if not u218 then
        return;
    end;

    local BorderTop = u218.Card.Body.BorderTop;
    local Attribute = BorderTop:GetAttribute("VaelImage");
    local Attribute2 = BorderTop:GetAttribute("VaelGlow");

    if Attribute and Attribute2 then
        BorderTop.Image = Attribute;
        BorderTop.Glow.Image = Attribute2;
    end;

    local Times = u218.Times;
    local Home = p217.Home;
    local Magister = p217.Magister;

    local function local3(p219) -- Line: 1200
        -- upvalues: Home (copy)
        return Home:PointToWorldSpace((Vector3.new(p219.X, p219.Y, -p219.Z)));
    end;

    local u220 = nil;

    local function u226() -- Line: 1204
        -- upvalues: once (ref), u218 (copy), Times (copy), sound (ref), Home (copy), burst (ref), Color3_fromRGB_ret3 (ref), glow (ref), Magister (copy), u220 (ref), GameSpeed (ref), slowIn (ref), slowOut (ref), closeCard (ref)
        once(u218, "Rune", Times.Start + 0.1, function() -- Line: 1205
            -- upvalues: sound (ref), u218 (ref), Home (ref), burst (ref), Color3_fromRGB_ret3 (ref), glow (ref)
            sound(u218, "VaelRuneMark", 1.2);
            local v221 = Home:PointToWorldSpace(Vector3.new(0, -7.2, -0));
            burst("RuneRing", v221, 2, Color3_fromRGB_ret3, 1.2);
            burst("Mote", v221 + Vector3.new(0, 1, 0), 14, Color3_fromRGB_ret3, 1);
            glow(u218, v221 + Vector3.new(0, 2, 0), Color3_fromRGB_ret3, 2.5, 24, 0.8);
        end);
        once(u218, "Riser", math.max(Times.Slow - 2.96, Times.Start), function() -- Line: 1212
            -- upvalues: sound (ref), u218 (ref)
            sound(u218, "HexMawRiser", 0.75, 1.05);
        end);
        once(u218, "Mask", Times.Mask, function() -- Line: 1215
            -- upvalues: sound (ref), u218 (ref), Magister (ref), burst (ref), Color3_fromRGB_ret3 (ref), u220 (ref), glow (ref), Home (ref)
            sound(u218, "UcGazeCharge", 0.8, 1.15);
            local v222 = Magister;

            if v222 then
                v222 = v222:FindFirstChild("Head");
            end;

            local v223 = v222 and v222.Position + v222.CFrame.LookVector * 0.7 + Vector3.new(0, 0.15, 0) or nil;

            if v223 then
                burst("GazeFlare", v223, 1, Color3_fromRGB_ret3, 0.6);
                u220 = glow(u218, v223 + (Home:PointToWorldSpace(Vector3.new(0, 0, -3)) - Home.Position), Color3_fromRGB_ret3, 0.9, 10, 0.4);
            end;
        end);
        once(u218, "Cast", Times.Cast + GameSpeed.Time(0.4), function() -- Line: 1223
            -- upvalues: sound (ref), u218 (ref), Magister (ref), burst (ref), Color3_fromRGB_ret3 (ref)
            local v224 = sound(u218, "VaelChains", 1.1);

            if v224 then
                v224:SetAttribute("Slow", true);
            end;

            for _, v in { "Right Arm", "Left Arm" } do
                local v225 = Magister:FindFirstChild(v);

                if v225 then
                    burst("HexBurst", v225.Position - v225.CFrame.UpVector * 1, 1, Color3_fromRGB_ret3, 0.7);
                end;
            end;
        end);
        once(u218, "Slow", Times.Slow, function() -- Line: 1235
            -- upvalues: slowIn (ref), u218 (ref)
            slowIn(u218, Color3.fromRGB(226, 214, 246));
        end);
        once(u218, "SlowEnd", Times.SlowEnd, function() -- Line: 1238
            -- upvalues: slowOut (ref), u218 (ref)
            slowOut(u218);
        end);
        once(u218, "CardOut", Times.CardOut, function() -- Line: 1241
            -- upvalues: u218 (ref), closeCard (ref)
            u218.CardClosed = os.clock();
            closeCard(u218.Card);
        end);
    end;

    drive(u218, function(p227) -- Line: 1246
        -- upvalues: u226 (copy), Magister (copy), u220 (ref), Times (copy), u8 (ref), u218 (copy), Home (copy)
        u226();
        local Head = Magister:FindFirstChild("Head");

        if u220 and (u220.Parent and Head) then
            u220.WorldPosition = Head.Position + Head.CFrame.LookVector * 3;
        end;

        if p227 < Times.Mask then
            local Rise = u8.Rise;
            local v228 = u218;
            local Start = Times.Start;
            local Mask = Times.Mask;
            local Times2 = v228.Times;
            local Rate = v228.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v228.Times;
            local Rate2 = v228.Rate;

            if Mask > Times3.Slow then
                if Mask <= Times3.SlowEnd then
                    Mask = Times3.Slow + (Mask - Times3.Slow) * Rate2;
                else
                    Mask = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Mask - Times3.SlowEnd);
                end;
            end;

            local Times4 = v228.Times;
            local Rate3 = v228.Rate;

            if p227 > Times4.Slow then
                if p227 <= Times4.SlowEnd then
                    p227 = Times4.Slow + (p227 - Times4.Slow) * Rate3;
                else
                    p227 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p227 - Times4.SlowEnd);
                end;
            end;

            local v229 = (p227 - Start) / math.max(Mask - Start, 0.05);
            local math_clamp_ret = math.clamp(v229, 0, 1);
            local v230 = Rise.From:Lerp(Rise.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            local v231 = Home:PointToWorldSpace((Vector3.new(v230.X, v230.Y, -v230.Z)));
            local Look = Rise.Look;

            return v231, Home:PointToWorldSpace((Vector3.new(Look.X, Look.Y, -Look.Z))), Rise.Fov;
        end;

        if p227 < Times.Cast then
            local Mask = u8.Mask;
            local v232 = u218;
            local Mask2 = Times.Mask;
            local Cast = Times.Cast;
            local Times2 = v232.Times;
            local Rate = v232.Rate;

            if Mask2 > Times2.Slow then
                if Mask2 <= Times2.SlowEnd then
                    Mask2 = Times2.Slow + (Mask2 - Times2.Slow) * Rate;
                else
                    Mask2 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Mask2 - Times2.SlowEnd);
                end;
            end;

            local Times3 = v232.Times;
            local Rate2 = v232.Rate;

            if Cast > Times3.Slow then
                if Cast <= Times3.SlowEnd then
                    Cast = Times3.Slow + (Cast - Times3.Slow) * Rate2;
                else
                    Cast = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Cast - Times3.SlowEnd);
                end;
            end;

            local Times4 = v232.Times;
            local Rate3 = v232.Rate;

            if p227 > Times4.Slow then
                if p227 <= Times4.SlowEnd then
                    p227 = Times4.Slow + (p227 - Times4.Slow) * Rate3;
                else
                    p227 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p227 - Times4.SlowEnd);
                end;
            end;

            local v233 = (p227 - Mask2) / math.max(Cast - Mask2, 0.05);
            local math_clamp_ret = math.clamp(v233, 0, 1);
            local v234 = Head and Head.Position or Home:PointToWorldSpace(Vector3.new(0, 1.5, -0));
            local v235 = Mask.From:Lerp(Mask.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

            return Home:PointToWorldSpace((Vector3.new(v235.X, v235.Y, -v235.Z))), v234, Mask.Fov;
        end;

        local Cast = u8.Cast;
        local v236 = u218;
        local Cast2 = Times.Cast;
        local End = Times.End;
        local Times2 = v236.Times;
        local Rate = v236.Rate;

        if Cast2 > Times2.Slow then
            if Cast2 <= Times2.SlowEnd then
                Cast2 = Times2.Slow + (Cast2 - Times2.Slow) * Rate;
            else
                Cast2 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Cast2 - Times2.SlowEnd);
            end;
        end;

        local Times3 = v236.Times;
        local Rate2 = v236.Rate;

        if End > Times3.Slow then
            if End <= Times3.SlowEnd then
                End = Times3.Slow + (End - Times3.Slow) * Rate2;
            else
                End = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End - Times3.SlowEnd);
            end;
        end;

        local Times4 = v236.Times;
        local Rate3 = v236.Rate;
        local v237;

        if p227 <= Times4.Slow then
            v237 = p227;
        elseif p227 <= Times4.SlowEnd then
            v237 = Times4.Slow + (p227 - Times4.Slow) * Rate3;
        else
            v237 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p227 - Times4.SlowEnd);
        end;

        local v238 = (v237 - Cast2) / math.max(End - Cast2, 0.05);
        local math_clamp_ret = math.clamp(v238, 0, 1);
        local v239 = u218;
        local Slow = Times.Slow;
        local v240 = Times.Slow + 0.25;
        local Times5 = v239.Times;
        local Rate4 = v239.Rate;

        if Slow > Times5.Slow then
            if Slow <= Times5.SlowEnd then
                Slow = Times5.Slow + (Slow - Times5.Slow) * Rate4;
            else
                Slow = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Slow - Times5.SlowEnd);
            end;
        end;

        local Times6 = v239.Times;
        local Rate5 = v239.Rate;

        if v240 > Times6.Slow then
            if v240 <= Times6.SlowEnd then
                v240 = Times6.Slow + (v240 - Times6.Slow) * Rate5;
            else
                v240 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v240 - Times6.SlowEnd);
            end;
        end;

        local Times7 = v239.Times;
        local Rate6 = v239.Rate;
        local v241;

        if p227 <= Times7.Slow then
            v241 = p227;
        elseif p227 <= Times7.SlowEnd then
            v241 = Times7.Slow + (p227 - Times7.Slow) * Rate6;
        else
            v241 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p227 - Times7.SlowEnd);
        end;

        local v242 = (v241 - Slow) / math.max(v240 - Slow, 0.05);
        local math_clamp_ret2 = math.clamp(v242, 0, 1);
        local v243 = u218;
        local SlowEnd = Times.SlowEnd;
        local CardOut = Times.CardOut;
        local Times8 = v243.Times;
        local Rate7 = v243.Rate;

        if SlowEnd > Times8.Slow then
            if SlowEnd <= Times8.SlowEnd then
                SlowEnd = Times8.Slow + (SlowEnd - Times8.Slow) * Rate7;
            else
                SlowEnd = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (SlowEnd - Times8.SlowEnd);
            end;
        end;

        local Times9 = v243.Times;
        local Rate8 = v243.Rate;

        if CardOut > Times9.Slow then
            if CardOut <= Times9.SlowEnd then
                CardOut = Times9.Slow + (CardOut - Times9.Slow) * Rate8;
            else
                CardOut = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (CardOut - Times9.SlowEnd);
            end;
        end;

        local Times10 = v243.Times;
        local Rate9 = v243.Rate;

        if p227 > Times10.Slow then
            if p227 <= Times10.SlowEnd then
                p227 = Times10.Slow + (p227 - Times10.Slow) * Rate9;
            else
                p227 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p227 - Times10.SlowEnd);
            end;
        end;

        local v244 = (p227 - SlowEnd) / math.max(CardOut - SlowEnd, 0.05);
        local math_clamp_ret3 = math.clamp(v244, 0, 1);
        local v245 = Cast.From:Lerp(Cast.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        local v246 = Home:PointToWorldSpace((Vector3.new(v245.X, v245.Y, -v245.Z)));
        local Look = Cast.Look;

        return v246, Home:PointToWorldSpace((Vector3.new(Look.X, Look.Y, -Look.Z))), Cast.Fov + (Cast.SlowFov - Cast.Fov) * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
    end);
end;

local u247 = {
    Wide = {
        In = 30,
        Side = 40,
        Lift = 18,
        Push = 0.1,
        Fov = 52,
        SlowFov = 46
    },
    Over = {
        Out = 14,
        Side = 18,
        Lift = 24,
        Fov = 60
    },
    Deck = {
        Back = 26,
        Side = 9,
        Lift = 7,
        Fov = 54
    }
};
local u248 = {
    Push = {
        From = Vector3.new(-11, 2.6, 21.5),
        To = Vector3.new(-9.8, 2, 19),
        Look = Vector3.new(0, -1.6, 0),
        Fov = 50
    },
    Low = {
        From = Vector3.new(-13, 6.4, 21.5),
        To = Vector3.new(-11.4, 5.4, 18.8),
        Look = Vector3.new(0, 2.4, 0),
        Fov = 50,
        SlowFov = 45
    },
    Settle = {
        From = Vector3.new(-6, 7, 13),
        To = Vector3.new(-7.5, 9, 15.5),
        Look = Vector3.new(0, 0.6, 0),
        Fov = 50
    }
};
local u249 = { {
        Limb = "Torso",
        Angle = 35,
        Radius = 3.2,
        Turns = 1.2,
        Phase = 0.4,
        Y0 = -3.6,
        Y1 = -1,
        Rx = 2.5,
        Rz = 1.7,
        Delay = 0
    }, {
        Limb = "Torso",
        Angle = 215,
        Radius = 3,
        Turns = 1.1,
        Phase = 3.4,
        Y0 = -3.2,
        Y1 = -0.4,
        Rx = 2.5,
        Rz = 1.7,
        Delay = 0.06
    }, {
        Limb = "Right Arm",
        Angle = 300,
        Radius = 3.4,
        Turns = 1,
        Phase = 1,
        Y0 = -1.6,
        Y1 = 0.5,
        Rx = 1.25,
        Rz = 1.25,
        Delay = 0.12,
        Scale = 0.85
    }, {
        Limb = "Left Arm",
        Angle = 70,
        Radius = 3.4,
        Turns = 1,
        Phase = 2.2,
        Y0 = -1.6,
        Y1 = 0.5,
        Rx = 1.25,
        Rz = 1.25,
        Delay = 0.16,
        Scale = 0.85
    }, {
        Free = true,
        Angle = 140,
        Radius = 4.2,
        Height = 7.5,
        Delay = 0.03,
        Scale = 0.9
    }, {
        Free = true,
        Angle = 250,
        Radius = 4.6,
        Height = 6.5,
        Delay = 0.1,
        Scale = 0.8
    } };
local u250 = { "TRune", "LARune", "RARune", "HRune", "HRuneHot" };
local Color3_fromRGB_ret8 = Color3.fromRGB(242, 213, 140);
local Color3_fromRGB_ret9 = Color3.fromRGB(58, 46, 72);
local Color3_fromRGB_ret10 = Color3.fromRGB(26, 22, 32);
local Color3_fromRGB_ret11 = Color3.fromRGB(196, 128, 255);
local Color3_fromRGB_ret12 = Color3.fromRGB(34, 32, 40);
Color3.fromRGB(176, 214, 206);
Color3.fromRGB(122, 106, 86);
local Color3_fromRGB_ret13 = Color3.fromRGB(214, 232, 226);

local function phase(p251, p252, p253, p254) -- Line: 1301
    local Times = p251.Times;
    local Rate = p251.Rate;

    if p253 > Times.Slow then
        if p253 <= Times.SlowEnd then
            p253 = Times.Slow + (p253 - Times.Slow) * Rate;
        else
            p253 = Times.Slow + (Times.SlowEnd - Times.Slow) * Rate + (p253 - Times.SlowEnd);
        end;
    end;

    local Times2 = p251.Times;
    local Rate2 = p251.Rate;

    if p254 > Times2.Slow then
        if p254 <= Times2.SlowEnd then
            p254 = Times2.Slow + (p254 - Times2.Slow) * Rate2;
        else
            p254 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate2 + (p254 - Times2.SlowEnd);
        end;
    end;

    local Times3 = p251.Times;
    local Rate3 = p251.Rate;

    if p252 > Times3.Slow then
        if p252 <= Times3.SlowEnd then
            p252 = Times3.Slow + (p252 - Times3.Slow) * Rate3;
        else
            p252 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate3 + (p252 - Times3.SlowEnd);
        end;
    end;

    local v255 = (p252 - p253) / math.max(p254 - p253, 0.01);

    return math.clamp(v255, 0, 1);
end;

local function after(p256, p257, p258) -- Line: 1307
    -- upvalues: GameSpeed (copy)
    return p256.Times[p257] + GameSpeed.Time(p258);
end;

local function fxFolder(p259) -- Line: 1311
    if p259.Folder and p259.Folder.Parent then
        return p259.Folder;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "UnderCinematicFX";
    Folder.Parent = workspace;
    p259.Folder = Folder;
    table.insert(p259.Cleanup, function() -- Line: 1319
        -- upvalues: Folder (copy)
        Folder:Destroy();
    end);

    return Folder;
end;

local function template(p260) -- Line: 1325
    -- upvalues: FX (copy)
    local v261 = FX;

    for _, v in p260 do
        if v261 then
            v261 = v261:FindFirstChild(v);
        end;
    end;

    return v261;
end;

local function emit(p262, p263, p264, p265, p266, p267) -- Line: 1333
    -- upvalues: FX (copy), scaleSize (copy), Debris (copy)
    local v268 = FX;

    for _, v in p262 do
        if v268 then
            v268 = v268:FindFirstChild(v);
        end;
    end;

    if not (v268 and (v268:IsA("ParticleEmitter") and p263)) then
        return nil;
    end;

    local v269 = p267 or {};
    local v270 = v268:Clone();

    if p265 then
        v270.Color = ColorSequence.new(p265);
    end;

    if p266 and p266 ~= 1 then
        v270.Size = scaleSize(v270.Size, p266);
        v270.Speed = NumberRange.new(v270.Speed.Min * p266, v270.Speed.Max * p266);
        v270.Acceleration = v270.Acceleration * p266;
    end;

    if v269.Life then
        v270.Lifetime = NumberRange.new(v270.Lifetime.Min * v269.Life, v270.Lifetime.Max * v269.Life);
    end;

    if v269.Speed then
        v270.Speed = NumberRange.new(v269.Speed[1], v269.Speed[2]);
    end;

    if v269.Rise then
        v270.Acceleration = Vector3.new(0, v269.Rise, 0);
    end;

    if v269.Direction then
        v270.EmissionDirection = v269.Direction;
    end;

    if v269.Spread then
        v270.SpreadAngle = Vector2.new(v269.Spread, v269.Spread);
    end;

    v270.Enabled = false;
    local v271 = v270.Lifetime.Max + 1;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p263;
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, v271 or 4);
    v270.Parent = Attachment;
    v270:Emit(p264 or 1);

    return v270;
end;

local function flash(p272, p273, p274, p275, p276, p277, p278, u279) -- Line: 1370
    -- upvalues: glow (copy), TweenService (copy)
    local v280, u281 = glow(p272, p273, p274, p275, p276, p277);
    task.delay((p277 or 0.3) + (p278 or 0.2), function() -- Line: 1372
        -- upvalues: u281 (copy), TweenService (ref), u279 (copy)
        if u281.Parent then
            TweenService:Create(u281, TweenInfo.new(u279 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Brightness = 0
            }):Play();
        end;
    end);

    return v280, u281;
end;

local function hideModel(p282) -- Line: 1380
    for _, descendant in p282:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 1;
        elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
            descendant.Enabled = false;
        elseif descendant:IsA("Light") then
            descendant.Enabled = false;
        end;
    end;
end;

local function killEyes(p283, p284) -- Line: 1392
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret12 (copy), GameSpeed (copy), TweenService (copy), Debris (copy)
    local Eyes = p283.Eyes;
    p283.Eyes = nil;
    local u285 = {};

    for _, v in { "Live_Eye", "Live_EyeCore" } do
        local v286;

        if p284 then
            v286 = p284:FindFirstChild(v);
        else
            v286 = p284;
        end;

        if v286 and v286:IsA("BasePart") then
            table.insert(u285, v286);
        end;
    end;

    task.spawn(function() -- Line: 1402
        -- upvalues: u285 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret12 (ref), Eyes (copy), GameSpeed (ref), TweenService (ref), Debris (ref)
        for i, v in { false, true, false, true, false } do
            local v287 = v;

            for _, v2 in u285 do
                if v2.Parent then
                    v2.Color = v287 and Color3_fromRGB_ret5 or Color3_fromRGB_ret12;
                end;
            end;

            for _, v2 in Eyes and Eyes.Lights or {} do
                v2.Light.Brightness = v287 and v2.Base * 1.4 or 0;
            end;

            task.wait(GameSpeed.Time(0.05 + i * 0.02));
        end;

        for _, v in u285 do
            if v.Parent then
                TweenService:Create(v, TweenInfo.new(0.4), {
                    Color = Color3_fromRGB_ret12
                }):Play();
            end;
        end;

        if not Eyes then
            return;
        end;

        for _, v in Eyes.Lights do
            v.Light.Brightness = 0;
        end;

        for _, v in Eyes.Emitters do
            v.Emitter.Enabled = false;
        end;

        for _, v in Eyes.Trails do
            v.Enabled = false;
            Debris:AddItem(v, 1);
        end;

        for _, v in Eyes.Holders do
            Debris:AddItem(v, 1.5);
        end;
    end);
end;

local function slideFrame(p288, p289, p290, p291) -- Line: 1438
    local Vector3_new_ret = Vector3.new(p288.Position.X - p289.X, 0, p288.Position.Z - p289.Z);
    local v292 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
    local v293 = v292:Cross(Vector3.new(0, 1, 0));
    local math_clamp_ret = math.clamp(p291 / p290.Slip, 0, 1);
    local math_clamp_ret2 = math.clamp((p291 - p290.Slip) / (1 - p290.Slip), 0, 1);
    local v294 = p290.Out * (math_clamp_ret * 0.45 * math_clamp_ret * (3 - math_clamp_ret * 2) + (1 - (1 - math_clamp_ret2) ^ 2) * 0.55);
    local v295 = math_clamp_ret * 4 + (p290.Drop - 4) * math_clamp_ret2 ^ 2;
    local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(v293, -math.rad(p290.Tilt) * (math_clamp_ret * 0.3 + math_clamp_ret2 * 0.7));

    return CFrame.new(p288.Position + v292 * v294 - Vector3.new(0, v295, 0)) * CFrame_fromAxisAngle_ret * p288.Rotation;
end;

local function splashAt(p296, u297) -- Line: 1450
    -- upvalues: sound (copy), emit (copy), GameSpeed (copy), Color3_fromRGB_ret (copy), glow (copy), TweenService (copy)
    sound(p296, "EelSplash", 1, 0.45);
    sound(p296, "HexMawBoom", 0.55, 0.7);
    emit({ "UnderRework", "Death", "Crown" }, u297 + Vector3.new(0, 8, 0), 1);
    emit({ "UnderRework", "Death", "Streak" }, u297, 46);
    emit({ "UnderRework", "Death", "Mist" }, u297 + Vector3.new(0, 4, 0), 7);
    emit({ "UnderRework", "Death", "Ripple" }, u297, 1);

    for i, v in { 0.8, 0.6 } do
        task.delay(GameSpeed.Time(0.35 * i), function() -- Line: 1458
            -- upvalues: emit (ref), u297 (copy), v (copy)
            emit({ "UnderRework", "Death", "Ripple" }, u297, 1, nil, v);
        end);
    end;

    local _, u298 = glow(p296, u297 + Vector3.new(0, 10, 0), Color3_fromRGB_ret, 3, 80, 0.08);
    local u299 = 1.2;
    task.delay(0.22999999999999998, function() -- Line: 1372
        -- upvalues: u298 (copy), TweenService (ref), u299 (copy)
        if u298.Parent then
            TweenService:Create(u298, TweenInfo.new(u299 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Brightness = 0
            }):Play();
        end;
    end);
end;

function u9.UndercoilSlain(u300) -- Line: 1465
    -- upvalues: begin (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), layout (copy), placeStuds (copy), Color3_fromRGB_ret6 (copy), hideParty (copy), Color3_fromRGB_ret13 (copy), Debris (copy), u247 (copy), slideFrame (copy), emit (copy), hideModel (copy), once (copy), sound (copy), igniteEyes (copy), GameSpeed (copy), flareEyes (copy), killEyes (copy), slowIn (copy), Color3_fromRGB_ret3 (copy), slowOut (copy), closeCard (copy), splashAt (copy), Color3_fromRGB_ret8 (copy), glow (copy), TweenService (copy), drive (copy)
    if type(u300) ~= "table" or (type(u300.Times) ~= "table" or (typeof(u300.Pivot) ~= "CFrame" or (typeof(u300.Centre) ~= "Vector3" or not u300.Boss))) then
        return;
    end;

    local u301 = begin(u300, Color3_fromRGB_ret, Color3_fromRGB_ret2, 14, 8);

    if not u301 then
        return;
    end;

    local Card = u301.Card;
    layout(Card, u300.Title or "Coil Unwound");
    local Eyebrow = Card.Body:FindFirstChild("Eyebrow");

    if Eyebrow then
        Eyebrow.Visible = false;
        Eyebrow.Text = u300.Eyebrow or "The Undercoil";
        placeStuds(Eyebrow);
        Eyebrow.TextColor3 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret6, 0.35);

        for _, child in Eyebrow:GetChildren() do
            if child:IsA("ImageLabel") then
                child.ImageColor3 = Color3_fromRGB_ret;
            end;
        end;
    end;

    hideParty(u301);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret13;
    PointLight.Range = 70;
    PointLight.Brightness = 1.4;
    PointLight.Shadows = false;
    local Position = workspace.CurrentCamera.CFrame.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, 60);
    PointLight.Parent = Attachment;
    table.insert(u301.Lights, PointLight.Parent);

    if type(u300.Preload) == "table" then
        task.spawn(function() -- Line: 1496
            -- upvalues: u300 (copy)
            local v302 = {};

            for _, v in u300.Preload do
                local Animation = Instance.new("Animation");
                Animation.AnimationId = tostring(v);
                table.insert(v302, Animation);
            end;

            local PreloadAsync = game:GetService("ContentProvider").PreloadAsync;
            local ContentProvider = game:GetService("ContentProvider");
            pcall(PreloadAsync, ContentProvider, v302);
        end);
    end;

    local Times = u301.Times;
    local Boss = u300.Boss;
    local Magister = u300.Magister;
    local Pivot = u300.Pivot;
    local Centre = u300.Centre;
    local u303 = {
        Out = u300.Out or 12,
        Drop = u300.Drop or 190,
        Tilt = u300.Tilt or 20,
        Slip = u300.Slip or 0.3
    };
    local Vector3_new_ret = Vector3.new(Pivot.Position.X - Centre.X, 0, Pivot.Position.Z - Centre.Z);
    local u304 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
    local u305 = u304:Cross(Vector3.new(0, 1, 0));
    local u306 = u300.Deck or Pivot.Position.Y;
    local v307;

    if Boss then
        v307 = Boss:FindFirstChild("AimEyes", true);
    else
        v307 = Boss;
    end;

    local v308;

    if v307 and v307:IsA("Attachment") then
        v308 = v307.WorldPosition;
    else
        local v309;

        if Boss then
            v309 = Boss:FindFirstChild("Head");
        else
            v309 = Boss;
        end;

        v308 = v309 and v309.Position or nil;
    end;

    local u310 = v308 or Pivot.Position + Vector3.new(0, 70, 0);
    local Vector3_new_ret2 = Vector3.new(u310.X, u306, u310.Z);
    local u311 = Vector3_new_ret2 - u304 * 3 + Vector3.new(0, 0.4, 0);
    local u312 = u247;
    local Wide = u312.Wide;
    local u313 = Vector3_new_ret2 - u304 * Wide.In + u305 * Wide.Side + Vector3.new(0, 1, 0) * Wide.Lift;
    local u314 = u313 + (Vector3_new_ret2 - u313) * Vector3.new(1, 0, 1) * Wide.Push;
    local u315 = Vector3_new_ret2 + u304 * u312.Over.Out + u305 * u312.Over.Side + Vector3.new(0, 1, 0) * u312.Over.Lift;
    local u316 = typeof(u300.Land) == "CFrame" and u300.Land or CFrame.new(Centre + u304 * 25 + Vector3.new(0, u306 - Centre.Y + 7.5, 0));
    local Vector3_new_ret3 = Vector3.new(Centre.X - u316.Position.X, 0, Centre.Z - u316.Position.Z);
    local v317 = Vector3_new_ret3.Magnitude > 0.01 and Vector3_new_ret3.Unit or -u304;
    local Deck = u312.Deck;
    local u318 = u316.Position + v317 * Deck.Back + v317:Cross(Vector3.new(0, 1, 0)) * Deck.Side + Vector3.new(0, 1, 0) * Deck.Lift;
    local v319 = Pivot:PointToObjectSpace(u310);
    local u320 = slideFrame(Pivot, Centre, u303, 0.95):PointToWorldSpace(v319);
    local u321 = u320.Y + 12;

    local function dust(p322, p323, p324) -- Line: 1533
        -- upvalues: emit (ref)
        emit({ "UnderRework", "Death", "Chips" }, p322, p323, nil, p324);
        emit({ "Under", "BoneChips" }, p322, math.ceil(p323 * 0.5), nil, (math.min(p324, 1.2)));
    end;

    table.insert(u301.Cleanup, function() -- Line: 1537
        -- upvalues: Boss (copy), u301 (copy), slideFrame (ref), Pivot (copy), Centre (copy), u303 (copy), hideModel (ref)
        if Boss.Parent and u301.Skip then
            local PivotTo = Boss.PivotTo;
            local v325 = slideFrame(Pivot, Centre, u303, 1);
            pcall(PivotTo, Boss, v325);
            hideModel(Boss);
        end;
    end);

    local function u339() -- Line: 1543
        -- upvalues: once (ref), u301 (copy), Times (copy), sound (ref), igniteEyes (ref), Boss (copy), GameSpeed (ref), flareEyes (ref), dust (copy), u311 (copy), u305 (copy), killEyes (ref), slowIn (ref), Magister (copy), emit (ref), Color3_fromRGB_ret3 (ref), slowOut (ref), closeCard (ref), u304 (copy), splashAt (ref), u320 (copy), hideModel (ref), Centre (copy), u306 (copy), Color3_fromRGB_ret8 (ref), glow (ref), TweenService (ref), u316 (copy)
        once(u301, "Drone", Times.Start, function() -- Line: 1544
            -- upvalues: sound (ref), u301 (ref)
            local v326 = sound(u301, "HexMawDrone", 0.7);

            if v326 then
                v326:SetAttribute("Slow", true);
            end;

            sound(u301, "UcCoilDrag", 0.6, 0.7);
        end);
        once(u301, "Clip", Times.Clip, function() -- Line: 1551
            -- upvalues: igniteEyes (ref), u301 (ref), Boss (ref), GameSpeed (ref)
            igniteEyes(u301, Boss, GameSpeed.Time(0.3));
        end);
        once(u301, "Thrash", Times.Thrash, function() -- Line: 1554
            -- upvalues: flareEyes (ref), u301 (ref), sound (ref), dust (ref), u311 (ref)
            flareEyes(u301);
            sound(u301, "UcConstrict", 0.9, 0.8);
            dust(u311, 10, 1.2);
            local v327 = u301;
            v327.Shake.Power = 0.5;
            v327.Shake.Length = 0.45;
            v327.Shake.Until = os.clock() + 0.45;
        end);
        once(u301, "Thrash2", Times.Thrash2, function() -- Line: 1560
            -- upvalues: flareEyes (ref), u301 (ref), sound (ref), dust (ref), u311 (ref), u305 (ref)
            flareEyes(u301);
            sound(u301, "UcCoilDrag", 0.9, 0.85);
            dust(u311 + u305 * 4, 8, 1);
            local v328 = u301;
            v328.Shake.Power = 0.35;
            v328.Shake.Length = 0.4;
            v328.Shake.Until = os.clock() + 0.4;
        end);
        once(u301, "Thrash3", Times.Thrash3, function() -- Line: 1566
            -- upvalues: sound (ref), u301 (ref), dust (ref), u311 (ref), u305 (ref)
            sound(u301, "UcTailSlam", 0.5, 0.9);
            dust(u311 - u305 * 4, 8, 1);
            local v329 = u301;
            v329.Shake.Power = 0.3;
            v329.Shake.Length = 0.35;
            v329.Shake.Until = os.clock() + 0.35;
        end);
        once(u301, "Douse", Times.Douse, function() -- Line: 1571
            -- upvalues: killEyes (ref), u301 (ref), Boss (ref), sound (ref)
            killEyes(u301, Boss);
            sound(u301, "UcGazeCharge", 0.35, 0.6);
        end);
        once(u301, "Riser", math.max(Times.Slow - 2.96, Times.Start), function() -- Line: 1575
            -- upvalues: sound (ref), u301 (ref)
            sound(u301, "HexMawRiser", 0.7);
        end);
        once(u301, "Slow", Times.Slow, function() -- Line: 1578
            -- upvalues: slowIn (ref), u301 (ref), sound (ref), dust (ref), u311 (ref)
            slowIn(u301, Color3.fromRGB(214, 232, 236));
            sound(u301, "UcTailSlam", 1, 0.7);
            dust(u311, 18, 1.6);
            local v330 = u301;
            v330.Shake.Power = 0.7;
            v330.Shake.Length = 0.6;
            v330.Shake.Until = os.clock() + 0.6;
        end);
        once(u301, "Hop", Times.Hop, function() -- Line: 1584
            -- upvalues: Magister (ref), emit (ref), Color3_fromRGB_ret3 (ref), sound (ref), u301 (ref)
            local v331 = Magister and Magister:FindFirstChild("HumanoidRootPart");

            if v331 then
                emit({ "UnderRework", "Death", "Embers" }, v331.Position - Vector3.new(0, 2, 0), 14, Color3_fromRGB_ret3);
                emit({ "Under", "RuneShards" }, v331.Position, 12, Color3_fromRGB_ret3, 1);
                sound(u301, "VaelRuneMark", 0.8, 1.1);
            end;
        end);
        once(u301, "SlowEnd", Times.SlowEnd, function() -- Line: 1592
            -- upvalues: slowOut (ref), u301 (ref)
            slowOut(u301);
        end);
        once(u301, "Slide", Times.Slide, function() -- Line: 1595
            -- upvalues: Boss (ref), sound (ref), u301 (ref), dust (ref), u311 (ref)
            Boss:SetAttribute("OnCrown", nil);
            sound(u301, "UcCoilDrag", 1.3, 0.6);
            dust(u311, 14, 1.4);
            local v332 = u301;
            v332.Shake.Power = 0.35;
            v332.Shake.Length = 0.5;
            v332.Shake.Until = os.clock() + 0.5;
        end);
        once(u301, "CardOut", Times.CardOut, function() -- Line: 1601
            -- upvalues: u301 (ref), closeCard (ref)
            u301.CardClosed = os.clock();
            closeCard(u301.Card);
        end);
        once(u301, "Crane", Times.Crane, function() -- Line: 1605
            -- upvalues: sound (ref), u301 (ref), dust (ref), u311 (ref), u304 (ref)
            sound(u301, "GloomFall", 1, 0.75);
            dust(u311 + u304 * 2, 22, 2);
            local v333 = u301;
            v333.Shake.Power = 0.45;
            v333.Shake.Length = 0.5;
            v333.Shake.Until = os.clock() + 0.5;
        end);
        once(u301, "Splash", Times.Splash, function() -- Line: 1610
            -- upvalues: splashAt (ref), u301 (ref), u320 (ref), hideModel (ref), Boss (ref)
            splashAt(u301, u320);
            u301.Gone = true;
            hideModel(Boss);
        end);
        once(u301, "Heave", Times.Heave, function() -- Line: 1615
            -- upvalues: sound (ref), u301 (ref), Centre (ref), u306 (ref), Color3_fromRGB_ret8 (ref), glow (ref), TweenService (ref), u316 (ref), u305 (ref), emit (ref)
            sound(u301, "CaveRumble", 0.8, 0.9);
            local _, u334 = glow(u301, Centre + Vector3.new(0, u306 - Centre.Y + 3, 0), Color3_fromRGB_ret8, 2.6, 80, 0.25);
            local u335 = 1.4;
            task.delay(0.85, function() -- Line: 1372
                -- upvalues: u334 (copy), TweenService (ref), u335 (copy)
                if u334.Parent then
                    TweenService:Create(u334, TweenInfo.new(u335 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);

            for i = 1, 5 do
                local v336 = u316.Position + u305 * ((i - 3) * 5) + Vector3.new(0, u306 - u316.Position.Y + 0.5, 0);
                emit({ "UnderRework", "Death", "Gold" }, v336, 14);
                emit({ "UnderRework", "Death", "Embers" }, v336, 5, Color3_fromRGB_ret8, 0.8);
                local _ = i;
            end;

            local v337 = u301;
            v337.Shake.Power = 0.5;
            v337.Shake.Length = 0.7;
            v337.Shake.Until = os.clock() + 0.7;
        end);
        once(u301, "Landed", Times.Landed, function() -- Line: 1625
            -- upvalues: u301 (ref)
            local v338 = u301;
            v338.Shake.Power = 0.55;
            v338.Shake.Length = 0.4;
            v338.Shake.Until = os.clock() + 0.4;
        end);
    end;

    drive(u301, function(p340) -- Line: 1629
        -- upvalues: u339 (copy), Times (copy), u301 (copy), Boss (copy), slideFrame (ref), Pivot (copy), Centre (copy), u303 (copy), PointLight (copy), u320 (copy), u310 (copy), u321 (copy), u313 (copy), u314 (copy), u306 (copy), Wide (copy), u315 (copy), u312 (copy), Magister (copy), u316 (copy), u318 (copy), Deck (copy)
        u339();

        if Times.Slide <= p340 and (not u301.Gone and Boss.Parent) then
            local PivotTo = Boss.PivotTo;
            local v341 = u301;
            local Slide = Times.Slide;
            local SlideEnd = Times.SlideEnd;
            local Times2 = v341.Times;
            local Rate = v341.Rate;

            if Slide > Times2.Slow then
                if Slide <= Times2.SlowEnd then
                    Slide = Times2.Slow + (Slide - Times2.Slow) * Rate;
                else
                    Slide = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Slide - Times2.SlowEnd);
                end;
            end;

            local Times3 = v341.Times;
            local Rate2 = v341.Rate;

            if SlideEnd > Times3.Slow then
                if SlideEnd <= Times3.SlowEnd then
                    SlideEnd = Times3.Slow + (SlideEnd - Times3.Slow) * Rate2;
                else
                    SlideEnd = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (SlideEnd - Times3.SlowEnd);
                end;
            end;

            local Times4 = v341.Times;
            local Rate3 = v341.Rate;
            local v342;

            if p340 <= Times4.Slow then
                v342 = p340;
            elseif p340 <= Times4.SlowEnd then
                v342 = Times4.Slow + (p340 - Times4.Slow) * Rate3;
            else
                v342 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p340 - Times4.SlowEnd);
            end;

            local v343 = (v342 - Slide) / math.max(SlideEnd - Slide, 0.01);
            local v344 = slideFrame(Pivot, Centre, u303, (math.clamp(v343, 0, 1)));
            pcall(PivotTo, Boss, v344);
        end;

        PointLight.Parent.WorldPosition = workspace.CurrentCamera.CFrame.Position + Vector3.new(0, 6, 0);
        local v345 = u301.Gone and u320;

        if not v345 then
            local v346 = Boss;
            local v347;

            if v346 then
                v347 = v346:FindFirstChild("AimEyes", true);
            else
                v347 = v346;
            end;

            local v348;

            if v347 and v347:IsA("Attachment") then
                v348 = v347.WorldPosition;
            else
                if v346 then
                    v346 = v346:FindFirstChild("Head");
                end;

                v348 = v346 and v346.Position or nil;
            end;

            v345 = v348 or u310;
        end;

        local X = v345.X;
        local math_max_ret = math.max(v345.Y, u321);
        local Vector3_new_ret4 = Vector3.new(X, math_max_ret, v345.Z);

        if u301.Track then
            Vector3_new_ret4 = u301.Track:Lerp(Vector3_new_ret4, 0.25) or Vector3_new_ret4;
        end;

        u301.Track = Vector3_new_ret4;
        local v349 = u310:Lerp(u301.Track, 0.6) - Vector3.new(0, 2, 0);
        local v350 = u301;
        local Start = Times.Start;
        local Crane = Times.Crane;
        local Times2 = v350.Times;
        local Rate = v350.Rate;

        if Start > Times2.Slow then
            if Start <= Times2.SlowEnd then
                Start = Times2.Slow + (Start - Times2.Slow) * Rate;
            else
                Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
            end;
        end;

        local Times3 = v350.Times;
        local Rate2 = v350.Rate;

        if Crane > Times3.Slow then
            if Crane <= Times3.SlowEnd then
                Crane = Times3.Slow + (Crane - Times3.Slow) * Rate2;
            else
                Crane = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Crane - Times3.SlowEnd);
            end;
        end;

        local Times4 = v350.Times;
        local Rate3 = v350.Rate;
        local v351;

        if p340 <= Times4.Slow then
            v351 = p340;
        elseif p340 <= Times4.SlowEnd then
            v351 = Times4.Slow + (p340 - Times4.Slow) * Rate3;
        else
            v351 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p340 - Times4.SlowEnd);
        end;

        local v352 = (v351 - Start) / math.max(Crane - Start, 0.05);
        local math_clamp_ret = math.clamp(v352, 0, 1);
        local v353 = u313:Lerp(u314, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        local X2 = v349.X;
        local math_max_ret2 = math.max(v349.Y, u306 + 4);
        local Vector3_new_ret5 = Vector3.new(X2, math_max_ret2, v349.Z);
        local v354 = u301;
        local Slow = Times.Slow;
        local v355 = Times.Slow + 0.25;
        local Times5 = v354.Times;
        local Rate4 = v354.Rate;

        if Slow > Times5.Slow then
            if Slow <= Times5.SlowEnd then
                Slow = Times5.Slow + (Slow - Times5.Slow) * Rate4;
            else
                Slow = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Slow - Times5.SlowEnd);
            end;
        end;

        local Times6 = v354.Times;
        local Rate5 = v354.Rate;

        if v355 > Times6.Slow then
            if v355 <= Times6.SlowEnd then
                v355 = Times6.Slow + (v355 - Times6.Slow) * Rate5;
            else
                v355 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v355 - Times6.SlowEnd);
            end;
        end;

        local Times7 = v354.Times;
        local Rate6 = v354.Rate;
        local v356;

        if p340 <= Times7.Slow then
            v356 = p340;
        elseif p340 <= Times7.SlowEnd then
            v356 = Times7.Slow + (p340 - Times7.Slow) * Rate6;
        else
            v356 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p340 - Times7.SlowEnd);
        end;

        local v357 = (v356 - Slow) / math.max(v355 - Slow, 0.05);
        local math_clamp_ret2 = math.clamp(v357, 0, 1);
        local v358 = u301;
        local SlowEnd = Times.SlowEnd;
        local CardOut = Times.CardOut;
        local Times8 = v358.Times;
        local Rate7 = v358.Rate;

        if SlowEnd > Times8.Slow then
            if SlowEnd <= Times8.SlowEnd then
                SlowEnd = Times8.Slow + (SlowEnd - Times8.Slow) * Rate7;
            else
                SlowEnd = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (SlowEnd - Times8.SlowEnd);
            end;
        end;

        local Times9 = v358.Times;
        local Rate8 = v358.Rate;

        if CardOut > Times9.Slow then
            if CardOut <= Times9.SlowEnd then
                CardOut = Times9.Slow + (CardOut - Times9.Slow) * Rate8;
            else
                CardOut = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (CardOut - Times9.SlowEnd);
            end;
        end;

        local Times10 = v358.Times;
        local Rate9 = v358.Rate;
        local v359;

        if p340 <= Times10.Slow then
            v359 = p340;
        elseif p340 <= Times10.SlowEnd then
            v359 = Times10.Slow + (p340 - Times10.Slow) * Rate9;
        else
            v359 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p340 - Times10.SlowEnd);
        end;

        local v360 = (v359 - SlowEnd) / math.max(CardOut - SlowEnd, 0.05);
        local math_clamp_ret3 = math.clamp(v360, 0, 1);
        local v361 = Wide.Fov + (Wide.SlowFov - Wide.Fov) * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
        local v362 = u301;
        local Crane2 = Times.Crane;
        local Over = Times.Over;
        local Times11 = v362.Times;
        local Rate10 = v362.Rate;

        if Crane2 > Times11.Slow then
            if Crane2 <= Times11.SlowEnd then
                Crane2 = Times11.Slow + (Crane2 - Times11.Slow) * Rate10;
            else
                Crane2 = Times11.Slow + (Times11.SlowEnd - Times11.Slow) * Rate10 + (Crane2 - Times11.SlowEnd);
            end;
        end;

        local Times12 = v362.Times;
        local Rate11 = v362.Rate;

        if Over > Times12.Slow then
            if Over <= Times12.SlowEnd then
                Over = Times12.Slow + (Over - Times12.Slow) * Rate11;
            else
                Over = Times12.Slow + (Times12.SlowEnd - Times12.Slow) * Rate11 + (Over - Times12.SlowEnd);
            end;
        end;

        local Times13 = v362.Times;
        local Rate12 = v362.Rate;
        local v363;

        if p340 <= Times13.Slow then
            v363 = p340;
        elseif p340 <= Times13.SlowEnd then
            v363 = Times13.Slow + (p340 - Times13.Slow) * Rate12;
        else
            v363 = Times13.Slow + (Times13.SlowEnd - Times13.Slow) * Rate12 + (p340 - Times13.SlowEnd);
        end;

        local v364 = (v363 - Crane2) / math.max(Over - Crane2, 0.05);
        local math_clamp_ret4 = math.clamp(v364, 0, 1);
        local v365 = math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4);

        if v365 > 0 then
            v353 = v353:Lerp(u315, v365);
            Vector3_new_ret5 = Vector3_new_ret5:Lerp(u301.Track, v365);
            v361 = v361 + (u312.Over.Fov - v361) * v365;
        end;

        local v366 = u301;
        local Back = Times.Back;
        local Deck2 = Times.Deck;
        local Times14 = v366.Times;
        local Rate13 = v366.Rate;

        if Back > Times14.Slow then
            if Back <= Times14.SlowEnd then
                Back = Times14.Slow + (Back - Times14.Slow) * Rate13;
            else
                Back = Times14.Slow + (Times14.SlowEnd - Times14.Slow) * Rate13 + (Back - Times14.SlowEnd);
            end;
        end;

        local Times15 = v366.Times;
        local Rate14 = v366.Rate;

        if Deck2 > Times15.Slow then
            if Deck2 <= Times15.SlowEnd then
                Deck2 = Times15.Slow + (Deck2 - Times15.Slow) * Rate14;
            else
                Deck2 = Times15.Slow + (Times15.SlowEnd - Times15.Slow) * Rate14 + (Deck2 - Times15.SlowEnd);
            end;
        end;

        local Times16 = v366.Times;
        local Rate15 = v366.Rate;

        if p340 > Times16.Slow then
            if p340 <= Times16.SlowEnd then
                p340 = Times16.Slow + (p340 - Times16.Slow) * Rate15;
            else
                p340 = Times16.Slow + (Times16.SlowEnd - Times16.Slow) * Rate15 + (p340 - Times16.SlowEnd);
            end;
        end;

        local v367 = (p340 - Back) / math.max(Deck2 - Back, 0.05);
        local math_clamp_ret5 = math.clamp(v367, 0, 1);
        local v368 = math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5);

        if v368 > 0 then
            local v369 = Magister and Magister:FindFirstChild("HumanoidRootPart");
            local v370 = v369 and v369.Position - Vector3.new(0, 1.5, 0) or u316.Position;
            v353 = v353:Lerp(u318, v368);
            Vector3_new_ret5 = Vector3_new_ret5:Lerp(v370, v368);
            v361 = v361 + (Deck.Fov - v361) * v368;
        end;

        return v353, Vector3_new_ret5, v361;
    end);
end;

local function pathPoints(p371) -- Line: 1662
    local v372 = { 0 };

    for i = 2, #p371 do
        v372[i] = v372[i - 1] + (p371[i] - p371[i - 1]).Magnitude;
        local _ = i;
    end;

    return {
        Points = p371,
        Cum = v372,
        Length = v372[#v372]
    };
end;

local function pathAt(p373, p374) -- Line: 1670
    local Points = p373.Points;
    local Cum = p373.Cum;

    if p374 <= 0 then
        local Unit = (Points[2] - Points[1]).Unit;

        return Points[1] + Unit * p374, Unit;
    end;

    if p373.Length <= p374 then
        local v375 = #Points;
        local Unit = (Points[v375] - Points[v375 - 1]).Unit;

        return Points[v375] + Unit * (p374 - p373.Length), Unit;
    end;

    local v376 = #Points;
    local v377 = 1;

    while v376 - v377 > 1 do
        local v378 = (v377 + v376) // 2;

        if Cum[v378] <= p374 then
            v377 = v378;
            v378 = v376;
        end;

        v376 = v378;
    end;

    local v379 = Points[v377];
    local v380 = Points[v376];
    local math_max_ret = math.max(Cum[v376] - Cum[v377], 0.0001);
    local v381 = (p374 - Cum[v377]) / math_max_ret;
    local v382 = Points[math.max(v377 - 1, 1)];
    local v383 = Points[math.min(v376 + 1, #Points)];
    local Unit = (v380 - v382).Unit;
    local Unit2 = (v383 - v379).Unit;

    return v379:Lerp(v380, v381), Unit:Lerp(Unit2, v381).Unit;
end;

local function bezier(p384, p385, p386, p387, p388) -- Line: 1700
    local v389 = 1 - p388;

    return p384 * v389 * v389 * v389 + p385 * 3 * v389 * v389 * p388 + p386 * 3 * v389 * p388 * p388 + p387 * p388 * p388 * p388;
end;

local function spawnRoot(p390, p391, p392) -- Line: 1705
    -- upvalues: FX (copy), fxFolder (copy), Color3_fromRGB_ret8 (copy), Debris (copy)
    local v393 = FX;

    for _, v in { "UnderRework", "VaelRoot" } do
        if v393 then
            v393 = v393:FindFirstChild(v);
        end;
    end;

    if not v393 then
        return nil;
    end;

    local v394 = v393:Clone();
    local v395 = p391.Scale or 1;

    if v395 ~= 1 then
        v394:ScaleTo(v395);
    end;

    local RootPart = v394:FindFirstChild("RootPart");
    local v396 = {};

    for _, descendant in RootPart:GetDescendants() do
        if descendant:IsA("Bone") then
            local v397 = {
                Bone = descendant,
                S = RootPart.CFrame:PointToObjectSpace(descendant.WorldPosition).Y
            };
            table.insert(v396, v397);
        end;
    end;

    table.sort(v396, function(p398, p399) -- Line: 1722
        return p398.S < p399.S;
    end);
    RootPart.CFrame = CFrame.new(p392 - Vector3.new(0, 20, 0));
    v394.Parent = fxFolder(p390);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret8;
    PointLight.Range = 9;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p392 + Vector3.new(0, 0.6, 0);
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, 60);
    PointLight.Parent = Attachment;
    table.insert(p390.Lights, Attachment);

    return {
        Model = v394,
        Root = RootPart,
        Bones = v396,
        Length = 16 * v395,
        Light = PointLight,
        Plan = p391,
        Exit = p392
    };
end;

local function poseRoot(p400, p401, p402) -- Line: 1738
    -- upvalues: pathAt (copy)
    local v403 = p402 - p400.Length;
    local v404 = pathAt(p401, v403);
    p400.Root.CFrame = CFrame.new(v404);
    local v405 = nil;

    for _, v in p400.Bones do
        local v406, v407 = pathAt(p401, v403 + v.S);
        local v408 = v405 or (math.abs(v407.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)):Cross(v407).Unit;
        local v409 = v408 - v407 * v408:Dot(v407);
        v405 = v409.Magnitude > 0.001 and v409.Unit or Vector3.new(1, 0, 0);
        v.Bone.WorldCFrame = CFrame.fromMatrix(v406, v405, v407);
    end;
end;

local function rootPath(p410, p411, p412, p413, p414) -- Line: 1755
    -- upvalues: pathPoints (copy)
    local Plan = p410.Plan;
    local Exit = p410.Exit;
    local v415 = { Exit - Vector3.new(0, 7, 0), Exit - Vector3.new(0, 2, 0), Exit };
    local v416 = math.sin(p414 * 6 + Plan.Angle) * 0.5;

    if Plan.Free then
        local Torso = p411:FindFirstChild("Torso");
        local v417 = Torso and Torso.Position + Vector3.new(0, 0.6, 0) or p412.Position;
        local Vector3_new_ret = Vector3.new(Exit.X - v417.X, 0, Exit.Z - v417.Z);
        local v418 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
        local v419 = v418:Cross(Vector3.new(0, 1, 0));
        local v420 = Exit + Vector3.new(0, Plan.Height * 0.7, 0) + v419 * v416;
        local v421 = v417 + v418 * 2.6 + Vector3.new(0, Plan.Height * 0.55, 0) - v419 * v416;
        local v422 = v417 + v418 * 1.3 + Vector3.new(0, 0.4, 0);

        for i = 1, 16 do
            local v423 = i / 16;
            local v424 = 1 - v423;
            table.insert(v415, Exit * v424 * v424 * v424 + v420 * 3 * v424 * v424 * v423 + v421 * 3 * v424 * v423 * v423 + v422 * v423 * v423 * v423);
            local _ = i;
        end;

        return pathPoints(v415);
    end;

    local v425 = p411:FindFirstChild(Plan.Limb);

    if not v425 then
        return pathPoints(v415);
    end;

    local CFrame2 = v425.CFrame;
    local v426 = {};

    for i = 0, 22 do
        local v427 = i / 22;
        local v428 = Plan.Phase + 6.283185307179586 * Plan.Turns * v427;
        local v429 = math.cos(v428) * Plan.Rx;
        local v430 = Plan.Y0 + (Plan.Y1 - Plan.Y0) * v427;
        local v431 = math.sin(v428) * Plan.Rz;
        v426[i + 1] = CFrame2:PointToWorldSpace((Vector3.new(v429, v430, v431)));
        local _ = i;
    end;

    local v432 = v426[1];
    local Position = CFrame2.Position;
    local Vector3_new_ret = Vector3.new(v432.X - Position.X, 0, v432.Z - Position.Z);
    local v433 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
    local v434 = Exit + Vector3.new(0, 2.2, 0) + v433:Cross(Vector3.new(0, 1, 0)) * v416;
    local v435 = v432 + v433 * 1.6 - Vector3.new(0, 1.2, 0);

    for i = 1, 10 do
        local v436 = i / 10;
        local v437 = 1 - v436;
        table.insert(v415, Exit * v437 * v437 * v437 + v434 * 3 * v437 * v437 * v436 + v435 * 3 * v437 * v436 * v436 + v432 * v436 * v436 * v436);
        local _ = i;
    end;

    for i = 2, #v426 do
        table.insert(v415, v426[i]);
        local _ = i;
    end;

    return pathPoints(v415);
end;

local function burnOrder(p438) -- Line: 1801
    local Torso = p438:FindFirstChild("Torso");
    local v439 = Torso and Torso.Position or p438:GetPivot().Position;
    local v440 = {};

    for _, descendant in p438:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and (string.sub(descendant.Name, 1, 4) ~= "Halo" and (descendant.LocalTransparencyModifier < 1 and descendant.Transparency < 1))) then
            table.insert(v440, {
                Part = descendant,
                Distance = (descendant.Position - v439).Magnitude,
                Colour = descendant.Color
            });
        end;
    end;

    table.sort(v440, function(p441, p442) -- Line: 1810
        return p441.Distance > p442.Distance;
    end);

    for i, v in v440 do
        v.Rank = (i - 1) / math.max(#v440 - 1, 1);
    end;

    return v440;
end;

local function peelRunes(p443, p444) -- Line: 1819
    -- upvalues: u250 (copy), fxFolder (copy), emit (copy), Color3_fromRGB_ret3 (copy)
    local Torso = p444:FindFirstChild("Torso");
    local v445 = Torso and Torso.Position or p444:GetPivot().Position;
    local Random_new_ret = Random.new();
    local v446 = {};

    for i, v in u250 do
        local v447 = p444:FindFirstChild(v);

        if v447 and v447:IsA("BasePart") then
            local v448 = v447:Clone();

            for _, child in v448:GetChildren() do
                child:Destroy();
            end;

            v448.Anchored = true;
            v448.CanCollide = false;
            v448.CanQuery = false;
            v448.CanTouch = false;
            v448.CFrame = v447.CFrame;
            v448.Parent = fxFolder(p443);
            v447.LocalTransparencyModifier = 1;
            local Vector3_new_ret = Vector3.new(v447.Position.X - v445.X, 0, v447.Position.Z - v445.Z);
            local v449 = {
                Part = v448,
                From = v447.CFrame,
                Away = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0)
            };
            local v450 = Random_new_ret:NextNumber(-1, 1);
            local v451 = Random_new_ret:NextNumber(-1, 1);
            v449.Axis = Vector3.new(v450, v451, Random_new_ret:NextNumber(-1, 1)).Unit;
            v449.Delay = i * 0.07;
            v449.Rise = Random_new_ret:NextNumber(3, 5);
            table.insert(v446, v449);
            emit({ "Under", "RuneShards" }, v447.Position, 6, Color3_fromRGB_ret3, 0.8);
        end;
    end;

    return v446;
end;

local function dropHalo(p452, p453, p454) -- Line: 1847
    -- upvalues: fxFolder (copy)
    local HaloRoot = p453:FindFirstChild("HaloRoot");

    if not HaloRoot then
        return nil;
    end;

    local Model = Instance.new("Model");
    Model.Name = "FallenHalo";
    local CFrame2 = HaloRoot.CFrame;
    local v455 = {};

    for _, descendant in p453:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant == HaloRoot or string.sub(descendant.Name, 1, 4) == "Halo") then
            local v456 = descendant:Clone();
            local v457 = descendant;

            for _, child in v456:GetChildren() do
                if not child:IsA("SpecialMesh") then
                    child:Destroy();
                end;
            end;

            v456.Anchored = true;
            v456.CanCollide = false;
            v456.CanQuery = false;
            v456.CanTouch = false;
            v456.Parent = Model;
            v457.LocalTransparencyModifier = 1;
            local v458 = {
                Part = v456,
                Offset = CFrame2:ToObjectSpace(v457.CFrame)
            };
            table.insert(v455, v458);
        end;
    end;

    Model.Parent = fxFolder(p452);

    return {
        Model = Model,
        Parts = v455,
        From = CFrame2,
        Rest = p454
    };
end;

local function placeHalo(p459, p460) -- Line: 1877
    for _, v in p459.Parts do
        v.Part.CFrame = p460 * v.Offset;
    end;
end;

local function snuffHalo(p461, p462) -- Line: 1883
    -- upvalues: TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret10 (copy), emit (copy), Color3_fromRGB_ret3 (copy), sound (copy)
    for _, v in p462.Parts do
        if v.Part.Material == Enum.Material.Neon then
            TweenService:Create(v.Part, TweenInfo.new(GameSpeed.Time(0.45), Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Color = Color3_fromRGB_ret10
            }):Play();
            task.delay(GameSpeed.Time(0.45), function() -- Line: 1887
                -- upvalues: v (copy)
                if v.Part.Parent then
                    v.Part.Material = Enum.Material.SmoothPlastic;
                end;
            end);
        end;
    end;

    local v463 = p462.Rest.Position + Vector3.new(0, 0.4, 0);
    emit({ "UnderRework", "Death", "Embers" }, v463, 8, nil, 0.6);
    emit({ "Under", "Mote" }, v463, 10, Color3_fromRGB_ret3, 1, {
        Speed = { 1, 3 },
        Direction = Enum.NormalId.Top
    });
    sound(p461, "LanternSnuff", 0.9, 0.9);
end;

function u9.VaelUnmade(p464) -- Line: 1900
    -- upvalues: begin (copy), Color3_fromRGB_ret3 (copy), hideParty (copy), hideModel (copy), once (copy), sound (copy), emit (copy), u249 (copy), spawnRoot (copy), Color3_fromRGB_ret8 (copy), TweenService (copy), peelRunes (copy), slowIn (copy), burnOrder (copy), dropHalo (copy), snuffHalo (copy), slowOut (copy), glow (copy), Color3_fromRGB_ret2 (copy), drive (copy), GameSpeed (copy), rootPath (copy), poseRoot (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), u248 (copy)
    if type(p464) ~= "table" or (type(p464.Times) ~= "table" or (typeof(p464.Home) ~= "CFrame" or not p464.Magister)) then
        return;
    end;

    local u465 = begin(p464, Color3_fromRGB_ret3, Color3_fromRGB_ret3, 5, 22);

    if not u465 then
        return;
    end;

    local BorderTop = u465.Card.Body.BorderTop;
    local Attribute = BorderTop:GetAttribute("VaelImage");
    local Attribute2 = BorderTop:GetAttribute("VaelGlow");

    if Attribute and Attribute2 then
        BorderTop.Image = Attribute;
        BorderTop.Glow.Image = Attribute2;
    end;

    hideParty(u465);
    local Times = u465.Times;
    local Home = p464.Home;
    local Magister = p464.Magister;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("Players"), workspace:FindFirstChild("Allies") };
    local v466 = workspace:Raycast(Home.Position, Vector3.new(0, -40, 0), RaycastParams_new_ret);
    local u467 = v466 and v466.Position.Y or Home.Position.Y - 7.5;
    local u468 = u467 - Home.Position.Y;

    local function u470(p469) -- Line: 1919
        -- upvalues: Home (copy)
        return Home:PointToWorldSpace((Vector3.new(p469.X, p469.Y, -p469.Z)));
    end;

    local HumanoidRootPart = Magister:FindFirstChild("HumanoidRootPart");
    local u471 = HumanoidRootPart and HumanoidRootPart.CFrame:ToObjectSpace(Magister:GetPivot()) or CFrame.new();
    local u472 = Home - Vector3.new(0, Home.Position.Y - (u467 + 3), 0);
    local u473 = u472 - Vector3.new(0, 10, 0);
    local u474 = {};
    local u475 = nil;
    local u476 = nil;
    local u477 = nil;
    local u479 = CFrame.new((function(p478) -- Line: 1922, Name: deck3
        -- upvalues: u470 (copy), u468 (copy)
        return u470((Vector3.new(p478.X, u468 + p478.Y, p478.Z)));
    end)(Vector3.new(2.4, 0.18, 0.6))) * CFrame.Angles(0, 0.6981317007977318, 0) * CFrame.Angles(-1.5707963267948966, 0, 0);
    table.insert(u465.Cleanup, function() -- Line: 1934
        -- upvalues: Magister (copy), hideModel (ref)
        if Magister.Parent then
            hideModel(Magister);
        end;
    end);

    local function u495() -- Line: 1939
        -- upvalues: once (ref), u465 (copy), Times (copy), sound (ref), Magister (copy), Home (copy), emit (ref), Color3_fromRGB_ret3 (ref), u249 (ref), u468 (copy), spawnRoot (ref), u474 (copy), Color3_fromRGB_ret8 (ref), TweenService (ref), u475 (ref), peelRunes (ref), slowIn (ref), u476 (ref), burnOrder (ref), u477 (ref), dropHalo (ref), u479 (copy), snuffHalo (ref), slowOut (ref), glow (ref), Color3_fromRGB_ret2 (ref)
        once(u465, "Voice", Times.Start, function() -- Line: 1940
            -- upvalues: sound (ref), u465 (ref)
            sound(u465, "VaelDeath", 0.8, 0.95);
            local v480 = sound(u465, "HexMawDrone", 0.6, 1.05);

            if v480 then
                v480:SetAttribute("Slow", true);
            end;
        end);
        once(u465, "Stagger", Times.Stagger, function() -- Line: 1947
            -- upvalues: Magister (ref), Home (ref), emit (ref), Color3_fromRGB_ret3 (ref), sound (ref), u465 (ref)
            local Torso = Magister:FindFirstChild("Torso");
            local v481 = Torso and Torso.Position or Home.Position;
            emit({ "Under", "RuneShards" }, v481, 28, Color3_fromRGB_ret3, 1.2);
            emit({ "UnderRework", "Death", "Embers" }, v481, 16, Color3_fromRGB_ret3, 1.2);
            sound(u465, "CrownCrack", 1, 0.85);
            sound(u465, "VaelDisrupt", 0.7, 0.9);
            local v482 = u465;
            v482.Shake.Power = 0.35;
            v482.Shake.Length = 0.35;
            v482.Shake.Until = os.clock() + 0.35;
        end);
        once(u465, "Burst", Times.Burst, function() -- Line: 1956
            -- upvalues: sound (ref), u465 (ref), u249 (ref), u468 (ref), Home (ref), spawnRoot (ref), u474 (ref), emit (ref), Color3_fromRGB_ret8 (ref), TweenService (ref)
            sound(u465, "ThornRootsErupt", 0.9, 0.85);
            sound(u465, "RootBurst", 0.6, 0.8);

            for _, v in u249 do
                local math_rad_ret = math.rad(v.Angle);
                local v483 = math.sin(math_rad_ret) * v.Radius;
                local v484 = math.cos(math_rad_ret) * v.Radius;
                local Vector3_new_ret = Vector3.new(v483, 0, v484);
                local Vector3_new_ret2 = Vector3.new(Vector3_new_ret.X, u468 + Vector3_new_ret.Y, Vector3_new_ret.Z);
                local v485 = Home:PointToWorldSpace((Vector3.new(Vector3_new_ret2.X, Vector3_new_ret2.Y, -Vector3_new_ret2.Z)));
                local v486 = spawnRoot(u465, v, v485);

                if v486 then
                    table.insert(u474, v486);
                    emit({ "UnderRework", "Death", "Chips" }, v485, 8, nil, 0.8);
                    emit({ "UnderRework", "Death", "Gold" }, v485, 6, nil, 0.8);
                    emit({ "Under", "Mote" }, v485, 6, Color3_fromRGB_ret8, 1.2, {
                        Speed = { 2, 5 },
                        Direction = Enum.NormalId.Top
                    });
                    TweenService:Create(v486.Light, TweenInfo.new(0.3), {
                        Brightness = 1.6
                    }):Play();
                end;
            end;

            local v487 = u465;
            v487.Shake.Power = 0.4;
            v487.Shake.Length = 0.4;
            v487.Shake.Until = os.clock() + 0.4;
        end);
        once(u465, "Peel", Times.Peel, function() -- Line: 1973
            -- upvalues: u475 (ref), peelRunes (ref), u465 (ref), Magister (ref), sound (ref)
            u475 = peelRunes(u465, Magister);
            sound(u465, "VaelRuneMark", 0.7, 1.15);
        end);
        once(u465, "Wrap", Times.Wrap, function() -- Line: 1977
            -- upvalues: sound (ref), u465 (ref)
            sound(u465, "RootCoil", 0.9, 0.9);
            sound(u465, "RootCoil", 0.6, 0.75);
        end);
        once(u465, "Kneel", Times.Kneel, function() -- Line: 1981
            -- upvalues: sound (ref), u465 (ref), emit (ref), u468 (ref), Home (ref)
            sound(u465, "BluntCrack", 0.8, 0.7);
            local Vector3_new_ret = Vector3.new(0, u468 + 0.30000001192092896, 0);
            emit({ "UnderRework", "Death", "Chips" }, Home:PointToWorldSpace((Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, -Vector3_new_ret.Z))), 10, nil, 0.9);
            local v488 = u465;
            v488.Shake.Power = 0.5;
            v488.Shake.Length = 0.4;
            v488.Shake.Until = os.clock() + 0.4;
        end);
        once(u465, "Claw", Times.Claw, function() -- Line: 1986
            -- upvalues: Magister (ref), emit (ref)
            local v489 = Magister:FindFirstChild("Right Arm");

            if v489 then
                emit({ "UnderRework", "Death", "Chips" }, v489.Position - v489.CFrame.UpVector * 1.4, 5, nil, 0.5);
            end;
        end);
        once(u465, "Slow", Times.Slow, function() -- Line: 1992
            -- upvalues: slowIn (ref), u465 (ref), sound (ref), u476 (ref), burnOrder (ref), Magister (ref)
            slowIn(u465, Color3.fromRGB(226, 214, 246), true);
            local v490 = sound(u465, "ThornUprootTear", 0.9, 0.9);

            if v490 then
                v490:SetAttribute("Slow", true);
            end;

            local v491 = sound(u465, "LanternBurn", 1.1, 0.9);

            if v491 then
                v491:SetAttribute("Slow", true);
            end;

            u476 = burnOrder(Magister);
        end);
        once(u465, "Halo", Times.Halo, function() -- Line: 2004
            -- upvalues: u477 (ref), dropHalo (ref), u465 (ref), Magister (ref), u479 (ref)
            u477 = dropHalo(u465, Magister, u479);
        end);
        once(u465, "HaloLand", Times.HaloLand, function() -- Line: 2007
            -- upvalues: u477 (ref), sound (ref), u465 (ref), emit (ref), u479 (ref), Color3_fromRGB_ret3 (ref)
            if u477 then
                sound(u465, "FallenHaloCrack", 0.7, 0.9);
                emit({ "Under", "RuneShards" }, u479.Position, 8, Color3_fromRGB_ret3, 0.7);
                emit({ "UnderRework", "Death", "Chips" }, u479.Position, 4, nil, 0.4);
            end;
        end);
        once(u465, "Snuff", Times.Snuff, function() -- Line: 2014
            -- upvalues: u477 (ref), snuffHalo (ref), u465 (ref)
            if u477 then
                snuffHalo(u465, u477);
            end;
        end);
        once(u465, "SlowEnd", Times.SlowEnd, function() -- Line: 2019
            -- upvalues: slowOut (ref), u465 (ref)
            slowOut(u465);
        end);
        once(u465, "Flare", Times.Flare, function() -- Line: 2022
            -- upvalues: u468 (ref), Home (ref), u465 (ref), Color3_fromRGB_ret3 (ref), glow (ref), TweenService (ref), emit (ref), Color3_fromRGB_ret2 (ref), sound (ref)
            local Vector3_new_ret = Vector3.new(0, u468 + -1.5, 0);
            local _, u492 = glow(u465, Home:PointToWorldSpace((Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, -Vector3_new_ret.Z))), Color3_fromRGB_ret3, 6, 34, 0.08);
            local u493 = 0.9;
            task.delay(0.22999999999999998, function() -- Line: 1372
                -- upvalues: u492 (copy), TweenService (ref), u493 (copy)
                if u492.Parent then
                    TweenService:Create(u492, TweenInfo.new(u493 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            local Vector3_new_ret2 = Vector3.new(0, u468 + 0.30000001192092896, 0);
            emit({ "UnderRework", "Death", "Ripple" }, Home:PointToWorldSpace((Vector3.new(Vector3_new_ret2.X, Vector3_new_ret2.Y, -Vector3_new_ret2.Z))), 1, Color3_fromRGB_ret3, 0.3);
            local Vector3_new_ret3 = Vector3.new(0, u468 + 0.6000000238418579, 0);
            emit({ "UnderRework", "Death", "Embers" }, Home:PointToWorldSpace((Vector3.new(Vector3_new_ret3.X, Vector3_new_ret3.Y, -Vector3_new_ret3.Z))), 22, Color3_fromRGB_ret3, 1.2, {
                Speed = { 4, 9 },
                Direction = Enum.NormalId.Top
            });
            local Vector3_new_ret4 = Vector3.new(0, u468 + 0.5, 0);
            emit({ "Under", "Mote" }, Home:PointToWorldSpace((Vector3.new(Vector3_new_ret4.X, Vector3_new_ret4.Y, -Vector3_new_ret4.Z))), 24, Color3_fromRGB_ret2, 1.3, {
                Speed = { 4, 9 },
                Direction = Enum.NormalId.Top
            });
            sound(u465, "VaelDisrupt", 1, 0.7);
            sound(u465, "HexMawBoom", 0.45, 0.8);
            local v494 = u465;
            v494.Shake.Power = 0.4;
            v494.Shake.Length = 0.5;
            v494.Shake.Until = os.clock() + 0.5;
        end);
        once(u465, "Quiet", Times.Card, function() -- Line: 2032
            -- upvalues: u465 (ref), TweenService (ref), emit (ref), u468 (ref), Home (ref), Color3_fromRGB_ret3 (ref)
            for _, v in u465.Sounds do
                if v.Parent and v.IsPlaying then
                    TweenService:Create(v, TweenInfo.new(0.8), {
                        Volume = 0
                    }):Play();
                end;
            end;

            local Vector3_new_ret = Vector3.new(0, u468 + 0.4000000059604645, 0);
            emit({ "UnderRework", "Death", "Embers" }, Home:PointToWorldSpace((Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, -Vector3_new_ret.Z))), 8, Color3_fromRGB_ret3, 0.8, {
                Speed = { 0.5, 2 },
                Direction = Enum.NormalId.Top
            });
            local Vector3_new_ret2 = Vector3.new(0, u468 + 0.5, 0);
            emit({ "Under", "Mote" }, Home:PointToWorldSpace((Vector3.new(Vector3_new_ret2.X, Vector3_new_ret2.Y, -Vector3_new_ret2.Z))), 14, Color3_fromRGB_ret3, 1, {
                Speed = { 0.5, 1.5 },
                Direction = Enum.NormalId.Top
            });
        end);
    end;

    drive(u465, function(p496) -- Line: 2042
        -- upvalues: u495 (copy), HumanoidRootPart (copy), Magister (copy), Home (copy), Times (copy), u465 (copy), u472 (copy), u473 (copy), u471 (copy), u474 (copy), GameSpeed (ref), rootPath (ref), u467 (copy), poseRoot (ref), u475 (ref), u476 (ref), emit (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret11 (ref), u477 (ref), u248 (ref), u468 (copy)
        u495();
        local os_clock_ret = os.clock();

        if HumanoidRootPart and Magister.Parent then
            local v497 = Home;

            if Times.Drag <= p496 then
                local v498 = u465;
                local Drag = Times.Drag;
                local Sunk = Times.Sunk;
                local Times2 = v498.Times;
                local Rate = v498.Rate;

                if Drag > Times2.Slow then
                    if Drag <= Times2.SlowEnd then
                        Drag = Times2.Slow + (Drag - Times2.Slow) * Rate;
                    else
                        Drag = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Drag - Times2.SlowEnd);
                    end;
                end;

                local Times3 = v498.Times;
                local Rate2 = v498.Rate;

                if Sunk > Times3.Slow then
                    if Sunk <= Times3.SlowEnd then
                        Sunk = Times3.Slow + (Sunk - Times3.Slow) * Rate2;
                    else
                        Sunk = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Sunk - Times3.SlowEnd);
                    end;
                end;

                local Times4 = v498.Times;
                local Rate3 = v498.Rate;
                local v499;

                if p496 <= Times4.Slow then
                    v499 = p496;
                elseif p496 <= Times4.SlowEnd then
                    v499 = Times4.Slow + (p496 - Times4.Slow) * Rate3;
                else
                    v499 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p496 - Times4.SlowEnd);
                end;

                local v500 = (v499 - Drag) / math.max(Sunk - Drag, 0.01);
                local math_clamp_ret = math.clamp(v500, 0, 1);
                v497 = u472:Lerp(u473, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            elseif Times.Grown <= p496 then
                local v501 = u465;
                local Grown = Times.Grown;
                local Kneel = Times.Kneel;
                local Times2 = v501.Times;
                local Rate = v501.Rate;

                if Grown > Times2.Slow then
                    if Grown <= Times2.SlowEnd then
                        Grown = Times2.Slow + (Grown - Times2.Slow) * Rate;
                    else
                        Grown = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Grown - Times2.SlowEnd);
                    end;
                end;

                local Times3 = v501.Times;
                local Rate2 = v501.Rate;

                if Kneel > Times3.Slow then
                    if Kneel <= Times3.SlowEnd then
                        Kneel = Times3.Slow + (Kneel - Times3.Slow) * Rate2;
                    else
                        Kneel = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Kneel - Times3.SlowEnd);
                    end;
                end;

                local Times4 = v501.Times;
                local Rate3 = v501.Rate;
                local v502;

                if p496 <= Times4.Slow then
                    v502 = p496;
                elseif p496 <= Times4.SlowEnd then
                    v502 = Times4.Slow + (p496 - Times4.Slow) * Rate3;
                else
                    v502 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p496 - Times4.SlowEnd);
                end;

                local v503 = (v502 - Grown) / math.max(Kneel - Grown, 0.01);
                local math_clamp_ret = math.clamp(v503, 0, 1);
                v497 = Home:Lerp(u472, math_clamp_ret * math_clamp_ret);
            end;

            Magister:PivotTo(v497 * u471);
        end;

        local v504 = 0;

        for _, v in u474 do
            local v505 = v.Plan.Delay or 0;
            local v506 = u465;
            local v507 = u465.Times.Burst + GameSpeed.Time(v505);
            local v508 = u465.Times.Grown + GameSpeed.Time(v505);
            local Times2 = v506.Times;
            local Rate = v506.Rate;

            if v507 > Times2.Slow then
                if v507 <= Times2.SlowEnd then
                    v507 = Times2.Slow + (v507 - Times2.Slow) * Rate;
                else
                    v507 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (v507 - Times2.SlowEnd);
                end;
            end;

            local Times3 = v506.Times;
            local Rate2 = v506.Rate;

            if v508 > Times3.Slow then
                if v508 <= Times3.SlowEnd then
                    v508 = Times3.Slow + (v508 - Times3.Slow) * Rate2;
                else
                    v508 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (v508 - Times3.SlowEnd);
                end;
            end;

            local Times4 = v506.Times;
            local Rate3 = v506.Rate;
            local v509;

            if p496 <= Times4.Slow then
                v509 = p496;
            elseif p496 <= Times4.SlowEnd then
                v509 = Times4.Slow + (p496 - Times4.Slow) * Rate3;
            else
                v509 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p496 - Times4.SlowEnd);
            end;

            local v510 = (v509 - v507) / math.max(v508 - v507, 0.01);
            local math_clamp_ret = math.clamp(v510, 0, 1);
            local v511 = u465;
            local Flare = Times.Flare;
            local Shrunk = Times.Shrunk;
            local Times5 = v511.Times;
            local Rate4 = v511.Rate;

            if Flare > Times5.Slow then
                if Flare <= Times5.SlowEnd then
                    Flare = Times5.Slow + (Flare - Times5.Slow) * Rate4;
                else
                    Flare = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Flare - Times5.SlowEnd);
                end;
            end;

            local Times6 = v511.Times;
            local Rate5 = v511.Rate;

            if Shrunk > Times6.Slow then
                if Shrunk <= Times6.SlowEnd then
                    Shrunk = Times6.Slow + (Shrunk - Times6.Slow) * Rate5;
                else
                    Shrunk = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (Shrunk - Times6.SlowEnd);
                end;
            end;

            local Times7 = v511.Times;
            local Rate6 = v511.Rate;
            local v512;

            if p496 <= Times7.Slow then
                v512 = p496;
            elseif p496 <= Times7.SlowEnd then
                v512 = Times7.Slow + (p496 - Times7.Slow) * Rate6;
            else
                v512 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p496 - Times7.SlowEnd);
            end;

            local v513 = (v512 - Flare) / math.max(Shrunk - Flare, 0.01);
            local math_clamp_ret2 = math.clamp(v513, 0, 1);
            local v514 = (1 - (1 - math_clamp_ret) ^ 3) * (1 - math_clamp_ret2 * math_clamp_ret2);
            local v515 = rootPath(v, Magister, Home, u467, os_clock_ret);
            poseRoot(v, v515, 4.2 + (math.min(v515.Length, 7 + v.Length - 0.4) - 4.2) * v514);
            v.Light.Brightness = 1.6 * v514;
            v504 = math.max(v504, v514);
        end;

        for _, v in u475 or {} do
            local v516 = u465;
            local v517 = Times.Peel + GameSpeed.Time(v.Delay);
            local v518 = u465.Times.Peel + GameSpeed.Time(1.4 + v.Delay);
            local Times2 = v516.Times;
            local Rate = v516.Rate;

            if v517 > Times2.Slow then
                if v517 <= Times2.SlowEnd then
                    v517 = Times2.Slow + (v517 - Times2.Slow) * Rate;
                else
                    v517 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (v517 - Times2.SlowEnd);
                end;
            end;

            local Times3 = v516.Times;
            local Rate2 = v516.Rate;

            if v518 > Times3.Slow then
                if v518 <= Times3.SlowEnd then
                    v518 = Times3.Slow + (v518 - Times3.Slow) * Rate2;
                else
                    v518 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (v518 - Times3.SlowEnd);
                end;
            end;

            local Times4 = v516.Times;
            local Rate3 = v516.Rate;
            local v519;

            if p496 <= Times4.Slow then
                v519 = p496;
            elseif p496 <= Times4.SlowEnd then
                v519 = Times4.Slow + (p496 - Times4.Slow) * Rate3;
            else
                v519 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p496 - Times4.SlowEnd);
            end;

            local v520 = (v519 - v517) / math.max(v518 - v517, 0.01);
            local math_clamp_ret = math.clamp(v520, 0, 1);

            if v.Part.Parent then
                local v521 = v.From.Position + Vector3.new(0, v.Rise * math_clamp_ret, 0) + v.Away * (2.5 * math_clamp_ret);
                v.Part.CFrame = CFrame.new(v521) * CFrame.fromAxisAngle(v.Axis, 1.3962634015954636 * math_clamp_ret) * v.From.Rotation;
                v.Part.Transparency = math.clamp(math_clamp_ret ^ 1.4, 0, 1);
            end;
        end;

        for _, v in u476 or {} do
            local v522 = u465;
            local Drag = Times.Drag;
            local Sunk = Times.Sunk;
            local Times2 = v522.Times;
            local Rate = v522.Rate;

            if Drag > Times2.Slow then
                if Drag <= Times2.SlowEnd then
                    Drag = Times2.Slow + (Drag - Times2.Slow) * Rate;
                else
                    Drag = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Drag - Times2.SlowEnd);
                end;
            end;

            local Times3 = v522.Times;
            local Rate2 = v522.Rate;

            if Sunk > Times3.Slow then
                if Sunk <= Times3.SlowEnd then
                    Sunk = Times3.Slow + (Sunk - Times3.Slow) * Rate2;
                else
                    Sunk = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Sunk - Times3.SlowEnd);
                end;
            end;

            local Times4 = v522.Times;
            local Rate3 = v522.Rate;
            local v523;

            if p496 <= Times4.Slow then
                v523 = p496;
            elseif p496 <= Times4.SlowEnd then
                v523 = Times4.Slow + (p496 - Times4.Slow) * Rate3;
            else
                v523 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p496 - Times4.SlowEnd);
            end;

            local v524 = (v523 - Drag) / math.max(Sunk - Drag, 0.01);
            local v525 = (math.clamp(v524, 0, 1) - 0.62 * v.Rank) / 0.38;
            local math_clamp_ret = math.clamp(v525, 0, 1);

            if math_clamp_ret > 0 and not v.Lit then
                v.Lit = true;
                emit({ "UnderRework", "Death", "Embers" }, v.Part.Position, 7);
                emit({ "Under", "Mote" }, v.Part.Position, 3, Color3_fromRGB_ret3, 1, {
                    Speed = { 1, 3 },
                    Direction = Enum.NormalId.Top
                });
            end;

            if math_clamp_ret > 0 and (math_clamp_ret < 0.9 and (v.Part.Parent and os_clock_ret - (v.Shed or 0) > 0.09)) then
                v.Shed = os_clock_ret;
                local Position = v.Part.Position;
                local v526 = math.random() - 0.5;
                local v527 = math.random() - 0.5;
                local v528 = math.random() - 0.5;
                emit({ "UnderRework", "Death", "Embers" }, Position + Vector3.new(v526, v527, v528) * v.Part.Size, 2, nil, 0.7);
            end;

            if v.Part.Parent then
                local v529 = math.min(math_clamp_ret * 2.2, 1) * 3.141592653589793;
                local v530 = math.sin(v529) * 0.7;
                v.Part.Color = v.Colour:Lerp(Color3_fromRGB_ret9, (math.min(math_clamp_ret * 2, 1))):Lerp(Color3_fromRGB_ret10, (math.max(math_clamp_ret * 2 - 1, 0))):Lerp(Color3_fromRGB_ret11, v530);
                v.Part.LocalTransparencyModifier = math.clamp(math_clamp_ret ^ 1.5, 0, 1);
            end;
        end;

        if u477 then
            local v531 = u465;
            local Halo = Times.Halo;
            local HaloLand = Times.HaloLand;
            local Times2 = v531.Times;
            local Rate = v531.Rate;

            if Halo > Times2.Slow then
                if Halo <= Times2.SlowEnd then
                    Halo = Times2.Slow + (Halo - Times2.Slow) * Rate;
                else
                    Halo = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Halo - Times2.SlowEnd);
                end;
            end;

            local Times3 = v531.Times;
            local Rate2 = v531.Rate;

            if HaloLand > Times3.Slow then
                if HaloLand <= Times3.SlowEnd then
                    HaloLand = Times3.Slow + (HaloLand - Times3.Slow) * Rate2;
                else
                    HaloLand = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (HaloLand - Times3.SlowEnd);
                end;
            end;

            local Times4 = v531.Times;
            local Rate3 = v531.Rate;
            local v532;

            if p496 <= Times4.Slow then
                v532 = p496;
            elseif p496 <= Times4.SlowEnd then
                v532 = Times4.Slow + (p496 - Times4.Slow) * Rate3;
            else
                v532 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p496 - Times4.SlowEnd);
            end;

            local v533 = (v532 - Halo) / math.max(HaloLand - Halo, 0.01);
            local math_clamp_ret = math.clamp(v533, 0, 1);
            local v534 = u465;
            local HaloLand2 = Times.HaloLand;
            local HaloBounce = Times.HaloBounce;
            local Times5 = v534.Times;
            local Rate4 = v534.Rate;

            if HaloLand2 > Times5.Slow then
                if HaloLand2 <= Times5.SlowEnd then
                    HaloLand2 = Times5.Slow + (HaloLand2 - Times5.Slow) * Rate4;
                else
                    HaloLand2 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (HaloLand2 - Times5.SlowEnd);
                end;
            end;

            local Times6 = v534.Times;
            local Rate5 = v534.Rate;

            if HaloBounce > Times6.Slow then
                if HaloBounce <= Times6.SlowEnd then
                    HaloBounce = Times6.Slow + (HaloBounce - Times6.Slow) * Rate5;
                else
                    HaloBounce = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (HaloBounce - Times6.SlowEnd);
                end;
            end;

            local Times7 = v534.Times;
            local Rate6 = v534.Rate;
            local v535;

            if p496 <= Times7.Slow then
                v535 = p496;
            elseif p496 <= Times7.SlowEnd then
                v535 = Times7.Slow + (p496 - Times7.Slow) * Rate6;
            else
                v535 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p496 - Times7.SlowEnd);
            end;

            local v536 = (v535 - HaloLand2) / math.max(HaloBounce - HaloLand2, 0.01);
            local math_clamp_ret2 = math.clamp(v536, 0, 1);
            local From = u477.From;
            local v537 = From.Position:Lerp(u477.Rest.Position, math_clamp_ret);
            local v538 = From.Position.Y + (u477.Rest.Position.Y - From.Position.Y) * math_clamp_ret * math_clamp_ret + math.sin(math_clamp_ret * 3.141592653589793) * 0.6;
            local X = v537.X;
            local v539 = v538 + math.sin(math_clamp_ret2 * 3.141592653589793) * 0.35;
            local Vector3_new_ret = Vector3.new(X, v539, v537.Z);
            local v540 = CFrame.new(Vector3_new_ret) * From.Rotation:Lerp(u477.Rest.Rotation, (math.min(math_clamp_ret * 1.2, 1)));

            for _, v in u477.Parts do
                v.Part.CFrame = v540 * v.Offset;
            end;
        end;

        Magister:FindFirstChild("Head");

        if p496 < Times.Kneel then
            local Push = u248.Push;
            local v541 = u465;
            local Start = Times.Start;
            local Kneel = Times.Kneel;
            local Times2 = v541.Times;
            local Rate = v541.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v541.Times;
            local Rate2 = v541.Rate;

            if Kneel > Times3.Slow then
                if Kneel <= Times3.SlowEnd then
                    Kneel = Times3.Slow + (Kneel - Times3.Slow) * Rate2;
                else
                    Kneel = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Kneel - Times3.SlowEnd);
                end;
            end;

            local Times4 = v541.Times;
            local Rate3 = v541.Rate;

            if p496 > Times4.Slow then
                if p496 <= Times4.SlowEnd then
                    p496 = Times4.Slow + (p496 - Times4.Slow) * Rate3;
                else
                    p496 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p496 - Times4.SlowEnd);
                end;
            end;

            local v542 = (p496 - Start) / math.max(Kneel - Start, 0.05);
            local math_clamp_ret = math.clamp(v542, 0, 1);
            local Look = Push.Look;
            local v543 = Home:PointToWorldSpace((Vector3.new(Look.X, Look.Y, -Look.Z)));
            local v544 = Push.From:Lerp(Push.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

            return Home:PointToWorldSpace((Vector3.new(v544.X, v544.Y, -v544.Z))), v543, Push.Fov;
        end;

        if p496 >= Times.Flare then
            local Settle = u248.Settle;
            local v545 = u465;
            local Flare = Times.Flare;
            local End = Times.End;
            local Times2 = v545.Times;
            local Rate = v545.Rate;

            if Flare > Times2.Slow then
                if Flare <= Times2.SlowEnd then
                    Flare = Times2.Slow + (Flare - Times2.Slow) * Rate;
                else
                    Flare = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Flare - Times2.SlowEnd);
                end;
            end;

            local Times3 = v545.Times;
            local Rate2 = v545.Rate;

            if End > Times3.Slow then
                if End <= Times3.SlowEnd then
                    End = Times3.Slow + (End - Times3.Slow) * Rate2;
                else
                    End = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End - Times3.SlowEnd);
                end;
            end;

            local Times4 = v545.Times;
            local Rate3 = v545.Rate;
            local v546;

            if p496 <= Times4.Slow then
                v546 = p496;
            elseif p496 <= Times4.SlowEnd then
                v546 = Times4.Slow + (p496 - Times4.Slow) * Rate3;
            else
                v546 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p496 - Times4.SlowEnd);
            end;

            local v547 = (v546 - Flare) / math.max(End - Flare, 0.05);
            local math_clamp_ret = math.clamp(v547, 0, 1);
            local v548 = u465;
            local Flare2 = Times.Flare;
            local v549 = u465.Times.Flare + GameSpeed.Time(0.3);
            local Times5 = v548.Times;
            local Rate4 = v548.Rate;

            if Flare2 > Times5.Slow then
                if Flare2 <= Times5.SlowEnd then
                    Flare2 = Times5.Slow + (Flare2 - Times5.Slow) * Rate4;
                else
                    Flare2 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Flare2 - Times5.SlowEnd);
                end;
            end;

            local Times6 = v548.Times;
            local Rate5 = v548.Rate;

            if v549 > Times6.Slow then
                if v549 <= Times6.SlowEnd then
                    v549 = Times6.Slow + (v549 - Times6.Slow) * Rate5;
                else
                    v549 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v549 - Times6.SlowEnd);
                end;
            end;

            local Times7 = v548.Times;
            local Rate6 = v548.Rate;

            if p496 > Times7.Slow then
                if p496 <= Times7.SlowEnd then
                    p496 = Times7.Slow + (p496 - Times7.Slow) * Rate6;
                else
                    p496 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p496 - Times7.SlowEnd);
                end;
            end;

            local v550 = (p496 - Flare2) / math.max(v549 - Flare2, 0.05);
            local math_clamp_ret2 = math.clamp(v550, 0, 1);
            local Low = u248.Low;
            local v551 = Low.From:Lerp(Low.To, 1);
            local Vector3_new_ret = Vector3.new(v551.X, u468 + v551.Y, v551.Z);
            local v552 = Home:PointToWorldSpace((Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, -Vector3_new_ret.Z)));
            local v553 = Settle.From:Lerp(Settle.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            local Vector3_new_ret2 = Vector3.new(v553.X, u468 + v553.Y, v553.Z);
            local v554 = v552:Lerp(Home:PointToWorldSpace((Vector3.new(Vector3_new_ret2.X, Vector3_new_ret2.Y, -Vector3_new_ret2.Z))), math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            local Look = Settle.Look;
            local Vector3_new_ret3 = Vector3.new(Look.X, u468 + Look.Y, Look.Z);

            return v554, Home:PointToWorldSpace((Vector3.new(Vector3_new_ret3.X, Vector3_new_ret3.Y, -Vector3_new_ret3.Z))), Settle.Fov;
        end;

        local Low = u248.Low;
        local v555 = u465;
        local Kneel = Times.Kneel;
        local Flare = Times.Flare;
        local Times2 = v555.Times;
        local Rate = v555.Rate;

        if Kneel > Times2.Slow then
            if Kneel <= Times2.SlowEnd then
                Kneel = Times2.Slow + (Kneel - Times2.Slow) * Rate;
            else
                Kneel = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Kneel - Times2.SlowEnd);
            end;
        end;

        local Times3 = v555.Times;
        local Rate2 = v555.Rate;

        if Flare > Times3.Slow then
            if Flare <= Times3.SlowEnd then
                Flare = Times3.Slow + (Flare - Times3.Slow) * Rate2;
            else
                Flare = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Flare - Times3.SlowEnd);
            end;
        end;

        local Times4 = v555.Times;
        local Rate3 = v555.Rate;
        local v556;

        if p496 <= Times4.Slow then
            v556 = p496;
        elseif p496 <= Times4.SlowEnd then
            v556 = Times4.Slow + (p496 - Times4.Slow) * Rate3;
        else
            v556 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p496 - Times4.SlowEnd);
        end;

        local v557 = (v556 - Kneel) / math.max(Flare - Kneel, 0.05);
        local math_clamp_ret = math.clamp(v557, 0, 1);
        local v558 = u465;
        local Kneel2 = Times.Kneel;
        local Claw = Times.Claw;
        local Times5 = v558.Times;
        local Rate4 = v558.Rate;

        if Kneel2 > Times5.Slow then
            if Kneel2 <= Times5.SlowEnd then
                Kneel2 = Times5.Slow + (Kneel2 - Times5.Slow) * Rate4;
            else
                Kneel2 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Kneel2 - Times5.SlowEnd);
            end;
        end;

        local Times6 = v558.Times;
        local Rate5 = v558.Rate;

        if Claw > Times6.Slow then
            if Claw <= Times6.SlowEnd then
                Claw = Times6.Slow + (Claw - Times6.Slow) * Rate5;
            else
                Claw = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (Claw - Times6.SlowEnd);
            end;
        end;

        local Times7 = v558.Times;
        local Rate6 = v558.Rate;
        local v559;

        if p496 <= Times7.Slow then
            v559 = p496;
        elseif p496 <= Times7.SlowEnd then
            v559 = Times7.Slow + (p496 - Times7.Slow) * Rate6;
        else
            v559 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p496 - Times7.SlowEnd);
        end;

        local v560 = (v559 - Kneel2) / math.max(Claw - Kneel2, 0.05);
        local math_clamp_ret2 = math.clamp(v560, 0, 1);
        local Push = u248.Push;
        local v561 = Push.From:Lerp(Push.To, 1);
        local v562 = Home:PointToWorldSpace((Vector3.new(v561.X, v561.Y, -v561.Z)));
        local v563 = Low.From:Lerp(Low.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        local Vector3_new_ret = Vector3.new(v563.X, u468 + v563.Y, v563.Z);
        local v564 = v562:Lerp(Home:PointToWorldSpace((Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, -Vector3_new_ret.Z))), math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
        local v565 = u465;
        local Slow = Times.Slow;
        local v566 = Times.Slow + 0.25;
        local Times8 = v565.Times;
        local Rate7 = v565.Rate;

        if Slow > Times8.Slow then
            if Slow <= Times8.SlowEnd then
                Slow = Times8.Slow + (Slow - Times8.Slow) * Rate7;
            else
                Slow = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (Slow - Times8.SlowEnd);
            end;
        end;

        local Times9 = v565.Times;
        local Rate8 = v565.Rate;

        if v566 > Times9.Slow then
            if v566 <= Times9.SlowEnd then
                v566 = Times9.Slow + (v566 - Times9.Slow) * Rate8;
            else
                v566 = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (v566 - Times9.SlowEnd);
            end;
        end;

        local Times10 = v565.Times;
        local Rate9 = v565.Rate;
        local v567;

        if p496 <= Times10.Slow then
            v567 = p496;
        elseif p496 <= Times10.SlowEnd then
            v567 = Times10.Slow + (p496 - Times10.Slow) * Rate9;
        else
            v567 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p496 - Times10.SlowEnd);
        end;

        local v568 = (v567 - Slow) / math.max(v566 - Slow, 0.05);
        local math_clamp_ret3 = math.clamp(v568, 0, 1);
        local v569 = u465;
        local SlowEnd = Times.SlowEnd;
        local Flare2 = Times.Flare;
        local Times11 = v569.Times;
        local Rate10 = v569.Rate;

        if SlowEnd > Times11.Slow then
            if SlowEnd <= Times11.SlowEnd then
                SlowEnd = Times11.Slow + (SlowEnd - Times11.Slow) * Rate10;
            else
                SlowEnd = Times11.Slow + (Times11.SlowEnd - Times11.Slow) * Rate10 + (SlowEnd - Times11.SlowEnd);
            end;
        end;

        local Times12 = v569.Times;
        local Rate11 = v569.Rate;

        if Flare2 > Times12.Slow then
            if Flare2 <= Times12.SlowEnd then
                Flare2 = Times12.Slow + (Flare2 - Times12.Slow) * Rate11;
            else
                Flare2 = Times12.Slow + (Times12.SlowEnd - Times12.Slow) * Rate11 + (Flare2 - Times12.SlowEnd);
            end;
        end;

        local Times13 = v569.Times;
        local Rate12 = v569.Rate;

        if p496 > Times13.Slow then
            if p496 <= Times13.SlowEnd then
                p496 = Times13.Slow + (p496 - Times13.Slow) * Rate12;
            else
                p496 = Times13.Slow + (Times13.SlowEnd - Times13.Slow) * Rate12 + (p496 - Times13.SlowEnd);
            end;
        end;

        local v570 = (p496 - SlowEnd) / math.max(Flare2 - SlowEnd, 0.05);
        local math_clamp_ret4 = math.clamp(v570, 0, 1);
        local Look = Low.Look;
        local Vector3_new_ret2 = Vector3.new(Look.X, u468 + Look.Y, Look.Z);

        return v564, Home:PointToWorldSpace((Vector3.new(Vector3_new_ret2.X, Vector3_new_ret2.Y, -Vector3_new_ret2.Z))), Low.Fov + (Low.SlowFov - Low.Fov) * (math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3) * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4)));
    end);
end;

function u9.CutsceneVotes(p571) -- Line: 2126
    -- upvalues: u10 (ref), setPips (copy)
    local v572 = u10;

    if type(p571) ~= "table" or (not v572 or v572.Id ~= p571.Id) then
        return;
    end;

    setPips(v572, p571.Votes, p571.Need);

    if p571.Skipped then
        v572.Skip = true;
    end;
end;

function u9.UndercoilFallen(p573) -- Line: 2137
    -- upvalues: makeGui (copy), tint (copy), Color3_fromRGB_ret3 (copy), layout (copy), placeStuds (copy), Color3_fromRGB_ret6 (copy), spawnMotes (copy), openCard (copy), RunService (copy), stepMotes (copy), sound (copy), TweenService (copy), closeCard (copy)
    local u574 = makeGui("UnderFallen", 60);

    if not u574 then
        return;
    end;

    u574.BarTop.Visible = false;
    u574.BarBottom.Visible = false;
    u574.Skip.Visible = false;
    local v575 = type(p573) == "table" and p573 and p573 or {};
    local FallenCard = u574.FallenCard;
    local BorderTop = FallenCard.Body.BorderTop;
    local Attribute = BorderTop:GetAttribute("VaelImage");
    local Attribute2 = BorderTop:GetAttribute("VaelGlow");

    if Attribute and Attribute2 then
        BorderTop.Image = Attribute;
        BorderTop.Glow.Image = Attribute2;
    end;

    tint(FallenCard, Color3_fromRGB_ret3, Color3_fromRGB_ret3);
    layout(FallenCard, v575.Title or "Rite Unwritten");
    local Eyebrow = FallenCard.Body:FindFirstChild("Eyebrow");

    if Eyebrow then
        Eyebrow.Visible = false;
        Eyebrow.Text = v575.Eyebrow or "Magister Vael";
        placeStuds(Eyebrow);
        Eyebrow.TextColor3 = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret6, 0.35);

        for _, child in Eyebrow:GetChildren() do
            if child:IsA("ImageLabel") then
                child.ImageColor3 = Color3_fromRGB_ret3;
            end;
        end;
    end;

    local u576 = spawnMotes(FallenCard, 12, 10);
    openCard(FallenCard, false);
    local os_clock_ret = os.clock();
    local u577 = nil;
    u577 = RunService.RenderStepped:Connect(function() -- Line: 2166
        -- upvalues: FallenCard (copy), u577 (ref), os_clock_ret (copy), stepMotes (ref), u576 (copy)
        if not FallenCard.Parent then
            u577:Disconnect();

            return;
        end;

        local v578 = os.clock() - os_clock_ret;
        stepMotes(u576, v578, math.clamp(v578 / 0.9, 0, 1) * (1 - math.clamp((v578 - 3.8) / 1.4, 0, 1)));
    end);
    sound(nil, "VictorySting", 1);
    task.delay(0.9, function() -- Line: 2176
        -- upvalues: FallenCard (copy), TweenService (ref)
        local Seal = FallenCard.Body.Seal;
        TweenService:Create(Seal.Iris, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(0.78, 0.05)
        }):Play();
        TweenService:Create(Seal.Halo, TweenInfo.new(0.8), {
            ImageTransparency = 0.92
        }):Play();
    end);
    task.delay(3.8, function() -- Line: 2181
        -- upvalues: closeCard (ref), FallenCard (copy)
        closeCard(FallenCard, 1.4);
    end);
    task.delay(5.499999999999999, function() -- Line: 2184
        -- upvalues: u574 (copy)
        u574:Destroy();
    end);
end;

local u579 = {
    Ledger = {
        From = Vector3.new(6.5, 15.2, -90.5),
        To = Vector3.new(5.2, 14.6, -92.2),
        Look = Vector3.new(0.9, 10.8, -97.9),
        Fov = 40
    },
    Coin = {
        From = Vector3.new(7.9, 7.3, -90.3),
        To = Vector3.new(7.2, 7.1, -91.1),
        Fov = 38
    },
    Face = {
        From = Vector3.new(-13, 10.4, -84),
        To = Vector3.new(-11, 10.8, -85.5),
        Fov = 48
    },
    Wrench = {
        From = Vector3.new(-7, 7.8, -89),
        To = Vector3.new(-6.2, 8.1, -90.2),
        Fov = 50
    },
    Rise = {
        From = Vector3.new(31, 17, -83.5),
        To = Vector3.new(29, 16, -85.5),
        Look = Vector3.new(13, 5.5, -103),
        Fov = 50,
        Ceiling = 19
    },
    Crawl = {
        From = Vector3.new(-18, 13, -62),
        To = Vector3.new(-22, 12.5, -63.5),
        Fov = 52
    },
    Stare = {
        From = Vector3.new(-20, 11, -66),
        To = Vector3.new(-18, 11.5, -69),
        Fov = 54,
        SlowFov = 46
    }
};
local u580 = {
    CoinStep = 0.13,
    CoinSize = Vector3.new(0.13, 0.8, 0.8),
    Edge = Vector3.new(1.25, 10.62, -97.35),
    Land = Vector3.new(4.2, 6, -95.2),
    SpinFor = 1.3,
    SpinTilt = 76,
    SpinRate = 7,
    CrookAt = Vector3.new(2.7, 6, -97.1),
    CrookLean = Vector3.new(0, 1, -0.18),
    Lip = -103.2,
    Hang = -9,
    ChestSide = 1.2,
    Links = 22,
    PartyRing = Vector3.new(-28.7, 6.12, -76),
    Stacks = { Vector3.new(0.4, 10.62, -98), Vector3.new(1.3, 10.62, -98.1), Vector3.new(2.2, 10.62, -97.95) },
    Start = { 4, 2, 3 },
    Gold = Color3.fromRGB(226, 182, 74),
    Rings = { Vector3.new(9.6, 6.1, -101.6), Vector3.new(16.4, 6.1, -101.6) },
    Iron = Color3.fromRGB(58, 54, 62),
    ClawAt = { Vector3.new(9.6, 6.2, -100.3), Vector3.new(16.4, 6.2, -100.3) },
    Amber = Color3.fromRGB(255, 190, 84)
};
local Color3_fromRGB_ret14 = Color3.fromRGB(176, 140, 255);
local Color3_fromRGB_ret15 = Color3.fromRGB(62, 40, 88);
local Color3_fromRGB_ret16 = Color3.fromRGB(40, 26, 58);
local Color3_fromRGB_ret17 = Color3.fromRGB(222, 212, 186);

local function titheHead(p581) -- Line: 2226
    local v582;

    if p581 then
        v582 = p581:FindFirstChild("Head");
    else
        v582 = p581;
    end;

    if v582 and v582:IsA("BasePart") then
        return v582;
    end;

    return p581 and p581.PrimaryPart or nil;
end;

local Color3_fromRGB_ret18 = Color3.fromRGB(226, 182, 74);

local function titheMotes(p583, p584) -- Line: 2236
    for _, child in p583.Body.Motes:GetChildren() do
        if child.Name == "Mote" or child.Name == "MoteTemplate" then
            child.ImageColor3 = p584;
        end;
    end;
end;

local function titheCard(p585, p586) -- Line: 2244
    -- upvalues: plain (copy), titheMotes (copy), Color3_fromRGB_ret18 (copy), layout (copy), openCard (copy)
    plain(p585.Card);
    titheMotes(p585.Card, Color3_fromRGB_ret18);
    layout(p585.Card, p586);
    p585.CardClosed = nil;
    p585.CardOpen = os.clock();
    openCard(p585.Card, true);
end;

local function titheCoin(p587, p588) -- Line: 2252
    local Part = Instance.new("Part");
    Part.Name = "TitheCoin";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Size = p588.CoinSize;
    Part.Material = Enum.Material.Metal;
    Part.Color = p588.Gold;
    Part.Reflectance = 0.15;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Parent = p587;

    return Part;
end;

local function titheFlat(p589, p590) -- Line: 2268
    return CFrame.new(p589) * CFrame.Angles(0, p590 or 0, 1.5707963267948966);
end;

local function titheCrook(p591, p592, p593, p594) -- Line: 2272
    -- upvalues: u580 (copy), fxFolder (copy)
    if p592 then
        p592 = p592:FindFirstChild("Tithe-Keeper Crook");
    end;

    if not p592 then
        return nil;
    end;

    local u595 = {};

    for _, descendant in p592:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 1;
            table.insert(u595, descendant);
        end;
    end;

    local BoundingBox, v596 = p592:GetBoundingBox();
    local v597 = { BoundingBox.RightVector * v596.X, BoundingBox.UpVector * v596.Y, BoundingBox.LookVector * v596.Z };
    table.sort(v597, function(p598, p599) -- Line: 2286
        return p598.Magnitude > p599.Magnitude;
    end);
    local Unit = v597[1].Unit;

    if Unit.Y < 0 then
        Unit = -Unit;
    end;

    local Unit2 = p594(u580.CrookLean).Unit;
    local v600 = Unit:Cross(Unit2);
    local v601;

    if v600.Magnitude > 0.0001 then
        local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
        local Unit3 = v600.Unit;
        local v602 = Unit:Dot(Unit2);
        local math_clamp_ret = math.clamp(v602, -1, 1);
        v601 = CFrame_fromAxisAngle(Unit3, (math.acos(math_clamp_ret))) or CFrame.new();
    else
        v601 = CFrame.new();
    end;

    local v603 = p593(u580.CrookAt) + Unit2 * (v597[1].Magnitude / 2);
    local u604 = p592:Clone();

    for _, descendant in u604:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
            descendant:Destroy();
        end;
    end;

    u604.Parent = fxFolder(p591);
    u604:PivotTo(CFrame.new(v603) * v601 * BoundingBox.Rotation * BoundingBox:ToObjectSpace(p592:GetPivot()));
    local u605 = {
        Prop = u604,
        Hidden = u595
    };

    function u605.Give() -- Line: 2311
        -- upvalues: u605 (copy), u595 (copy), u604 (copy)
        if u605.Given then
            return;
        end;

        u605.Given = true;

        for _, v in u595 do
            if v.Parent then
                v.LocalTransparencyModifier = 0;
            end;
        end;

        if u604.Parent then
            u604:Destroy();
        end;
    end;

    table.insert(p591.Cleanup, u605.Give);

    return u605;
end;

local function titheChain(p606, p607, p608) -- Line: 2329
    -- upvalues: fxFolder (copy), u580 (copy)
    local v609 = fxFolder(p606);
    local v610 = {};

    for i = 1, p608 do
        local Part = Instance.new("Part");
        Part.Name = "TitheChainLink";
        Part.Size = Vector3.new(0.5, 0.18, 0.7);
        Part.Material = Enum.Material.Metal;
        Part.Color = u580.Iron;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CastShadow = false;
        Part.Parent = v609;
        v610[i] = Part;
        local _ = i;
    end;

    local Part = Instance.new("Part");
    Part.Name = "TitheChainRing";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Size = Vector3.new(0.2, 1.1, 1.1);
    Part.Material = Enum.Material.Metal;
    Part.Color = u580.Iron;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CFrame = CFrame.new(p607) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part.Parent = v609;

    return {
        Links = v610,
        Ring = Part,
        From = p607
    };
end;

local function along(p611, p612) -- Line: 2359
    local v613 = {};
    local v614 = 0;

    for i = 2, #p611 do
        local Magnitude = (p611[i] - p611[i - 1]).Magnitude;
        v613[i] = Magnitude;
        v614 = v614 + Magnitude;
        local _ = i;
    end;

    local v615 = v614 * math.clamp(p612, 0, 1);

    for i = 2, #p611 do
        if v615 <= v613[i] or i == #p611 then
            local v616 = p611[i - 1];
            local v617 = p611[i];
            local v618 = v615 / math.max(v613[i], 0.0001);

            return v616:Lerp(v617, (math.clamp(v618, 0, 1)));
        end;

        v615 = v615 - v613[i];
        local _ = i;
    end;

    return p611[#p611];
end;

local function stepChain(p619, p620, p621, p622, p623, p624) -- Line: 2377
    -- upvalues: along (copy), u580 (copy), Color3_fromRGB_ret14 (copy)
    local v625 = #p619.Links;
    local v626 = {};

    for i = 0, v625 do
        local v627 = i / v625;
        v626[i] = along(p620, v627):Lerp(along(p621, v627), p622);
        local _ = i;
    end;

    local v628 = u580.Iron:Lerp(Color3_fromRGB_ret14, p623);

    for i = 1, v625 do
        local v629 = v626[i - 1];
        local v630 = v626[i];
        local v631 = p619.Links[i];

        if (v630 - v629).Magnitude > 0.001 then
            v631.CFrame = CFrame.lookAt((v629 + v630) / 2, v630) * CFrame.Angles(0, 0, i % 2 * 3.141592653589793 / 2);
        end;

        v631.Color = v628;
        v631.Material = p623 > 0.4 and Enum.Material.Neon or Enum.Material.Metal;
        v631.Transparency = p624;
        local _ = i;
    end;

    p619.Ring.Transparency = p624;
end;

function u9.TithePreroll(p632) -- Line: 2398
    -- upvalues: begin (copy), Color3_fromRGB_ret14 (copy), plain (copy), u579 (copy), keepHudHidden (copy), RunService (copy), finish (copy)
    local Attribute = p632:GetAttribute("TitheIntroPivot");

    if typeof(Attribute) ~= "CFrame" then
        return nil;
    end;

    local u633 = begin({
        Title = "The Tithe-Keeper"
    }, Color3_fromRGB_ret14, Color3_fromRGB_ret14, 8, 18);

    if not u633 then
        return nil;
    end;

    plain(u633.Card);
    u633.Preroll = true;
    u633.PrerollKind = "Tithe";
    u633.PrerollAt = os.clock();
    local Ledger = u579.Ledger;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local u634 = Attribute:PointToWorldSpace(Ledger.From);
    local u635 = Attribute:PointToWorldSpace(Ledger.Look);

    local function hold() -- Line: 2415
        -- upvalues: keepHudHidden (ref), u633 (copy), workspace_CurrentCamera (copy), u634 (copy), u635 (copy), Ledger (copy)
        keepHudHidden(u633);
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        workspace_CurrentCamera.CFrame = CFrame.lookAt(u634, u635);
        workspace_CurrentCamera.FieldOfView = Ledger.Fov;
        u633.LastFov = Ledger.Fov;
    end;

    keepHudHidden(u633);
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    workspace_CurrentCamera.CFrame = CFrame.lookAt(u634, u635);
    workspace_CurrentCamera.FieldOfView = Ledger.Fov;
    u633.LastFov = Ledger.Fov;
    RunService:BindToRenderStep("UnderCinematicPreroll", Enum.RenderPriority.Last.Value + 10, function() -- Line: 2423
        -- upvalues: u633 (copy), keepHudHidden (ref), workspace_CurrentCamera (copy), u634 (copy), u635 (copy), Ledger (copy)
        if u633.Preroll then
            keepHudHidden(u633);
            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            workspace_CurrentCamera.CFrame = CFrame.lookAt(u634, u635);
            workspace_CurrentCamera.FieldOfView = Ledger.Fov;
            u633.LastFov = Ledger.Fov;
        end;
    end);
    task.delay(8, function() -- Line: 2428
        -- upvalues: u633 (copy), finish (ref)
        if u633.Preroll then
            finish(u633);
        end;
    end);

    return u633;
end;

function u9.TitheIntro(u636) -- Line: 2436
    -- upvalues: u10 (ref), RunService (copy), setPips (copy), layout (copy), requestServer (ref), begin (copy), Color3_fromRGB_ret14 (copy), plain (copy), u580 (copy), fxFolder (copy), titheCrook (copy), TweenService (copy), sound (copy), burst (copy), glow (copy), titheChain (copy), stepChain (copy), once (copy), titheMotes (copy), Color3_fromRGB_ret18 (copy), openCard (copy), closeCard (copy), hideParty (copy), tint (copy), slowIn (copy), slowOut (copy), drive (copy), u579 (copy)
    if type(u636) ~= "table" or (type(u636.Times) ~= "table" or (typeof(u636.Pivot) ~= "CFrame" or not u636.Keeper)) then
        return;
    end;

    local u637 = u10;

    if u637 and (u637.Preroll and u637.PrerollKind == "Tithe") then
        pcall(function() -- Line: 2442
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("UnderCinematicPreroll");
        end);
        u637.Preroll = false;
        u637.Id = u636.Id;
        u637.Need = u636.Need;
        u637.Times = u636.Times;
        u637.Rate = u636.Rate or 0.12;
        setPips(u637, 0, u636.Need);
        layout(u637.Card, u636.KeeperTitle or "The Tithe-Keeper");

        if u637.PendingVote then
            requestServer("SkipCutscene");
        end;
    else
        u637 = begin({
            Id = u636.Id,
            Need = u636.Need,
            Times = u636.Times,
            Rate = u636.Rate,
            Title = u636.KeeperTitle
        }, Color3_fromRGB_ret14, Color3_fromRGB_ret14, 8, 18);
    end;

    if not u637 then
        return;
    end;

    plain(u637.Card);
    local Times = u637.Times;
    local Pivot = u636.Pivot;
    local Keeper = u636.Keeper;
    local Chasm = u636.Chasm;
    local u638 = u580;

    local function u640(p639) -- Line: 2467
        -- upvalues: Pivot (copy)
        return Pivot:PointToWorldSpace(p639);
    end;

    local u641 = fxFolder(u637);
    local u643 = titheCrook(u637, Keeper, u640, function(p642) -- Line: 2470, Name: flatDir
        -- upvalues: Pivot (copy)
        return Pivot:VectorToWorldSpace(p642);
    end);
    local u644 = {};

    for i, v in u638.Stacks do
        u644[i] = {};
        local v645 = i;
        local v646 = v;

        for i2 = 1, u638.Start[i] do
            local Part = Instance.new("Part");
            Part.Name = "TitheCoin";
            Part.Shape = Enum.PartType.Cylinder;
            Part.Size = u638.CoinSize;
            Part.Material = Enum.Material.Metal;
            Part.Color = u638.Gold;
            Part.Reflectance = 0.15;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CastShadow = false;
            Part.Parent = u641;
            local v647 = Pivot:PointToWorldSpace(v646 + Vector3.new(0, (i2 - 0.5) * u638.CoinStep, 0));
            Part.CFrame = CFrame.new(v647) * CFrame.Angles(0, i2 * 0.7 or 0, 1.5707963267948966);
            table.insert(u644[v645], Part);
            local _ = i2;
        end;
    end;

    local function handAt() -- Line: 2484
        -- upvalues: Keeper (copy), u640 (copy)
        local v648 = Keeper:FindFirstChild("Right Arm");

        if v648 and v648:IsA("BasePart") then
            return (v648.CFrame * CFrame.new(0, -v648.Size.Y / 2, 0)).Position;
        end;

        return u640(Vector3.new(1, 10.8, -97));
    end;

    local function placeCoin(p649) -- Line: 2491
        -- upvalues: u641 (copy), u638 (copy), u644 (copy), Pivot (copy), handAt (copy), TweenService (ref), sound (ref), u637 (ref), burst (ref), glow (ref)
        local v650 = u638;
        local Part = Instance.new("Part");
        Part.Name = "TitheCoin";
        Part.Shape = Enum.PartType.Cylinder;
        Part.Size = v650.CoinSize;
        Part.Material = Enum.Material.Metal;
        Part.Color = v650.Gold;
        Part.Reflectance = 0.15;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CastShadow = false;
        Part.Parent = u641;
        local v651 = u644[p649];
        local v652 = Pivot:PointToWorldSpace(u638.Stacks[p649] + Vector3.new(0, (#v651 + 0.5) * u638.CoinStep, 0));
        local v653 = CFrame.new(v652) * CFrame.Angles(0, #v651 * 0.7 or 0, 1.5707963267948966);
        Part.CFrame = CFrame.new(handAt()) * v653.Rotation;
        table.insert(v651, Part);
        TweenService:Create(Part, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            CFrame = v653
        }):Play();
        sound(u637, "CoinGrab", 0.45, 1.1 + 0.15 * p649);
        burst("Mote", v653.Position, 5, u638.Gold, 0.5);
        local _, u654 = glow(u637, v653.Position + Vector3.new(0, 0.6, 0), u638.Gold, 1.6, 5, 0.05);
        local u655 = 0.4;
        task.delay(0.15000000000000002, function() -- Line: 1372
            -- upvalues: u654 (copy), TweenService (ref), u655 (copy)
            if u654.Parent then
                TweenService:Create(u654, TweenInfo.new(u655 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Brightness = 0
                }):Play();
            end;
        end);
    end;

    local u656 = nil;

    local function stepSlip(p657) -- Line: 2503
        -- upvalues: u656 (ref), u638 (copy), Pivot (copy), Times (copy), u637 (ref), sound (ref)
        if not u656 then
            return;
        end;

        local v658 = Pivot:PointToWorldSpace(u638.Land);
        local v659 = u638.CoinSize.Y / 2;
        local v660 = u638.CoinSize.X / 2;

        if p657 < Times.Floor then
            local Attribute = u656:GetAttribute("From");
            local v661 = Pivot:PointToWorldSpace(u638.Edge);
            local v662 = (p657 - Times.Slip) / math.max(Times.Floor - Times.Slip, 0.05);
            local math_clamp_ret = math.clamp(v662, 0, 1);
            local math_clamp_ret2 = math.clamp(math_clamp_ret / 0.3, 0, 1);
            local math_clamp_ret3 = math.clamp((math_clamp_ret - 0.3) / 0.7, 0, 1);
            local v663 = Attribute:Lerp(v661, math_clamp_ret2);
            local v664 = v658 + Vector3.new(0, v659, 0);
            local Vector3_new_ret = Vector3.new(v663.X + (v664.X - v663.X) * math_clamp_ret3, v663.Y + (v664.Y - v663.Y) * (math_clamp_ret3 * math_clamp_ret3), v663.Z + (v664.Z - v663.Z) * math_clamp_ret3);
            u656.CFrame = CFrame.new(Vector3_new_ret) * CFrame.Angles(math_clamp_ret3 * 9, math_clamp_ret3 * 3, (1 - math_clamp_ret3) * 1.5707963267948966);
            u637.CoinPos = Vector3_new_ret;
            u637.CoinLast = p657;

            return;
        end;

        local math_clamp_ret = math.clamp((p657 - Times.Floor) / u638.SpinFor, 0, 1);
        local v665 = math.rad(u638.SpinTilt) * (1 - math_clamp_ret) ^ 1.6;
        local math_clamp_ret2 = math.clamp(p657 - (u637.CoinLast or p657), 0, 0.1);
        u637.CoinLast = p657;
        local v666 = u637.CoinTurn or 0;
        local SpinRate = u638.SpinRate;
        local v667 = math.sin(v665) + 0.04;
        local v668 = SpinRate / math.sqrt(v667);
        u637.CoinTurn = v666 + math.min(v668, 70) * math_clamp_ret2;
        local v669 = math.min(math_clamp_ret / 0.12, 1) * 3.141592653589793;
        local math_sin_ret = math.sin(v669);
        local v670 = math.max(0, math_sin_ret) * 0.25 * (1 - math.min(math_clamp_ret / 0.12, 1));
        local v671 = v659 * math.sin(v665) + v660 * math.cos(v665) + v670;
        local v672 = v658 + Vector3.new(0, v671, 0);
        u656.CFrame = CFrame.new(v672) * CFrame.Angles(0, u637.CoinTurn, 0) * CFrame.Angles(0, 0, 1.5707963267948966 - v665);
        u637.CoinPos = v672;

        if math_clamp_ret < 1 and (u637.CoinTick or 0) <= p657 then
            u637.CoinTick = p657 + (1 - math_clamp_ret) * 0.2 + 0.035;
            sound(u637, "CoinGrab", math_clamp_ret * 0.1 + 0.12, math_clamp_ret * 0.25 + 1.85);
        end;
    end;

    local u673 = {};

    for i, v in u638.Rings do
        u673[i] = titheChain(u637, Pivot:PointToWorldSpace(v), u638.Links);
    end;

    local function stepChains(p674) -- Line: 2542
        -- upvalues: u637 (ref), Times (copy), Chasm (copy), u673 (copy), u638 (copy), Pivot (copy), stepChain (ref)
        local v675 = u637;
        local Taut = Times.Taut;
        local v676 = Times.Taut + 0.2;
        local Times2 = v675.Times;
        local Rate = v675.Rate;

        if Taut > Times2.Slow then
            if Taut <= Times2.SlowEnd then
                Taut = Times2.Slow + (Taut - Times2.Slow) * Rate;
            else
                Taut = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Taut - Times2.SlowEnd);
            end;
        end;

        local Times3 = v675.Times;
        local Rate2 = v675.Rate;

        if v676 > Times3.Slow then
            if v676 <= Times3.SlowEnd then
                v676 = Times3.Slow + (v676 - Times3.Slow) * Rate2;
            else
                v676 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (v676 - Times3.SlowEnd);
            end;
        end;

        local Times4 = v675.Times;
        local Rate3 = v675.Rate;
        local v677;

        if p674 <= Times4.Slow then
            v677 = p674;
        elseif p674 <= Times4.SlowEnd then
            v677 = Times4.Slow + (p674 - Times4.Slow) * Rate3;
        else
            v677 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p674 - Times4.SlowEnd);
        end;

        local v678 = (v677 - Taut) / math.max(v676 - Taut, 0.05);
        local math_clamp_ret = math.clamp(v678, 0, 1);
        local v679 = u637;
        local Stand = Times.Stand;
        local v680 = Times.Stand + 0.35;
        local Times5 = v679.Times;
        local Rate4 = v679.Rate;

        if Stand > Times5.Slow then
            if Stand <= Times5.SlowEnd then
                Stand = Times5.Slow + (Stand - Times5.Slow) * Rate4;
            else
                Stand = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Stand - Times5.SlowEnd);
            end;
        end;

        local Times6 = v679.Times;
        local Rate5 = v679.Rate;

        if v680 > Times6.Slow then
            if v680 <= Times6.SlowEnd then
                v680 = Times6.Slow + (v680 - Times6.Slow) * Rate5;
            else
                v680 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v680 - Times6.SlowEnd);
            end;
        end;

        local Times7 = v679.Times;
        local Rate6 = v679.Rate;
        local v681;

        if p674 <= Times7.Slow then
            v681 = p674;
        elseif p674 <= Times7.SlowEnd then
            v681 = Times7.Slow + (p674 - Times7.Slow) * Rate6;
        else
            v681 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p674 - Times7.SlowEnd);
        end;

        local v682 = (v681 - Stand) / math.max(v680 - Stand, 0.05);
        local math_clamp_ret2 = math.clamp(v682, 0, 1);
        local v683 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
        local v684 = u637;
        local Taut2 = Times.Taut;
        local v685 = Times.Taut + 0.3;
        local Times8 = v684.Times;
        local Rate7 = v684.Rate;

        if Taut2 > Times8.Slow then
            if Taut2 <= Times8.SlowEnd then
                Taut2 = Times8.Slow + (Taut2 - Times8.Slow) * Rate7;
            else
                Taut2 = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (Taut2 - Times8.SlowEnd);
            end;
        end;

        local Times9 = v684.Times;
        local Rate8 = v684.Rate;

        if v685 > Times9.Slow then
            if v685 <= Times9.SlowEnd then
                v685 = Times9.Slow + (v685 - Times9.Slow) * Rate8;
            else
                v685 = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (v685 - Times9.SlowEnd);
            end;
        end;

        local Times10 = v684.Times;
        local Rate9 = v684.Rate;
        local v686;

        if p674 <= Times10.Slow then
            v686 = p674;
        elseif p674 <= Times10.SlowEnd then
            v686 = Times10.Slow + (p674 - Times10.Slow) * Rate9;
        else
            v686 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p674 - Times10.SlowEnd);
        end;

        local v687 = (v686 - Taut2) / math.max(v685 - Taut2, 0.05);
        local math_clamp_ret3 = math.clamp(v687, 0, 1);
        local v688 = u637;
        local Stand2 = Times.Stand;
        local v689 = Times.Stand + 0.6;
        local Times11 = v688.Times;
        local Rate10 = v688.Rate;

        if Stand2 > Times11.Slow then
            if Stand2 <= Times11.SlowEnd then
                Stand2 = Times11.Slow + (Stand2 - Times11.Slow) * Rate10;
            else
                Stand2 = Times11.Slow + (Times11.SlowEnd - Times11.Slow) * Rate10 + (Stand2 - Times11.SlowEnd);
            end;
        end;

        local Times12 = v688.Times;
        local Rate11 = v688.Rate;

        if v689 > Times12.Slow then
            if v689 <= Times12.SlowEnd then
                v689 = Times12.Slow + (v689 - Times12.Slow) * Rate11;
            else
                v689 = Times12.Slow + (Times12.SlowEnd - Times12.Slow) * Rate11 + (v689 - Times12.SlowEnd);
            end;
        end;

        local Times13 = v688.Times;
        local Rate12 = v688.Rate;
        local v690;

        if p674 <= Times13.Slow then
            v690 = p674;
        elseif p674 <= Times13.SlowEnd then
            v690 = Times13.Slow + (p674 - Times13.Slow) * Rate12;
        else
            v690 = Times13.Slow + (Times13.SlowEnd - Times13.Slow) * Rate12 + (p674 - Times13.SlowEnd);
        end;

        local v691 = (v690 - Stand2) / math.max(v689 - Stand2, 0.05);
        local math_clamp_ret4 = math.clamp(v691, 0, 1);
        local v692 = math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3) * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4));
        local v693 = u637;
        local v694 = Times.Stand + 0.5;
        local v695 = Times.Stand + 1.3;
        local Times14 = v693.Times;
        local Rate13 = v693.Rate;

        if v694 > Times14.Slow then
            if v694 <= Times14.SlowEnd then
                v694 = Times14.Slow + (v694 - Times14.Slow) * Rate13;
            else
                v694 = Times14.Slow + (Times14.SlowEnd - Times14.Slow) * Rate13 + (v694 - Times14.SlowEnd);
            end;
        end;

        local Times15 = v693.Times;
        local Rate14 = v693.Rate;

        if v695 > Times15.Slow then
            if v695 <= Times15.SlowEnd then
                v695 = Times15.Slow + (v695 - Times15.Slow) * Rate14;
            else
                v695 = Times15.Slow + (Times15.SlowEnd - Times15.Slow) * Rate14 + (v695 - Times15.SlowEnd);
            end;
        end;

        local Times16 = v693.Times;
        local Rate15 = v693.Rate;

        if p674 > Times16.Slow then
            if p674 <= Times16.SlowEnd then
                p674 = Times16.Slow + (p674 - Times16.Slow) * Rate15;
            else
                p674 = Times16.Slow + (Times16.SlowEnd - Times16.Slow) * Rate15 + (p674 - Times16.SlowEnd);
            end;
        end;

        local v696 = (p674 - v694) / math.max(v695 - v694, 0.05);
        local math_clamp_ret5 = math.clamp(v696, 0, 1);
        local v697 = math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5);
        local v698 = Chasm and Chasm:FindFirstChild("Chest");

        for i, v in u673 do
            local From = v.From;
            local X = From.X;
            local v699 = From.Y - 0.05;
            local Z = Pivot:PointToWorldSpace((Vector3.new(0, 0, u638.Lip))).Z;
            local Vector3_new_ret = Vector3.new(X, v699, Z);
            local X2 = From.X;
            local Y = Pivot:PointToWorldSpace((Vector3.new(0, u638.Hang, 0))).Y;
            local v700 = { From, Vector3_new_ret, (Vector3.new(X2, Y, Vector3_new_ret.Z - 1)) };
            local v701;

            if v698 and v698:IsA("BasePart") then
                local v702 = v698.Position + v698.CFrame.RightVector * ((i == 1 and -1 or 1) * u638.ChestSide);
                v701 = v702.Y < Vector3_new_ret.Y + 0.6 and { From, Vector3_new_ret, v702 } or { From, v702 };
            else
                v701 = v700;
            end;

            stepChain(v, v700, v701, v683, v692, v697);
        end;
    end;

    local function u725(p703) -- Line: 2565
        -- upvalues: once (ref), u637 (ref), Times (copy), sound (ref), glow (ref), Pivot (copy), u638 (copy), placeCoin (copy), u644 (copy), u656 (ref), burst (ref), u643 (copy), u636 (copy), plain (ref), titheMotes (ref), Color3_fromRGB_ret18 (ref), layout (ref), openCard (ref), Color3_fromRGB_ret14 (ref), TweenService (ref), u641 (copy), closeCard (ref), hideParty (ref), Chasm (copy), tint (ref), slowIn (ref), slowOut (ref), stepSlip (copy), stepChains (copy)
        once(u637, "Drone", Times.Start, function() -- Line: 2566
            -- upvalues: sound (ref), u637 (ref), glow (ref), Pivot (ref), u638 (ref)
            local v704 = sound(u637, "HexMawDrone", 0.6);

            if v704 then
                v704:SetAttribute("Slow", true);
            end;

            sound(u637, "SwindlerCoins", 0.25, 0.75);
            glow(u637, Pivot:PointToWorldSpace(Vector3.new(0, 12.6, -99)), u638.Gold, 1.2, 12, 0.8);
        end);
        once(u637, "Coin1", Times.Coin1, function() -- Line: 2574
            -- upvalues: placeCoin (ref)
            placeCoin(1);
        end);
        once(u637, "Coin2", Times.Coin2, function() -- Line: 2577
            -- upvalues: placeCoin (ref)
            placeCoin(2);
        end);
        once(u637, "Slip", Times.Slip, function() -- Line: 2580
            -- upvalues: u644 (ref), u656 (ref), sound (ref), u637 (ref)
            u656 = table.remove(u644[1]);

            if u656 then
                u656:SetAttribute("From", u656.Position);
            end;

            sound(u637, "CoinGrab", 0.35, 1.6);
        end);
        once(u637, "Floor", Times.Floor, function() -- Line: 2588
            -- upvalues: sound (ref), u637 (ref)
            sound(u637, "CoinSpill", 0.5, 1.3);
            sound(u637, "CoinGrab", 0.55, 1.45);
            local v705 = sound(u637, "HexMawSwell", 0.35, 0.7);

            if v705 then
                v705:SetAttribute("Slow", true);
            end;
        end);
        once(u637, "Settle", Times.Floor + u638.SpinFor, function() -- Line: 2596
            -- upvalues: sound (ref), u637 (ref), burst (ref), u638 (ref), Pivot (ref)
            sound(u637, "CoinGrab", 0.5, 1.5);
            sound(u637, "CoinSpill", 0.2, 1.6);
            burst("Mote", Pivot:PointToWorldSpace(u638.Land) + Vector3.new(0, 0.2, 0), 6, u638.Gold, 0.5);
        end);
        once(u637, "Grab", Times.Grab, function() -- Line: 2601
            -- upvalues: u643 (ref), sound (ref), u637 (ref)
            if u643 then
                u643.Give();
            end;

            sound(u637, "StaffWhoosh", 0.45, 0.85);
        end);
        once(u637, "Yaw", Times.Yaw, function() -- Line: 2607
            -- upvalues: sound (ref), u637 (ref)
            sound(u637, "StaffWhoosh", 0.35, 0.7);
        end);
        once(u637, "Point", Times.Point, function() -- Line: 2610
            -- upvalues: u637 (ref), u636 (ref), plain (ref), titheMotes (ref), Color3_fromRGB_ret18 (ref), layout (ref), openCard (ref), sound (ref), u638 (ref), Pivot (ref), Color3_fromRGB_ret14 (ref), glow (ref), TweenService (ref), burst (ref), u641 (ref)
            local v706 = u637;
            local v707 = u636.KeeperTitle or "The Tithe-Keeper";
            plain(v706.Card);
            titheMotes(v706.Card, Color3_fromRGB_ret18);
            layout(v706.Card, v707);
            v706.CardClosed = nil;
            v706.CardOpen = os.clock();
            openCard(v706.Card, true);
            sound(u637, "HexMawSwell", 0.7);
            sound(u637, "HexMawBraam", 0.6, 1.05);
            local v708 = u637;
            v708.Shake.Power = 0.2;
            v708.Shake.Length = 0.3;
            v708.Shake.Until = os.clock() + 0.3;
            local v709 = Pivot:PointToWorldSpace(u638.PartyRing);
            local _, u710 = glow(u637, v709 + Vector3.new(0, 1, 0), Color3_fromRGB_ret14, 3, 22, 0.15);
            local u711 = 1.2;
            task.delay(0.75, function() -- Line: 1372
                -- upvalues: u710 (copy), TweenService (ref), u711 (copy)
                if u710.Parent then
                    TweenService:Create(u710, TweenInfo.new(u711 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            burst("Mote", v709, 24, Color3_fromRGB_ret14, 1.2);
            local Part = Instance.new("Part");
            Part.Name = "TitheRiteRing";
            Part.Shape = Enum.PartType.Cylinder;
            Part.Size = Vector3.new(0.12, 3, 3);
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret14;
            Part.Transparency = 0.25;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CFrame = CFrame.new(v709) * CFrame.Angles(0, 0, 1.5707963267948966);
            Part.Parent = u641;
            TweenService:Create(Part, TweenInfo.new(1.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = Vector3.new(0.12, 19, 19),
                Transparency = 1
            }):Play();
        end);
        once(u637, "KeeperCardOut", Times.KeeperCardOut, function() -- Line: 2632
            -- upvalues: u637 (ref), closeCard (ref)
            u637.CardClosed = os.clock();
            closeCard(u637.Card, 0.3);
        end);
        once(u637, "Haul", Times.Haul, function() -- Line: 2636
            -- upvalues: hideParty (ref), u637 (ref)
            hideParty(u637);
        end);
        once(u637, "Catch", Times.Catch, function() -- Line: 2639
            -- upvalues: sound (ref), u637 (ref)
            sound(u637, "StaffWhoosh", 0.55, 0.65);
        end);
        once(u637, "Taut", Times.Taut, function() -- Line: 2642
            -- upvalues: sound (ref), u637 (ref), u638 (ref), Pivot (ref), Color3_fromRGB_ret14 (ref), glow (ref), TweenService (ref), burst (ref)
            sound(u637, "HexMawChain2", 0.9, 0.8);
            sound(u637, "FortChainCreak", 0.8, 0.7);
            local v712 = u637;
            v712.Shake.Power = 0.3;
            v712.Shake.Length = 0.9;
            v712.Shake.Until = os.clock() + 0.9;

            for _, v in u638.Rings do
                local _, u713 = glow(u637, Pivot:PointToWorldSpace(v) + Vector3.new(0, 1, 0), Color3_fromRGB_ret14, 2.2, 12, 0.08);
                local u714 = 0.8;
                task.delay(0.38, function() -- Line: 1372
                    -- upvalues: u713 (copy), TweenService (ref), u714 (copy)
                    if u713.Parent then
                        TweenService:Create(u713, TweenInfo.new(u714 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            Brightness = 0
                        }):Play();
                    end;
                end);
                burst("DarkWisp", Pivot:PointToWorldSpace((Vector3.new(v.X, 5, u638.Lip))), 2, nil, 1);
            end;
        end);
        once(u637, "Bite", Times.Bite, function() -- Line: 2651
            -- upvalues: sound (ref), u637 (ref), u638 (ref), burst (ref), Pivot (ref)
            sound(u637, "HexMawChain3", 0.8, 0.75);
            local v715 = u637;
            v715.Shake.Power = 0.45;
            v715.Shake.Length = 0.4;
            v715.Shake.Until = os.clock() + 0.4;

            for _, v in u638.ClawAt do
                burst("BoneChips", Pivot:PointToWorldSpace(v), 12, nil, 1.3);
            end;
        end);
        once(u637, "Over", Times.Over, function() -- Line: 2658
            -- upvalues: sound (ref), u637 (ref), burst (ref), u638 (ref), Pivot (ref)
            sound(u637, "HexLashWhoosh", 0.7, 0.7);
            burst("DarkWisp", Pivot:PointToWorldSpace((Vector3.new(13, 6.5, u638.Lip + 1))), 3, nil, 1.3);
            burst("BoneChips", Pivot:PointToWorldSpace((Vector3.new(13, 6.3, u638.Lip + 1))), 14, nil, 1.6);
        end);
        once(u637, "Stand", Times.Stand, function() -- Line: 2663
            -- upvalues: sound (ref), u637 (ref), u638 (ref), Pivot (ref), Color3_fromRGB_ret14 (ref), glow (ref), TweenService (ref), Chasm (ref), burst (ref)
            sound(u637, "HexChainBreak", 0.8, 0.9);
            local v716 = u637;
            v716.Shake.Power = 0.35;
            v716.Shake.Length = 0.4;
            v716.Shake.Until = os.clock() + 0.4;

            for _, v in u638.Rings do
                local _, u717 = glow(u637, Pivot:PointToWorldSpace(v) + Vector3.new(0, 1, 0), Color3_fromRGB_ret14, 2.6, 14, 0.05);
                local u718 = 0.7;
                task.delay(0.25, function() -- Line: 1372
                    -- upvalues: u717 (copy), TweenService (ref), u718 (copy)
                    if u717.Parent then
                        TweenService:Create(u717, TweenInfo.new(u718 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            Brightness = 0
                        }):Play();
                    end;
                end);
            end;

            local v719 = Chasm and Chasm.PrimaryPart and Chasm.PrimaryPart.Position - Vector3.new(0, 4, 0);

            if v719 then
                burst("DarkWisp", v719, 3, nil, 1.3);
            end;
        end);
        once(u637, "Arrive", Times.Arrive, function() -- Line: 2674
            -- upvalues: u637 (ref), Chasm (ref), burst (ref)
            local v720 = u637;
            v720.Shake.Power = 0.3;
            v720.Shake.Length = 0.35;
            v720.Shake.Until = os.clock() + 0.35;
            local v721 = Chasm and Chasm.PrimaryPart and Chasm.PrimaryPart.Position - Vector3.new(0, 4, 0);

            if v721 then
                burst("BoneChips", v721, 10, nil, 1.4);
            end;
        end);
        once(u637, "Riser", math.max(Times.Slow - 2.96, Times.Start), function() -- Line: 2681
            -- upvalues: sound (ref), u637 (ref)
            sound(u637, "HexMawRiser", 0.7);
        end);
        once(u637, "Roar", Times.Roar, function() -- Line: 2684
            -- upvalues: sound (ref), u637 (ref)
            local v722 = sound(u637, "HexMawRoar", 0.9, 0.85);

            if v722 then
                v722:SetAttribute("Slow", true);
            end;

            local v723 = sound(u637, "HexMawRoarLow", 0.8, 0.8);

            if v723 then
                v723:SetAttribute("Slow", true);
            end;

            local v724 = u637;
            v724.Shake.Power = 0.5;
            v724.Shake.Length = 0.7;
            v724.Shake.Until = os.clock() + 0.7;
        end);
        once(u637, "Slow", Times.Slow, function() -- Line: 2695
            -- upvalues: plain (ref), u637 (ref), tint (ref), u638 (ref), titheMotes (ref), layout (ref), u636 (ref), slowIn (ref)
            plain(u637.Card);
            tint(u637.Card, u638.Amber, u638.Amber);
            titheMotes(u637.Card, u638.Amber);
            layout(u637.Card, u636.ChasmTitle or "Chasmjaw");
            u637.CardClosed = nil;
            slowIn(u637, Color3.fromRGB(246, 226, 200));
        end);
        once(u637, "SlowEnd", Times.SlowEnd, function() -- Line: 2703
            -- upvalues: slowOut (ref), u637 (ref)
            slowOut(u637);
        end);
        once(u637, "CardOut", Times.CardOut, function() -- Line: 2706
            -- upvalues: u637 (ref), closeCard (ref)
            u637.CardClosed = os.clock();
            closeCard(u637.Card);
        end);
        stepSlip(p703);
        stepChains(p703);
    end;

    local function follow(p726, p727) -- Line: 2713
        -- upvalues: u637 (ref)
        if u637.Look then
            p726 = u637.Look:Lerp(p726, p727) or p726;
        end;

        u637.Look = p726;

        return u637.Look;
    end;

    local function headOf(p728, p729) -- Line: 2717
        -- upvalues: Pivot (copy)
        local v730;

        if p728 then
            v730 = p728:FindFirstChild("Head");
        else
            v730 = p728;
        end;

        if not (v730 and v730:IsA("BasePart")) then
            v730 = p728 and p728.PrimaryPart or nil;
        end;

        return v730 and v730.Position or Pivot:PointToWorldSpace(p729);
    end;

    drive(u637, function(p731) -- Line: 2721
        -- upvalues: u725 (copy), Times (copy), u579 (ref), u637 (ref), Pivot (copy), u638 (copy), Keeper (copy), Chasm (copy)
        u725(p731);

        if p731 < Times.Slip + 0.05 then
            local Ledger = u579.Ledger;
            local v732 = u637;
            local Start = Times.Start;
            local Slip = Times.Slip;
            local Times2 = v732.Times;
            local Rate = v732.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v732.Times;
            local Rate2 = v732.Rate;

            if Slip > Times3.Slow then
                if Slip <= Times3.SlowEnd then
                    Slip = Times3.Slow + (Slip - Times3.Slow) * Rate2;
                else
                    Slip = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Slip - Times3.SlowEnd);
                end;
            end;

            local Times4 = v732.Times;
            local Rate3 = v732.Rate;

            if p731 > Times4.Slow then
                if p731 <= Times4.SlowEnd then
                    p731 = Times4.Slow + (p731 - Times4.Slow) * Rate3;
                else
                    p731 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p731 - Times4.SlowEnd);
                end;
            end;

            local v733 = (p731 - Start) / math.max(Slip - Start, 0.05);
            local math_clamp_ret = math.clamp(v733, 0, 1);
            local v734 = Pivot:PointToWorldSpace((Ledger.From:Lerp(Ledger.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret))));
            local v735 = Pivot:PointToWorldSpace(Ledger.Look);

            if u637.Look then
                v735 = u637.Look:Lerp(v735, 1) or v735;
            end;

            u637.Look = v735;

            return v734, u637.Look, Ledger.Fov;
        end;

        if p731 < Times.Turn + 1.15 then
            local Coin = u579.Coin;
            local v736 = u637;
            local Slip = Times.Slip;
            local v737 = Times.Turn + 1.15;
            local Times2 = v736.Times;
            local Rate = v736.Rate;

            if Slip > Times2.Slow then
                if Slip <= Times2.SlowEnd then
                    Slip = Times2.Slow + (Slip - Times2.Slow) * Rate;
                else
                    Slip = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Slip - Times2.SlowEnd);
                end;
            end;

            local Times3 = v736.Times;
            local Rate2 = v736.Rate;

            if v737 > Times3.Slow then
                if v737 <= Times3.SlowEnd then
                    v737 = Times3.Slow + (v737 - Times3.Slow) * Rate2;
                else
                    v737 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (v737 - Times3.SlowEnd);
                end;
            end;

            local Times4 = v736.Times;
            local Rate3 = v736.Rate;
            local v738;

            if p731 <= Times4.Slow then
                v738 = p731;
            elseif p731 <= Times4.SlowEnd then
                v738 = Times4.Slow + (p731 - Times4.Slow) * Rate3;
            else
                v738 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p731 - Times4.SlowEnd);
            end;

            local v739 = (v738 - Slip) / math.max(v737 - Slip, 0.05);
            local math_clamp_ret = math.clamp(v739, 0, 1);
            local v740 = u637.CoinPos or Pivot:PointToWorldSpace(u638.Land);
            local v741 = Keeper;
            local v742;

            if v741 then
                v742 = v741:FindFirstChild("Head");
            else
                v742 = v741;
            end;

            if not (v742 and v742:IsA("BasePart")) then
                v742 = v741 and v741.PrimaryPart or nil;
            end;

            local v743 = v742 and v742.Position or Pivot:PointToWorldSpace(Vector3.new(0, 13, -95));
            local v744 = u637;
            local v745 = Times.Turn + 0.65;
            local v746 = Times.Turn + 1.15;
            local Times5 = v744.Times;
            local Rate4 = v744.Rate;

            if v745 > Times5.Slow then
                if v745 <= Times5.SlowEnd then
                    v745 = Times5.Slow + (v745 - Times5.Slow) * Rate4;
                else
                    v745 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (v745 - Times5.SlowEnd);
                end;
            end;

            local Times6 = v744.Times;
            local Rate5 = v744.Rate;

            if v746 > Times6.Slow then
                if v746 <= Times6.SlowEnd then
                    v746 = Times6.Slow + (v746 - Times6.Slow) * Rate5;
                else
                    v746 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v746 - Times6.SlowEnd);
                end;
            end;

            local Times7 = v744.Times;
            local Rate6 = v744.Rate;

            if p731 > Times7.Slow then
                if p731 <= Times7.SlowEnd then
                    p731 = Times7.Slow + (p731 - Times7.Slow) * Rate6;
                else
                    p731 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p731 - Times7.SlowEnd);
                end;
            end;

            local v747 = (p731 - v745) / math.max(v746 - v745, 0.05);
            local math_clamp_ret2 = math.clamp(v747, 0, 1);
            local v748 = v740:Lerp(v743, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));

            if not u637.CoinCut then
                u637.CoinCut = true;
                u637.Look = v748;
            end;

            local v749 = Pivot:PointToWorldSpace((Coin.From:Lerp(Coin.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret))));

            if u637.Look then
                v748 = u637.Look:Lerp(v748, 0.35) or v748;
            end;

            u637.Look = v748;

            return v749, u637.Look, Coin.Fov;
        end;

        if p731 < Times.Haul then
            local Face = u579.Face;
            local v750 = u637;
            local v751 = Times.Turn + 1.15;
            local Haul = Times.Haul;
            local Times2 = v750.Times;
            local Rate = v750.Rate;

            if v751 > Times2.Slow then
                if v751 <= Times2.SlowEnd then
                    v751 = Times2.Slow + (v751 - Times2.Slow) * Rate;
                else
                    v751 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (v751 - Times2.SlowEnd);
                end;
            end;

            local Times3 = v750.Times;
            local Rate2 = v750.Rate;

            if Haul > Times3.Slow then
                if Haul <= Times3.SlowEnd then
                    Haul = Times3.Slow + (Haul - Times3.Slow) * Rate2;
                else
                    Haul = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Haul - Times3.SlowEnd);
                end;
            end;

            local Times4 = v750.Times;
            local Rate3 = v750.Rate;
            local v752;

            if p731 <= Times4.Slow then
                v752 = p731;
            elseif p731 <= Times4.SlowEnd then
                v752 = Times4.Slow + (p731 - Times4.Slow) * Rate3;
            else
                v752 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p731 - Times4.SlowEnd);
            end;

            local v753 = (v752 - v751) / math.max(Haul - v751, 0.05);
            local math_clamp_ret = math.clamp(v753, 0, 1);
            local v754 = u637;
            local Point = Times.Point;
            local v755 = Times.Point + 0.25;
            local Times5 = v754.Times;
            local Rate4 = v754.Rate;

            if Point > Times5.Slow then
                if Point <= Times5.SlowEnd then
                    Point = Times5.Slow + (Point - Times5.Slow) * Rate4;
                else
                    Point = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Point - Times5.SlowEnd);
                end;
            end;

            local Times6 = v754.Times;
            local Rate5 = v754.Rate;

            if v755 > Times6.Slow then
                if v755 <= Times6.SlowEnd then
                    v755 = Times6.Slow + (v755 - Times6.Slow) * Rate5;
                else
                    v755 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v755 - Times6.SlowEnd);
                end;
            end;

            local Times7 = v754.Times;
            local Rate6 = v754.Rate;
            local v756;

            if p731 <= Times7.Slow then
                v756 = p731;
            elseif p731 <= Times7.SlowEnd then
                v756 = Times7.Slow + (p731 - Times7.Slow) * Rate6;
            else
                v756 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p731 - Times7.SlowEnd);
            end;

            local v757 = (v756 - Point) / math.max(v755 - Point, 0.05);
            local math_clamp_ret2 = math.clamp(v757, 0, 1);
            local v758 = u637;
            local v759 = Times.KeeperCardOut - 0.3;
            local KeeperCardOut = Times.KeeperCardOut;
            local Times8 = v758.Times;
            local Rate7 = v758.Rate;

            if v759 > Times8.Slow then
                if v759 <= Times8.SlowEnd then
                    v759 = Times8.Slow + (v759 - Times8.Slow) * Rate7;
                else
                    v759 = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (v759 - Times8.SlowEnd);
                end;
            end;

            local Times9 = v758.Times;
            local Rate8 = v758.Rate;

            if KeeperCardOut > Times9.Slow then
                if KeeperCardOut <= Times9.SlowEnd then
                    KeeperCardOut = Times9.Slow + (KeeperCardOut - Times9.Slow) * Rate8;
                else
                    KeeperCardOut = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (KeeperCardOut - Times9.SlowEnd);
                end;
            end;

            local Times10 = v758.Times;
            local Rate9 = v758.Rate;

            if p731 > Times10.Slow then
                if p731 <= Times10.SlowEnd then
                    p731 = Times10.Slow + (p731 - Times10.Slow) * Rate9;
                else
                    p731 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p731 - Times10.SlowEnd);
                end;
            end;

            local v760 = (p731 - v759) / math.max(KeeperCardOut - v759, 0.05);
            local math_clamp_ret3 = math.clamp(v760, 0, 1);
            local v761 = Pivot:PointToWorldSpace((Face.From:Lerp(Face.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret))));
            local v762 = Keeper;
            local v763;

            if v762 then
                v763 = v762:FindFirstChild("Head");
            else
                v763 = v762;
            end;

            if not (v763 and v763:IsA("BasePart")) then
                v763 = v762 and v762.PrimaryPart or nil;
            end;

            local v764 = v763 and v763.Position or Pivot:PointToWorldSpace(Vector3.new(0, 13, -95));

            if u637.Look then
                v764 = u637.Look:Lerp(v764, 0.24) or v764;
            end;

            u637.Look = v764;

            return v761, u637.Look, Face.Fov - 5 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
        end;

        if p731 < Times.Chasm then
            local Wrench = u579.Wrench;
            local v765 = u637;
            local Haul = Times.Haul;
            local Chasm2 = Times.Chasm;
            local Times2 = v765.Times;
            local Rate = v765.Rate;

            if Haul > Times2.Slow then
                if Haul <= Times2.SlowEnd then
                    Haul = Times2.Slow + (Haul - Times2.Slow) * Rate;
                else
                    Haul = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Haul - Times2.SlowEnd);
                end;
            end;

            local Times3 = v765.Times;
            local Rate2 = v765.Rate;

            if Chasm2 > Times3.Slow then
                if Chasm2 <= Times3.SlowEnd then
                    Chasm2 = Times3.Slow + (Chasm2 - Times3.Slow) * Rate2;
                else
                    Chasm2 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Chasm2 - Times3.SlowEnd);
                end;
            end;

            local Times4 = v765.Times;
            local Rate3 = v765.Rate;

            if p731 > Times4.Slow then
                if p731 <= Times4.SlowEnd then
                    p731 = Times4.Slow + (p731 - Times4.Slow) * Rate3;
                else
                    p731 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p731 - Times4.SlowEnd);
                end;
            end;

            local v766 = (p731 - Haul) / math.max(Chasm2 - Haul, 0.05);
            local math_clamp_ret = math.clamp(v766, 0, 1);
            local v767 = Pivot:PointToWorldSpace((Wrench.From:Lerp(Wrench.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret))));
            local v768 = Keeper;
            local v769;

            if v768 then
                v769 = v768:FindFirstChild("Head");
            else
                v769 = v768;
            end;

            if not (v769 and v769:IsA("BasePart")) then
                v769 = v768 and v768.PrimaryPart or nil;
            end;

            local v770 = (v769 and v769.Position or Pivot:PointToWorldSpace(Vector3.new(0, 13, -95))) - Vector3.new(0, 0.8, 0);

            if u637.Look then
                v770 = u637.Look:Lerp(v770, 0.24) or v770;
            end;

            u637.Look = v770;

            return v767, u637.Look, Wrench.Fov;
        end;

        if p731 < Times.Crawl + 0.1 then
            local Rise = u579.Rise;
            local v771 = u637;
            local Chasm2 = Times.Chasm;
            local Crawl = Times.Crawl;
            local Times2 = v771.Times;
            local Rate = v771.Rate;

            if Chasm2 > Times2.Slow then
                if Chasm2 <= Times2.SlowEnd then
                    Chasm2 = Times2.Slow + (Chasm2 - Times2.Slow) * Rate;
                else
                    Chasm2 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Chasm2 - Times2.SlowEnd);
                end;
            end;

            local Times3 = v771.Times;
            local Rate2 = v771.Rate;

            if Crawl > Times3.Slow then
                if Crawl <= Times3.SlowEnd then
                    Crawl = Times3.Slow + (Crawl - Times3.Slow) * Rate2;
                else
                    Crawl = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Crawl - Times3.SlowEnd);
                end;
            end;

            local Times4 = v771.Times;
            local Rate3 = v771.Rate;
            local v772;

            if p731 <= Times4.Slow then
                v772 = p731;
            elseif p731 <= Times4.SlowEnd then
                v772 = Times4.Slow + (p731 - Times4.Slow) * Rate3;
            else
                v772 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p731 - Times4.SlowEnd);
            end;

            local v773 = (v772 - Chasm2) / math.max(Crawl - Chasm2, 0.05);
            local math_clamp_ret = math.clamp(v773, 0, 1);
            local v774 = Pivot:PointToWorldSpace(Rise.Look);

            if Times.Bite - 0.2 < p731 then
                local v775 = Chasm;
                local Look = Rise.Look;
                local v776;

                if v775 then
                    v776 = v775:FindFirstChild("Head");
                else
                    v776 = v775;
                end;

                if not (v776 and v776:IsA("BasePart")) then
                    v776 = v775 and v775.PrimaryPart or nil;
                end;

                local v777 = v776 and v776.Position or Pivot:PointToWorldSpace(Look);
                local v778 = u637;
                local v779 = Times.Bite - 0.2;
                local Over = Times.Over;
                local Times5 = v778.Times;
                local Rate4 = v778.Rate;

                if v779 > Times5.Slow then
                    if v779 <= Times5.SlowEnd then
                        v779 = Times5.Slow + (v779 - Times5.Slow) * Rate4;
                    else
                        v779 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (v779 - Times5.SlowEnd);
                    end;
                end;

                local Times6 = v778.Times;
                local Rate5 = v778.Rate;

                if Over > Times6.Slow then
                    if Over <= Times6.SlowEnd then
                        Over = Times6.Slow + (Over - Times6.Slow) * Rate5;
                    else
                        Over = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (Over - Times6.SlowEnd);
                    end;
                end;

                local Times7 = v778.Times;
                local Rate6 = v778.Rate;

                if p731 > Times7.Slow then
                    if p731 <= Times7.SlowEnd then
                        p731 = Times7.Slow + (p731 - Times7.Slow) * Rate6;
                    else
                        p731 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p731 - Times7.SlowEnd);
                    end;
                end;

                local v780 = (p731 - v779) / math.max(Over - v779, 0.05);
                local math_clamp_ret2 = math.clamp(v780, 0, 1);
                v774 = v774:Lerp(v777, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            end;

            local Y = Pivot:PointToWorldSpace((Vector3.new(0, Rise.Ceiling, 0))).Y;

            if Y < v774.Y then
                v774 = Vector3.new(v774.X, Y, v774.Z);
            end;

            if not u637.RiseCut then
                u637.RiseCut = true;
                u637.Look = v774;
            end;

            local v781 = Pivot:PointToWorldSpace((Rise.From:Lerp(Rise.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret))));

            if u637.Look then
                v774 = u637.Look:Lerp(v774, 0.12) or v774;
            end;

            u637.Look = v774;

            return v781, u637.Look, Rise.Fov;
        end;

        if p731 < Times.Roar then
            local Crawl = u579.Crawl;
            local v782 = u637;
            local Crawl2 = Times.Crawl;
            local Roar = Times.Roar;
            local Times2 = v782.Times;
            local Rate = v782.Rate;

            if Crawl2 > Times2.Slow then
                if Crawl2 <= Times2.SlowEnd then
                    Crawl2 = Times2.Slow + (Crawl2 - Times2.Slow) * Rate;
                else
                    Crawl2 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Crawl2 - Times2.SlowEnd);
                end;
            end;

            local Times3 = v782.Times;
            local Rate2 = v782.Rate;

            if Roar > Times3.Slow then
                if Roar <= Times3.SlowEnd then
                    Roar = Times3.Slow + (Roar - Times3.Slow) * Rate2;
                else
                    Roar = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Roar - Times3.SlowEnd);
                end;
            end;

            local Times4 = v782.Times;
            local Rate3 = v782.Rate;

            if p731 > Times4.Slow then
                if p731 <= Times4.SlowEnd then
                    p731 = Times4.Slow + (p731 - Times4.Slow) * Rate3;
                else
                    p731 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p731 - Times4.SlowEnd);
                end;
            end;

            local v783 = (p731 - Crawl2) / math.max(Roar - Crawl2, 0.05);
            local math_clamp_ret = math.clamp(v783, 0, 1);
            local v784 = Chasm;
            local v785;

            if v784 then
                v785 = v784:FindFirstChild("Head");
            else
                v785 = v784;
            end;

            if not (v785 and v785:IsA("BasePart")) then
                v785 = v784 and v784.PrimaryPart or nil;
            end;

            local v786 = v785 and v785.Position or Pivot:PointToWorldSpace(Vector3.new(-9.5, 13, -86));

            if not u637.CrawlCut then
                u637.CrawlCut = true;
                u637.Look = v786;
            end;

            local v787 = Pivot:PointToWorldSpace((Crawl.From:Lerp(Crawl.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret))));

            if u637.Look then
                v786 = u637.Look:Lerp(v786, 0.18) or v786;
            end;

            u637.Look = v786;

            return v787, u637.Look, Crawl.Fov;
        end;

        local Stare = u579.Stare;
        local v788 = u637;
        local Roar = Times.Roar;
        local End = Times.End;
        local Times2 = v788.Times;
        local Rate = v788.Rate;

        if Roar > Times2.Slow then
            if Roar <= Times2.SlowEnd then
                Roar = Times2.Slow + (Roar - Times2.Slow) * Rate;
            else
                Roar = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Roar - Times2.SlowEnd);
            end;
        end;

        local Times3 = v788.Times;
        local Rate2 = v788.Rate;

        if End > Times3.Slow then
            if End <= Times3.SlowEnd then
                End = Times3.Slow + (End - Times3.Slow) * Rate2;
            else
                End = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End - Times3.SlowEnd);
            end;
        end;

        local Times4 = v788.Times;
        local Rate3 = v788.Rate;
        local v789;

        if p731 <= Times4.Slow then
            v789 = p731;
        elseif p731 <= Times4.SlowEnd then
            v789 = Times4.Slow + (p731 - Times4.Slow) * Rate3;
        else
            v789 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p731 - Times4.SlowEnd);
        end;

        local v790 = (v789 - Roar) / math.max(End - Roar, 0.05);
        local math_clamp_ret = math.clamp(v790, 0, 1);
        local v791 = Chasm;
        local v792;

        if v791 then
            v792 = v791:FindFirstChild("Head");
        else
            v792 = v791;
        end;

        if not (v792 and v792:IsA("BasePart")) then
            v792 = v791 and v791.PrimaryPart or nil;
        end;

        local v793 = (v792 and v792.Position or Pivot:PointToWorldSpace(Vector3.new(-9.5, 14, -86))) + Vector3.new(0, 1, 0);

        if not u637.StareCut then
            u637.StareCut = true;
            u637.Look = v793;
        end;

        local v794 = u637;
        local Slow = Times.Slow;
        local v795 = Times.Slow + 0.25;
        local Times5 = v794.Times;
        local Rate4 = v794.Rate;

        if Slow > Times5.Slow then
            if Slow <= Times5.SlowEnd then
                Slow = Times5.Slow + (Slow - Times5.Slow) * Rate4;
            else
                Slow = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Slow - Times5.SlowEnd);
            end;
        end;

        local Times6 = v794.Times;
        local Rate5 = v794.Rate;

        if v795 > Times6.Slow then
            if v795 <= Times6.SlowEnd then
                v795 = Times6.Slow + (v795 - Times6.Slow) * Rate5;
            else
                v795 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v795 - Times6.SlowEnd);
            end;
        end;

        local Times7 = v794.Times;
        local Rate6 = v794.Rate;
        local v796;

        if p731 <= Times7.Slow then
            v796 = p731;
        elseif p731 <= Times7.SlowEnd then
            v796 = Times7.Slow + (p731 - Times7.Slow) * Rate6;
        else
            v796 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p731 - Times7.SlowEnd);
        end;

        local v797 = (v796 - Slow) / math.max(v795 - Slow, 0.05);
        local math_clamp_ret2 = math.clamp(v797, 0, 1);
        local v798 = u637;
        local SlowEnd = Times.SlowEnd;
        local CardOut = Times.CardOut;
        local Times8 = v798.Times;
        local Rate7 = v798.Rate;

        if SlowEnd > Times8.Slow then
            if SlowEnd <= Times8.SlowEnd then
                SlowEnd = Times8.Slow + (SlowEnd - Times8.Slow) * Rate7;
            else
                SlowEnd = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (SlowEnd - Times8.SlowEnd);
            end;
        end;

        local Times9 = v798.Times;
        local Rate8 = v798.Rate;

        if CardOut > Times9.Slow then
            if CardOut <= Times9.SlowEnd then
                CardOut = Times9.Slow + (CardOut - Times9.Slow) * Rate8;
            else
                CardOut = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (CardOut - Times9.SlowEnd);
            end;
        end;

        local Times10 = v798.Times;
        local Rate9 = v798.Rate;

        if p731 > Times10.Slow then
            if p731 <= Times10.SlowEnd then
                p731 = Times10.Slow + (p731 - Times10.Slow) * Rate9;
            else
                p731 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p731 - Times10.SlowEnd);
            end;
        end;

        local v799 = (p731 - SlowEnd) / math.max(CardOut - SlowEnd, 0.05);
        local math_clamp_ret3 = math.clamp(v799, 0, 1);
        local v800 = Pivot:PointToWorldSpace((Stare.From:Lerp(Stare.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret))));

        if u637.Look then
            v793 = u637.Look:Lerp(v793, 0.24) or v793;
        end;

        u637.Look = v793;

        return v800, u637.Look, Stare.Fov + (Stare.SlowFov - Stare.Fov) * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
    end);
end;

local function maskParts(p801) -- Line: 2789
    local v802 = {};

    for _, descendant in p801:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            local Name = descendant.Name;

            if (string.sub(Name, 1, 5) == "BaseH" and true or string.sub(Name, 1, 7) == "AscendH") and (string.find(Name, "Mask") or (string.find(Name, "Gold") or string.find(Name, "Rune"))) then
                table.insert(v802, descendant);
            end;
        end;
    end;

    return v802;
end;

local function robeHeap(p803, p804) -- Line: 2803
    -- upvalues: Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret17 (copy)
    local Model = Instance.new("Model");
    Model.Name = "KeeperRobes";
    local CFrame_lookAt_ret = CFrame.lookAt(p803, p803 + Vector3.new(p804.X, 0, p804.Z));

    for i, v in {
        {
            Vector3.new(0, 0.35, 0),
            Vector3.new(4.2, 0.8, 3.4),
            Color3_fromRGB_ret15,
            Enum.PartType.Ball,
            Enum.Material.Fabric
        },
        {
            Vector3.new(0.5, 0.7, -0.3),
            Vector3.new(2.6, 1.1, 2.2),
            Color3_fromRGB_ret16,
            Enum.PartType.Ball,
            Enum.Material.Fabric
        },
        {
            Vector3.new(-1.1, 0.4, 0.9),
            Vector3.new(2.2, 0.6, 1.6),
            Color3_fromRGB_ret15,
            Enum.PartType.Ball,
            Enum.Material.Fabric
        },
        {
            Vector3.new(0.9, 1.05, 0.2),
            Vector3.new(1.4, 0.35, 1),
            Color3_fromRGB_ret17,
            Enum.PartType.Block,
            Enum.Material.Limestone
        },
        {
            Vector3.new(-0.6, 0.95, -0.6),
            Vector3.new(1.2, 0.3, 0.9),
            Color3_fromRGB_ret17,
            Enum.PartType.Block,
            Enum.Material.Limestone
        }
    } do
        local Part = Instance.new("Part");
        Part.Name = "Robe" .. i;
        Part.Shape = v[4];
        Part.Size = v[2];
        Part.Color = v[3];
        Part.Material = v[5];
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CFrame = CFrame_lookAt_ret * CFrame.new(v[1]) * CFrame.Angles(0, math.rad(i * 37), (math.rad(i % 2 * 6)));
        Part.Parent = Model;
    end;

    Model.Parent = workspace:FindFirstChild("Map") or workspace;

    return Model;
end;

function u9.TitheDeath(p805) -- Line: 2832
    -- upvalues: begin (copy), Color3_fromRGB_ret14 (copy), finish (copy), maskParts (copy), fxFolder (copy), once (copy), sound (copy), burst (copy), glow (copy), TweenService (copy), robeHeap (copy), slowIn (copy), slowOut (copy), drive (copy), GameSpeed (copy)
    if type(p805) ~= "table" or (type(p805.Times) ~= "table" or (not p805.Keeper or typeof(p805.Chasm) ~= "Vector3")) then
        return;
    end;

    local u806 = begin({
        Title = "",
        Id = p805.Id,
        Need = p805.Need,
        Times = p805.Times,
        Rate = p805.Rate
    }, Color3_fromRGB_ret14, Color3_fromRGB_ret14, 4, 10);

    if not u806 then
        return;
    end;

    local Times = u806.Times;
    local Keeper = p805.Keeper;
    local v807;

    if Keeper then
        v807 = Keeper:FindFirstChild("Head");
    else
        v807 = Keeper;
    end;

    if not (v807 and v807:IsA("BasePart")) then
        if Keeper then
            v807 = Keeper.PrimaryPart or nil;
        else
            v807 = nil;
        end;
    end;

    local PrimaryPart = Keeper.PrimaryPart;

    if not (v807 and PrimaryPart) then
        finish(u806);

        return;
    end;

    local LookVector = PrimaryPart.CFrame.LookVector;
    local Position = v807.Position;
    local u808 = PrimaryPart.Position - Vector3.new(0, 3, 0);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = {
        Keeper,
        workspace:FindFirstChild("Players"),
        workspace:FindFirstChild("Allies"),
        workspace:FindFirstChild("Enemies")
    };
    local v809 = workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -14, 0), RaycastParams_new_ret);

    if v809 then
        u808 = v809.Position;
    end;

    local Chasm = p805.Chasm;
    local u810 = typeof(p805.Pivot) == "CFrame" and p805.Pivot or CFrame.new();
    local u811 = {};
    local v812 = {};
    local u813 = {};

    for _, v in maskParts(Keeper) do
        local v814 = v:Clone();
        local v815 = v;

        for _, child in v814:GetChildren() do
            if not (child:IsA("SpecialMesh") or child:IsA("SurfaceAppearance")) then
                child:Destroy();
            end;
        end;

        v814.Anchored = true;
        v814.CanCollide = false;
        v814.CanQuery = false;
        v814.CanTouch = false;
        v814.Parent = fxFolder(u806);
        local v816 = {
            Part = v814,
            Offset = v807.CFrame:ToObjectSpace(v815.CFrame),
            Source = v815
        };
        table.insert(u811, v816);
        v812[v815] = true;
    end;

    for _, descendant in Keeper:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Transparency < 1 and (descendant.LocalTransparencyModifier < 1 and not v812[descendant])) then
            table.insert(u813, descendant);
        end;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(Position + LookVector * 1.6 + Vector3.new(0, 1.2, 0), Position + LookVector * 6);
    local CFrame2 = v807.CFrame;
    local u817 = Position:Lerp(Chasm, 0.5) + Vector3.new(0, 9, 0);
    local u818 = nil;

    local function u825() -- Line: 2887
        -- upvalues: once (ref), u806 (copy), Times (copy), u811 (ref), sound (ref), burst (ref), Position (copy), Color3_fromRGB_ret14 (ref), glow (ref), TweenService (ref), u818 (ref), robeHeap (ref), u808 (ref), LookVector (copy), PrimaryPart (copy), Chasm (copy), slowIn (ref), slowOut (ref)
        once(u806, "Stagger", Times.Start, function() -- Line: 2888
            -- upvalues: u811 (ref), sound (ref), u806 (ref), burst (ref), Position (ref), Color3_fromRGB_ret14 (ref)
            for _, v in u811 do
                v.Source.LocalTransparencyModifier = 1;
            end;

            sound(u806, "KeeperMaskTakes", 0.8, 0.8);
            sound(u806, "HexMawDrone", 0.5);
            burst("Mote", Position, 12, Color3_fromRGB_ret14, 0.9);
        end);
        once(u806, "Tear", Times.Tear, function() -- Line: 2896
            -- upvalues: sound (ref), u806 (ref), burst (ref), Position (ref), Color3_fromRGB_ret14 (ref), glow (ref), TweenService (ref)
            sound(u806, "OssMaskCrack", 1, 0.9);
            sound(u806, "KeeperMawBreath", 0.8, 0.85);
            burst("RuneShards", Position, 10, Color3_fromRGB_ret14, 1);
            burst("DarkWisp", Position, 6, nil, 1.6);
            local _, u819 = glow(u806, Position, Color3_fromRGB_ret14, 3, 18, 0.1);
            local u820 = 0.6;
            task.delay(0.30000000000000004, function() -- Line: 1372
                -- upvalues: u819 (copy), TweenService (ref), u820 (copy)
                if u819.Parent then
                    TweenService:Create(u819, TweenInfo.new(u820 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            local v821 = u806;
            v821.Shake.Power = 0.3;
            v821.Shake.Length = 0.35;
            v821.Shake.Until = os.clock() + 0.35;
        end);
        once(u806, "Fly", Times.Fly, function() -- Line: 2904
            -- upvalues: sound (ref), u806 (ref)
            sound(u806, "HexLashWhoosh", 0.9, 0.8);
        end);
        once(u806, "Collapse", Times.Collapse, function() -- Line: 2907
            -- upvalues: sound (ref), u806 (ref), u818 (ref), robeHeap (ref), u808 (ref), LookVector (ref), burst (ref), PrimaryPart (ref), Color3_fromRGB_ret14 (ref)
            sound(u806, "KeeperSmokeBurst", 0.7, 0.8);
            u818 = robeHeap(u808, LookVector);

            for _, child in u818:GetChildren() do
                child.LocalTransparencyModifier = 1;
            end;

            burst("DarkWisp", PrimaryPart.Position, 5, nil, 1.6);
            burst("Mote", PrimaryPart.Position, 16, Color3_fromRGB_ret14, 1);
        end);
        once(u806, "Burst", Times.Burst, function() -- Line: 2916
            -- upvalues: u811 (ref), sound (ref), u806 (ref), burst (ref), Chasm (ref), Color3_fromRGB_ret14 (ref), glow (ref), TweenService (ref)
            for _, v in u811 do
                v.Part:Destroy();
            end;

            u811 = {};
            sound(u806, "HexChainBreak", 0.9, 0.8);
            sound(u806, "KeeperDebtBreak", 1, 0.85);
            burst("HexBurst", Chasm, 3, Color3_fromRGB_ret14, 2.4);
            burst("RuneShards", Chasm, 24, Color3_fromRGB_ret14, 1.6);
            burst("DarkWisp", Chasm, 14, nil, 3);
            burst("Mote", Chasm, 30, Color3_fromRGB_ret14, 1.4);
            local _, u822 = glow(u806, Chasm, Color3_fromRGB_ret14, 6, 46, 0.05);
            local u823 = 1.4;
            task.delay(0.45, function() -- Line: 1372
                -- upvalues: u822 (copy), TweenService (ref), u823 (copy)
                if u822.Parent then
                    TweenService:Create(u822, TweenInfo.new(u823 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            local v824 = u806;
            v824.Shake.Power = 0.6;
            v824.Shake.Length = 0.6;
            v824.Shake.Until = os.clock() + 0.6;
        end);
        once(u806, "Slow", Times.Slow, function() -- Line: 2930
            -- upvalues: slowIn (ref), u806 (ref)
            slowIn(u806, Color3.fromRGB(226, 214, 246), true);
        end);
        once(u806, "SlowEnd", Times.SlowEnd, function() -- Line: 2933
            -- upvalues: slowOut (ref), u806 (ref)
            slowOut(u806);
        end);
    end;

    drive(u806, function(p826) -- Line: 2937
        -- upvalues: u825 (copy), u806 (copy), Times (copy), u811 (ref), CFrame2 (copy), CFrame_lookAt_ret (copy), u817 (copy), Chasm (copy), GameSpeed (ref), u813 (copy), u818 (ref), Position (copy), LookVector (copy), u808 (ref), u810 (copy)
        u825();
        local v827 = u806;
        local Tear = Times.Tear;
        local Fly = Times.Fly;
        local Times2 = v827.Times;
        local Rate = v827.Rate;

        if Tear > Times2.Slow then
            if Tear <= Times2.SlowEnd then
                Tear = Times2.Slow + (Tear - Times2.Slow) * Rate;
            else
                Tear = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Tear - Times2.SlowEnd);
            end;
        end;

        local Times3 = v827.Times;
        local Rate2 = v827.Rate;

        if Fly > Times3.Slow then
            if Fly <= Times3.SlowEnd then
                Fly = Times3.Slow + (Fly - Times3.Slow) * Rate2;
            else
                Fly = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Fly - Times3.SlowEnd);
            end;
        end;

        local Times4 = v827.Times;
        local Rate3 = v827.Rate;
        local v828;

        if p826 <= Times4.Slow then
            v828 = p826;
        elseif p826 <= Times4.SlowEnd then
            v828 = Times4.Slow + (p826 - Times4.Slow) * Rate3;
        else
            v828 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p826 - Times4.SlowEnd);
        end;

        local v829 = (v828 - Tear) / math.max(Fly - Tear, 0.01);
        local math_clamp_ret = math.clamp(v829, 0, 1);
        local v830 = u806;
        local Fly2 = Times.Fly;
        local Burst = Times.Burst;
        local Times5 = v830.Times;
        local Rate4 = v830.Rate;

        if Fly2 > Times5.Slow then
            if Fly2 <= Times5.SlowEnd then
                Fly2 = Times5.Slow + (Fly2 - Times5.Slow) * Rate4;
            else
                Fly2 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Fly2 - Times5.SlowEnd);
            end;
        end;

        local Times6 = v830.Times;
        local Rate5 = v830.Rate;

        if Burst > Times6.Slow then
            if Burst <= Times6.SlowEnd then
                Burst = Times6.Slow + (Burst - Times6.Slow) * Rate5;
            else
                Burst = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (Burst - Times6.SlowEnd);
            end;
        end;

        local Times7 = v830.Times;
        local Rate6 = v830.Rate;
        local v831;

        if p826 <= Times7.Slow then
            v831 = p826;
        elseif p826 <= Times7.SlowEnd then
            v831 = Times7.Slow + (p826 - Times7.Slow) * Rate6;
        else
            v831 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p826 - Times7.SlowEnd);
        end;

        local v832 = (v831 - Fly2) / math.max(Burst - Fly2, 0.01);
        local math_clamp_ret2 = math.clamp(v832, 0, 1);

        for _, v in u811 do
            local v833 = CFrame2 * v.Offset;
            local v834;

            if p826 < Times.Fly then
                v834 = v833:Lerp(CFrame_lookAt_ret * v.Offset, 1 - (1 - math_clamp_ret) ^ 3);
            else
                local math_clamp_ret3 = math.clamp(math_clamp_ret2, 0, 1);
                local v835 = math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
                v834 = CFrame.new((1 - v835) ^ 2 * CFrame_lookAt_ret.Position + 2 * (1 - v835) * v835 * u817 + v835 ^ 2 * Chasm) * (CFrame_lookAt_ret.Rotation * CFrame.Angles(v835 * 7, v835 * 11, v835 * 3)) * CFrame.new(v.Offset.Position * (1 - 0.4 * v835)) * v.Offset.Rotation;
            end;

            v.Part.CFrame = v834;
        end;

        local v836 = u806;
        local Collapse = Times.Collapse;
        local v837 = Times.Collapse + GameSpeed.Time(0.9);
        local Times8 = v836.Times;
        local Rate7 = v836.Rate;

        if Collapse > Times8.Slow then
            if Collapse <= Times8.SlowEnd then
                Collapse = Times8.Slow + (Collapse - Times8.Slow) * Rate7;
            else
                Collapse = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (Collapse - Times8.SlowEnd);
            end;
        end;

        local Times9 = v836.Times;
        local Rate8 = v836.Rate;

        if v837 > Times9.Slow then
            if v837 <= Times9.SlowEnd then
                v837 = Times9.Slow + (v837 - Times9.Slow) * Rate8;
            else
                v837 = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (v837 - Times9.SlowEnd);
            end;
        end;

        local Times10 = v836.Times;
        local Rate9 = v836.Rate;
        local v838;

        if p826 <= Times10.Slow then
            v838 = p826;
        elseif p826 <= Times10.SlowEnd then
            v838 = Times10.Slow + (p826 - Times10.Slow) * Rate9;
        else
            v838 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p826 - Times10.SlowEnd);
        end;

        local v839 = (v838 - Collapse) / math.max(v837 - Collapse, 0.01);
        local math_clamp_ret3 = math.clamp(v839, 0, 1);

        if Times.Collapse <= p826 then
            for _, v in u813 do
                if v.Parent then
                    v.LocalTransparencyModifier = math.max(v.LocalTransparencyModifier, math_clamp_ret3);
                end;
            end;

            if u818 then
                for _, child in u818:GetChildren() do
                    child.LocalTransparencyModifier = 1 - math_clamp_ret3;
                end;
            end;
        end;

        if p826 < Times.Fly then
            local v840 = u806;
            local Start = Times.Start;
            local Fly3 = Times.Fly;
            local Times11 = v840.Times;
            local Rate10 = v840.Rate;

            if Start > Times11.Slow then
                if Start <= Times11.SlowEnd then
                    Start = Times11.Slow + (Start - Times11.Slow) * Rate10;
                else
                    Start = Times11.Slow + (Times11.SlowEnd - Times11.Slow) * Rate10 + (Start - Times11.SlowEnd);
                end;
            end;

            local Times12 = v840.Times;
            local Rate11 = v840.Rate;

            if Fly3 > Times12.Slow then
                if Fly3 <= Times12.SlowEnd then
                    Fly3 = Times12.Slow + (Fly3 - Times12.Slow) * Rate11;
                else
                    Fly3 = Times12.Slow + (Times12.SlowEnd - Times12.Slow) * Rate11 + (Fly3 - Times12.SlowEnd);
                end;
            end;

            local Times13 = v840.Times;
            local Rate12 = v840.Rate;

            if p826 > Times13.Slow then
                if p826 <= Times13.SlowEnd then
                    p826 = Times13.Slow + (p826 - Times13.Slow) * Rate12;
                else
                    p826 = Times13.Slow + (Times13.SlowEnd - Times13.Slow) * Rate12 + (p826 - Times13.SlowEnd);
                end;
            end;

            local v841 = (p826 - Start) / math.max(Fly3 - Start, 0.05);
            local math_clamp_ret4 = math.clamp(v841, 0, 1);
            local v842 = math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4);

            return Position + LookVector * (9 - 2 * v842) + Vector3.new(0, 1.2 - 0.4 * v842, 0) + LookVector:Cross(Vector3.new(0, 1, 0)) * 2.5, Position:Lerp(CFrame_lookAt_ret.Position, math_clamp_ret * 0.6), 44;
        end;

        local v843 = Position:Lerp(Chasm, 0.5);
        local v844 = u806;
        local Fly3 = Times.Fly;
        local End = Times.End;
        local Times11 = v844.Times;
        local Rate10 = v844.Rate;

        if Fly3 > Times11.Slow then
            if Fly3 <= Times11.SlowEnd then
                Fly3 = Times11.Slow + (Fly3 - Times11.Slow) * Rate10;
            else
                Fly3 = Times11.Slow + (Times11.SlowEnd - Times11.Slow) * Rate10 + (Fly3 - Times11.SlowEnd);
            end;
        end;

        local Times12 = v844.Times;
        local Rate11 = v844.Rate;

        if End > Times12.Slow then
            if End <= Times12.SlowEnd then
                End = Times12.Slow + (End - Times12.Slow) * Rate11;
            else
                End = Times12.Slow + (Times12.SlowEnd - Times12.Slow) * Rate11 + (End - Times12.SlowEnd);
            end;
        end;

        local Times13 = v844.Times;
        local Rate12 = v844.Rate;
        local v845;

        if p826 <= Times13.Slow then
            v845 = p826;
        elseif p826 <= Times13.SlowEnd then
            v845 = Times13.Slow + (p826 - Times13.Slow) * Rate12;
        else
            v845 = Times13.Slow + (Times13.SlowEnd - Times13.Slow) * Rate12 + (p826 - Times13.SlowEnd);
        end;

        local v846 = (v845 - Fly3) / math.max(End - Fly3, 0.05);
        local math_clamp_ret4 = math.clamp(v846, 0, 1);
        local v847 = math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4);
        local v848 = u808 + u810:VectorToWorldSpace((Vector3.new(24 + 2 * v847, 16 - v847, -8 - 4 * v847)));
        local v849 = p826 < Times.Burst and (#u811 > 0 and u811[1].Part.Position or Chasm):Lerp(v843, 0.35);

        if not v849 then
            local v850 = u806;
            local SlowEnd = Times.SlowEnd;
            local End2 = Times.End;
            local Times14 = v850.Times;
            local Rate13 = v850.Rate;

            if SlowEnd > Times14.Slow then
                if SlowEnd <= Times14.SlowEnd then
                    SlowEnd = Times14.Slow + (SlowEnd - Times14.Slow) * Rate13;
                else
                    SlowEnd = Times14.Slow + (Times14.SlowEnd - Times14.Slow) * Rate13 + (SlowEnd - Times14.SlowEnd);
                end;
            end;

            local Times15 = v850.Times;
            local Rate14 = v850.Rate;

            if End2 > Times15.Slow then
                if End2 <= Times15.SlowEnd then
                    End2 = Times15.Slow + (End2 - Times15.Slow) * Rate14;
                else
                    End2 = Times15.Slow + (Times15.SlowEnd - Times15.Slow) * Rate14 + (End2 - Times15.SlowEnd);
                end;
            end;

            local Times16 = v850.Times;
            local Rate15 = v850.Rate;
            local v851;

            if p826 <= Times16.Slow then
                v851 = p826;
            elseif p826 <= Times16.SlowEnd then
                v851 = Times16.Slow + (p826 - Times16.Slow) * Rate15;
            else
                v851 = Times16.Slow + (Times16.SlowEnd - Times16.Slow) * Rate15 + (p826 - Times16.SlowEnd);
            end;

            local v852 = (v851 - SlowEnd) / math.max(End2 - SlowEnd, 0.05);
            local math_clamp_ret5 = math.clamp(v852, 0, 1);
            v849 = Chasm:Lerp(u808, math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5) * 0.5);
        end;

        if u806.Look then
            v849 = u806.Look:Lerp(v849, 0.2) or v849;
        end;

        u806.Look = v849;
        local v853 = u806;
        local Slow = Times.Slow;
        local v854 = Times.Slow + 0.2;
        local Times14 = v853.Times;
        local Rate13 = v853.Rate;

        if Slow > Times14.Slow then
            if Slow <= Times14.SlowEnd then
                Slow = Times14.Slow + (Slow - Times14.Slow) * Rate13;
            else
                Slow = Times14.Slow + (Times14.SlowEnd - Times14.Slow) * Rate13 + (Slow - Times14.SlowEnd);
            end;
        end;

        local Times15 = v853.Times;
        local Rate14 = v853.Rate;

        if v854 > Times15.Slow then
            if v854 <= Times15.SlowEnd then
                v854 = Times15.Slow + (v854 - Times15.Slow) * Rate14;
            else
                v854 = Times15.Slow + (Times15.SlowEnd - Times15.Slow) * Rate14 + (v854 - Times15.SlowEnd);
            end;
        end;

        local Times16 = v853.Times;
        local Rate15 = v853.Rate;
        local v855;

        if p826 <= Times16.Slow then
            v855 = p826;
        elseif p826 <= Times16.SlowEnd then
            v855 = Times16.Slow + (p826 - Times16.Slow) * Rate15;
        else
            v855 = Times16.Slow + (Times16.SlowEnd - Times16.Slow) * Rate15 + (p826 - Times16.SlowEnd);
        end;

        local v856 = (v855 - Slow) / math.max(v854 - Slow, 0.05);
        local math_clamp_ret5 = math.clamp(v856, 0, 1);
        local v857 = u806;
        local SlowEnd = Times.SlowEnd;
        local End2 = Times.End;
        local Times17 = v857.Times;
        local Rate16 = v857.Rate;

        if SlowEnd > Times17.Slow then
            if SlowEnd <= Times17.SlowEnd then
                SlowEnd = Times17.Slow + (SlowEnd - Times17.Slow) * Rate16;
            else
                SlowEnd = Times17.Slow + (Times17.SlowEnd - Times17.Slow) * Rate16 + (SlowEnd - Times17.SlowEnd);
            end;
        end;

        local Times18 = v857.Times;
        local Rate17 = v857.Rate;

        if End2 > Times18.Slow then
            if End2 <= Times18.SlowEnd then
                End2 = Times18.Slow + (End2 - Times18.Slow) * Rate17;
            else
                End2 = Times18.Slow + (Times18.SlowEnd - Times18.Slow) * Rate17 + (End2 - Times18.SlowEnd);
            end;
        end;

        local Times19 = v857.Times;
        local Rate18 = v857.Rate;

        if p826 > Times19.Slow then
            if p826 <= Times19.SlowEnd then
                p826 = Times19.Slow + (p826 - Times19.Slow) * Rate18;
            else
                p826 = Times19.Slow + (Times19.SlowEnd - Times19.Slow) * Rate18 + (p826 - Times19.SlowEnd);
            end;
        end;

        local v858 = (p826 - SlowEnd) / math.max(End2 - SlowEnd, 0.05);
        local math_clamp_ret6 = math.clamp(v858, 0, 1);

        return v848, u806.Look, 50 - 6 * (math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - 2 * math_clamp_ret6)));
    end);
end;

function u9.TitheFallen(p859) -- Line: 2983
    -- upvalues: makeGui (copy), plain (copy), tint (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret18 (copy), layout (copy), placeStuds (copy), Color3_fromRGB_ret6 (copy), spawnMotes (copy), openCard (copy), RunService (copy), stepMotes (copy), sound (copy), TweenService (copy), closeCard (copy)
    local u860 = makeGui("TitheFallen", 60);

    if not u860 then
        return;
    end;

    u860.BarTop.Visible = false;
    u860.BarBottom.Visible = false;
    u860.Skip.Visible = false;
    local v861 = type(p859) == "table" and p859 and p859 or {};
    local FallenCard = u860.FallenCard;
    plain(FallenCard);
    tint(FallenCard, Color3_fromRGB_ret14, Color3_fromRGB_ret18);
    layout(FallenCard, v861.Title or "Debt Unpaid");
    local Eyebrow = FallenCard.Body:FindFirstChild("Eyebrow");

    if Eyebrow then
        Eyebrow.Visible = true;
        Eyebrow.Text = v861.Eyebrow or "The Tithe-Keeper";
        placeStuds(Eyebrow);
        Eyebrow.TextColor3 = Color3_fromRGB_ret14:Lerp(Color3_fromRGB_ret6, 0.35);

        for _, child in Eyebrow:GetChildren() do
            if child:IsA("ImageLabel") then
                child.ImageColor3 = Color3_fromRGB_ret14;
            end;
        end;
    end;

    local u862 = spawnMotes(FallenCard, 12, 10);
    openCard(FallenCard, false);
    local os_clock_ret = os.clock();
    local u863 = nil;
    u863 = RunService.RenderStepped:Connect(function() -- Line: 3012
        -- upvalues: FallenCard (copy), u863 (ref), os_clock_ret (copy), stepMotes (ref), u862 (copy)
        if not FallenCard.Parent then
            u863:Disconnect();

            return;
        end;

        local v864 = os.clock() - os_clock_ret;
        stepMotes(u862, v864, math.clamp(v864 / 0.9, 0, 1) * (1 - math.clamp((v864 - 3.8) / 1.4, 0, 1)));
    end);
    sound(nil, "VictorySting", 1);
    task.delay(0.9, function() -- Line: 3022
        -- upvalues: FallenCard (copy), TweenService (ref)
        local Seal = FallenCard.Body.Seal;
        TweenService:Create(Seal.Iris, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(0.78, 0.05)
        }):Play();
        TweenService:Create(Seal.Halo, TweenInfo.new(0.8), {
            ImageTransparency = 0.92
        }):Play();
    end);
    task.delay(3.8, function() -- Line: 3027
        -- upvalues: closeCard (ref), FallenCard (copy)
        closeCard(FallenCard, 1.4);
    end);
    task.delay(5.499999999999999, function() -- Line: 3030
        -- upvalues: u860 (copy)
        u860:Destroy();
    end);
end;

local Color3_fromRGB_ret19 = Color3.fromRGB(236, 226, 255);

local function takenRing(p865, p866, p867, p868) -- Line: 3039
    -- upvalues: fxFolder (copy)
    local Part = Instance.new("Part");
    Part.Name = "TakenRing";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Size = Vector3.new(p868, 2, 2);
    Part.Material = Enum.Material.Neon;
    Part.Color = p867;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.CFrame = CFrame.new(p866) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part.Parent = fxFolder(p865);

    return Part;
end;

function u9.TitheTaken(u869) -- Line: 3056
    -- upvalues: begin (copy), Color3_fromRGB_ret14 (copy), finish (copy), once (copy), sound (copy), burst (copy), glow (copy), TweenService (copy), takenRing (copy), GameSpeed (copy), Color3_fromRGB_ret19 (copy), fxFolder (copy), plain (copy), titheMotes (copy), Color3_fromRGB_ret18 (copy), layout (copy), openCard (copy), slowIn (copy), slowOut (copy), closeCard (copy), drive (copy)
    if type(u869) ~= "table" or (type(u869.Times) ~= "table" or not u869.Keeper) then
        return;
    end;

    local u870 = begin({
        Title = "",
        Id = u869.Id,
        Need = u869.Need,
        Times = u869.Times,
        Rate = u869.Rate
    }, Color3_fromRGB_ret14, Color3_fromRGB_ret14, 6, 14);

    if not u870 then
        return;
    end;

    local Times = u870.Times;
    local End = Times.End;

    if u869.Chain then
        u870.CutOut = true;
        u870.Chain = true;
        Times.End = Times.End + 2;
    end;

    local Keeper = u869.Keeper;
    local u871;

    if Keeper then
        u871 = Keeper:FindFirstChild("Head");
    else
        u871 = Keeper;
    end;

    if not (u871 and u871:IsA("BasePart")) then
        if Keeper then
            u871 = Keeper.PrimaryPart or nil;
        else
            u871 = nil;
        end;
    end;

    local u872 = Keeper:FindFirstChild("HumanoidRootPart") or Keeper.PrimaryPart;

    if not (u871 and u872) then
        finish(u870);

        return;
    end;

    local CFrame2 = u872.CFrame;
    local Unit = Vector3.new(CFrame2.LookVector.X, 0, CFrame2.LookVector.Z).Unit;
    local u873 = Unit:Cross(Vector3.new(0, 1, 0));
    local u874 = CFrame2.Position - Vector3.new(0, 3, 0);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = {
        Keeper,
        workspace:FindFirstChild("Players"),
        workspace:FindFirstChild("Allies"),
        workspace:FindFirstChild("Enemies")
    };
    local v875 = workspace:Raycast(CFrame2.Position, Vector3.new(0, -14, 0), RaycastParams_new_ret);

    if v875 then
        u874 = v875.Position;
    end;

    local u876 = nil;
    local u877 = {};

    local function u900() -- Line: 3091
        -- upvalues: once (ref), u870 (copy), Times (copy), sound (ref), u871 (copy), u876 (ref), Color3_fromRGB_ret14 (ref), burst (ref), Unit (copy), glow (ref), TweenService (ref), u874 (ref), u877 (copy), takenRing (ref), GameSpeed (ref), Color3_fromRGB_ret19 (ref), u872 (copy), fxFolder (ref), u869 (copy), plain (ref), titheMotes (ref), Color3_fromRGB_ret18 (ref), layout (ref), openCard (ref), slowIn (ref), slowOut (ref), End (copy), closeCard (ref)
        once(u870, "Open", Times.Start, function() -- Line: 3092
            -- upvalues: sound (ref), u870 (ref)
            sound(u870, "CaveRumble", 0.4, 0.8);
            sound(u870, "HexMawDrone", 0.45);
        end);
        once(u870, "Crack", Times.Crack, function() -- Line: 3096
            -- upvalues: u871 (ref), u876 (ref), Color3_fromRGB_ret14 (ref), u870 (ref), sound (ref), burst (ref), Unit (ref), glow (ref), TweenService (ref)
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = u871;
            Attachment.Position = Vector3.new(0, 0, -0.8);
            u876 = Instance.new("PointLight");
            u876.Color = Color3_fromRGB_ret14;
            u876.Range = 7;
            u876.Brightness = 0;
            u876.Parent = Attachment;
            table.insert(u870.Cleanup, function() -- Line: 3105
                -- upvalues: Attachment (copy)
                Attachment:Destroy();
            end);
            sound(u870, "OssMaskCrack", 1, 1.1);
            burst("RuneShards", u871.Position + Unit * 0.8, 6, Color3_fromRGB_ret14, 0.8);
            local _, u878 = glow(u870, u871.Position + Unit * 1.2, Color3_fromRGB_ret14, 2, 10, 0.05);
            local u879 = 0.4;
            task.delay(0.2, function() -- Line: 1372
                -- upvalues: u878 (copy), TweenService (ref), u879 (copy)
                if u878.Parent then
                    TweenService:Create(u878, TweenInfo.new(u879 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            local v880 = u870;
            v880.Shake.Power = 0.2;
            v880.Shake.Length = 0.25;
            v880.Shake.Until = os.clock() + 0.25;
        end);
        once(u870, "Beat2", Times.Beat2, function() -- Line: 3113
            -- upvalues: sound (ref), u870 (ref), burst (ref), u871 (ref), Unit (ref), Color3_fromRGB_ret14 (ref)
            sound(u870, "BluntThud", 0.9, 0.5);
            sound(u870, "OssMaskCrack", 0.8, 0.95);
            burst("RuneShards", u871.Position + Unit * 0.8, 8, Color3_fromRGB_ret14, 0.9);
            local v881 = u870;
            v881.Shake.Power = 0.25;
            v881.Shake.Length = 0.3;
            v881.Shake.Until = os.clock() + 0.3;
        end);
        once(u870, "Split", Times.Split, function() -- Line: 3119
            -- upvalues: sound (ref), u870 (ref), burst (ref), u871 (ref), Unit (ref), Color3_fromRGB_ret14 (ref), glow (ref), TweenService (ref), u874 (ref)
            sound(u870, "OssMaskCrack", 1, 0.8);
            sound(u870, "KeeperMawBreath", 0.9, 0.85);
            sound(u870, "BluntThud", 1, 0.45);
            burst("RuneShards", u871.Position + Unit, 14, Color3_fromRGB_ret14, 1.1);
            local _, u882 = glow(u870, u871.Position + Unit * 1.4, Color3_fromRGB_ret14, 3, 22, 0.05);
            local u883 = 0.6;
            task.delay(0.25, function() -- Line: 1372
                -- upvalues: u882 (copy), TweenService (ref), u883 (copy)
                if u882.Parent then
                    TweenService:Create(u882, TweenInfo.new(u883 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            burst("Mote", u874 + Vector3.new(0, 0.4, 0), 18, Color3_fromRGB_ret14, 1);
            local v884 = u870;
            v884.Shake.Power = 0.35;
            v884.Shake.Length = 0.4;
            v884.Shake.Until = os.clock() + 0.4;
        end);
        once(u870, "Lift", Times.Lift, function() -- Line: 3128
            -- upvalues: sound (ref), u870 (ref)
            sound(u870, "HexLashWhoosh", 0.6, 0.7);
        end);
        once(u870, "Boom", Times.Boom, function() -- Line: 3131
            -- upvalues: u874 (ref), u877 (ref), takenRing (ref), u870 (ref), Color3_fromRGB_ret14 (ref), Times (ref), GameSpeed (ref), Color3_fromRGB_ret19 (ref), u871 (ref), u872 (ref), glow (ref), TweenService (ref), burst (ref), fxFolder (ref), sound (ref), u869 (ref), plain (ref), titheMotes (ref), Color3_fromRGB_ret18 (ref), layout (ref), openCard (ref)
            local v885 = u874 + Vector3.new(0, 0.25, 0);
            local v886 = {
                From = 3,
                To = 74,
                Fade = 0.15,
                Part = takenRing(u870, v885, Color3_fromRGB_ret14, 0.5),
                T0 = Times.Boom,
                T1 = Times.Boom + GameSpeed.Time(0.85)
            };
            table.insert(u877, v886);
            local v887 = {
                From = 2,
                To = 46,
                Fade = 0.05,
                Part = takenRing(u870, v885 + Vector3.new(0, 0.1, 0), Color3_fromRGB_ret19, 0.25),
                T0 = Times.Boom + GameSpeed.Time(0.05),
                T1 = Times.Boom + GameSpeed.Time(0.6)
            };
            table.insert(u877, v887);
            local v888 = {
                From = 2,
                To = 30,
                Fade = 0.3,
                Tilt = true,
                Part = takenRing(u870, u871.Position, Color3_fromRGB_ret14, 0.18),
                T0 = Times.Boom,
                T1 = Times.Boom + GameSpeed.Time(0.5)
            };
            table.insert(u877, v888);
            local _, u889 = glow(u870, u872.Position + Vector3.new(0, 2.5, 0), Color3_fromRGB_ret14, 6, 52, 0.04);
            local u890 = 1.3;
            task.delay(0.38999999999999996, function() -- Line: 1372
                -- upvalues: u889 (copy), TweenService (ref), u890 (copy)
                if u889.Parent then
                    TweenService:Create(u889, TweenInfo.new(u890 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            burst("HexBurst", u872.Position + Vector3.new(0, 1.5, 0), 3, Color3_fromRGB_ret14, 2.2);
            burst("DarkWisp", v885, 4, nil, 1.4);
            burst("RuneShards", v885, 26, Color3_fromRGB_ret14, 1.6);
            burst("BoneChips", v885, 34, TitheDust, 1.7);
            burst("Mote", u872.Position, 30, Color3_fromRGB_ret14, 1.3);

            for i = 1, 18 do
                local Part = Instance.new("Part");
                Part.Shape = Enum.PartType.Cylinder;
                Part.Size = Vector3.new(0.08, 0.42, 0.42);
                Part.Material = Enum.Material.Foil;
                Part.Color = Color3.fromRGB(214, 172, 80);
                Part.CanCollide = true;
                Part.CanQuery = false;
                Part.CanTouch = false;
                local v891 = math.random() * 3.141592653589793 * 2;
                local math_cos_ret = math.cos(v891);
                local math_sin_ret = math.sin(v891);
                local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
                Part.CFrame = CFrame.new(v885 + Vector3_new_ret * (1 + math.random()) + Vector3.new(0, 0.6, 0)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
                Part.Parent = fxFolder(u870);
                local v892 = Vector3_new_ret * (14 + math.random() * 10);
                local v893 = 10 + math.random() * 8;
                Part.AssemblyLinearVelocity = v892 + Vector3.new(0, v893, 0);
                local v894 = math.random() - 0.5;
                local v895 = math.random() - 0.5;
                local v896 = math.random() - 0.5;
                Part.AssemblyAngularVelocity = Vector3.new(v894, v895, v896) * 30;
                task.delay(2.8, function() -- Line: 3157
                    -- upvalues: Part (copy)
                    if Part.Parent then
                        Part:Destroy();
                    end;
                end);
                local _ = i;
            end;

            sound(u870, "HexMawBoom", 1, 0.75);
            sound(u870, "KeeperDebtBreak", 1, 0.8);
            sound(u870, "OreCrumble", 0.9, 0.75);
            sound(u870, "WizAnnihilationBlast", 0.6, 0.7);
            local v897 = u870;
            v897.Shake.Power = 1.3;
            v897.Shake.Length = 1;
            v897.Shake.Until = os.clock() + 1;
            local v898 = u870;
            local v899 = u869.Title or "The Mask Takes Him";
            plain(v898.Card);
            titheMotes(v898.Card, Color3_fromRGB_ret18);
            layout(v898.Card, v899);
            v898.CardClosed = nil;
            v898.CardOpen = os.clock();
            openCard(v898.Card, true);
        end);
        once(u870, "Slow", Times.Slow, function() -- Line: 3170
            -- upvalues: slowIn (ref), u870 (ref)
            slowIn(u870, Color3.fromRGB(226, 214, 246), true);
        end);
        once(u870, "SlowEnd", Times.SlowEnd, function() -- Line: 3173
            -- upvalues: slowOut (ref), u870 (ref)
            slowOut(u870);
        end);

        if u870.Chain then
            once(u870, "CardShut", End - 0.35, function() -- Line: 3177
                -- upvalues: u870 (ref), closeCard (ref)
                if not u870.CardClosed then
                    u870.CardClosed = os.clock();
                    closeCard(u870.Card, 0.35);
                end;
            end);
        end;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    drive(u870, function(p901) -- Line: 3186
        -- upvalues: u900 (copy), u876 (ref), u870 (copy), Times (copy), GameSpeed (ref), u877 (copy), Unit (copy), u871 (copy), u873 (copy), u874 (ref), u872 (copy), workspace_CurrentCamera (copy)
        u900();

        if u876 then
            local v902 = u870;
            local Crack = Times.Crack;
            local Split = Times.Split;
            local Times2 = v902.Times;
            local Rate = v902.Rate;

            if Crack > Times2.Slow then
                if Crack <= Times2.SlowEnd then
                    Crack = Times2.Slow + (Crack - Times2.Slow) * Rate;
                else
                    Crack = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Crack - Times2.SlowEnd);
                end;
            end;

            local Times3 = v902.Times;
            local Rate2 = v902.Rate;

            if Split > Times3.Slow then
                if Split <= Times3.SlowEnd then
                    Split = Times3.Slow + (Split - Times3.Slow) * Rate2;
                else
                    Split = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Split - Times3.SlowEnd);
                end;
            end;

            local Times4 = v902.Times;
            local Rate3 = v902.Rate;
            local v903;

            if p901 <= Times4.Slow then
                v903 = p901;
            elseif p901 <= Times4.SlowEnd then
                v903 = Times4.Slow + (p901 - Times4.Slow) * Rate3;
            else
                v903 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p901 - Times4.SlowEnd);
            end;

            local v904 = (v903 - Crack) / math.max(Split - Crack, 0.01);
            local math_clamp_ret = math.clamp(v904, 0, 1);
            local v905 = p901 < Times.Boom and 0.5 + 3.5 * math_clamp_ret + math.sin(p901 * 23) * 0.4;

            if not v905 then
                local v906 = u870;
                local Boom = Times.Boom;
                local v907 = Times.Boom + GameSpeed.Time(0.6);
                local Times5 = v906.Times;
                local Rate4 = v906.Rate;

                if Boom > Times5.Slow then
                    if Boom <= Times5.SlowEnd then
                        Boom = Times5.Slow + (Boom - Times5.Slow) * Rate4;
                    else
                        Boom = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Boom - Times5.SlowEnd);
                    end;
                end;

                local Times6 = v906.Times;
                local Rate5 = v906.Rate;

                if v907 > Times6.Slow then
                    if v907 <= Times6.SlowEnd then
                        v907 = Times6.Slow + (v907 - Times6.Slow) * Rate5;
                    else
                        v907 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v907 - Times6.SlowEnd);
                    end;
                end;

                local Times7 = v906.Times;
                local Rate6 = v906.Rate;
                local v908;

                if p901 <= Times7.Slow then
                    v908 = p901;
                elseif p901 <= Times7.SlowEnd then
                    v908 = Times7.Slow + (p901 - Times7.Slow) * Rate6;
                else
                    v908 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p901 - Times7.SlowEnd);
                end;

                local v909 = (v908 - Boom) / math.max(v907 - Boom, 0.01);
                local v910 = 4 * (1 - math.clamp(v909, 0, 1));
                v905 = math.max(0, v910);
            end;

            u876.Brightness = v905;
        end;

        for _, v in u877 do
            if v.Part.Parent then
                local v911 = u870;
                local T0 = v.T0;
                local T1 = v.T1;
                local Times2 = v911.Times;
                local Rate = v911.Rate;

                if T0 > Times2.Slow then
                    if T0 <= Times2.SlowEnd then
                        T0 = Times2.Slow + (T0 - Times2.Slow) * Rate;
                    else
                        T0 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (T0 - Times2.SlowEnd);
                    end;
                end;

                local Times3 = v911.Times;
                local Rate2 = v911.Rate;

                if T1 > Times3.Slow then
                    if T1 <= Times3.SlowEnd then
                        T1 = Times3.Slow + (T1 - Times3.Slow) * Rate2;
                    else
                        T1 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (T1 - Times3.SlowEnd);
                    end;
                end;

                local Times4 = v911.Times;
                local Rate3 = v911.Rate;
                local v912;

                if p901 <= Times4.Slow then
                    v912 = p901;
                elseif p901 <= Times4.SlowEnd then
                    v912 = Times4.Slow + (p901 - Times4.Slow) * Rate3;
                else
                    v912 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p901 - Times4.SlowEnd);
                end;

                local v913 = (v912 - T0) / math.max(T1 - T0, 0.01);
                local math_clamp_ret = math.clamp(v913, 0, 1);
                local v914 = v.From + (v.To - v.From) * (1 - (1 - math_clamp_ret) ^ 3);
                v.Part.Size = Vector3.new(v.Part.Size.X, v914, v914);

                if v.Tilt then
                    v.Part.CFrame = CFrame.new(v.Part.Position) * CFrame.lookAt(Vector3.new(0, 0, 0), Unit) * CFrame.Angles(0, 1.5707963267948966, 0);
                end;

                v.Part.Transparency = v.Fade + (1 - v.Fade) * math_clamp_ret ^ 1.4;

                if math_clamp_ret >= 1 then
                    v.Part:Destroy();
                end;
            end;
        end;

        local Position = u871.Position;
        local v915, v916, v917;

        if p901 < Times.Split then
            local v918 = u870;
            local Start = Times.Start;
            local Split = Times.Split;
            local Times2 = v918.Times;
            local Rate = v918.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v918.Times;
            local Rate2 = v918.Rate;

            if Split > Times3.Slow then
                if Split <= Times3.SlowEnd then
                    Split = Times3.Slow + (Split - Times3.Slow) * Rate2;
                else
                    Split = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Split - Times3.SlowEnd);
                end;
            end;

            local Times4 = v918.Times;
            local Rate3 = v918.Rate;
            local v919;

            if p901 <= Times4.Slow then
                v919 = p901;
            elseif p901 <= Times4.SlowEnd then
                v919 = Times4.Slow + (p901 - Times4.Slow) * Rate3;
            else
                v919 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p901 - Times4.SlowEnd);
            end;

            local v920 = (v919 - Start) / math.max(Split - Start, 0.05);
            local math_clamp_ret = math.clamp(v920, 0, 1);
            local math_clamp_ret2 = math.clamp(math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret), 0, 1);
            local v921 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
            local v922 = u870;
            local Beat2 = Times.Beat2;
            local v923 = Times.Beat2 + GameSpeed.Time(0.25);
            local Times5 = v922.Times;
            local Rate4 = v922.Rate;

            if Beat2 > Times5.Slow then
                if Beat2 <= Times5.SlowEnd then
                    Beat2 = Times5.Slow + (Beat2 - Times5.Slow) * Rate4;
                else
                    Beat2 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Beat2 - Times5.SlowEnd);
                end;
            end;

            local Times6 = v922.Times;
            local Rate5 = v922.Rate;

            if v923 > Times6.Slow then
                if v923 <= Times6.SlowEnd then
                    v923 = Times6.Slow + (v923 - Times6.Slow) * Rate5;
                else
                    v923 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v923 - Times6.SlowEnd);
                end;
            end;

            local Times7 = v922.Times;
            local Rate6 = v922.Rate;

            if p901 > Times7.Slow then
                if p901 <= Times7.SlowEnd then
                    p901 = Times7.Slow + (p901 - Times7.Slow) * Rate6;
                else
                    p901 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p901 - Times7.SlowEnd);
                end;
            end;

            local v924 = (p901 - Beat2) / math.max(v923 - Beat2, 0.05);
            local math_clamp_ret3 = math.clamp(v924, 0, 1);
            local v925 = math.sin(math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3) * 3.141592653589793) * 0.35;
            v915 = Position + Unit * (7.5 - 2.9 * v921 - v925) - u873 * 1.3 + Vector3.new(0, 0.35 - 0.15 * v921, 0);
            v916 = Position + Vector3.new(0, -0.1, 0);
            v917 = 40 - 6 * v921;
        else
            local v926 = u870;
            local Split = Times.Split;
            local End2 = Times.End;
            local Times2 = v926.Times;
            local Rate = v926.Rate;

            if Split > Times2.Slow then
                if Split <= Times2.SlowEnd then
                    Split = Times2.Slow + (Split - Times2.Slow) * Rate;
                else
                    Split = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Split - Times2.SlowEnd);
                end;
            end;

            local Times3 = v926.Times;
            local Rate2 = v926.Rate;

            if End2 > Times3.Slow then
                if End2 <= Times3.SlowEnd then
                    End2 = Times3.Slow + (End2 - Times3.Slow) * Rate2;
                else
                    End2 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End2 - Times3.SlowEnd);
                end;
            end;

            local Times4 = v926.Times;
            local Rate3 = v926.Rate;
            local v927;

            if p901 <= Times4.Slow then
                v927 = p901;
            elseif p901 <= Times4.SlowEnd then
                v927 = Times4.Slow + (p901 - Times4.Slow) * Rate3;
            else
                v927 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p901 - Times4.SlowEnd);
            end;

            local v928 = (v927 - Split) / math.max(End2 - Split, 0.05);
            local math_clamp_ret = math.clamp(v928, 0, 1);
            local v929 = u870;
            local Boom = Times.Boom;
            local End3 = Times.End;
            local Times5 = v929.Times;
            local Rate4 = v929.Rate;

            if Boom > Times5.Slow then
                if Boom <= Times5.SlowEnd then
                    Boom = Times5.Slow + (Boom - Times5.Slow) * Rate4;
                else
                    Boom = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Boom - Times5.SlowEnd);
                end;
            end;

            local Times6 = v929.Times;
            local Rate5 = v929.Rate;

            if End3 > Times6.Slow then
                if End3 <= Times6.SlowEnd then
                    End3 = Times6.Slow + (End3 - Times6.Slow) * Rate5;
                else
                    End3 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (End3 - Times6.SlowEnd);
                end;
            end;

            local Times7 = v929.Times;
            local Rate6 = v929.Rate;
            local v930;

            if p901 <= Times7.Slow then
                v930 = p901;
            elseif p901 <= Times7.SlowEnd then
                v930 = Times7.Slow + (p901 - Times7.Slow) * Rate6;
            else
                v930 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p901 - Times7.SlowEnd);
            end;

            local v931 = (v930 - Boom) / math.max(End3 - Boom, 0.05);
            local math_clamp_ret2 = math.clamp(v931, 0, 1);
            local v932 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
            v915 = u874 + Unit * (11 + 4 * v932) - u873 * (3.5 + v932) + Vector3.new(0, 1.6 + 1.4 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)) + 0.8 * v932, 0);
            v916 = Position:Lerp(u872.Position, 0.45) + Vector3.new(0, 0.6, 0);
            local v933 = u870;
            local Boom2 = Times.Boom;
            local v934 = Times.Boom + GameSpeed.Time(0.12);
            local Times8 = v933.Times;
            local Rate7 = v933.Rate;

            if Boom2 > Times8.Slow then
                if Boom2 <= Times8.SlowEnd then
                    Boom2 = Times8.Slow + (Boom2 - Times8.Slow) * Rate7;
                else
                    Boom2 = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (Boom2 - Times8.SlowEnd);
                end;
            end;

            local Times9 = v933.Times;
            local Rate8 = v933.Rate;

            if v934 > Times9.Slow then
                if v934 <= Times9.SlowEnd then
                    v934 = Times9.Slow + (v934 - Times9.Slow) * Rate8;
                else
                    v934 = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (v934 - Times9.SlowEnd);
                end;
            end;

            local Times10 = v933.Times;
            local Rate9 = v933.Rate;
            local v935;

            if p901 <= Times10.Slow then
                v935 = p901;
            elseif p901 <= Times10.SlowEnd then
                v935 = Times10.Slow + (p901 - Times10.Slow) * Rate9;
            else
                v935 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p901 - Times10.SlowEnd);
            end;

            local v936 = (v935 - Boom2) / math.max(v934 - Boom2, 0.05);
            local math_clamp_ret3 = math.clamp(v936, 0, 1);
            local v937 = u870;
            local SlowEnd = Times.SlowEnd;
            local End4 = Times.End;
            local Times11 = v937.Times;
            local Rate10 = v937.Rate;

            if SlowEnd > Times11.Slow then
                if SlowEnd <= Times11.SlowEnd then
                    SlowEnd = Times11.Slow + (SlowEnd - Times11.Slow) * Rate10;
                else
                    SlowEnd = Times11.Slow + (Times11.SlowEnd - Times11.Slow) * Rate10 + (SlowEnd - Times11.SlowEnd);
                end;
            end;

            local Times12 = v937.Times;
            local Rate11 = v937.Rate;

            if End4 > Times12.Slow then
                if End4 <= Times12.SlowEnd then
                    End4 = Times12.Slow + (End4 - Times12.Slow) * Rate11;
                else
                    End4 = Times12.Slow + (Times12.SlowEnd - Times12.Slow) * Rate11 + (End4 - Times12.SlowEnd);
                end;
            end;

            local Times13 = v937.Times;
            local Rate12 = v937.Rate;

            if p901 > Times13.Slow then
                if p901 <= Times13.SlowEnd then
                    p901 = Times13.Slow + (p901 - Times13.Slow) * Rate12;
                else
                    p901 = Times13.Slow + (Times13.SlowEnd - Times13.Slow) * Rate12 + (p901 - Times13.SlowEnd);
                end;
            end;

            local v938 = (p901 - SlowEnd) / math.max(End4 - SlowEnd, 0.05);
            local math_clamp_ret4 = math.clamp(v938, 0, 1);
            v917 = 50 + 7 * (math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3) * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4)));
        end;

        if u870.Look then
            v916 = u870.Look:Lerp(v916, 0.25) or v916;
        end;

        u870.Look = v916;
        workspace_CurrentCamera.Focus = CFrame.new(u870.Look);

        return v915, u870.Look, v917;
    end);
end;

local Color3_fromRGB_ret20 = Color3.fromRGB(232, 150, 84);
local Color3_fromRGB_ret21 = Color3.fromRGB(255, 200, 128);
local Color3_fromRGB_ret22 = Color3.fromRGB(246, 222, 196);
local Color3_fromRGB_ret23 = Color3.fromRGB(150, 122, 92);
local u939 = {
    Fuse = {
        From = Vector3.new(6, 2.8, -109.5),
        To = Vector3.new(5.4, 2.6, -108.8),
        Look = Vector3.new(-1, 2, -104.3),
        Fov = 46
    },
    Wide = {
        From = Vector3.new(-24, 5.2, -116),
        To = Vector3.new(-23, 5.5, -115.6),
        Look = Vector3.new(-8, 4.8, -105),
        Rise = Vector3.new(4, 4.2, 2),
        Fov = 54
    },
    Altar = {
        From = Vector3.new(30, 16, -64),
        To = Vector3.new(27.5, 15, -67),
        Look = Vector3.new(4, 8.5, -97),
        Fov = 56
    }
};
local Color3_fromRGB_ret24 = Color3.fromRGB(255, 170, 80);
local Color3_fromRGB_ret25 = Color3.fromRGB(176, 160, 132);
local Color3_fromRGB_ret26 = Color3.fromRGB(150, 140, 124);
local Color3_fromRGB_ret27 = Color3.fromRGB(214, 172, 80);

local function blastSource(p940, p941) -- Line: 3244
    -- upvalues: FX (copy)
    local Skills = FX:FindFirstChild("Skills");

    if Skills then
        Skills = Skills:FindFirstChild("BlastingCharge");
    end;

    if Skills then
        Skills = Skills:FindFirstChild(p940);
    end;

    if Skills then
        Skills = Skills:FindFirstChild("Blast");
    end;

    if not p941 then
        return Skills;
    end;

    if Skills then
        Skills = Skills:FindFirstChild(p941);
    end;

    return Skills;
end;

local function scaled(p942, p943) -- Line: 3255
    local v944 = {};

    for _, v in p942.Size.Keypoints do
        table.insert(v944, NumberSequenceKeypoint.new(v.Time, v.Value * p943, v.Envelope * p943));
    end;

    p942.Size = NumberSequence.new(v944);
end;

local function blastEmitters(p945, p946, p947) -- Line: 3263
    -- upvalues: FX (copy), Debris (copy), scaled (copy)
    local Skills = FX:FindFirstChild("Skills");

    if Skills then
        Skills = Skills:FindFirstChild("BlastingCharge");
    end;

    if Skills then
        Skills = Skills:FindFirstChild("Boom");
    end;

    if Skills then
        Skills = Skills:FindFirstChild("Blast");
    end;

    if not Skills then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p945;
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, 6);
    local v948 = Skills:Clone();
    v948.Parent = Attachment;

    for _, child in v948:GetChildren() do
        if child:IsA("ParticleEmitter") and child.Name == "Flash" then
            child:Destroy();
        elseif child:IsA("ParticleEmitter") then
            scaled(child, p946);
            local Attribute = child:GetAttribute("EmitCount");

            if Attribute then
                child:Emit((math.ceil(Attribute * p947)));
            elseif child.Rate > 0 then
                child.Enabled = true;
                task.delay(0.45, function() -- Line: 3281
                    -- upvalues: child (copy)
                    child.Enabled = false;
                end);
            end;
        end;
    end;
end;

local function blastSmoke(p949, p950, p951) -- Line: 3289
    -- upvalues: blastSource (copy), scaled (copy), Color3_fromRGB_ret26 (copy), Debris (copy)
    local v952 = blastSource("Boom", "Smoke");

    if not v952 then
        return;
    end;

    local v953 = v952:Clone();
    scaled(v953, p951);
    v953.Color = ColorSequence.new(Color3_fromRGB_ret26);
    local v954 = v953.Lifetime.Max + 1;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p949;
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, v954 or 4);
    v953.Parent = Attachment;
    v953:Emit(p950);
end;

local function blastRocks(p955, p956, p957, p958, p959) -- Line: 3302
    -- upvalues: fxFolder (copy), Color3_fromRGB_ret25 (copy)
    local v960 = fxFolder(p955);

    for i = 1, p957 do
        local Part = Instance.new("Part");
        local v961 = 0.35 + math.random() * 0.8;
        local v962 = v961 * (0.6 + math.random() * 0.5);
        local v963 = v961 * (0.7 + math.random() * 0.5);
        Part.Size = Vector3.new(v961, v962, v963);
        Part.Material = Enum.Material.Limestone;
        Part.Color = Color3_fromRGB_ret25:Lerp(Color3.fromRGB(96, 86, 74), math.random());
        Part.CanCollide = true;
        Part.CanQuery = false;
        Part.CanTouch = false;
        local CFrame_new = CFrame.new;
        local v964 = math.random() - 0.5;
        local v965 = math.random() * 0.6;
        local v966 = math.random() - 0.5;
        Part.CFrame = CFrame_new(p956 + Vector3.new(v964, v965, v966)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
        Part.Parent = v960;
        local v967 = math.random() - 0.5;
        local v968 = math.random() - 0.5;
        Part.AssemblyLinearVelocity = (p958 + Vector3.new(v967, 0, v968) * 2).Unit * ((p959 or 22) + math.random() * 22);
        local v969 = math.random() - 0.5;
        local v970 = math.random() - 0.5;
        local v971 = math.random() - 0.5;
        Part.AssemblyAngularVelocity = Vector3.new(v969, v970, v971) * 20;
        task.delay(3.5, function() -- Line: 3318
            -- upvalues: Part (copy)
            if Part.Parent then
                Part:Destroy();
            end;
        end);
        local _ = i;
    end;
end;

local function blastCoins(p972, p973, p974, p975) -- Line: 3326
    -- upvalues: fxFolder (copy), Color3_fromRGB_ret27 (copy)
    local v976 = fxFolder(p972);

    for i = 1, p974 do
        local Part = Instance.new("Part");
        Part.Shape = Enum.PartType.Cylinder;
        Part.Size = Vector3.new(0.06, 0.32, 0.32);
        Part.Material = Enum.Material.Foil;
        Part.Color = Color3_fromRGB_ret27;
        Part.CanCollide = true;
        Part.CanQuery = false;
        Part.CanTouch = false;
        local CFrame_new = CFrame.new;
        local v977 = math.random() - 0.5;
        local v978 = math.random() * 0.3;
        local v979 = math.random() - 0.5;
        Part.CFrame = CFrame_new(p973 + Vector3.new(v977, v978, v979) * 0.8) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
        Part.Parent = v976;
        local v980 = math.random() - 0.5;
        local v981 = 0.6 + math.random() * 0.8;
        local v982 = math.random() - 0.5;
        Part.AssemblyLinearVelocity = (p975 + Vector3.new(v980, v981, v982) * 1.4).Unit * (6 + math.random() * 7);
        local v983 = math.random() - 0.5;
        local v984 = math.random() - 0.5;
        local v985 = math.random() - 0.5;
        Part.AssemblyAngularVelocity = Vector3.new(v983, v984, v985) * 30;
        task.delay(2.6, function() -- Line: 3342
            -- upvalues: Part (copy)
            if Part.Parent then
                Part:Destroy();
            end;
        end);
        local _ = i;
    end;
end;

local function blastFlame(p986) -- Line: 3350
    -- upvalues: fxFolder (copy), Color3_fromRGB_ret24 (copy), blastSource (copy)
    local Part = Instance.new("Part");
    Part.Name = "MatchFlame";
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Parent = fxFolder(p986);
    local Part2 = Instance.new("Part");
    Part2.Name = "Core";
    Part2.Shape = Enum.PartType.Ball;
    Part2.Size = Vector3.new(0.16, 0.22, 0.16);
    Part2.Material = Enum.Material.Neon;
    Part2.Color = Color3.fromRGB(255, 196, 96);
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Parent = Part;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret24;
    PointLight.Range = 9;
    PointLight.Brightness = 2.4;
    PointLight.Shadows = true;
    PointLight.Parent = Part;
    local v987 = blastSource("Hit", "Embers");

    if v987 then
        local v988 = v987:Clone();
        v988.Rate = 26;
        v988.Speed = NumberRange.new(0.5, 1.5);
        v988.Lifetime = NumberRange.new(0.25, 0.5);
        local v989 = {};

        for _, v in v988.Size.Keypoints do
            table.insert(v989, NumberSequenceKeypoint.new(v.Time, v.Value * 0.35, 0));
        end;

        v988.Size = NumberSequence.new(v989);
        v988.Enabled = true;
        v988.Parent = Part;
    end;

    return Part, PointLight;
end;

local function yawOf(p990) -- Line: 3395
    return math.atan2(-p990.X, -p990.Z);
end;

local function setLocal(p991, p992) -- Line: 3399
    if not p991 then
        return;
    end;

    for _, descendant in p991:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p992;
        end;
    end;
end;

local function slumpAt(p993, p994, p995, p996) -- Line: 3410
    local v997 = p993 * CFrame.new(p995.Hinge);
    local v998 = v997 * CFrame.Angles(math.rad(p995.Pitch * p996), math.rad(p995.Yaw * p996), (math.rad(p995.Roll * p996))) * v997:Inverse() * p994;
    local v999 = p995.Drop * math.min(p996, 1);

    return v998 - Vector3.new(0, v999, 0);
end;

local function splitCurve(p1000) -- Line: 3416
    if p1000 < 0.4 then
        return 1.16 * (1 - (1 - p1000 / 0.4) ^ 3);
    end;

    if p1000 < 0.7 then
        local math_clamp_ret = math.clamp((p1000 - 0.4) / 0.3, 0, 1);

        return 1.16 - 0.22 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
    end;

    local math_clamp_ret = math.clamp((p1000 - 0.7) / 0.3, 0, 1);

    return 0.94 + 0.06 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
end;

function u9.TitheBlast(p1001) -- Line: 3429
    -- upvalues: u10 (ref), finish (copy), begin (copy), Color3_fromRGB_ret24 (copy), GameSpeed (copy), setLocal (copy), once (copy), sound (copy), blastFlame (copy), Debris (copy), blastSource (copy), blastEmitters (copy), blastRocks (copy), blastSmoke (copy), burst (copy), Color3_fromRGB_ret25 (copy), glow (copy), TweenService (copy), Color3_fromRGB_ret14 (copy), slowIn (copy), slowOut (copy), slumpAt (copy), blastCoins (copy), Color3_fromRGB_ret26 (copy), u939 (copy), drive (copy)
    if type(p1001) ~= "table" or (type(p1001.Times) ~= "table" or (typeof(p1001.Pivot) ~= "CFrame" or type(p1001.Path) ~= "table")) then
        return;
    end;

    if u10 and u10.Chain then
        finish(u10);
    end;

    local os_clock_ret = os.clock();

    while u10 and os.clock() - os_clock_ret < 1.5 do
        task.wait();
    end;

    local u1002 = begin({
        Title = "",
        Id = p1001.Id,
        Need = p1001.Need,
        Times = p1001.Times,
        Rate = p1001.Rate
    }, Color3_fromRGB_ret24, Color3_fromRGB_ret24, 4, 10);

    if not u1002 then
        return;
    end;

    u1002.CutOut = true;
    local Times = u1002.Times;
    local Pivot = p1001.Pivot;
    local Hamm = p1001.Hamm;
    local Keg = p1001.Keg;
    local Keeper = p1001.Keeper;
    local Altar = p1001.Altar;
    local Broken = p1001.Broken;
    local u1003 = type(p1001.Rest) == "table" and (p1001.Rest or {}) or {};
    local u1004 = type(p1001.Final) == "table" and (p1001.Final or {}) or {};
    local u1005 = type(p1001.Slump) == "table" and (p1001.Slump or {}) or {};

    local function _(p1006) -- Line: 3455
        -- upvalues: Pivot (copy)
        return Pivot:PointToWorldSpace(p1006);
    end;

    local u1007 = {};

    for i, v in ipairs(p1001.Path) do
        u1007[i] = Pivot:PointToWorldSpace(v);
    end;

    local v1008 = Pivot:PointToWorldSpace(p1001.KegAt or Vector3.new(0.3, 0, -104.05));
    local u1009 = Keg and Keg:GetPivot().Position + Vector3.new(0, 1.15, 0) or v1008 + Vector3.new(0, 2.1, 0);
    local u1010 = u1009 - Vector3.new(0, 1, 0);
    local v1011;

    if Keg then
        v1011 = Keg:FindFirstChild("Rope", true);
    else
        v1011 = Keg;
    end;

    local u1012;

    if v1011 then
        u1012 = v1011.Position + Vector3.new(0, v1011.Size.Y * 0.45, 0) or u1009;
    else
        u1012 = u1009;
    end;

    if v1011 then
        u1009 = v1011.Position - Vector3.new(0, v1011.Size.Y * 0.35, 0) or u1009;
    end;

    local u1013 = Pivot:PointToWorldSpace(p1001.CrackAt or Vector3.new(0, 8.4, -99.2));
    local u1014 = Hamm and Hamm:GetPivot().Position.Y or u1007[1].Y + 3;

    local function frameAt(p1015) -- Line: 3470
        -- upvalues: Times (copy), GameSpeed (ref)
        return Times.Start + GameSpeed.Time(p1015 / 60);
    end;

    local v1016 = type(p1001.Run) == "table" and (p1001.Run or {}) or {};
    local u1017 = v1016.Frame or 126;
    local u1018 = v1016.Accel or 18;
    local u1019 = v1016.Step or 0.2125;
    local u1020 = {};
    local u1021 = {};
    local u1022 = 0;

    for i = 1, #u1007 - 1 do
        local Magnitude = (u1007[i + 1] - u1007[i]).Magnitude;
        u1020[i] = Magnitude;
        local v1023 = u1007[i + 1] - u1007[i];
        u1021[i] = math.atan2(-v1023.X, -v1023.Z);
        u1022 = u1022 + Magnitude;
        local _ = i;
    end;

    local Vector3_new_ret = Vector3.new(v1008.X - u1007[1].X, 0, v1008.Z - u1007[1].Z);
    local math_atan2_ret = math.atan2(-Vector3_new_ret.X, -Vector3_new_ret.Z);

    local function turnTo(p1024, p1025, p1026) -- Line: 3487
        return p1024 + ((p1025 - p1024 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * p1026;
    end;

    local function u1033(p1027) -- Line: 3491
        -- upvalues: u1020 (copy), u1021 (copy), u1007 (copy)
        local v1028 = 0;

        for i, v in ipairs(u1020) do
            if p1027 <= v1028 + v or i == #u1020 then
                local v1029 = p1027 - v1028;
                local math_clamp_ret = math.clamp(v1029 / v, 0, 1);
                local v1030 = u1021[i];

                if i > 1 then
                    local v1031 = u1021[i - 1];
                    local v1032 = u1021[i];
                    local math_clamp_ret2 = math.clamp(v1029 / 2.5, 0, 1);
                    local math_clamp_ret3 = math.clamp(math_clamp_ret2, 0, 1);
                    v1030 = v1031 + ((v1032 - v1031 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3));
                end;

                return u1007[i]:Lerp(u1007[i + 1], math_clamp_ret), v1030;
            end;

            v1028 = v1028 + v;
        end;

        return u1007[#u1007], u1021[#u1021];
    end;

    local function ranAt(p1034) -- Line: 3507
        -- upvalues: u1017 (copy), Times (copy), GameSpeed (ref), u1018 (copy), u1019 (copy)
        local v1035 = (p1034 - (Times.Start + GameSpeed.Time(u1017 / 60))) / GameSpeed.Time(0.016666666666666666);
        local math_max_ret = math.max(0, v1035);

        if math_max_ret < u1018 then
            return u1019 * math_max_ret * math_max_ret / (2 * u1018);
        end;

        return u1019 * (math_max_ret - u1018 / 2);
    end;

    local u1036 = false;

    local function hammFrame(p1037) -- Line: 3515
        -- upvalues: Times (copy), GameSpeed (ref), u1007 (copy), math_atan2_ret (copy), u1017 (copy), u1021 (copy), u1018 (copy), u1019 (copy), u1022 (ref), u1036 (ref), setLocal (ref), Hamm (copy), u1033 (copy), u1014 (copy)
        local v1038, v1039;

        if p1037 < Times.Start + GameSpeed.Time(1.7333333333333334) then
            v1038 = u1007[1];
            v1039 = math_atan2_ret;
        elseif p1037 < Times.Start + GameSpeed.Time(u1017 / 60) then
            local v1040 = (p1037 - (Times.Start + GameSpeed.Time(1.7333333333333334))) / (Times.Start + GameSpeed.Time((u1017 - 2) / 60) - (Times.Start + GameSpeed.Time(1.7333333333333334)));
            local math_clamp_ret = math.clamp(v1040, 0, 1);
            local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
            v1038 = u1007[1];
            local v1041 = math_atan2_ret;
            v1039 = v1041 + ((u1021[1] - v1041 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
        else
            local v1042 = (p1037 - (Times.Start + GameSpeed.Time(u1017 / 60))) / GameSpeed.Time(0.016666666666666666);
            local math_max_ret = math.max(0, v1042);
            local v1043;

            if math_max_ret < u1018 then
                v1043 = u1019 * math_max_ret * math_max_ret / (2 * u1018);
            else
                v1043 = u1019 * (math_max_ret - u1018 / 2);
            end;

            if u1022 <= v1043 and not u1036 then
                u1036 = true;
                setLocal(Hamm, 1);
            end;

            v1038, v1039 = u1033((math.min(v1043, u1022)));
        end;

        return CFrame.new(v1038.X, u1014, v1038.Z) * CFrame.Angles(0, v1039, 0);
    end;

    local function rightHand() -- Line: 3534
        -- upvalues: Hamm (copy)
        local v1044 = Hamm and Hamm:FindFirstChild("Right Arm");

        return v1044 and (v1044.CFrame * CFrame.new(0, -1.05, 0)).Position or nil;
    end;

    setLocal(Broken, 1);
    workspace.CurrentCamera:SetAttribute("NoOcclusion", true);
    local Map = workspace:FindFirstChild("Map");
    local u1045 = {};
    local u1046 = nil;
    local u1047 = nil;
    local u1048 = nil;

    for _, v in Map and Map:GetDescendants() or {} do
        if v:IsA("BasePart") and v.Name == "RiteColumn" then
            v.LocalTransparencyModifier = 1;
            table.insert(u1045, v);
        end;
    end;

    local u1049;

    if Broken then
        u1049 = Broken:FindFirstChild("CoinSpill");
    else
        u1049 = Broken;
    end;

    for i, v in pairs(u1003) do
        local v1050;

        if Broken then
            v1050 = Broken:FindFirstChild(i);
        else
            v1050 = Broken;
        end;

        if v1050 and typeof(v) == "CFrame" then
            v1050:PivotTo(v);
        end;
    end;

    table.insert(u1002.Cleanup, function() -- Line: 3555
        -- upvalues: u1004 (copy), Broken (copy), setLocal (ref), Altar (copy), Keg (copy), u1045 (copy)
        for i, v in pairs(u1004) do
            local v1051 = Broken and Broken:FindFirstChild(i);

            if v1051 and typeof(v) == "CFrame" then
                v1051:PivotTo(v);
            end;
        end;

        setLocal(Broken, 0);
        setLocal(Altar, 1);
        setLocal(Keg, 1);
        workspace.CurrentCamera:SetAttribute("NoOcclusion", nil);

        for _, v in u1045 do
            if v.Parent then
                v.LocalTransparencyModifier = 0;
            end;
        end;
    end);
    local u1052 = false;

    local function u1064() -- Line: 3573
        -- upvalues: once (ref), u1002 (copy), Times (copy), sound (ref), u1048 (ref), u1046 (ref), blastFlame (ref), u1047 (ref), u1012 (copy), Debris (ref), blastSource (ref), Color3_fromRGB_ret24 (ref), GameSpeed (ref), setLocal (ref), Keg (copy), Broken (copy), u1003 (copy), Altar (copy), blastEmitters (ref), u1010 (copy), blastRocks (ref), Pivot (copy), u1013 (copy), blastSmoke (ref), burst (ref), Color3_fromRGB_ret25 (ref), glow (ref), TweenService (ref), Color3_fromRGB_ret14 (ref), slowIn (ref), slowOut (ref)
        once(u1002, "Open", Times.Start, function() -- Line: 3574
            -- upvalues: sound (ref), u1002 (ref)
            sound(u1002, "CaveRumble", 0.25, 1.1);
        end);
        once(u1002, "Strike", Times.Strike, function() -- Line: 3577
            -- upvalues: u1048 (ref), u1046 (ref), blastFlame (ref), u1002 (ref), sound (ref)
            local v1053, v1054 = blastFlame(u1002);
            u1048 = v1053;
            u1046 = v1054;
            sound(u1002, "LanternSputter", 1, 1.25);
        end);
        once(u1002, "Light", Times.Light, function() -- Line: 3581
            -- upvalues: u1047 (ref), u1012 (ref), Debris (ref), blastSource (ref), Color3_fromRGB_ret24 (ref), sound (ref), u1002 (ref)
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = u1012;
            Attachment.Parent = workspace.Terrain;
            Debris:AddItem(Attachment, 8);
            u1047 = Attachment;
            local v1055 = blastSource("Hit", "Embers");

            if v1055 then
                local v1056 = v1055:Clone();
                v1056.Rate = 60;
                v1056.Speed = NumberRange.new(2, 5);
                v1056.Lifetime = NumberRange.new(0.2, 0.45);
                v1056.SpreadAngle = Vector2.new(70, 70);
                local v1057 = {};

                for _, v in v1056.Size.Keypoints do
                    table.insert(v1057, NumberSequenceKeypoint.new(v.Time, v.Value * 0.4, 0));
                end;

                v1056.Size = NumberSequence.new(v1057);
                v1056.Enabled = true;
                v1056.Parent = u1047;
                local v1058 = v1056:Clone();
                v1058.Enabled = false;
                v1058.Speed = NumberRange.new(4, 9);
                v1058.SpreadAngle = Vector2.new(180, 180);
                v1058.Parent = u1047;
                v1058:Emit(28);
            end;

            local PointLight = Instance.new("PointLight");
            PointLight.Color = Color3_fromRGB_ret24;
            PointLight.Range = 8;
            PointLight.Brightness = 3;
            PointLight.Parent = u1047;
            sound(u1002, "MawBrandHiss", 0.9, 1.4);
            sound(u1002, "LanternSputter", 0.8, 0.9);
        end);
        once(u1002, "Drop", Times.Light + GameSpeed.Time(0.35), function() -- Line: 3612
            -- upvalues: u1048 (ref)
            if u1048 then
                u1048:Destroy();
                u1048 = nil;
            end;
        end);
        once(u1002, "Hiss", Times.Turn, function() -- Line: 3618
            -- upvalues: sound (ref), u1002 (ref)
            sound(u1002, "MawBrandHiss", 0.7, 1.6);
        end);
        once(u1002, "Steps", Times.Run, function() -- Line: 3621
            -- upvalues: sound (ref), u1002 (ref)
            sound(u1002, "CaveSteps", 0.8, 1.35);
        end);
        once(u1002, "Steps2", Times.Run + GameSpeed.Time(0.9), function() -- Line: 3624
            -- upvalues: sound (ref), u1002 (ref)
            sound(u1002, "CaveSteps", 0.45, 1.4);
        end);
        once(u1002, "Boom", Times.Boom, function() -- Line: 3627
            -- upvalues: u1047 (ref), setLocal (ref), Keg (ref), Broken (ref), u1003 (ref), Altar (ref), blastEmitters (ref), u1010 (ref), blastRocks (ref), u1002 (ref), Pivot (ref), u1013 (ref), blastSmoke (ref), burst (ref), Color3_fromRGB_ret25 (ref), Color3_fromRGB_ret24 (ref), glow (ref), TweenService (ref), sound (ref)
            if u1047 then
                u1047:Destroy();
                u1047 = nil;
            end;

            setLocal(Keg, 1);
            setLocal(Broken, 1);

            for i in pairs(u1003) do
                local v1059 = Broken and Broken:FindFirstChild(i);
                setLocal(v1059, 0);
            end;

            local v1060 = Broken and Broken:FindFirstChild("BlastScar");
            setLocal(v1060, 0);
            setLocal(Altar, 1);
            blastEmitters(u1010 + Vector3.new(0, 1, 0), 2.1, 1.4);
            blastRocks(u1002, u1010 + Vector3.new(0, 0.5, -0.6), 14, Pivot:VectorToWorldSpace(Vector3.new(0, 1.4, -0.6)));
            blastRocks(u1002, u1013 + Vector3.new(0, 1, 0), 10, Pivot:VectorToWorldSpace(Vector3.new(0, 1.6, 0.4)), 14);
            blastSmoke(u1010 + Vector3.new(0, 2.5, 0), 14, 2.4);
            blastSmoke(u1013, 10, 1.8);
            burst("BoneChips", u1013, 30, Color3_fromRGB_ret25, 1.8);
            burst("BoneChips", u1010, 18, Color3_fromRGB_ret25, 1.6);
            local _, u1061 = glow(u1002, u1010 + Vector3.new(0, 3, 0), Color3_fromRGB_ret24, 4, 38, 0.04);
            local u1062 = 0.9;
            task.delay(0.24000000000000002, function() -- Line: 1372
                -- upvalues: u1061 (copy), TweenService (ref), u1062 (copy)
                if u1061.Parent then
                    TweenService:Create(u1061, TweenInfo.new(u1062 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            sound(u1002, "HexMawBoom", 1, 0.72);
            sound(u1002, "WizAnnihilationBlast", 0.7, 0.8);
            sound(u1002, "OreCrumble", 0.9, 0.8);
            local v1063 = u1002;
            v1063.Shake.Power = 1.1;
            v1063.Shake.Length = 0.9;
            v1063.Shake.Until = os.clock() + 0.9;
        end);
        once(u1002, "Crumble", Times.Boom + GameSpeed.Time(0.3), function() -- Line: 3652
            -- upvalues: sound (ref), u1002 (ref), burst (ref), u1013 (ref), Color3_fromRGB_ret14 (ref)
            sound(u1002, "HexHammerSlam", 0.8, 0.7);
            sound(u1002, "OreCrumble", 0.8, 0.65);
            burst("Mote", u1013, 16, Color3_fromRGB_ret14, 1);
        end);
        once(u1002, "Slow", Times.Slow, function() -- Line: 3657
            -- upvalues: slowIn (ref), u1002 (ref)
            slowIn(u1002, Color3.fromRGB(255, 196, 150), true);
        end);
        once(u1002, "SlowEnd", Times.SlowEnd, function() -- Line: 3660
            -- upvalues: slowOut (ref), u1002 (ref)
            slowOut(u1002);
        end);
    end;

    local u1065;

    if Broken then
        u1065 = Broken:FindFirstChild("Bowl");
    else
        u1065 = Broken;
    end;

    local Bowl = u1003.Bowl;
    local Bowl2 = u1004.Bowl;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    local function shotAt(p1066) -- Line: 3668
        -- upvalues: Times (copy), setLocal (ref), Broken (copy), Altar (copy), Keg (copy), u1064 (copy), Hamm (copy), hammFrame (copy), u1047 (ref), u1012 (copy), u1009 (copy), u1048 (ref), u1046 (ref), u1002 (copy), GameSpeed (ref), u1005 (copy), u1003 (copy), slumpAt (ref), Pivot (copy), u1065 (copy), Bowl (copy), Bowl2 (copy), u1052 (ref), u1049 (copy), blastCoins (ref), burst (ref), Color3_fromRGB_ret26 (ref), sound (ref), u939 (ref), Keeper (copy)
        if p1066 < Times.Boom then
            setLocal(Broken, 1);
        else
            setLocal(Altar, 1);
            setLocal(Keg, 1);
        end;

        u1064();

        if Hamm and Hamm.Parent then
            Hamm:PivotTo((hammFrame(p1066)));
        end;

        if u1047 and u1047.Parent then
            local v1067 = (p1066 - Times.Light) / math.max(Times.Boom - Times.Light, 0.01);
            u1047.WorldPosition = u1012:Lerp(u1009, (math.clamp(v1067, 0, 1)));
        end;

        if u1048 then
            local v1068 = Hamm and Hamm:FindFirstChild("Right Arm");
            local v1069 = v1068 and (v1068.CFrame * CFrame.new(0, -1.05, 0)).Position or nil;

            if v1069 then
                u1048.CFrame = CFrame.new(v1069);
                local Core = u1048:FindFirstChild("Core");

                if Core then
                    Core.CFrame = CFrame.new(v1069 + Vector3.new(0, 0.12, 0)) * CFrame.Angles(0, 0, math.sin(p1066 * 31) * 0.15);
                    local v1070 = math.sin(p1066 * 41) * 0.04 + 0.2;
                    Core.Size = Vector3.new(0.16, v1070, 0.16);
                end;

                if u1046 then
                    u1046.Brightness = math.sin(p1066 * 37) * 0.5 + 2 + math.sin(p1066 * 23) * 0.3;
                end;
            end;
        end;

        if Times.Boom <= p1066 and Broken then
            local v1071 = u1002;
            local Boom = Times.Boom;
            local v1072 = Times.Boom + GameSpeed.Time(0.75);
            local Times2 = v1071.Times;
            local Rate = v1071.Rate;

            if Boom > Times2.Slow then
                if Boom <= Times2.SlowEnd then
                    Boom = Times2.Slow + (Boom - Times2.Slow) * Rate;
                else
                    Boom = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Boom - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1071.Times;
            local Rate2 = v1071.Rate;

            if v1072 > Times3.Slow then
                if v1072 <= Times3.SlowEnd then
                    v1072 = Times3.Slow + (v1072 - Times3.Slow) * Rate2;
                else
                    v1072 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (v1072 - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1071.Times;
            local Rate3 = v1071.Rate;
            local v1073;

            if p1066 <= Times4.Slow then
                v1073 = p1066;
            elseif p1066 <= Times4.SlowEnd then
                v1073 = Times4.Slow + (p1066 - Times4.Slow) * Rate3;
            else
                v1073 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1066 - Times4.SlowEnd);
            end;

            local v1074 = (v1073 - Boom) / math.max(v1072 - Boom, 0.01);
            local math_clamp_ret = math.clamp(v1074, 0, 1);
            local v1075;

            if math_clamp_ret < 0.4 then
                v1075 = 1.16 * (1 - (1 - math_clamp_ret / 0.4) ^ 3);
            elseif math_clamp_ret < 0.7 then
                local math_clamp_ret2 = math.clamp((math_clamp_ret - 0.4) / 0.3, 0, 1);
                v1075 = 1.16 - 0.22 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            else
                local math_clamp_ret2 = math.clamp((math_clamp_ret - 0.7) / 0.3, 0, 1);
                v1075 = 0.94 + 0.06 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            end;

            for i, v in pairs(u1005) do
                local v1076 = Broken:FindFirstChild(i);
                local v1077 = u1003[i];

                if v1076 and (typeof(v1077) == "CFrame" and type(v) == "table") then
                    v1076:PivotTo((slumpAt(Pivot, v1077, v, v1075)));
                end;
            end;

            if u1065 and (typeof(Bowl) == "CFrame" and typeof(Bowl2) == "CFrame") then
                local v1078 = u1002;
                local v1079 = Times.Boom + GameSpeed.Time(0.03);
                local v1080 = Times.Boom + GameSpeed.Time(0.85);
                local Times5 = v1078.Times;
                local Rate4 = v1078.Rate;

                if v1079 > Times5.Slow then
                    if v1079 <= Times5.SlowEnd then
                        v1079 = Times5.Slow + (v1079 - Times5.Slow) * Rate4;
                    else
                        v1079 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (v1079 - Times5.SlowEnd);
                    end;
                end;

                local Times6 = v1078.Times;
                local Rate5 = v1078.Rate;

                if v1080 > Times6.Slow then
                    if v1080 <= Times6.SlowEnd then
                        v1080 = Times6.Slow + (v1080 - Times6.Slow) * Rate5;
                    else
                        v1080 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v1080 - Times6.SlowEnd);
                    end;
                end;

                local Times7 = v1078.Times;
                local Rate6 = v1078.Rate;
                local v1081;

                if p1066 <= Times7.Slow then
                    v1081 = p1066;
                elseif p1066 <= Times7.SlowEnd then
                    v1081 = Times7.Slow + (p1066 - Times7.Slow) * Rate6;
                else
                    v1081 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p1066 - Times7.SlowEnd);
                end;

                local v1082 = (v1081 - v1079) / math.max(v1080 - v1079, 0.01);
                local math_clamp_ret2 = math.clamp(v1082, 0, 1);
                local v1083 = Bowl.Position:Lerp(Bowl2.Position, math_clamp_ret2) + Vector3.new(0, 17.6 * math_clamp_ret2 * (1 - math_clamp_ret2), 0);
                local Rotation = Bowl.Rotation;
                local Rotation2 = Bowl2.Rotation;
                local math_clamp_ret3 = math.clamp(math_clamp_ret2, 0, 1);
                local v1084 = Rotation:Lerp(Rotation2, math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)) * CFrame.fromAxisAngle((Vector3.new(0.4, 0.2, 1)).Unit, (1 - math_clamp_ret2) * 9.5);
                u1065:PivotTo(CFrame.new(v1083) * v1084);

                if math_clamp_ret2 >= 1 and not u1052 then
                    u1052 = true;
                    setLocal(u1049, 0);
                    blastCoins(u1002, Bowl2.Position + Bowl2:VectorToWorldSpace(Vector3.new(0, 1, 0)) * 0.9, 16, Bowl2:VectorToWorldSpace(Vector3.new(0, 1, 0)));
                    burst("BoneChips", Bowl2.Position - Vector3.new(0, 1, 0), 10, Color3_fromRGB_ret26, 1);
                    sound(u1002, "CoinSpill", 1, 1);
                    sound(u1002, "BluntThud", 0.7, 0.7);
                    local v1085 = u1002;
                    v1085.Shake.Power = 0.35;
                    v1085.Shake.Length = 0.3;
                    v1085.Shake.Until = os.clock() + 0.3;
                end;
            end;
        end;

        if p1066 < Times.Wide then
            local Fuse = u939.Fuse;
            local v1086 = u1002;
            local Start = Times.Start;
            local Wide = Times.Wide;
            local Times2 = v1086.Times;
            local Rate = v1086.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1086.Times;
            local Rate2 = v1086.Rate;

            if Wide > Times3.Slow then
                if Wide <= Times3.SlowEnd then
                    Wide = Times3.Slow + (Wide - Times3.Slow) * Rate2;
                else
                    Wide = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Wide - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1086.Times;
            local Rate3 = v1086.Rate;

            if p1066 > Times4.Slow then
                if p1066 <= Times4.SlowEnd then
                    p1066 = Times4.Slow + (p1066 - Times4.Slow) * Rate3;
                else
                    p1066 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1066 - Times4.SlowEnd);
                end;
            end;

            local v1087 = (p1066 - Start) / math.max(Wide - Start, 0.05);
            local math_clamp_ret = math.clamp(v1087, 0, 1);
            local v1088 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            local From = Fuse.From;
            local To = Fuse.To;
            local math_clamp_ret2 = math.clamp(v1088, 0, 1);

            return Pivot:PointToWorldSpace((From:Lerp(To, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)))), Pivot:PointToWorldSpace(Fuse.Look), Fuse.Fov - 4 * v1088;
        end;

        if p1066 < Times.Altar then
            local Wide = u939.Wide;
            local v1089 = u1002;
            local Wide2 = Times.Wide;
            local Altar2 = Times.Altar;
            local Times2 = v1089.Times;
            local Rate = v1089.Rate;

            if Wide2 > Times2.Slow then
                if Wide2 <= Times2.SlowEnd then
                    Wide2 = Times2.Slow + (Wide2 - Times2.Slow) * Rate;
                else
                    Wide2 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Wide2 - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1089.Times;
            local Rate2 = v1089.Rate;

            if Altar2 > Times3.Slow then
                if Altar2 <= Times3.SlowEnd then
                    Altar2 = Times3.Slow + (Altar2 - Times3.Slow) * Rate2;
                else
                    Altar2 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Altar2 - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1089.Times;
            local Rate3 = v1089.Rate;
            local v1090;

            if p1066 <= Times4.Slow then
                v1090 = p1066;
            elseif p1066 <= Times4.SlowEnd then
                v1090 = Times4.Slow + (p1066 - Times4.Slow) * Rate3;
            else
                v1090 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1066 - Times4.SlowEnd);
            end;

            local v1091 = (v1090 - Wide2) / math.max(Altar2 - Wide2, 0.05);
            local math_clamp_ret = math.clamp(v1091, 0, 1);
            local v1092;

            if Times.Boom <= p1066 then
                local v1093 = u1002;
                local Boom = Times.Boom;
                local Altar3 = Times.Altar;
                local Times5 = v1093.Times;
                local Rate4 = v1093.Rate;

                if Boom > Times5.Slow then
                    if Boom <= Times5.SlowEnd then
                        Boom = Times5.Slow + (Boom - Times5.Slow) * Rate4;
                    else
                        Boom = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Boom - Times5.SlowEnd);
                    end;
                end;

                local Times6 = v1093.Times;
                local Rate5 = v1093.Rate;

                if Altar3 > Times6.Slow then
                    if Altar3 <= Times6.SlowEnd then
                        Altar3 = Times6.Slow + (Altar3 - Times6.Slow) * Rate5;
                    else
                        Altar3 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (Altar3 - Times6.SlowEnd);
                    end;
                end;

                local Times7 = v1093.Times;
                local Rate6 = v1093.Rate;

                if p1066 > Times7.Slow then
                    if p1066 <= Times7.SlowEnd then
                        p1066 = Times7.Slow + (p1066 - Times7.Slow) * Rate6;
                    else
                        p1066 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p1066 - Times7.SlowEnd);
                    end;
                end;

                local v1094 = (p1066 - Boom) / math.max(Altar3 - Boom, 0.05);
                local math_clamp_ret2 = math.clamp(v1094, 0, 1);
                v1092 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) or 0;
            else
                v1092 = 0;
            end;

            local v1095 = Wide.Look + Wide.Rise * v1092;
            local From = Wide.From;
            local To = Wide.To;
            local math_clamp_ret2 = math.clamp(math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret), 0, 1);

            return Pivot:PointToWorldSpace((From:Lerp(To, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)))), Pivot:PointToWorldSpace(v1095), Wide.Fov + 2 * v1092;
        end;

        local Altar2 = u939.Altar;
        local v1096 = u1002;
        local Altar3 = Times.Altar;
        local End = Times.End;
        local Times2 = v1096.Times;
        local Rate = v1096.Rate;

        if Altar3 > Times2.Slow then
            if Altar3 <= Times2.SlowEnd then
                Altar3 = Times2.Slow + (Altar3 - Times2.Slow) * Rate;
            else
                Altar3 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Altar3 - Times2.SlowEnd);
            end;
        end;

        local Times3 = v1096.Times;
        local Rate2 = v1096.Rate;

        if End > Times3.Slow then
            if End <= Times3.SlowEnd then
                End = Times3.Slow + (End - Times3.Slow) * Rate2;
            else
                End = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End - Times3.SlowEnd);
            end;
        end;

        local Times4 = v1096.Times;
        local Rate3 = v1096.Rate;

        if p1066 > Times4.Slow then
            if p1066 <= Times4.SlowEnd then
                p1066 = Times4.Slow + (p1066 - Times4.Slow) * Rate3;
            else
                p1066 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1066 - Times4.SlowEnd);
            end;
        end;

        local v1097 = (p1066 - Altar3) / math.max(End - Altar3, 0.05);
        local math_clamp_ret = math.clamp(v1097, 0, 1);
        local v1098 = Pivot:PointToWorldSpace(Altar2.Look);
        local v1099 = Keeper;

        if v1099 then
            local v1100 = Keeper;

            if v1100 then
                v1099 = v1100:FindFirstChild("Head");
            else
                v1099 = v1100;
            end;

            if not (v1099 and v1099:IsA("BasePart")) then
                v1099 = v1100 and v1100.PrimaryPart or nil;
            end;
        end;

        if v1099 then
            v1098 = v1098:Lerp(v1099.Position, 0.15);
        end;

        if not u1002.AltarCut then
            u1002.AltarCut = true;
            u1002.Look = v1098;
        end;

        u1002.Look = u1002.Look:Lerp(v1098, 0.12);
        local From = Altar2.From;
        local To = Altar2.To;
        local math_clamp_ret2 = math.clamp(math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret), 0, 1);

        return Pivot:PointToWorldSpace((From:Lerp(To, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)))), u1002.Look, Altar2.Fov;
    end;

    drive(u1002, function(p1101) -- Line: 3754
        -- upvalues: shotAt (copy), workspace_CurrentCamera (copy)
        local v1102, v1103, v1104 = shotAt(p1101);

        if v1103 then
            workspace_CurrentCamera.Focus = CFrame.new(v1103);
        end;

        return v1102, v1103, v1104;
    end);
end;

local u1105 = { {
        Name = "WagonGate_Raised_L",
        Hinge = Vector3.new(-11.15, 0, -41.5),
        Angle = -1.6755160819145565
    }, {
        Name = "WagonGate_Raised_R",
        Hinge = Vector3.new(11.15, 0, -41.5),
        Angle = 1.6755160819145565
    } };
local u1106 = {
    Gate = {
        From = Vector3.new(20, 6, -87),
        To = Vector3.new(17, 6.5, -81),
        Look = Vector3.new(-1, 8, -50),
        Fov = 55
    },
    Follow = {
        From = Vector3.new(9, 14, -6),
        To = Vector3.new(11, 12, -1),
        Fov = 60
    },
    Rear = {
        From = Vector3.new(19, 5, -11),
        To = Vector3.new(17, 5.4, -9.5),
        Fov = 50,
        SlowFov = 45,
        Lift = 3
    }
};
u32.GutHoofGallop = { "Skills", "GutHogWild" };
u32.GutHogRam = { "Skills", "GutHogWild" };
u32.GutHogSqueal = { "Skills", "GutHorn" };
u32.GutHoofStomp = { "Skills", "GutHorn" };
u32.GutWarbossRoar = { "Skills", "GutBanner" };
u32.GutHoofScrape = { "Skills", "GutRideBy" };
u32.GutArmorRattle = { "Skills", "GutRemount" };
u32.TimberCrash = { "Skills", "GoblinTimber" };
u32.TimberSplinter = { "Foreman", "Sounds" };
u32.KnotSplinterSmash = { "Skills", "KnurlingKnotburst", "Splinter" };

local function gutLeaves(p1107) -- Line: 3783
    -- upvalues: u1105 (copy)
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("GoblinFortCharge");
    end;

    local v1108 = Map and Map:FindFirstChild("Art") and Map.Art:FindFirstChild("Gate");
    local v1109 = {};

    for _, v in u1105 do
        local v1110;

        if v1108 then
            v1110 = v1108:FindFirstChild(v.Name);
        else
            v1110 = v1108;
        end;

        if v1110 then
            local v1111 = p1107 * CFrame.new(v.Hinge);
            local v1112 = v1110:GetAttribute("ClosedRel") or v1111:ToObjectSpace(v1110:GetPivot());
            v1110:SetAttribute("ClosedRel", v1112);
            table.insert(v1109, {
                Leaf = v1110,
                Hinge = v1111,
                Rel = v1112,
                Angle = v.Angle
            });
        end;
    end;

    return v1109;
end;

local function gutSwing(p1113, p1114) -- Line: 3800
    for _, v in p1113 do
        if v.Leaf.Parent then
            v.Leaf:PivotTo(v.Hinge * CFrame.Angles(0, v.Angle * p1114, 0) * v.Rel);
        end;
    end;
end;

local function gutHead(p1115) -- Line: 3808
    local v1116;

    if p1115 then
        v1116 = p1115:FindFirstChild("Head");
    else
        v1116 = p1115;
    end;

    if v1116 and v1116:IsA("BasePart") then
        return v1116.Position;
    end;

    return p1115 and (p1115.PrimaryPart and p1115.PrimaryPart.Position + Vector3.new(0, 4, 0)) or nil;
end;

function u9.GutsnortIntro(u1117) -- Line: 3816
    -- upvalues: begin (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret21 (copy), gutLeaves (copy), plain (copy), placeStuds (copy), Color3_fromRGB_ret6 (copy), emit (copy), Color3_fromRGB_ret23 (copy), once (copy), sound (copy), glow (copy), layout (copy), slowIn (copy), Color3_fromRGB_ret22 (copy), slowOut (copy), closeCard (copy), drive (copy), TweenService (copy), gutSwing (copy), u1106 (copy), hideParty (copy)
    if type(u1117) ~= "table" or (type(u1117.Times) ~= "table" or (typeof(u1117.Pivot) ~= "CFrame" or not u1117.Boss)) then
        return;
    end;

    local u1118 = begin({
        Id = u1117.Id,
        Need = u1117.Need,
        Times = u1117.Times,
        Rate = u1117.Rate,
        Title = u1117.Title
    }, Color3_fromRGB_ret20, Color3_fromRGB_ret21, 6, 14);

    if not u1118 then
        return;
    end;

    local BorderTop = u1118.Card.Body.BorderTop;
    local Attribute = BorderTop:GetAttribute("VaelImage");
    local Attribute2 = BorderTop:GetAttribute("VaelGlow");

    if Attribute and Attribute2 then
        BorderTop.Image = Attribute;
        BorderTop.Glow.Image = Attribute2;
    end;

    local Times = u1118.Times;
    local Pivot = u1117.Pivot;
    local Boss = u1117.Boss;
    local u1119 = u1117.Y or 0;

    local function _(p1120) -- Line: 3829
        -- upvalues: Pivot (copy), u1119 (copy)
        return Pivot:PointToWorldSpace((Vector3.new(p1120.X, p1120.Y + u1119, p1120.Z)));
    end;

    local u1121 = Pivot:PointToWorldSpace((Vector3.new(0, 4 + u1119, -46)));
    local u1122 = gutLeaves(Pivot);
    local Card = u1118.Card;
    plain(Card);
    local Eyebrow = Card.Body:FindFirstChild("Eyebrow");

    if Eyebrow and u1117.Eyebrow then
        Eyebrow.Text = u1117.Eyebrow;
        Eyebrow.Visible = true;
        pcall(placeStuds, Eyebrow);
        Eyebrow.TextColor3 = Color3_fromRGB_ret20:Lerp(Color3_fromRGB_ret6, 0.35);

        for _, child in Eyebrow:GetChildren() do
            if child:IsA("ImageLabel") then
                child.ImageColor3 = Color3_fromRGB_ret20;
            end;
        end;
    end;

    local function u1126(p1123, p1124, p1125) -- Line: 3848
        -- upvalues: emit (ref), Color3_fromRGB_ret23 (ref)
        emit({ "Skills", "GutHogWild", "Ram", "Dust" }, p1123, p1124, Color3_fromRGB_ret23, p1125);
        emit({ "Skills", "GutHogWild", "Ram", "Debris" }, p1123, math.ceil(p1124 * 0.6), nil, p1125);
    end;

    local function u1133() -- Line: 3852
        -- upvalues: once (ref), u1118 (copy), Times (copy), sound (ref), u1126 (copy), u1121 (copy), emit (ref), Color3_fromRGB_ret23 (ref), glow (ref), Color3_fromRGB_ret20 (ref), u1117 (copy), Boss (copy), layout (ref), Card (copy), slowIn (ref), Color3_fromRGB_ret22 (ref), slowOut (ref), closeCard (ref), Pivot (copy)
        once(u1118, "Gallop", Times.Start, function() -- Line: 3853
            -- upvalues: sound (ref), u1118 (ref)
            sound(u1118, "GutHoofGallop", 0.45, 0.9);
        end);
        once(u1118, "Charge", Times.Start + 0.5, function() -- Line: 3856
            -- upvalues: sound (ref), u1118 (ref)
            sound(u1118, "GutHoofGallop", 0.9, 1);
            sound(u1118, "GutHogSqueal", 0.6, 1.1);
        end);
        once(u1118, "Ram", Times.Burst - 0.05, function() -- Line: 3860
            -- upvalues: sound (ref), u1118 (ref)
            sound(u1118, "GutHogRam", 1, 0.8);
        end);
        once(u1118, "Burst", Times.Burst, function() -- Line: 3863
            -- upvalues: sound (ref), u1118 (ref), u1126 (ref), u1121 (ref), emit (ref), Color3_fromRGB_ret23 (ref), glow (ref), Color3_fromRGB_ret20 (ref)
            sound(u1118, "TimberCrash", 1.1, 0.9);
            sound(u1118, "KnotSplinterSmash", 0.9, 0.8);
            sound(u1118, "GutHogSqueal", 0.9, 1);
            local v1127 = u1118;
            v1127.Shake.Power = 0.85;
            v1127.Shake.Length = 0.6;
            v1127.Shake.Until = os.clock() + 0.6;
            u1126(u1121, 18, 1.6);
            emit({ "Skills", "GoblinTimber", "Slam", "Debris" }, u1121, 16, nil, 1.4);
            emit({ "Skills", "GoblinTimber", "Slam", "Billows" }, u1121 - Vector3.new(0, 3, 0), 8, Color3_fromRGB_ret23, 1.4);
            glow(u1118, u1121, Color3_fromRGB_ret20, 2.4, 40, 0.2);
        end);
        once(u1118, "Through", Times.Through, function() -- Line: 3873
            -- upvalues: sound (ref), u1118 (ref)
            sound(u1118, "GutHoofGallop", 1, 1);
            sound(u1118, "GutArmorRattle", 0.7, 1);
        end);
        once(u1118, "Arrive", Times.Arrive, function() -- Line: 3877
            -- upvalues: sound (ref), u1118 (ref), u1117 (ref), Boss (ref), u1126 (ref)
            sound(u1118, "GutHoofScrape", 0.9, 0.9);
            u1126((u1117.Arrive or Boss:GetPivot().Position) - Vector3.new(0, 2, 0), 12, 1.2);
            local v1128 = u1118;
            v1128.Shake.Power = 0.3;
            v1128.Shake.Length = 0.3;
            v1128.Shake.Until = os.clock() + 0.3;
        end);
        once(u1118, "Rear", Times.Rear + 0.25, function() -- Line: 3883
            -- upvalues: sound (ref), u1118 (ref)
            local v1129 = sound(u1118, "GutHogSqueal", 1, 0.95);

            if v1129 then
                v1129:SetAttribute("Slow", true);
            end;
        end);
        once(u1118, "Riser", math.max(Times.Slow - 2.96, Times.Start), function() -- Line: 3889
            -- upvalues: sound (ref), u1118 (ref)
            sound(u1118, "HexMawRiser", 0.6);
        end);
        once(u1118, "Roar", Times.Slow - 0.12, function() -- Line: 3892
            -- upvalues: sound (ref), u1118 (ref)
            local v1130 = sound(u1118, "GutWarbossRoar", 1, 1);

            if v1130 then
                v1130:SetAttribute("Slow", true);
            end;

            local v1131 = u1118;
            v1131.Shake.Power = 0.4;
            v1131.Shake.Length = 0.5;
            v1131.Shake.Until = os.clock() + 0.5;
        end);
        once(u1118, "Slow", Times.Slow, function() -- Line: 3899
            -- upvalues: layout (ref), Card (ref), u1117 (ref), u1118 (ref), slowIn (ref), Color3_fromRGB_ret22 (ref)
            layout(Card, u1117.Title or "Warboss Gutsnort");
            u1118.CardClosed = nil;
            slowIn(u1118, Color3_fromRGB_ret22);
        end);
        once(u1118, "SlowEnd", Times.SlowEnd, function() -- Line: 3904
            -- upvalues: slowOut (ref), u1118 (ref)
            slowOut(u1118);
        end);
        once(u1118, "CardOut", Times.CardOut, function() -- Line: 3907
            -- upvalues: u1118 (ref), closeCard (ref), Card (ref)
            u1118.CardClosed = os.clock();
            closeCard(Card);
        end);
        once(u1118, "Slam", Times.Slam, function() -- Line: 3911
            -- upvalues: sound (ref), u1118 (ref), Boss (ref), u1126 (ref), Pivot (ref)
            sound(u1118, "GutHoofStomp", 1.1, 0.85);
            sound(u1118, "GutArmorRattle", 0.8, 0.9);
            local v1132 = u1118;
            v1132.Shake.Power = 0.6;
            v1132.Shake.Length = 0.45;
            v1132.Shake.Until = os.clock() + 0.45;
            u1126(Boss:GetPivot().Position - Vector3.new(0, 2, 0) + Pivot:VectorToWorldSpace(Vector3.new(2.5, 0, 0)), 16, 1.4);
        end);
    end;

    drive(u1118, function(p1134) -- Line: 3919
        -- upvalues: u1133 (copy), Times (copy), TweenService (ref), u1118 (copy), gutSwing (ref), u1122 (copy), u1106 (ref), Pivot (copy), u1119 (copy), Boss (copy), hideParty (ref), u1117 (copy)
        u1133();
        local v1135 = Times.Burst > p1134 and 0 or TweenService:GetValue(math.clamp((p1134 - Times.Burst) / 0.5, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out);

        if v1135 ~= u1118.GateAmount then
            u1118.GateAmount = v1135;
            gutSwing(u1122, v1135);
        end;

        if p1134 < Times.Through then
            local Gate = u1106.Gate;
            local v1136 = u1118;
            local Start = Times.Start;
            local Through = Times.Through;
            local Times2 = v1136.Times;
            local Rate = v1136.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1136.Times;
            local Rate2 = v1136.Rate;

            if Through > Times3.Slow then
                if Through <= Times3.SlowEnd then
                    Through = Times3.Slow + (Through - Times3.Slow) * Rate2;
                else
                    Through = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Through - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1136.Times;
            local Rate3 = v1136.Rate;
            local v1137;

            if p1134 <= Times4.Slow then
                v1137 = p1134;
            elseif p1134 <= Times4.SlowEnd then
                v1137 = Times4.Slow + (p1134 - Times4.Slow) * Rate3;
            else
                v1137 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1134 - Times4.SlowEnd);
            end;

            local v1138 = (v1137 - Start) / math.max(Through - Start, 0.05);
            local math_clamp_ret = math.clamp(v1138, 0, 1);
            local v1139 = u1118;
            local Burst = Times.Burst;
            local v1140 = Times.Burst + 0.2;
            local Times5 = v1139.Times;
            local Rate4 = v1139.Rate;

            if Burst > Times5.Slow then
                if Burst <= Times5.SlowEnd then
                    Burst = Times5.Slow + (Burst - Times5.Slow) * Rate4;
                else
                    Burst = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Burst - Times5.SlowEnd);
                end;
            end;

            local Times6 = v1139.Times;
            local Rate5 = v1139.Rate;

            if v1140 > Times6.Slow then
                if v1140 <= Times6.SlowEnd then
                    v1140 = Times6.Slow + (v1140 - Times6.Slow) * Rate5;
                else
                    v1140 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v1140 - Times6.SlowEnd);
                end;
            end;

            local Times7 = v1139.Times;
            local Rate6 = v1139.Rate;
            local v1141;

            if p1134 <= Times7.Slow then
                v1141 = p1134;
            elseif p1134 <= Times7.SlowEnd then
                v1141 = Times7.Slow + (p1134 - Times7.Slow) * Rate6;
            else
                v1141 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p1134 - Times7.SlowEnd);
            end;

            local v1142 = (v1141 - Burst) / math.max(v1140 - Burst, 0.05);
            local math_clamp_ret2 = math.clamp(v1142, 0, 1);
            local Look = Gate.Look;
            local v1143 = Pivot:PointToWorldSpace((Vector3.new(Look.X, Look.Y + u1119, Look.Z)));
            local v1144 = Boss;
            local v1145;

            if v1144 then
                v1145 = v1144:FindFirstChild("Head");
            else
                v1145 = v1144;
            end;

            local v1146;

            if v1145 and v1145:IsA("BasePart") then
                v1146 = v1145.Position;
            else
                v1146 = v1144 and (v1144.PrimaryPart and v1144.PrimaryPart.Position + Vector3.new(0, 4, 0)) or nil;
            end;

            if v1146 then
                local v1147 = u1118;
                local v1148 = Times.Burst - 0.4;
                local Burst2 = Times.Burst;
                local Times8 = v1147.Times;
                local Rate7 = v1147.Rate;

                if v1148 > Times8.Slow then
                    if v1148 <= Times8.SlowEnd then
                        v1148 = Times8.Slow + (v1148 - Times8.Slow) * Rate7;
                    else
                        v1148 = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (v1148 - Times8.SlowEnd);
                    end;
                end;

                local Times9 = v1147.Times;
                local Rate8 = v1147.Rate;

                if Burst2 > Times9.Slow then
                    if Burst2 <= Times9.SlowEnd then
                        Burst2 = Times9.Slow + (Burst2 - Times9.Slow) * Rate8;
                    else
                        Burst2 = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (Burst2 - Times9.SlowEnd);
                    end;
                end;

                local Times10 = v1147.Times;
                local Rate9 = v1147.Rate;

                if p1134 > Times10.Slow then
                    if p1134 <= Times10.SlowEnd then
                        p1134 = Times10.Slow + (p1134 - Times10.Slow) * Rate9;
                    else
                        p1134 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p1134 - Times10.SlowEnd);
                    end;
                end;

                local v1149 = (p1134 - v1148) / math.max(Burst2 - v1148, 0.05);
                local math_clamp_ret3 = math.clamp(v1149, 0, 1);
                v1143 = v1143:Lerp(v1146, 0.35 * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
            end;

            local v1150 = Gate.From:Lerp(Gate.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

            return Pivot:PointToWorldSpace((Vector3.new(v1150.X, v1150.Y + u1119, v1150.Z))), v1143, Gate.Fov - 6 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
        end;

        local v1151 = Boss;
        local v1152;

        if v1151 then
            v1152 = v1151:FindFirstChild("Head");
        else
            v1152 = v1151;
        end;

        local v1153;

        if v1152 and v1152:IsA("BasePart") then
            v1153 = v1152.Position;
        else
            v1153 = v1151 and (v1151.PrimaryPart and v1151.PrimaryPart.Position + Vector3.new(0, 4, 0)) or nil;
        end;

        local v1154 = v1153 or Pivot:PointToWorldSpace((Vector3.new(0, 8 + u1119, -30)));

        if p1134 < Times.Turn then
            local Follow = u1106.Follow;
            local v1155 = u1118;
            local Through = Times.Through;
            local Turn = Times.Turn;
            local Times2 = v1155.Times;
            local Rate = v1155.Rate;

            if Through > Times2.Slow then
                if Through <= Times2.SlowEnd then
                    Through = Times2.Slow + (Through - Times2.Slow) * Rate;
                else
                    Through = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Through - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1155.Times;
            local Rate2 = v1155.Rate;

            if Turn > Times3.Slow then
                if Turn <= Times3.SlowEnd then
                    Turn = Times3.Slow + (Turn - Times3.Slow) * Rate2;
                else
                    Turn = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Turn - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1155.Times;
            local Rate3 = v1155.Rate;

            if p1134 > Times4.Slow then
                if p1134 <= Times4.SlowEnd then
                    p1134 = Times4.Slow + (p1134 - Times4.Slow) * Rate3;
                else
                    p1134 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1134 - Times4.SlowEnd);
                end;
            end;

            local v1156 = (p1134 - Through) / math.max(Turn - Through, 0.05);
            local math_clamp_ret = math.clamp(v1156, 0, 1);

            if u1118.Look then
                v1154 = u1118.Look:Lerp(v1154, 0.192) or v1154;
            end;

            u1118.Look = v1154;
            local v1157 = Follow.From:Lerp(Follow.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

            return Pivot:PointToWorldSpace((Vector3.new(v1157.X, v1157.Y + u1119, v1157.Z))), u1118.Look, Follow.Fov;
        end;

        local Rear = u1106.Rear;

        if not u1118.PartyGone then
            u1118.PartyGone = true;
            hideParty(u1118);
        end;

        local v1158 = u1118;
        local Turn = Times.Turn;
        local End = Times.End;
        local Times2 = v1158.Times;
        local Rate = v1158.Rate;

        if Turn > Times2.Slow then
            if Turn <= Times2.SlowEnd then
                Turn = Times2.Slow + (Turn - Times2.Slow) * Rate;
            else
                Turn = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Turn - Times2.SlowEnd);
            end;
        end;

        local Times3 = v1158.Times;
        local Rate2 = v1158.Rate;

        if End > Times3.Slow then
            if End <= Times3.SlowEnd then
                End = Times3.Slow + (End - Times3.Slow) * Rate2;
            else
                End = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End - Times3.SlowEnd);
            end;
        end;

        local Times4 = v1158.Times;
        local Rate3 = v1158.Rate;
        local v1159;

        if p1134 <= Times4.Slow then
            v1159 = p1134;
        elseif p1134 <= Times4.SlowEnd then
            v1159 = Times4.Slow + (p1134 - Times4.Slow) * Rate3;
        else
            v1159 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1134 - Times4.SlowEnd);
        end;

        local v1160 = (v1159 - Turn) / math.max(End - Turn, 0.05);
        local math_clamp_ret = math.clamp(v1160, 0, 1);
        local v1161 = u1117.Arrive and Pivot:PointToObjectSpace(u1117.Arrive) or Vector3.new(-1, u1119, 7);
        local v1162 = Vector3.new(v1161.X, 0, v1161.Z) + Rear.From:Lerp(Rear.To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        local v1163 = Pivot:PointToWorldSpace((Vector3.new(v1162.X, v1162.Y + u1119, v1162.Z)));
        local v1164 = (Boss:GetPivot().Position + Vector3.new(0, Rear.Lift, 0)):Lerp(v1154, 0.45);

        if not u1118.RearCut then
            u1118.RearCut = true;
            u1118.Look = v1164;
        end;

        u1118.Look = u1118.Look:Lerp(v1164, 0.18);
        local v1165 = u1118;
        local Slow = Times.Slow;
        local v1166 = Times.Slow + 0.25;
        local Times5 = v1165.Times;
        local Rate4 = v1165.Rate;

        if Slow > Times5.Slow then
            if Slow <= Times5.SlowEnd then
                Slow = Times5.Slow + (Slow - Times5.Slow) * Rate4;
            else
                Slow = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Slow - Times5.SlowEnd);
            end;
        end;

        local Times6 = v1165.Times;
        local Rate5 = v1165.Rate;

        if v1166 > Times6.Slow then
            if v1166 <= Times6.SlowEnd then
                v1166 = Times6.Slow + (v1166 - Times6.Slow) * Rate5;
            else
                v1166 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v1166 - Times6.SlowEnd);
            end;
        end;

        local Times7 = v1165.Times;
        local Rate6 = v1165.Rate;
        local v1167;

        if p1134 <= Times7.Slow then
            v1167 = p1134;
        elseif p1134 <= Times7.SlowEnd then
            v1167 = Times7.Slow + (p1134 - Times7.Slow) * Rate6;
        else
            v1167 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p1134 - Times7.SlowEnd);
        end;

        local v1168 = (v1167 - Slow) / math.max(v1166 - Slow, 0.05);
        local math_clamp_ret2 = math.clamp(v1168, 0, 1);
        local v1169 = u1118;
        local SlowEnd = Times.SlowEnd;
        local CardOut = Times.CardOut;
        local Times8 = v1169.Times;
        local Rate7 = v1169.Rate;

        if SlowEnd > Times8.Slow then
            if SlowEnd <= Times8.SlowEnd then
                SlowEnd = Times8.Slow + (SlowEnd - Times8.Slow) * Rate7;
            else
                SlowEnd = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (SlowEnd - Times8.SlowEnd);
            end;
        end;

        local Times9 = v1169.Times;
        local Rate8 = v1169.Rate;

        if CardOut > Times9.Slow then
            if CardOut <= Times9.SlowEnd then
                CardOut = Times9.Slow + (CardOut - Times9.Slow) * Rate8;
            else
                CardOut = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (CardOut - Times9.SlowEnd);
            end;
        end;

        local Times10 = v1169.Times;
        local Rate9 = v1169.Rate;

        if p1134 > Times10.Slow then
            if p1134 <= Times10.SlowEnd then
                p1134 = Times10.Slow + (p1134 - Times10.Slow) * Rate9;
            else
                p1134 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p1134 - Times10.SlowEnd);
            end;
        end;

        local v1170 = (p1134 - SlowEnd) / math.max(CardOut - SlowEnd, 0.05);
        local math_clamp_ret3 = math.clamp(v1170, 0, 1);

        return v1163, u1118.Look, Rear.Fov + (Rear.SlowFov - Rear.Fov) * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
    end);
end;

function u9.GutsnortFallen(p1171) -- Line: 3968
    -- upvalues: makeGui (copy), plain (copy), tint (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret21 (copy), layout (copy), placeStuds (copy), Color3_fromRGB_ret6 (copy), spawnMotes (copy), openCard (copy), RunService (copy), stepMotes (copy), sound (copy), closeCard (copy)
    local u1172 = makeGui("GutsnortFallen", 60);

    if not u1172 then
        return;
    end;

    u1172.BarTop.Visible = false;
    u1172.BarBottom.Visible = false;
    u1172.Skip.Visible = false;
    local v1173 = type(p1171) == "table" and p1171 and p1171 or {};
    local FallenCard = u1172.FallenCard;
    plain(FallenCard);
    tint(FallenCard, Color3_fromRGB_ret20, Color3_fromRGB_ret21);
    layout(FallenCard, v1173.Title or "Rider Down");
    local Eyebrow = FallenCard.Body:FindFirstChild("Eyebrow");

    if Eyebrow then
        Eyebrow.Visible = true;
        Eyebrow.Text = v1173.Eyebrow or "Warboss Gutsnort";
        placeStuds(Eyebrow);
        Eyebrow.TextColor3 = Color3_fromRGB_ret20:Lerp(Color3_fromRGB_ret6, 0.35);

        for _, child in Eyebrow:GetChildren() do
            if child:IsA("ImageLabel") then
                child.ImageColor3 = Color3_fromRGB_ret20;
            end;
        end;
    end;

    local u1174 = spawnMotes(FallenCard, 12, 10);
    openCard(FallenCard, false);
    local os_clock_ret = os.clock();
    local u1175 = nil;
    u1175 = RunService.RenderStepped:Connect(function() -- Line: 3997
        -- upvalues: FallenCard (copy), u1175 (ref), os_clock_ret (copy), stepMotes (ref), u1174 (copy)
        if not FallenCard.Parent then
            u1175:Disconnect();

            return;
        end;

        local v1176 = os.clock() - os_clock_ret;
        stepMotes(u1174, v1176, math.clamp(v1176 / 0.9, 0, 1) * (1 - math.clamp((v1176 - 3.8) / 1.4, 0, 1)));
    end);
    sound(nil, "VictorySting", 1);
    task.delay(3.8, function() -- Line: 4007
        -- upvalues: closeCard (ref), FallenCard (copy)
        closeCard(FallenCard, 1.4);
    end);
    task.delay(5.499999999999999, function() -- Line: 4010
        -- upvalues: u1172 (copy)
        u1172:Destroy();
    end);
end;

local u1177 = {
    Violet = Color3.fromRGB(176, 120, 222),
    Gold = Color3.fromRGB(255, 206, 110),
    Frost = Color3.fromRGB(150, 210, 255),
    BlightTint = Color3.fromRGB(228, 210, 248),
    FrostTint = Color3.fromRGB(214, 230, 246),
    CrownParts = { "Head_Gold", "Head_GoldLight", "Head_GoldDark", "Head_Dead", "Head_DeadLight" },
    CrownTwigs = {
        Head_Dead = true,
        Head_DeadLight = true
    }
};
u32.SorrelHurt = { "Skills", "SorrelVoice", "Hurt" };
u32.SorrelDeath = { "Skills", "SorrelVoice", "Death" };
u32.SableHurt = { "Skills", "SableVoice", "Hurt" };
u32.SableDeath = { "Skills", "SableVoice", "Death" };

function u1177.twinHead(p1178) -- Line: 4029
    local v1179;

    if p1178 then
        v1179 = p1178:FindFirstChild("Head");
    else
        v1179 = p1178;
    end;

    return not (v1179 and v1179:IsA("BasePart")) and (p1178 and p1178:GetPivot().Position or Vector3.new(0, 0, 0)) or v1179.Position;
end;

function u1177.twinHeight(u1180) -- Line: 4037
    local success, result = pcall(function() -- Line: 4038
        -- upvalues: u1180 (copy)
        return u1180:GetExtentsSize();
    end);

    return success and result.Y or 20;
end;

function u1177.twinFlat(p1181) -- Line: 4044
    local Vector3_new_ret = Vector3.new(p1181.X, 0, p1181.Z);

    return Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 1);
end;

function u1177.twinParty(p1182) -- Line: 4049
    local v1183 = Vector3.new(0, 0, 0);
    local v1184 = 0;

    for _, v in { "Players", "Allies" } do
        local v1185 = workspace:FindFirstChild(v);

        for _, v2 in v1185 and v1185:GetChildren() or {} do
            if v2:IsA("Model") then
                v1183 = v1183 + v2:GetPivot().Position;
                v1184 = v1184 + 1;
            end;
        end;
    end;

    if v1184 > 0 then
        p1182 = v1183 / v1184 or p1182;
    end;

    return p1182;
end;

function u1177.twinEyebrow(p1186, p1187, p1188) -- Line: 4063
    -- upvalues: placeStuds (copy), Color3_fromRGB_ret6 (copy)
    local Eyebrow = p1186.Body:FindFirstChild("Eyebrow");

    if not (Eyebrow and p1187) then
        return;
    end;

    Eyebrow.Text = p1187;
    Eyebrow.Visible = true;
    pcall(placeStuds, Eyebrow);
    Eyebrow.TextColor3 = p1188:Lerp(Color3_fromRGB_ret6, 0.35);

    for _, child in Eyebrow:GetChildren() do
        if child:IsA("ImageLabel") then
            child.ImageColor3 = p1188;
        end;
    end;
end;

function u1177.twinGrade(p1189, p1190) -- Line: 4079
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(p1189.Grade, TweenInfo_new_ret, {
        Saturation = -0.45,
        Contrast = 0.18,
        TintColor = p1190
    }):Play();
end;

function u1177.twinUngrade(p1191) -- Line: 4084
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    TweenService:Create(p1191.Grade, TweenInfo_new_ret, {
        Saturation = 0,
        Contrast = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play();
end;

function u1177.twinFollow(p1192, p1193, p1194) -- Line: 4089
    if p1192.Look then
        p1193 = p1192.Look:Lerp(p1193, p1194) or p1193;
    end;

    p1192.Look = p1193;

    return p1192.Look;
end;

function u1177.twinCut(p1195, p1196, p1197) -- Line: 4094
    if not p1195[p1196] then
        p1195[p1196] = true;
        p1195.Look = p1197;
    end;
end;

u1177.KeyTint = Color3.fromRGB(226, 216, 246);

function u1177.twinKey(p1198) -- Line: 4103
    -- upvalues: u1177 (copy), Debris (copy)
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u1177.KeyTint;
    PointLight.Range = 80;
    PointLight.Brightness = 2;
    PointLight.Shadows = false;
    local Position = workspace.CurrentCamera.CFrame.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, 120);
    PointLight.Parent = Attachment;
    table.insert(p1198.Lights, Attachment);

    return Attachment;
end;

function u1177.twinLight(p1199, p1200, p1201) -- Line: 4115
    if p1199 and (p1200 and p1201) then
        p1199.WorldPosition = p1200:Lerp(p1201, 0.45) + Vector3.new(0, 6, 0);
    end;
end;

function u1177.twinCard(p1202, p1203, p1204, p1205) -- Line: 4121
    -- upvalues: plain (copy), tint (copy), layout (copy), u1177 (copy)
    local Card = p1202.Card;
    plain(Card);
    tint(Card, p1204, p1205);
    layout(Card, p1203.Title or "");
    u1177.twinEyebrow(Card, p1203.Eyebrow, p1204);
end;

function u9.TwinsPreroll(p1206) -- Line: 4129
    -- upvalues: begin (copy), u1177 (copy), plain (copy), keepHudHidden (copy), RunService (copy), finish (copy)
    local u1207 = begin({
        Title = "Sorrel"
    }, u1177.Violet, u1177.Gold, 8, 16);

    if not u1207 then
        return nil;
    end;

    plain(u1207.Card);
    u1207.Preroll = true;
    u1207.PrerollKind = "Twins";
    u1207.PrerollAt = os.clock();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Pivot = p1206:GetPivot();
    local v1208 = u1177.twinHeight(p1206);
    local v1209 = u1177.twinParty(Pivot.Position + Pivot.LookVector * 40);
    local v1210 = u1177.twinFlat(v1209 - Pivot.Position);
    local v1211 = v1210:Cross(Vector3.new(0, 1, 0));
    local Magnitude = (Vector3.new(v1209.X, Pivot.Position.Y, v1209.Z) - Pivot.Position).Magnitude;
    local u1212 = Pivot.Position + v1210 * (Magnitude + 0.55 * v1208) + v1211 * 0.3 * v1208 + Vector3.new(0, 0.55 * v1208, 0);
    local u1213 = Pivot.Position + Vector3.new(0, 0.4 * v1208, 0);
    u1207.PreKey = u1177.twinKey(u1207);
    u1177.twinLight(u1207.PreKey, u1212, u1213);

    local function _() -- Line: 4149
        -- upvalues: keepHudHidden (ref), u1207 (copy), workspace_CurrentCamera (copy), u1212 (copy), u1213 (copy)
        keepHudHidden(u1207);
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        workspace_CurrentCamera.CFrame = CFrame.lookAt(u1212, u1213);
        workspace_CurrentCamera.FieldOfView = 50;
        u1207.LastFov = 50;
    end;

    keepHudHidden(u1207);
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    workspace_CurrentCamera.CFrame = CFrame.lookAt(u1212, u1213);
    workspace_CurrentCamera.FieldOfView = 50;
    u1207.LastFov = 50;
    RunService:BindToRenderStep("UnderCinematicPreroll", Enum.RenderPriority.Last.Value + 10, function() -- Line: 4157
        -- upvalues: u1207 (copy), keepHudHidden (ref), workspace_CurrentCamera (copy), u1212 (copy), u1213 (copy)
        if u1207.Preroll then
            keepHudHidden(u1207);
            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            workspace_CurrentCamera.CFrame = CFrame.lookAt(u1212, u1213);
            workspace_CurrentCamera.FieldOfView = 50;
            u1207.LastFov = 50;
        end;
    end);
    task.delay(8, function() -- Line: 4162
        -- upvalues: u1207 (copy), finish (ref)
        if u1207.Preroll then
            finish(u1207);
        end;
    end);

    return u1207;
end;

function u9.TwinsIntro(p1214) -- Line: 4170
    -- upvalues: u10 (ref), RunService (copy), setPips (copy), requestServer (ref), begin (copy), u1177 (copy), once (copy), sound (copy), glow (copy), TweenService (copy), emit (copy), hideParty (copy), slowIn (copy), slowOut (copy), closeCard (copy), drive (copy)
    if type(p1214) ~= "table" or (type(p1214.Times) ~= "table" or not p1214.Sorrel) then
        return;
    end;

    local u1215 = u10;

    if u1215 and (u1215.Preroll and u1215.PrerollKind == "Twins") then
        pcall(function() -- Line: 4176
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("UnderCinematicPreroll");
        end);
        u1215.Preroll = false;
        u1215.Id = p1214.Id;
        u1215.Need = p1214.Need;
        u1215.Times = p1214.Times;
        u1215.Rate = p1214.Rate or 0.15;
        setPips(u1215, 0, p1214.Need);

        if u1215.PendingVote then
            requestServer("SkipCutscene");
        end;
    else
        u1215 = begin({
            Id = p1214.Id,
            Need = p1214.Need,
            Times = p1214.Times,
            Rate = p1214.Rate,
            Title = p1214.Title
        }, u1177.Violet, u1177.Gold, 8, 16);
    end;

    if not u1215 then
        return;
    end;

    u1177.twinCard(u1215, p1214, u1177.Violet, u1177.Gold);
    local Times = u1215.Times;
    local Sorrel = p1214.Sorrel;
    local Pivot = Sorrel:GetPivot();
    local u1216 = u1177.twinHeight(Sorrel);
    local v1217 = u1177.twinParty(Pivot.Position + Pivot.LookVector * 40);
    local u1218 = u1177.twinFlat(v1217 - Pivot.Position);
    local u1219 = u1218:Cross(Vector3.new(0, 1, 0));
    local _ = (Vector3.new(v1217.X, Pivot.Position.Y, v1217.Z) - Pivot.Position).Magnitude;
    local u1220 = Pivot.Position + Vector3.new(0, 0.4, 0) * u1216;
    local Vector3_new_ret = Vector3.new(v1217.X, v1217.Y, v1217.Z);
    local u1221 = Vector3_new_ret + u1218 * 0.55 * u1216 + u1219 * 0.17 * u1216 + Vector3.new(0, 0.18, 0) * u1216;
    local u1222 = Vector3_new_ret + u1218 * 0.42 * u1216 + u1219 * 0.15 * u1216 + Vector3.new(0, 0.18, 0) * u1216;
    local u1223 = Pivot.Position - u1219 * 0.04 * u1216 - Vector3.new(0, 0.02, 0) * u1216;
    local u1224 = u1215.PreKey or u1177.twinKey(u1215);

    local function u1232() -- Line: 4210
        -- upvalues: once (ref), u1215 (ref), Times (copy), sound (ref), u1220 (copy), u1177 (ref), u1216 (copy), glow (ref), TweenService (ref), emit (ref), hideParty (ref), slowIn (ref), slowOut (ref), closeCard (ref)
        once(u1215, "Drone", Times.Start, function() -- Line: 4211
            -- upvalues: sound (ref), u1215 (ref)
            local v1225 = sound(u1215, "HexMawDrone", 0.55, 0.9);

            if v1225 then
                v1225:SetAttribute("Slow", true);
            end;

            sound(u1215, "CaveMouthWind", 0.5, 0.8);
        end);
        once(u1215, "Whimper", Times.Start + 1.2, function() -- Line: 4218
            -- upvalues: sound (ref), u1215 (ref)
            sound(u1215, "SorrelHurt", 0.3, 0.72);
        end);
        once(u1215, "Whimper2", Times.Close + 0.4, function() -- Line: 4221
            -- upvalues: sound (ref), u1215 (ref)
            sound(u1215, "SorrelHurt", 0.4, 0.66);
        end);
        once(u1215, "Surge", Times.Surge, function() -- Line: 4224
            -- upvalues: sound (ref), u1215 (ref), u1220 (ref), u1177 (ref), u1216 (ref), glow (ref), TweenService (ref), emit (ref)
            sound(u1215, "ApplyBlight", 0.9, 0.8);
            sound(u1215, "BlightBoltLayer", 0.7, 0.7);
            local v1226 = u1215;
            v1226.Shake.Power = 0.35;
            v1226.Shake.Length = 0.5;
            v1226.Shake.Until = os.clock() + 0.5;
            local _, u1227 = glow(u1215, u1220, u1177.Violet, 3, 2.2 * u1216, 0.08);
            local u1228 = 0.9;
            task.delay(0.48000000000000004, function() -- Line: 1372
                -- upvalues: u1227 (copy), TweenService (ref), u1228 (copy)
                if u1227.Parent then
                    TweenService:Create(u1227, TweenInfo.new(u1228 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            emit({ "Under", "Mote" }, u1220, 22, u1177.Violet, 1.4, {
                Rise = 3,
                Speed = { 4, 9 }
            });
        end);
        once(u1215, "Rise", Times.Rise, function() -- Line: 4231
            -- upvalues: sound (ref), u1215 (ref), hideParty (ref)
            sound(u1215, "WingUnfold", 0.9, 0.8);
            hideParty(u1215);
        end);
        once(u1215, "Riser", math.max(Times.Slow - 2.96, Times.Start), function() -- Line: 4235
            -- upvalues: sound (ref), u1215 (ref)
            sound(u1215, "HexMawRiser", 0.6);
        end);
        once(u1215, "Cry", Times.Cry - 0.08, function() -- Line: 4238
            -- upvalues: sound (ref), u1215 (ref)
            local v1229 = sound(u1215, "SorrelHurt", 1, 0.58);

            if v1229 then
                v1229:SetAttribute("Slow", true);
            end;

            local v1230 = sound(u1215, "HexMawRoarLow", 0.55, 0.95);

            if v1230 then
                v1230:SetAttribute("Slow", true);
            end;

            sound(u1215, "RavenDeath", 0.6, 0.62);
            local v1231 = u1215;
            v1231.Shake.Power = 0.5;
            v1231.Shake.Length = 0.6;
            v1231.Shake.Until = os.clock() + 0.6;
        end);
        once(u1215, "Slow", Times.Slow, function() -- Line: 4250
            -- upvalues: u1215 (ref), slowIn (ref), u1177 (ref)
            u1215.CardClosed = nil;
            slowIn(u1215, u1177.BlightTint);
        end);
        once(u1215, "SlowEnd", Times.SlowEnd, function() -- Line: 4254
            -- upvalues: slowOut (ref), u1215 (ref)
            slowOut(u1215);
        end);
        once(u1215, "CardOut", Times.CardOut, function() -- Line: 4257
            -- upvalues: u1215 (ref), closeCard (ref)
            u1215.CardClosed = os.clock();
            closeCard(u1215.Card);
        end);
    end;

    drive(u1215, function(p1233) -- Line: 4262
        -- upvalues: u1232 (copy), u1177 (ref), Sorrel (copy), Times (copy), u1215 (ref), u1221 (copy), u1222 (copy), u1223 (copy), Pivot (copy), u1218 (copy), u1216 (copy), u1219 (copy), u1224 (copy)
        u1232();
        local v1234 = u1177.twinHead(Sorrel);
        local v1235, v1236, v1237;

        if p1233 < Times.Close then
            local v1238 = u1215;
            local Start = Times.Start;
            local Close = Times.Close;
            local Times2 = v1238.Times;
            local Rate = v1238.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1238.Times;
            local Rate2 = v1238.Rate;

            if Close > Times3.Slow then
                if Close <= Times3.SlowEnd then
                    Close = Times3.Slow + (Close - Times3.Slow) * Rate2;
                else
                    Close = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Close - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1238.Times;
            local Rate3 = v1238.Rate;

            if p1233 > Times4.Slow then
                if p1233 <= Times4.SlowEnd then
                    p1233 = Times4.Slow + (p1233 - Times4.Slow) * Rate3;
                else
                    p1233 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1233 - Times4.SlowEnd);
                end;
            end;

            local v1239 = (p1233 - Start) / math.max(Close - Start, 0.05);
            local math_clamp_ret = math.clamp(v1239, 0, 1);
            v1235 = u1221:Lerp(u1222, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v1236 = u1177.twinFollow(u1215, u1223, 1);
            v1237 = 46;
        elseif p1233 < Times.Rise then
            local v1240 = u1215;
            local Close = Times.Close;
            local Rise = Times.Rise;
            local Times2 = v1240.Times;
            local Rate = v1240.Rate;

            if Close > Times2.Slow then
                if Close <= Times2.SlowEnd then
                    Close = Times2.Slow + (Close - Times2.Slow) * Rate;
                else
                    Close = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Close - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1240.Times;
            local Rate2 = v1240.Rate;

            if Rise > Times3.Slow then
                if Rise <= Times3.SlowEnd then
                    Rise = Times3.Slow + (Rise - Times3.Slow) * Rate2;
                else
                    Rise = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Rise - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1240.Times;
            local Rate3 = v1240.Rate;
            local v1241;

            if p1233 <= Times4.Slow then
                v1241 = p1233;
            elseif p1233 <= Times4.SlowEnd then
                v1241 = Times4.Slow + (p1233 - Times4.Slow) * Rate3;
            else
                v1241 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1233 - Times4.SlowEnd);
            end;

            local v1242 = (v1241 - Close) / math.max(Rise - Close, 0.05);
            local math_clamp_ret = math.clamp(v1242, 0, 1);
            local v1243 = Pivot.Position + u1218 * 1.13 * u1216 - u1219 * 0.36 * u1216 + Vector3.new(0, 0.14, 0) * u1216;
            local v1244 = Pivot.Position + u1218 * 1 * u1216 - u1219 * 0.33 * u1216 + Vector3.new(0, 0.13, 0) * u1216;
            u1177.twinCut(u1215, "CloseCut", v1234);
            local v1245 = u1215;
            local Surge = Times.Surge;
            local v1246 = Times.Surge + 0.2;
            local Times5 = v1245.Times;
            local Rate4 = v1245.Rate;

            if Surge > Times5.Slow then
                if Surge <= Times5.SlowEnd then
                    Surge = Times5.Slow + (Surge - Times5.Slow) * Rate4;
                else
                    Surge = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Surge - Times5.SlowEnd);
                end;
            end;

            local Times6 = v1245.Times;
            local Rate5 = v1245.Rate;

            if v1246 > Times6.Slow then
                if v1246 <= Times6.SlowEnd then
                    v1246 = Times6.Slow + (v1246 - Times6.Slow) * Rate5;
                else
                    v1246 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v1246 - Times6.SlowEnd);
                end;
            end;

            local Times7 = v1245.Times;
            local Rate6 = v1245.Rate;
            local v1247;

            if p1233 <= Times7.Slow then
                v1247 = p1233;
            elseif p1233 <= Times7.SlowEnd then
                v1247 = Times7.Slow + (p1233 - Times7.Slow) * Rate6;
            else
                v1247 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p1233 - Times7.SlowEnd);
            end;

            local v1248 = (v1247 - Surge) / math.max(v1246 - Surge, 0.05);
            local math_clamp_ret2 = math.clamp(v1248, 0, 1);
            local v1249 = u1215;
            local v1250 = Times.Surge + 0.3;
            local Rise2 = Times.Rise;
            local Times8 = v1249.Times;
            local Rate7 = v1249.Rate;

            if v1250 > Times8.Slow then
                if v1250 <= Times8.SlowEnd then
                    v1250 = Times8.Slow + (v1250 - Times8.Slow) * Rate7;
                else
                    v1250 = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (v1250 - Times8.SlowEnd);
                end;
            end;

            local Times9 = v1249.Times;
            local Rate8 = v1249.Rate;

            if Rise2 > Times9.Slow then
                if Rise2 <= Times9.SlowEnd then
                    Rise2 = Times9.Slow + (Rise2 - Times9.Slow) * Rate8;
                else
                    Rise2 = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (Rise2 - Times9.SlowEnd);
                end;
            end;

            local Times10 = v1249.Times;
            local Rate9 = v1249.Rate;

            if p1233 > Times10.Slow then
                if p1233 <= Times10.SlowEnd then
                    p1233 = Times10.Slow + (p1233 - Times10.Slow) * Rate9;
                else
                    p1233 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p1233 - Times10.SlowEnd);
                end;
            end;

            local v1251 = (p1233 - v1250) / math.max(Rise2 - v1250, 0.05);
            local math_clamp_ret3 = math.clamp(v1251, 0, 1);
            v1235 = v1243:Lerp(v1244, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v1236 = u1177.twinFollow(u1215, v1234, 0.144);
            v1237 = 44 - 4 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
        else
            local v1252 = u1215;
            local Rise = Times.Rise;
            local End = Times.End;
            local Times2 = v1252.Times;
            local Rate = v1252.Rate;

            if Rise > Times2.Slow then
                if Rise <= Times2.SlowEnd then
                    Rise = Times2.Slow + (Rise - Times2.Slow) * Rate;
                else
                    Rise = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Rise - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1252.Times;
            local Rate2 = v1252.Rate;

            if End > Times3.Slow then
                if End <= Times3.SlowEnd then
                    End = Times3.Slow + (End - Times3.Slow) * Rate2;
                else
                    End = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1252.Times;
            local Rate3 = v1252.Rate;
            local v1253;

            if p1233 <= Times4.Slow then
                v1253 = p1233;
            elseif p1233 <= Times4.SlowEnd then
                v1253 = Times4.Slow + (p1233 - Times4.Slow) * Rate3;
            else
                v1253 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1233 - Times4.SlowEnd);
            end;

            local v1254 = (v1253 - Rise) / math.max(End - Rise, 0.05);
            local math_clamp_ret = math.clamp(v1254, 0, 1);
            local v1255 = Pivot.Position + u1218 * 1.25 * u1216 + u1219 * 0.45 * u1216 - Vector3.new(0, 0.05, 0) * u1216;
            local v1256 = Pivot.Position + u1218 * 1.12 * u1216 + u1219 * 0.4 * u1216 - Vector3.new(0, 0.05, 0) * u1216;
            u1177.twinCut(u1215, "RiseCut", v1234);
            local v1257 = u1215;
            local Slow = Times.Slow;
            local v1258 = Times.Slow + 0.25;
            local Times5 = v1257.Times;
            local Rate4 = v1257.Rate;

            if Slow > Times5.Slow then
                if Slow <= Times5.SlowEnd then
                    Slow = Times5.Slow + (Slow - Times5.Slow) * Rate4;
                else
                    Slow = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Slow - Times5.SlowEnd);
                end;
            end;

            local Times6 = v1257.Times;
            local Rate5 = v1257.Rate;

            if v1258 > Times6.Slow then
                if v1258 <= Times6.SlowEnd then
                    v1258 = Times6.Slow + (v1258 - Times6.Slow) * Rate5;
                else
                    v1258 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v1258 - Times6.SlowEnd);
                end;
            end;

            local Times7 = v1257.Times;
            local Rate6 = v1257.Rate;
            local v1259;

            if p1233 <= Times7.Slow then
                v1259 = p1233;
            elseif p1233 <= Times7.SlowEnd then
                v1259 = Times7.Slow + (p1233 - Times7.Slow) * Rate6;
            else
                v1259 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p1233 - Times7.SlowEnd);
            end;

            local v1260 = (v1259 - Slow) / math.max(v1258 - Slow, 0.05);
            local math_clamp_ret2 = math.clamp(v1260, 0, 1);
            local v1261 = u1215;
            local SlowEnd = Times.SlowEnd;
            local CardOut = Times.CardOut;
            local Times8 = v1261.Times;
            local Rate7 = v1261.Rate;

            if SlowEnd > Times8.Slow then
                if SlowEnd <= Times8.SlowEnd then
                    SlowEnd = Times8.Slow + (SlowEnd - Times8.Slow) * Rate7;
                else
                    SlowEnd = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (SlowEnd - Times8.SlowEnd);
                end;
            end;

            local Times9 = v1261.Times;
            local Rate8 = v1261.Rate;

            if CardOut > Times9.Slow then
                if CardOut <= Times9.SlowEnd then
                    CardOut = Times9.Slow + (CardOut - Times9.Slow) * Rate8;
                else
                    CardOut = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (CardOut - Times9.SlowEnd);
                end;
            end;

            local Times10 = v1261.Times;
            local Rate9 = v1261.Rate;

            if p1233 > Times10.Slow then
                if p1233 <= Times10.SlowEnd then
                    p1233 = Times10.Slow + (p1233 - Times10.Slow) * Rate9;
                else
                    p1233 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p1233 - Times10.SlowEnd);
                end;
            end;

            local v1262 = (p1233 - SlowEnd) / math.max(CardOut - SlowEnd, 0.05);
            local math_clamp_ret3 = math.clamp(v1262, 0, 1);
            v1235 = v1255:Lerp(v1256, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v1236 = u1177.twinFollow(u1215, v1234, 0.18);
            v1237 = 52 - 8 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
        end;

        u1177.twinLight(u1224, v1235, v1236);

        return v1235, v1236, v1237;
    end);
end;

function u9.TwinsSwap(p1263) -- Line: 4289
    -- upvalues: begin (copy), u1177 (copy), once (copy), sound (copy), emit (copy), hideParty (copy), glow (copy), TweenService (copy), slowIn (copy), slowOut (copy), closeCard (copy), drive (copy)
    if type(p1263) ~= "table" or (type(p1263.Times) ~= "table" or not (p1263.Sorrel and (p1263.Sable and typeof(p1263.Home) == "CFrame"))) then
        return;
    end;

    local u1264 = begin({
        Id = p1263.Id,
        Need = p1263.Need,
        Times = p1263.Times,
        Rate = p1263.Rate,
        Title = p1263.Title
    }, u1177.Frost, u1177.Gold, 6, 18);

    if not u1264 then
        return;
    end;

    u1177.twinCard(u1264, p1263, u1177.Frost, u1177.Gold);
    local Times = u1264.Times;
    local Sorrel = p1263.Sorrel;
    local Sable = p1263.Sable;
    local Home = p1263.Home;
    local u1265 = typeof(p1263.Body) == "Vector3" and p1263.Body or Sorrel:GetPivot().Position;
    local v1266 = typeof(p1263.LandAt) == "Vector3" and p1263.LandAt or Home.Position;
    local u1267 = u1177.twinHeight(Sorrel);
    local u1268 = u1177.twinHeight(Sable);
    local v1269 = u1177.twinParty(Home.Position + Home.LookVector * 40);
    local u1270 = u1177.twinFlat(v1269 - u1265);
    u1270:Cross(Vector3.new(0, 1, 0));
    local u1271 = u1177.twinFlat(v1266 - Home.Position);
    local u1272 = u1271:Cross(Vector3.new(0, 1, 0));

    if u1272:Dot(u1270) < 0 then
        u1272 = -u1272;
    end;

    local u1273 = (v1266 + Home.Position) / 2;
    local Position = Home.Position;
    local u1274 = u1177.twinFlat(v1269 - Position);
    local u1275 = u1274:Cross(Vector3.new(0, 1, 0));
    local u1276 = u1177.twinFlat(v1266 - u1265);
    local u1277 = u1177.twinKey(u1264);

    local function u1283() -- Line: 4321
        -- upvalues: once (ref), u1264 (copy), Times (copy), u1177 (ref), sound (ref), emit (ref), Sorrel (copy), u1265 (copy), hideParty (ref), Sable (copy), u1268 (copy), glow (ref), TweenService (ref), slowIn (ref), slowOut (ref), closeCard (ref)
        once(u1264, "Fall", Times.Start, function() -- Line: 4322
            -- upvalues: u1177 (ref), u1264 (ref), sound (ref), emit (ref), Sorrel (ref)
            u1177.twinGrade(u1264, u1177.BlightTint);
            local v1278 = sound(u1264, "HexMawDrone", 0.5, 0.85);

            if v1278 then
                v1278:SetAttribute("Slow", true);
            end;

            sound(u1264, "HexMawSwell", 0.6, 0.8);
            emit({ "Under", "Mote" }, u1177.twinHead(Sorrel), 14, u1177.Violet, 1.2, {
                Rise = 2,
                Speed = { 1, 3 }
            });
        end);
        once(u1264, "FallEnd", Times.FallEnd, function() -- Line: 4331
            -- upvalues: u1177 (ref), u1264 (ref), sound (ref), emit (ref), u1265 (ref)
            u1177.twinUngrade(u1264);
            local v1279 = u1264;
            v1279.Shake.Power = 0.4;
            v1279.Shake.Length = 0.5;
            v1279.Shake.Until = os.clock() + 0.5;
            sound(u1264, "WingDrop", 0.8, 0.75);
            emit({ "UnderRework", "Death", "Chips" }, u1265, 12, nil, 1.4);
        end);
        once(u1264, "Swoop", Times.Swoop, function() -- Line: 4337
            -- upvalues: sound (ref), u1264 (ref), hideParty (ref)
            sound(u1264, "CaveMouthWind", 0.7, 1.1);
            hideParty(u1264);
        end);
        once(u1264, "Land", Times.Land, function() -- Line: 4341
            -- upvalues: u1264 (ref)
            local v1280 = u1264;
            v1280.Shake.Power = 0.45;
            v1280.Shake.Length = 0.45;
            v1280.Shake.Until = os.clock() + 0.45;
        end);
        once(u1264, "Glint", Times.Look + 0.45, function() -- Line: 4344
            -- upvalues: u1177 (ref), Sable (ref), Sorrel (ref), u1268 (ref), u1264 (ref), glow (ref), TweenService (ref), sound (ref)
            local _, u1281 = glow(u1264, u1177.twinHead(Sable) + (Sorrel:GetPivot().Position - u1177.twinHead(Sable)).Unit * 0.12 * u1268, u1177.Frost, 2.4, 0.5 * u1268, 0.06);
            local u1282 = 0.8;
            task.delay(0.41, function() -- Line: 1372
                -- upvalues: u1281 (copy), TweenService (ref), u1282 (copy)
                if u1281.Parent then
                    TweenService:Create(u1281, TweenInfo.new(u1282 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            sound(u1264, "HexMawBraam", 0.45, 1.2);
        end);
        once(u1264, "Riser", math.max(Times.Slow - 2.96, Times.Start), function() -- Line: 4349
            -- upvalues: sound (ref), u1264 (ref)
            sound(u1264, "HexMawRiser", 0.6);
        end);
        once(u1264, "Slow", Times.Slow, function() -- Line: 4352
            -- upvalues: u1264 (ref), slowIn (ref), u1177 (ref)
            u1264.CardClosed = nil;
            slowIn(u1264, u1177.FrostTint);
        end);
        once(u1264, "SlowEnd", Times.SlowEnd, function() -- Line: 4356
            -- upvalues: slowOut (ref), u1264 (ref)
            slowOut(u1264);
        end);
        once(u1264, "CardOut", Times.CardOut, function() -- Line: 4359
            -- upvalues: u1264 (ref), closeCard (ref)
            u1264.CardClosed = os.clock();
            closeCard(u1264.Card);
        end);
    end;

    drive(u1264, function(p1284) -- Line: 4364
        -- upvalues: u1283 (copy), u1177 (ref), Sorrel (copy), Sable (copy), Times (copy), u1264 (copy), u1265 (copy), u1270 (copy), u1267 (copy), u1276 (copy), u1273 (copy), u1272 (ref), u1268 (copy), u1271 (copy), Position (copy), u1274 (copy), u1275 (copy), u1277 (copy)
        u1283();
        local v1285 = u1177.twinHead(Sorrel);
        local v1286 = u1177.twinHead(Sable);
        local v1287, v1288, v1289;

        if p1284 < Times.Swoop then
            local v1290 = u1264;
            local Start = Times.Start;
            local Swoop = Times.Swoop;
            local Times2 = v1290.Times;
            local Rate = v1290.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1290.Times;
            local Rate2 = v1290.Rate;

            if Swoop > Times3.Slow then
                if Swoop <= Times3.SlowEnd then
                    Swoop = Times3.Slow + (Swoop - Times3.Slow) * Rate2;
                else
                    Swoop = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Swoop - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1290.Times;
            local Rate3 = v1290.Rate;

            if p1284 > Times4.Slow then
                if p1284 <= Times4.SlowEnd then
                    p1284 = Times4.Slow + (p1284 - Times4.Slow) * Rate3;
                else
                    p1284 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1284 - Times4.SlowEnd);
                end;
            end;

            local v1291 = (p1284 - Start) / math.max(Swoop - Start, 0.05);
            local math_clamp_ret = math.clamp(v1291, 0, 1);
            v1287 = (u1265 + u1270 * 1.05 * u1267 + u1276 * 0.3 * u1267 + Vector3.new(0, 0.05, 0) * u1267):Lerp(u1265 + u1270 * 0.95 * u1267 + u1276 * 0.27 * u1267 + Vector3.new(0, 0.02, 0) * u1267, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v1288 = u1177.twinFollow(u1264, v1285, 0.18);
            v1289 = 46;
        elseif p1284 < Times.Land then
            v1287 = u1265 + u1270 * 0.75 * u1267 - u1276 * 0.12 * u1267 - Vector3.new(0, 0.08, 0) * u1267;
            u1177.twinCut(u1264, "SkyCut", v1286);
            v1288 = u1177.twinFollow(u1264, v1286, 0.144);
            v1289 = 60;
        elseif p1284 < Times.Step then
            local v1292 = u1264;
            local Land = Times.Land;
            local Step = Times.Step;
            local Times2 = v1292.Times;
            local Rate = v1292.Rate;

            if Land > Times2.Slow then
                if Land <= Times2.SlowEnd then
                    Land = Times2.Slow + (Land - Times2.Slow) * Rate;
                else
                    Land = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Land - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1292.Times;
            local Rate2 = v1292.Rate;

            if Step > Times3.Slow then
                if Step <= Times3.SlowEnd then
                    Step = Times3.Slow + (Step - Times3.Slow) * Rate2;
                else
                    Step = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Step - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1292.Times;
            local Rate3 = v1292.Rate;

            if p1284 > Times4.Slow then
                if p1284 <= Times4.SlowEnd then
                    p1284 = Times4.Slow + (p1284 - Times4.Slow) * Rate3;
                else
                    p1284 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1284 - Times4.SlowEnd);
                end;
            end;

            local v1293 = (p1284 - Land) / math.max(Step - Land, 0.05);
            local math_clamp_ret = math.clamp(v1293, 0, 1);
            local v1294 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            v1287 = u1265 + u1270 * 0.62 * u1267 - u1276 * 0.34 * u1267 + Vector3.new(0, 0.14, 0) * u1267 + u1276 * 0.06 * u1267 * v1294;
            local v1295 = v1286:Lerp(u1265 + Vector3.new(0, 0.12, 0) * u1267, 0.35);
            u1177.twinCut(u1264, "LookCut", v1295);
            v1288 = u1177.twinFollow(u1264, v1295, 0.24);
            v1289 = 48 - 4 * v1294;
        elseif p1284 < Times.TurnEnd then
            local v1296 = u1264;
            local Step = Times.Step;
            local TurnEnd = Times.TurnEnd;
            local Times2 = v1296.Times;
            local Rate = v1296.Rate;

            if Step > Times2.Slow then
                if Step <= Times2.SlowEnd then
                    Step = Times2.Slow + (Step - Times2.Slow) * Rate;
                else
                    Step = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Step - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1296.Times;
            local Rate2 = v1296.Rate;

            if TurnEnd > Times3.Slow then
                if TurnEnd <= Times3.SlowEnd then
                    TurnEnd = Times3.Slow + (TurnEnd - Times3.Slow) * Rate2;
                else
                    TurnEnd = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (TurnEnd - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1296.Times;
            local Rate3 = v1296.Rate;

            if p1284 > Times4.Slow then
                if p1284 <= Times4.SlowEnd then
                    p1284 = Times4.Slow + (p1284 - Times4.Slow) * Rate3;
                else
                    p1284 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1284 - Times4.SlowEnd);
                end;
            end;

            local v1297 = (p1284 - Step) / math.max(TurnEnd - Step, 0.05);
            local math_clamp_ret = math.clamp(v1297, 0, 1);
            v1287 = u1273 + u1272 * 1.35 * u1268 + Vector3.new(0, 0.42, 0) * u1268 - u1271 * 0.1 * u1268 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            local v1298 = Sable:GetPivot().Position + Vector3.new(0, 0.35, 0) * u1268;
            u1177.twinCut(u1264, "StepCut", v1298);
            v1288 = u1177.twinFollow(u1264, v1298, 0.24);
            v1289 = 56;
        else
            local v1299 = u1264;
            local TurnEnd = Times.TurnEnd;
            local End = Times.End;
            local Times2 = v1299.Times;
            local Rate = v1299.Rate;

            if TurnEnd > Times2.Slow then
                if TurnEnd <= Times2.SlowEnd then
                    TurnEnd = Times2.Slow + (TurnEnd - Times2.Slow) * Rate;
                else
                    TurnEnd = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (TurnEnd - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1299.Times;
            local Rate2 = v1299.Rate;

            if End > Times3.Slow then
                if End <= Times3.SlowEnd then
                    End = Times3.Slow + (End - Times3.Slow) * Rate2;
                else
                    End = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1299.Times;
            local Rate3 = v1299.Rate;
            local v1300;

            if p1284 <= Times4.Slow then
                v1300 = p1284;
            elseif p1284 <= Times4.SlowEnd then
                v1300 = Times4.Slow + (p1284 - Times4.Slow) * Rate3;
            else
                v1300 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1284 - Times4.SlowEnd);
            end;

            local v1301 = (v1300 - TurnEnd) / math.max(End - TurnEnd, 0.05);
            local math_clamp_ret = math.clamp(v1301, 0, 1);
            u1177.twinCut(u1264, "CardCut", v1286);
            local v1302 = u1264;
            local Slow = Times.Slow;
            local v1303 = Times.Slow + 0.25;
            local Times5 = v1302.Times;
            local Rate4 = v1302.Rate;

            if Slow > Times5.Slow then
                if Slow <= Times5.SlowEnd then
                    Slow = Times5.Slow + (Slow - Times5.Slow) * Rate4;
                else
                    Slow = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Slow - Times5.SlowEnd);
                end;
            end;

            local Times6 = v1302.Times;
            local Rate5 = v1302.Rate;

            if v1303 > Times6.Slow then
                if v1303 <= Times6.SlowEnd then
                    v1303 = Times6.Slow + (v1303 - Times6.Slow) * Rate5;
                else
                    v1303 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v1303 - Times6.SlowEnd);
                end;
            end;

            local Times7 = v1302.Times;
            local Rate6 = v1302.Rate;
            local v1304;

            if p1284 <= Times7.Slow then
                v1304 = p1284;
            elseif p1284 <= Times7.SlowEnd then
                v1304 = Times7.Slow + (p1284 - Times7.Slow) * Rate6;
            else
                v1304 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p1284 - Times7.SlowEnd);
            end;

            local v1305 = (v1304 - Slow) / math.max(v1303 - Slow, 0.05);
            local math_clamp_ret2 = math.clamp(v1305, 0, 1);
            local v1306 = u1264;
            local SlowEnd = Times.SlowEnd;
            local CardOut = Times.CardOut;
            local Times8 = v1306.Times;
            local Rate7 = v1306.Rate;

            if SlowEnd > Times8.Slow then
                if SlowEnd <= Times8.SlowEnd then
                    SlowEnd = Times8.Slow + (SlowEnd - Times8.Slow) * Rate7;
                else
                    SlowEnd = Times8.Slow + (Times8.SlowEnd - Times8.Slow) * Rate7 + (SlowEnd - Times8.SlowEnd);
                end;
            end;

            local Times9 = v1306.Times;
            local Rate8 = v1306.Rate;

            if CardOut > Times9.Slow then
                if CardOut <= Times9.SlowEnd then
                    CardOut = Times9.Slow + (CardOut - Times9.Slow) * Rate8;
                else
                    CardOut = Times9.Slow + (Times9.SlowEnd - Times9.Slow) * Rate8 + (CardOut - Times9.SlowEnd);
                end;
            end;

            local Times10 = v1306.Times;
            local Rate9 = v1306.Rate;

            if p1284 > Times10.Slow then
                if p1284 <= Times10.SlowEnd then
                    p1284 = Times10.Slow + (p1284 - Times10.Slow) * Rate9;
                else
                    p1284 = Times10.Slow + (Times10.SlowEnd - Times10.Slow) * Rate9 + (p1284 - Times10.SlowEnd);
                end;
            end;

            local v1307 = (p1284 - SlowEnd) / math.max(CardOut - SlowEnd, 0.05);
            local math_clamp_ret3 = math.clamp(v1307, 0, 1);
            v1287 = (Position + u1274 * 1.15 * u1268 + u1275 * 0.26 * u1268 + Vector3.new(0, 0.36, 0) * u1268):Lerp(Position + u1274 * 1 * u1268 + u1275 * 0.22 * u1268 + Vector3.new(0, 0.34, 0) * u1268, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v1288 = u1177.twinFollow(u1264, v1286, 0.18);
            v1289 = 50 - 6 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));
        end;

        u1177.twinLight(u1277, v1287, v1288);

        return v1287, v1288, v1289;
    end);
end;

function u1177.twinCrown(p1308) -- Line: 4403
    -- upvalues: u1177 (copy)
    local Head = p1308:FindFirstChild("Head");
    local v1309 = {};

    for _, v in u1177.CrownParts do
        local v1310;

        if Head then
            v1310 = Head:FindFirstChild(v);
        else
            v1310 = Head;
        end;

        if v1310 and v1310:IsA("BasePart") then
            table.insert(v1309, v1310);
        end;
    end;

    return v1309;
end;

function u1177.twinCrownBreak(p1311, p1312, p1313) -- Line: 4415
    -- upvalues: u1177 (copy), Debris (copy)
    local v1314 = u1177.twinCrown(p1312);

    if #v1314 == 0 then
        return nil;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "TwinsFallenCrown";
    Folder.Parent = workspace;
    p1312.Destroying:Connect(function() -- Line: 4423
        -- upvalues: Folder (copy)
        Folder:Destroy();
    end);
    Debris:AddItem(Folder, 120);
    local v1315 = Vector3.new(0, 0, 0);
    local v1316 = {
        Band = {},
        Twigs = {}
    };

    for _, v in v1314 do
        v1315 = v1315 + v.Position;
    end;

    local u1317 = v1315 / #v1314;

    for _, v in v1314 do
        local v1318 = v:Clone();
        local v1319 = v;

        for _, child in v1318:GetChildren() do
            child:Destroy();
        end;

        v1318.Anchored = true;
        v1318.CanCollide = false;
        v1318.CanQuery = false;
        v1318.CanTouch = false;
        v1318.CFrame = v1319.CFrame;
        v1318.Parent = Folder;
        v1319.LocalTransparencyModifier = 1;
        local v1320 = u1177.CrownTwigs[v1319.Name] and v1316.Twigs or v1316.Band;
        local v1321 = {
            Part = v1318,
            Offset = CFrame.new(u1317):ToObjectSpace(v1319.CFrame)
        };
        table.insert(v1320, v1321);
    end;

    local v1322 = u1177.twinHeight(p1312);
    local LookVector = p1312:GetPivot().LookVector;
    local v1323 = LookVector:Cross(Vector3.new(0, 1, 0));
    local u1324 = {
        {
            Spin = Vector3.new(2.2, 0.6, 1.4),
            Items = v1316.Band,
            Land = Vector3.new(u1317.X, p1313, u1317.Z) - LookVector * 0.32 * v1322 + v1323 * 0.12 * v1322,
            Lift = 0.06 * v1322
        },
        {
            Spin = Vector3.new(-1.6, -0.9, 2.1),
            Items = v1316.Twigs,
            Land = Vector3.new(u1317.X, p1313, u1317.Z) - LookVector * 0.2 * v1322 - v1323 * 0.24 * v1322,
            Lift = 0.1 * v1322
        }
    };

    return {
        Centre = u1317,
        Plans = u1324,
        Parts = v1314,

        Step = function(p1325) -- Line: 4456, Name: Step
            -- upvalues: u1324 (copy), u1317 (ref)
            for _, v in u1324 do
                local math_clamp_ret = math.clamp(p1325, 0, 1);
                local v1326 = math.sin(math_clamp_ret * 3.141592653589793) * v.Lift;
                local v1327 = u1317:Lerp(v.Land + Vector3.new(0, 0.25, 0), math_clamp_ret * math_clamp_ret) + Vector3.new(0, v1326, 0);
                local v1328 = v.Spin * math_clamp_ret * 3.141592653589793;
                local v1329 = CFrame.new(v1327) * CFrame.Angles(v1328.X, v1328.Y, v1328.Z);

                for _, v2 in v.Items do
                    v2.Part.CFrame = v1329 * v2.Offset;
                end;
            end;
        end
    };
end;

function u1177.twinGround(p1330, p1331) -- Line: 4471
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p1331;
    local v1332 = workspace:Raycast(p1330 + Vector3.new(0, 4, 0), Vector3.new(0, -200, 0), RaycastParams_new_ret);

    return v1332 and v1332.Position.Y or p1330.Y;
end;

function u9.TwinsDeath(p1333) -- Line: 4479
    -- upvalues: begin (copy), u1177 (copy), plain (copy), once (copy), sound (copy), glow (copy), TweenService (copy), emit (copy), hideParty (copy), drive (copy), GameSpeed (copy)
    if type(p1333) ~= "table" or (type(p1333.Times) ~= "table" or (not p1333.Sable or typeof(p1333.From) ~= "CFrame")) then
        return;
    end;

    local u1334 = begin({
        Title = "",
        Id = p1333.Id,
        Need = p1333.Need,
        Times = p1333.Times,
        Rate = p1333.Rate
    }, u1177.Frost, u1177.Gold, 6, 14);

    if not u1334 then
        return;
    end;

    plain(u1334.Card);
    local Times = u1334.Times;
    local Sable = p1333.Sable;
    local From = p1333.From;
    local u1335 = typeof(p1333.Beside) == "Vector3" and p1333.Beside or From.Position;
    local v1336;

    if typeof(p1333.Body) == "Vector3" then
        v1336 = p1333.Body or u1335;
    else
        v1336 = u1335;
    end;

    local u1337 = u1177.twinHeight(Sable);
    local v1338 = u1177.twinParty(From.Position + From.LookVector * 40);
    local u1339 = u1177.twinFlat(v1338 - From.Position);
    local u1340 = u1339:Cross(Vector3.new(0, 1, 0));
    local u1341 = u1177.twinFlat(u1335 - From.Position):Cross(Vector3.new(0, 1, 0));

    if u1341:Dot(u1339) < 0 then
        u1341 = -u1341;
    end;

    local u1342 = (Vector3.new(v1336.X, u1335.Y, v1336.Z) + u1335) / 2;
    local u1343 = u1177.twinKey(u1334);
    local u1344 = u1177.twinGround(From.Position, { workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("Players"), workspace:FindFirstChild("Allies") });
    local u1345 = nil;
    local u1346 = nil;

    local function breakCrown() -- Line: 4508
        -- upvalues: u1345 (ref), u1177 (ref), u1334 (copy), Sable (copy), u1344 (copy), u1346 (ref)
        if u1345 then
            return;
        end;

        u1345 = u1177.twinCrownBreak(u1334, Sable, u1344);
        u1346 = workspace:GetServerTimeNow();
    end;

    table.insert(u1334.Cleanup, function() -- Line: 4515
        -- upvalues: u1345 (ref), u1177 (ref), u1334 (copy), Sable (copy), u1344 (copy), u1346 (ref)
        if not u1345 then
            u1345 = u1177.twinCrownBreak(u1334, Sable, u1344);
            u1346 = workspace:GetServerTimeNow();
        end;

        if u1345 then
            u1345.Step(1);
        end;
    end);

    local function u1354() -- Line: 4521
        -- upvalues: once (ref), u1334 (copy), Times (copy), sound (ref), u1345 (ref), u1177 (ref), Sable (copy), u1344 (copy), u1346 (ref), u1337 (copy), glow (ref), TweenService (ref), emit (ref), hideParty (ref), u1335 (copy)
        once(u1334, "Drone", Times.Start, function() -- Line: 4522
            -- upvalues: sound (ref), u1334 (ref)
            local v1347 = sound(u1334, "HexMawDrone", 0.5, 1.05);

            if v1347 then
                v1347:SetAttribute("Slow", true);
            end;

            sound(u1334, "SableHurt", 0.9, 0.85);
        end);
        once(u1334, "Crack", Times.Crack, function() -- Line: 4529
            -- upvalues: u1345 (ref), u1177 (ref), u1334 (ref), Sable (ref), u1344 (ref), u1346 (ref), u1337 (ref), sound (ref), glow (ref), TweenService (ref), emit (ref)
            if not u1345 then
                u1345 = u1177.twinCrownBreak(u1334, Sable, u1344);
                u1346 = workspace:GetServerTimeNow();
            end;

            local v1348 = u1345 and u1345.Centre or u1177.twinHead(Sable) + Vector3.new(0, 0.1, 0) * u1337;
            sound(u1334, "CrownCrack", 1, 0.9);
            local _, u1349 = glow(u1334, v1348, u1177.Gold, 2.6, 0.7 * u1337, 0.05);
            local u1350 = 0.9;
            task.delay(0.3, function() -- Line: 1372
                -- upvalues: u1349 (copy), TweenService (ref), u1350 (copy)
                if u1349.Parent then
                    TweenService:Create(u1349, TweenInfo.new(u1350 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            emit({ "Under", "Mote" }, v1348, 18, u1177.Gold, 1.2, {
                Speed = { 3, 8 }
            });
            emit({ "UnderRework", "Death", "Gold" }, v1348, 10, nil, 0.8);
            local v1351 = u1334;
            v1351.Shake.Power = 0.3;
            v1351.Shake.Length = 0.35;
            v1351.Shake.Until = os.clock() + 0.35;
        end);
        once(u1334, "Spill", Times.Spill, function() -- Line: 4538
            -- upvalues: Sable (ref), u1337 (ref), sound (ref), u1334 (ref), emit (ref), u1177 (ref)
            local v1352 = Sable:GetPivot().Position + Vector3.new(0, 0.12, 0) * u1337 + Sable:GetPivot().LookVector * 0.1 * u1337;
            sound(u1334, "CoinSpill", 0.9, 0.95);
            sound(u1334, "SwindlerCoins", 0.7, 0.9);
            emit({ "UnderRework", "Death", "Gold" }, v1352, 22, nil, 1);
            emit({ "Under", "Mote" }, v1352, 12, u1177.Gold, 1, {
                Speed = { 2, 6 }
            });
        end);
        once(u1334, "CrownLand", (Times.Crack + Times.Stagger) / 2 + 0.2, function() -- Line: 4545
            -- upvalues: sound (ref), u1334 (ref)
            sound(u1334, "CoinGrab", 0.7, 0.8);
            sound(u1334, "CrownCrack", 0.35, 1.3);
        end);
        once(u1334, "Stagger", Times.Stagger, function() -- Line: 4549
            -- upvalues: sound (ref), u1334 (ref)
            sound(u1334, "WingDrop", 0.7, 0.8);
        end);
        once(u1334, "Collapse", Times.Collapse, function() -- Line: 4552
            -- upvalues: hideParty (ref), u1334 (ref), sound (ref)
            hideParty(u1334);
            sound(u1334, "HexMawSwell", 0.6, 0.85);
        end);
        once(u1334, "Slow", Times.Slow, function() -- Line: 4556
            -- upvalues: u1177 (ref), u1334 (ref), sound (ref), emit (ref), u1335 (ref), u1337 (ref)
            u1177.twinGrade(u1334, u1177.FrostTint);
            local v1353 = u1334;
            v1353.Shake.Power = 0.5;
            v1353.Shake.Length = 0.5;
            v1353.Shake.Until = os.clock() + 0.5;
            sound(u1334, "WingDrop", 1, 0.6);
            emit({ "UnderRework", "Death", "Chips" }, u1335, 16, nil, 1.6);
            emit({ "UnderRework", "Death", "Mist" }, u1335 + Vector3.new(0, 0.1, 0) * u1337, 4, nil, 1);
        end);
        once(u1334, "SlowEnd", Times.SlowEnd, function() -- Line: 4563
            -- upvalues: u1177 (ref), u1334 (ref)
            u1177.twinUngrade(u1334);
        end);
    end;

    drive(u1334, function(p1355) -- Line: 4567
        -- upvalues: u1354 (copy), u1345 (ref), u1346 (ref), u1334 (copy), GameSpeed (ref), u1177 (ref), Sable (copy), Times (copy), From (copy), u1339 (copy), u1337 (copy), u1340 (copy), u1335 (copy), u1341 (ref), u1342 (copy), u1343 (copy)
        u1354();

        if u1345 and u1346 then
            local Step = u1345.Step;
            local v1356 = u1334;
            local v1357 = u1346;
            local v1358 = u1346 + GameSpeed.Time(1.3);
            local Times2 = v1356.Times;
            local Rate = v1356.Rate;

            if v1357 > Times2.Slow then
                if v1357 <= Times2.SlowEnd then
                    v1357 = Times2.Slow + (v1357 - Times2.Slow) * Rate;
                else
                    v1357 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (v1357 - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1356.Times;
            local Rate2 = v1356.Rate;

            if v1358 > Times3.Slow then
                if v1358 <= Times3.SlowEnd then
                    v1358 = Times3.Slow + (v1358 - Times3.Slow) * Rate2;
                else
                    v1358 = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (v1358 - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1356.Times;
            local Rate3 = v1356.Rate;
            local v1359;

            if p1355 <= Times4.Slow then
                v1359 = p1355;
            elseif p1355 <= Times4.SlowEnd then
                v1359 = Times4.Slow + (p1355 - Times4.Slow) * Rate3;
            else
                v1359 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1355 - Times4.SlowEnd);
            end;

            local v1360 = (v1359 - v1357) / math.max(v1358 - v1357, 0.01);
            Step((math.clamp(v1360, 0, 1)));
        end;

        local v1361 = u1177.twinHead(Sable);
        local v1362, v1363, v1364;

        if p1355 < Times.Stagger then
            local v1365 = u1334;
            local Start = Times.Start;
            local Stagger = Times.Stagger;
            local Times2 = v1365.Times;
            local Rate = v1365.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1365.Times;
            local Rate2 = v1365.Rate;

            if Stagger > Times3.Slow then
                if Stagger <= Times3.SlowEnd then
                    Stagger = Times3.Slow + (Stagger - Times3.Slow) * Rate2;
                else
                    Stagger = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Stagger - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1365.Times;
            local Rate3 = v1365.Rate;

            if p1355 > Times4.Slow then
                if p1355 <= Times4.SlowEnd then
                    p1355 = Times4.Slow + (p1355 - Times4.Slow) * Rate3;
                else
                    p1355 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1355 - Times4.SlowEnd);
                end;
            end;

            local v1366 = (p1355 - Start) / math.max(Stagger - Start, 0.05);
            local math_clamp_ret = math.clamp(v1366, 0, 1);
            v1362 = (From.Position + u1339 * 0.95 * u1337 + u1340 * 0.3 * u1337 + Vector3.new(0, 0.2, 0) * u1337):Lerp(From.Position + u1339 * 0.82 * u1337 + u1340 * 0.26 * u1337 + Vector3.new(0, 0.18, 0) * u1337, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v1363 = u1177.twinFollow(u1334, v1361 - Vector3.new(0, 0.05, 0) * u1337, 1);
            v1364 = 46;
        elseif p1355 < Times.Collapse then
            local v1367 = Sable:GetPivot().Position + Vector3.new(0, 0.3, 0) * u1337;
            local v1368 = (From.Position + u1335) / 2;
            u1177.twinCut(u1334, "StaggerCut", v1367);
            v1362 = v1368 + u1341 * 1.4 * u1337 + Vector3.new(0, 0.3, 0) * u1337;
            v1363 = u1177.twinFollow(u1334, v1367, 0.24);
            v1364 = 52;
        else
            local v1369 = u1334;
            local v1370 = Times.Collapse + 0.6;
            local End = Times.End;
            local Times2 = v1369.Times;
            local Rate = v1369.Rate;

            if v1370 > Times2.Slow then
                if v1370 <= Times2.SlowEnd then
                    v1370 = Times2.Slow + (v1370 - Times2.Slow) * Rate;
                else
                    v1370 = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (v1370 - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1369.Times;
            local Rate2 = v1369.Rate;

            if End > Times3.Slow then
                if End <= Times3.SlowEnd then
                    End = Times3.Slow + (End - Times3.Slow) * Rate2;
                else
                    End = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (End - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1369.Times;
            local Rate3 = v1369.Rate;

            if p1355 > Times4.Slow then
                if p1355 <= Times4.SlowEnd then
                    p1355 = Times4.Slow + (p1355 - Times4.Slow) * Rate3;
                else
                    p1355 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1355 - Times4.SlowEnd);
                end;
            end;

            local v1371 = (p1355 - v1370) / math.max(End - v1370, 0.05);
            local math_clamp_ret = math.clamp(v1371, 0, 1);
            local v1372 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            local v1373 = (u1335 + Vector3.new(0, 0.45, 0) * u1337):Lerp(u1342:Lerp(u1335, 0.4) - Vector3.new(0, 0.1, 0) * u1337, v1372);
            u1177.twinCut(u1334, "CollapseCut", u1335 + Vector3.new(0, 0.2, 0) * u1337);
            v1362 = (u1335 + u1341 * 1.4 * u1337 + Vector3.new(0, 0.35, 0) * u1337):Lerp(u1342 + u1341 * 1.1 * u1337 + Vector3.new(0, 1.2, 0) * u1337, v1372);
            v1363 = u1177.twinFollow(u1334, v1373, 0.12);
            v1364 = 50;
        end;

        u1177.twinLight(u1343, v1362, v1363);

        return v1362, v1363, v1364;
    end);
end;

function u9.TwinsFallen(p1374) -- Line: 4597
    -- upvalues: makeGui (copy), plain (copy), tint (copy), u1177 (copy), layout (copy), spawnMotes (copy), openCard (copy), RunService (copy), stepMotes (copy), sound (copy), closeCard (copy)
    local u1375 = makeGui("TwinsFallen", 60);

    if not u1375 then
        return;
    end;

    u1375.BarTop.Visible = false;
    u1375.BarBottom.Visible = false;
    u1375.Skip.Visible = false;
    local v1376 = type(p1374) == "table" and p1374 and p1374 or {};
    local FallenCard = u1375.FallenCard;
    plain(FallenCard);
    tint(FallenCard, u1177.Frost, u1177.Gold);
    layout(FallenCard, v1376.Title or "Crown Unclaimed");
    u1177.twinEyebrow(FallenCard, v1376.Eyebrow or "Sable", u1177.Frost);
    local u1377 = spawnMotes(FallenCard, 12, 12);
    openCard(FallenCard, false);
    local os_clock_ret = os.clock();
    local u1378 = nil;
    u1378 = RunService.RenderStepped:Connect(function() -- Line: 4615
        -- upvalues: FallenCard (copy), u1378 (ref), os_clock_ret (copy), stepMotes (ref), u1377 (copy)
        if not FallenCard.Parent then
            u1378:Disconnect();

            return;
        end;

        local v1379 = os.clock() - os_clock_ret;
        stepMotes(u1377, v1379, math.clamp(v1379 / 0.9, 0, 1) * (1 - math.clamp((v1379 - 3.8) / 1.4, 0, 1)));
    end);
    sound(nil, "VictorySting", 1);
    task.delay(3.8, function() -- Line: 4625
        -- upvalues: closeCard (ref), FallenCard (copy)
        closeCard(FallenCard, 1.4);
    end);
    task.delay(5.499999999999999, function() -- Line: 4628
        -- upvalues: u1375 (copy)
        u1375:Destroy();
    end);
end;

function u1177.dropCast(p1380) -- Line: 4633
    -- upvalues: fxFolder (copy)
    local v1381 = fxFolder(p1380);
    local v1382 = {};

    for _, v in { "Players", "Allies" } do
        local v1383 = workspace:FindFirstChild(v);

        for _, v2 in v1383 and v1383:GetChildren() or {} do
            if v2:IsA("Model") and v2:FindFirstChild("HumanoidRootPart") then
                local Archivable = v2.Archivable;
                v2.Archivable = true;
                local success, result = pcall(v2.Clone, v2);
                v2.Archivable = Archivable;

                if success and result then
                    for _, descendant in result:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = true;
                            descendant.CanCollide = false;
                            descendant.CanQuery = false;
                            descendant.CanTouch = false;
                            descendant.LocalTransparencyModifier = 0;
                        elseif descendant:IsA("BaseScript") or (descendant:IsA("ModuleScript") or descendant:IsA("BillboardGui")) then
                            descendant:Destroy();
                        end;
                    end;

                    local v1384 = result:FindFirstChildOfClass("Humanoid");

                    if v1384 then
                        v1384.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    end;

                    local v1385 = {
                        Model = result,
                        Home = v2:GetPivot()
                    };
                    local v1386 = math.random() * 2 - 1;
                    local v1387 = math.random() * 1.2 - 0.6;
                    local v1388 = math.random() * 2 - 1;
                    v1385.Spin = Vector3.new(v1386, v1387, v1388) * 4;
                    v1385.Folder = v1381;
                    table.insert(v1382, v1385);
                end;
            end;
        end;
    end;

    return v1382;
end;

function u1177.dropPlace(p1389, p1390, p1391, p1392) -- Line: 4668
    local CFrame_Angles_ret = CFrame.Angles(p1389.Spin.X * p1391, p1389.Spin.Y * p1391, p1389.Spin.Z * p1391);

    if p1392 then
        CFrame_Angles_ret = CFrame.Angles(-1.4660765716752369, p1389.Spin.Y, 0);
    end;

    if not p1389.Model.Parent then
        p1389.Model.Parent = p1389.Folder;
    end;

    p1389.Model:PivotTo(CFrame.new(p1390) * p1389.Home.Rotation * CFrame_Angles_ret);
end;

function u1177.dropFade(p1393) -- Line: 4679
    -- upvalues: LocalPlayer (copy), TweenService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "TwinsDropFade";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 61;
    ScreenGui.ResetOnSpawn = false;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    TweenService:Create(Frame, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        BackgroundTransparency = 0
    }):Play();
    task.delay(0.45 + p1393, function() -- Line: 4693
        -- upvalues: TweenService (ref), Frame (copy), ScreenGui (copy)
        local v1394 = TweenService:Create(Frame, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        });
        v1394.Completed:Connect(function() -- Line: 4695
            -- upvalues: ScreenGui (ref)
            ScreenGui:Destroy();
        end);
        v1394:Play();
    end);
    task.delay(4, function() -- Line: 4700
        -- upvalues: ScreenGui (copy)
        if ScreenGui.Parent then
            ScreenGui:Destroy();
        end;
    end);
end;

function u9.TwinsDrop(p1395) -- Line: 4707
    -- upvalues: begin (copy), u1177 (copy), plain (copy), fxFolder (copy), once (copy), sound (copy), emit (copy), hideParty (copy), GameSpeed (copy), drive (copy)
    if type(p1395) ~= "table" or (type(p1395.Times) ~= "table" or typeof(p1395.Pivot) ~= "CFrame") then
        return;
    end;

    local u1396 = begin({
        Title = "",
        Id = p1395.Id,
        Need = p1395.Need,
        Times = p1395.Times,
        Rate = p1395.Rate
    }, u1177.Gold, u1177.Gold, 4, 6);

    if not u1396 then
        return;
    end;

    plain(u1396.Card);
    u1396.CutOut = true;
    local Times = u1396.Times;
    local Pivot = p1395.Pivot;
    local u1397 = u1177.dropCast(u1396);
    local math_max_ret = math.max(#u1397, 1);
    local v1398 = Vector3.new(0, 0, 0);

    local function at(p1399, p1400, p1401) -- Line: 4720
        -- upvalues: Pivot (copy)
        return Pivot:PointToWorldSpace((Vector3.new(p1399, p1400, p1401)));
    end;

    for _, v in u1397 do
        v1398 = v1398 + v.Home.Position;
    end;

    local u1402 = #u1397 > 0 and v1398 / #u1397 or Pivot:PointToWorldSpace(Vector3.new(0, 373, -18));
    local u1403 = u1177.twinFlat(u1402 - Pivot.Position);
    local u1404 = u1403:Cross(Vector3.new(0, 1, 0));
    local v1405 = type(p1395.Spawns) == "table" and (p1395.Spawns or {}) or {};
    local u1406 = {};
    local v1407 = Vector3.new(0, 0, 0);

    for i = 1, math_max_ret do
        local v1408 = v1405[(i - 1) % math.max(#v1405, 1) + 1];
        local v1409 = typeof(v1408) == "CFrame" and v1408.Position or Pivot:PointToWorldSpace((Vector3.new(i * 4 + 70, 53, -124)));
        u1406[i] = v1409 + Vector3.new(0, 0.9, 0);
        v1407 = v1407 + v1409;
        local _ = i;
    end;

    local u1410 = v1407 / math_max_ret;
    local v1411 = u1177.twinFlat(u1410 - Pivot.Position);
    local v1412 = v1411:Cross(Vector3.new(0, 1, 0));
    local u1413 = u1410 + v1411 * 22 + v1412 * 9 + Vector3.new(0, 7, 0);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Players"), workspace:FindFirstChild("Allies"), (fxFolder(u1396)) };
    local v1414 = u1410 + Vector3.new(0, 4, 0);

    for _, v in {
        -v1411 * 18 - v1412 * 8 + Vector3.new(0, 14, 0),
        v1411 * 22 + v1412 * 9 + Vector3.new(0, 7, 0),
        -v1411 * 16 + v1412 * 4 + Vector3.new(0, 8, 0),
        v1412 * 22 + Vector3.new(0, 8, 0),
        -v1412 * 22 + Vector3.new(0, 8, 0),
        v1411 * 14 + Vector3.new(0, 16, 0),
        -v1411 * 10 + Vector3.new(0, 18, 0),
        Vector3.new(0, 26, 0) + v1411 * 6
    } do
        local v1415 = u1410 + v;

        if not workspace:Raycast(v1415, v1414 - v1415, RaycastParams_new_ret) and #workspace:GetPartBoundsInRadius(v1415, 1.5) == 0 then
            u1413 = v1415;
            break;
        end;
    end;

    local v1416 = (u1413 - u1410) * Vector3.new(1, 0, 1);

    if v1416.Magnitude > 0.1 then
        v1411 = v1416.Unit or v1411;
    end;

    local u1417 = v1411;
    table.insert(u1396.Cleanup, function() -- Line: 4762
        -- upvalues: u1397 (copy)
        for _, v in u1397 do
            v.Model:Destroy();
        end;
    end);
    local u1418 = u1177.twinKey(u1396);

    local function u1423() -- Line: 4768
        -- upvalues: once (ref), u1396 (copy), Times (copy), sound (ref), emit (ref), u1402 (ref), hideParty (ref), Pivot (copy), math_max_ret (copy), u1406 (copy), u1410 (ref), GameSpeed (ref), u1177 (ref)
        once(u1396, "Rumble", Times.Start, function() -- Line: 4769
            -- upvalues: sound (ref), u1396 (ref)
            sound(u1396, "CaveRumble", 0.9, 0.85);
            sound(u1396, "WardenCreak", 0.8, 0.7);
            local v1419 = u1396;
            v1419.Shake.Power = 0.25;
            v1419.Shake.Length = 1;
            v1419.Shake.Until = os.clock() + 1;
        end);
        once(u1396, "Crack", Times.Crack, function() -- Line: 4774
            -- upvalues: sound (ref), u1396 (ref), emit (ref), u1402 (ref)
            sound(u1396, "BarkCollapse", 1, 0.9);
            sound(u1396, "GeodeCrack", 0.8, 0.8);
            emit({ "UnderRework", "Death", "Chips" }, u1402, 14, nil, 1.4);
            local v1420 = u1396;
            v1420.Shake.Power = 0.45;
            v1420.Shake.Length = 0.8;
            v1420.Shake.Until = os.clock() + 0.8;
        end);
        once(u1396, "Give", Times.Give, function() -- Line: 4780
            -- upvalues: hideParty (ref), u1396 (ref), sound (ref), emit (ref), u1402 (ref)
            hideParty(u1396);
            sound(u1396, "WallCollapse", 1, 0.85);
            sound(u1396, "StaffWhoosh", 1, 0.55);
            emit({ "UnderRework", "Death", "Chips" }, u1402 - Vector3.new(0, 6, 0), 24, nil, 1.8);
            emit({ "UnderRework", "Death", "Mist" }, u1402 - Vector3.new(0, 8, 0), 6, nil, 1.6);
            emit({ "UnderRework", "Death", "Gold" }, u1402 - Vector3.new(0, 6, 0), 14, nil, 1.2);
            local v1421 = u1396;
            v1421.Shake.Power = 0.8;
            v1421.Shake.Length = 0.6;
            v1421.Shake.Until = os.clock() + 0.6;
        end);
        once(u1396, "Hall", Times.Hall, function() -- Line: 4789
            -- upvalues: sound (ref), u1396 (ref), emit (ref), Pivot (ref)
            sound(u1396, "StaffWhoosh", 1, 0.7);
            sound(u1396, "CaveCreak", 0.7, 1.2);
            emit({ "UnderRework", "Death", "Chips" }, Pivot:PointToWorldSpace(Vector3.new(0, 240, 0)), 18, nil, 1.4);
        end);
        once(u1396, "Roots", Times.Roots, function() -- Line: 4794
            -- upvalues: sound (ref), u1396 (ref)
            sound(u1396, "StaffWhoosh", 0.9, 0.5);
        end);
        once(u1396, "Land", Times.Land, function() -- Line: 4797
            -- upvalues: sound (ref), u1396 (ref), math_max_ret (ref), emit (ref), u1406 (ref), u1410 (ref)
            sound(u1396, "DeadfallBonk", 1, 1);
            sound(u1396, "BluntThud", 1, 0.8);
            sound(u1396, "WaystationThud", 0.8, 1);

            for i = 1, math_max_ret do
                emit({ "UnderRework", "Death", "Chips" }, u1406[i], 10, nil, 1.1);
                emit({ "UnderRework", "Death", "Gold" }, u1406[i] + Vector3.new(0, 1, 0), 8, nil, 0.9);
                local _ = i;
            end;

            emit({ "UnderRework", "Death", "Mist" }, u1410 + Vector3.new(0, 1, 0), 4, nil, 1.4);
            local v1422 = u1396;
            v1422.Shake.Power = 0.6;
            v1422.Shake.Length = 0.45;
            v1422.Shake.Until = os.clock() + 0.45;
        end);
        once(u1396, "Coins", Times.Land + GameSpeed.Time(0.5), function() -- Line: 4808
            -- upvalues: sound (ref), u1396 (ref), emit (ref), u1410 (ref), u1177 (ref)
            sound(u1396, "CoinSpill", 0.8, 1);
            sound(u1396, "SwindlerCoins", 0.6, 1.1);
            emit({ "Under", "Mote" }, u1410 + Vector3.new(0, 10, 0), 16, u1177.Gold, 1.2, {
                Speed = { 2, 6 }
            });
        end);
        once(u1396, "Fade", Times.End - GameSpeed.Time(0.5), function() -- Line: 4813
            -- upvalues: u1177 (ref)
            u1177.dropFade(0.35);
        end);
    end;

    drive(u1396, function(p1424) -- Line: 4817
        -- upvalues: u1423 (copy), Times (copy), u1396 (copy), u1402 (ref), u1403 (copy), u1404 (copy), u1177 (ref), u1397 (copy), Pivot (copy), math_max_ret (copy), at (copy), u1406 (copy), GameSpeed (ref), u1410 (ref), u1413 (ref), u1417 (ref), u1418 (copy)
        u1423();
        local v1425, v1426, v1427;

        if p1424 < Times.Give then
            local v1428 = u1396;
            local Start = Times.Start;
            local Give = Times.Give;
            local Times2 = v1428.Times;
            local Rate = v1428.Rate;

            if Start > Times2.Slow then
                if Start <= Times2.SlowEnd then
                    Start = Times2.Slow + (Start - Times2.Slow) * Rate;
                else
                    Start = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Start - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1428.Times;
            local Rate2 = v1428.Rate;

            if Give > Times3.Slow then
                if Give <= Times3.SlowEnd then
                    Give = Times3.Slow + (Give - Times3.Slow) * Rate2;
                else
                    Give = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Give - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1428.Times;
            local Rate3 = v1428.Rate;

            if p1424 > Times4.Slow then
                if p1424 <= Times4.SlowEnd then
                    p1424 = Times4.Slow + (p1424 - Times4.Slow) * Rate3;
                else
                    p1424 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1424 - Times4.SlowEnd);
                end;
            end;

            local v1429 = (p1424 - Start) / math.max(Give - Start, 0.05);
            local math_clamp_ret = math.clamp(v1429, 0, 1);
            v1425 = (u1402 + u1403 * 20 + u1404 * 8 + Vector3.new(0, 9, 0)):Lerp(u1402 + u1403 * 15 + u1404 * 6 + Vector3.new(0, 7, 0), math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v1426 = u1177.twinFollow(u1396, u1402 + Vector3.new(0, 1.5, 0), 1);
            v1427 = 55;
        elseif p1424 < Times.Hall then
            local v1430 = u1396;
            local Give = Times.Give;
            local Hall = Times.Hall;
            local Times2 = v1430.Times;
            local Rate = v1430.Rate;

            if Give > Times2.Slow then
                if Give <= Times2.SlowEnd then
                    Give = Times2.Slow + (Give - Times2.Slow) * Rate;
                else
                    Give = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Give - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1430.Times;
            local Rate2 = v1430.Rate;

            if Hall > Times3.Slow then
                if Hall <= Times3.SlowEnd then
                    Hall = Times3.Slow + (Hall - Times3.Slow) * Rate2;
                else
                    Hall = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Hall - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1430.Times;
            local Rate3 = v1430.Rate;

            if p1424 > Times4.Slow then
                if p1424 <= Times4.SlowEnd then
                    p1424 = Times4.Slow + (p1424 - Times4.Slow) * Rate3;
                else
                    p1424 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1424 - Times4.SlowEnd);
                end;
            end;

            local v1431 = (p1424 - Give) / math.max(Hall - Give, 0.01);
            local math_clamp_ret = math.clamp(v1431, 0, 1);
            local v1432 = math_clamp_ret * math_clamp_ret;
            local v1433 = Vector3.new(0, 0, 0);

            for _, v in u1397 do
                local Position = v.Home.Position;
                local v1434 = Position + u1177.twinFlat(Position - u1402) * 5 * math_clamp_ret - Vector3.new(0, 1, 0) * (78 * v1432);
                u1177.dropPlace(v, v1434, math_clamp_ret * 2);
                v1433 = v1433 + v1434;
            end;

            u1177.twinCut(u1396, "BelowCut", u1402 - Vector3.new(0, 10, 0));
            v1425 = Pivot:PointToWorldSpace(Vector3.new(0, 326, 0)) + u1403 * 36 + u1404 * 14;
            v1426 = u1177.twinFollow(u1396, #u1397 > 0 and v1433 / #u1397 or u1402, 0.36);
            v1427 = 64;
        elseif p1424 < Times.Roots then
            local v1435 = u1396;
            local Hall = Times.Hall;
            local Roots = Times.Roots;
            local Times2 = v1435.Times;
            local Rate = v1435.Rate;

            if Hall > Times2.Slow then
                if Hall <= Times2.SlowEnd then
                    Hall = Times2.Slow + (Hall - Times2.Slow) * Rate;
                else
                    Hall = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Hall - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1435.Times;
            local Rate2 = v1435.Rate;

            if Roots > Times3.Slow then
                if Roots <= Times3.SlowEnd then
                    Roots = Times3.Slow + (Roots - Times3.Slow) * Rate2;
                else
                    Roots = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Roots - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1435.Times;
            local Rate3 = v1435.Rate;

            if p1424 > Times4.Slow then
                if p1424 <= Times4.SlowEnd then
                    p1424 = Times4.Slow + (p1424 - Times4.Slow) * Rate3;
                else
                    p1424 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1424 - Times4.SlowEnd);
                end;
            end;

            local v1436 = (p1424 - Hall) / math.max(Roots - Hall, 0.01);
            local math_clamp_ret = math.clamp(v1436, 0, 1);
            local v1437 = Vector3.new(0, 0, 0);

            for i, v in u1397 do
                local v1438 = i / math_max_ret * 3.141592653589793 * 2 + 0.6;
                local v1439 = math.cos(v1438) * 10;
                local v1440 = math.sin(v1438) * 10;
                local v1441 = Pivot:PointToWorldSpace((Vector3.new(v1439, 250 - 92 * (math_clamp_ret * math_clamp_ret * 0.6 + math_clamp_ret * 0.4), v1440)));
                u1177.dropPlace(v, v1441, 2 + math_clamp_ret * 2);
                v1437 = v1437 + v1441;
            end;

            local v1442 = #u1397 > 0 and v1437 / #u1397 or Pivot:PointToWorldSpace(Vector3.new(0, 200, 0));
            u1177.twinCut(u1396, "HallCut", at(0, 236, 0));
            v1425 = Pivot:PointToWorldSpace(Vector3.new(17, 154, 11));
            v1426 = u1177.twinFollow(u1396, v1442, 0.24);
            v1427 = 72;
        else
            local v1443 = Times.Land <= p1424;
            local v1444 = u1396;
            local Roots = Times.Roots;
            local Land = Times.Land;
            local Times2 = v1444.Times;
            local Rate = v1444.Rate;

            if Roots > Times2.Slow then
                if Roots <= Times2.SlowEnd then
                    Roots = Times2.Slow + (Roots - Times2.Slow) * Rate;
                else
                    Roots = Times2.Slow + (Times2.SlowEnd - Times2.Slow) * Rate + (Roots - Times2.SlowEnd);
                end;
            end;

            local Times3 = v1444.Times;
            local Rate2 = v1444.Rate;

            if Land > Times3.Slow then
                if Land <= Times3.SlowEnd then
                    Land = Times3.Slow + (Land - Times3.Slow) * Rate2;
                else
                    Land = Times3.Slow + (Times3.SlowEnd - Times3.Slow) * Rate2 + (Land - Times3.SlowEnd);
                end;
            end;

            local Times4 = v1444.Times;
            local Rate3 = v1444.Rate;
            local v1445;

            if p1424 <= Times4.Slow then
                v1445 = p1424;
            elseif p1424 <= Times4.SlowEnd then
                v1445 = Times4.Slow + (p1424 - Times4.Slow) * Rate3;
            else
                v1445 = Times4.Slow + (Times4.SlowEnd - Times4.Slow) * Rate3 + (p1424 - Times4.SlowEnd);
            end;

            local v1446 = (v1445 - Roots) / math.max(Land - Roots, 0.01);
            local math_clamp_ret = math.clamp(v1446, 0, 1);

            for i, v in u1397 do
                local v1447 = u1406[i];

                if v1443 then
                    local v1448 = u1396;
                    local Land2 = Times.Land;
                    local v1449 = Times.Land + GameSpeed.Time(0.45);
                    local Times5 = v1448.Times;
                    local Rate4 = v1448.Rate;

                    if Land2 > Times5.Slow then
                        if Land2 <= Times5.SlowEnd then
                            Land2 = Times5.Slow + (Land2 - Times5.Slow) * Rate4;
                        else
                            Land2 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Land2 - Times5.SlowEnd);
                        end;
                    end;

                    local Times6 = v1448.Times;
                    local Rate5 = v1448.Rate;

                    if v1449 > Times6.Slow then
                        if v1449 <= Times6.SlowEnd then
                            v1449 = Times6.Slow + (v1449 - Times6.Slow) * Rate5;
                        else
                            v1449 = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (v1449 - Times6.SlowEnd);
                        end;
                    end;

                    local Times7 = v1448.Times;
                    local Rate6 = v1448.Rate;
                    local v1450;

                    if p1424 <= Times7.Slow then
                        v1450 = p1424;
                    elseif p1424 <= Times7.SlowEnd then
                        v1450 = Times7.Slow + (p1424 - Times7.Slow) * Rate6;
                    else
                        v1450 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p1424 - Times7.SlowEnd);
                    end;

                    local v1451 = (v1450 - Land2) / math.max(v1449 - Land2, 0.01);
                    local v1452 = math.clamp(v1451, 0, 1) * 3.141592653589793;
                    local math_sin_ret = math.sin(v1452);
                    local v1453 = math.max(0, math_sin_ret) * 1.6;
                    u1177.dropPlace(v, v1447 + Vector3.new(0, 1, 0) * v1453, 0, true);
                else
                    u1177.dropPlace(v, v1447 + Vector3.new(0, 1, 0) * (64 * (1 - math_clamp_ret * math_clamp_ret)), 4 + math_clamp_ret * 2);
                end;
            end;

            u1177.twinCut(u1396, "RootCut", u1410 + Vector3.new(0, 14, 0));
            local v1454 = u1396;
            local Roots2 = Times.Roots;
            local End = Times.End;
            local Times5 = v1454.Times;
            local Rate4 = v1454.Rate;

            if Roots2 > Times5.Slow then
                if Roots2 <= Times5.SlowEnd then
                    Roots2 = Times5.Slow + (Roots2 - Times5.Slow) * Rate4;
                else
                    Roots2 = Times5.Slow + (Times5.SlowEnd - Times5.Slow) * Rate4 + (Roots2 - Times5.SlowEnd);
                end;
            end;

            local Times6 = v1454.Times;
            local Rate5 = v1454.Rate;

            if End > Times6.Slow then
                if End <= Times6.SlowEnd then
                    End = Times6.Slow + (End - Times6.Slow) * Rate5;
                else
                    End = Times6.Slow + (Times6.SlowEnd - Times6.Slow) * Rate5 + (End - Times6.SlowEnd);
                end;
            end;

            local Times7 = v1454.Times;
            local Rate6 = v1454.Rate;

            if p1424 > Times7.Slow then
                if p1424 <= Times7.SlowEnd then
                    p1424 = Times7.Slow + (p1424 - Times7.Slow) * Rate6;
                else
                    p1424 = Times7.Slow + (Times7.SlowEnd - Times7.Slow) * Rate6 + (p1424 - Times7.SlowEnd);
                end;
            end;

            local v1455 = (p1424 - Roots2) / math.max(End - Roots2, 0.01);
            local math_clamp_ret2 = math.clamp(v1455, 0, 1);
            v1425 = u1413 + u1417 * math_clamp_ret2 * 3 + Vector3.new(0, 1, 0) * math_clamp_ret2 * 2;
            v1426 = u1177.twinFollow(u1396, u1410 + Vector3.new(0, 1, 0) * (v1443 and 2 or 10), 0.12);
            v1427 = 58;
        end;

        u1177.twinLight(u1418, v1425, v1426);

        return v1425, v1426, v1427;
    end);
end;

return u9;
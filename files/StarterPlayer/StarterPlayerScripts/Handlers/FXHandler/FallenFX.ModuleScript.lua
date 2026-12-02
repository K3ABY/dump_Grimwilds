-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local FX = game.ReplicatedStorage.Storage.FX;
local RunService = game:GetService("RunService");
local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 140);
local Color3_fromRGB_ret2 = Color3.fromRGB(226, 44, 56);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 92, 70);
local v1 = {};
local u2 = nil;

local function getRigs() -- Line: 19
    -- upvalues: u2 (ref)
    if not u2 then
        u2 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    return u2;
end;

local function template(p3) -- Line: 26
    -- upvalues: FX (copy)
    local Fallen = FX.Skills:FindFirstChild("Fallen");

    if Fallen then
        Fallen = Fallen:FindFirstChild(p3);
    end;

    return Fallen;
end;

local function glowOf(p4) -- Line: 31
    -- upvalues: Color3_fromRGB_ret (copy)
    if p4 then
        p4 = p4:GetAttribute("TrimGlow");
    end;

    return typeof(p4) == "Color3" and p4 and p4 or Color3_fromRGB_ret;
end;

local function trimEffect(p5, p6) -- Line: 36
    for _, descendant in p5:GetDescendants() do
        local Attribute = descendant:GetAttribute("TrimGlow");

        if Attribute and descendant:IsA("ParticleEmitter") then
            descendant.Color = ColorSequence.new(p6:Lerp(Color3.new(1, 1, 1), Attribute));
        end;
    end;
end;

local function backCFrame(p7) -- Line: 45
    local v8 = p7:FindFirstChild("Torso") or (p7:FindFirstChild("UpperTorso") or p7:FindFirstChild("HumanoidRootPart"));

    if v8 then
        return v8.CFrame * CFrame.new(0, 0.6, 0.9);
    end;

    return nil;
end;

function v1.FallenFlash(p9, p10, p11, p12, p13, p14) -- Line: 51
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p10;
    Attachment.Parent = workspace.Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p14 or Color3_fromRGB_ret;
    PointLight.Range = p11;
    PointLight.Brightness = p12;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p13, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, p13 + 0.1);
end;

function v1.FallenHaloPulse(p15, p16, p17) -- Line: 65
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local v18 = nil;

    for _, child in p16:GetChildren() do
        if child:GetAttribute("FallenHalo") then
            v18 = child;
            break;
        end;
    end;

    if v18 then
        v18 = v18:FindFirstChild("Handle");
    end;

    local v19;

    if v18 then
        v19 = v18:FindFirstChildOfClass("PointLight");
    else
        v19 = v18;
    end;

    if v19 then
        local v20 = v19:GetAttribute("BaseBrightness") or v19.Brightness;
        v19:SetAttribute("BaseBrightness", v20);
        v19.Brightness = v20 * 4;
        TweenService:Create(v19, GameSpeed.TweenInfo(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = v20
        }):Play();
    end;

    if v18 then
        v18 = v18:FindFirstChild("Crackle");
    end;

    if v18 and not p17 then
        v18:Emit(4);
    end;
end;

function v1.FallenCallout(p21, p22) -- Line: 87
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy)
    local HumanoidRootPart = p22:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return;
    end;

    local v23, v24 = p21:OverheadCenter(HumanoidRootPart);
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "WrathCallout";
    BillboardGui.Size = UDim2.new(8, 0, 1.4, 0);
    BillboardGui.StudsOffsetWorldSpace = v23 + Vector3.new(0, v24 and 2.8 or 1.8, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 150;
    BillboardGui.Adornee = HumanoidRootPart;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = UDim2.fromScale(0.5, 0.5);
    TextLabel.Size = UDim2.fromScale(0.25, 0.25);
    TextLabel.FontFace = Font.new("rbxassetid://12187606624", Enum.FontWeight.Bold);
    TextLabel.TextScaled = true;
    TextLabel.Text = "FALLEN";

    if p22 then
        p22 = p22:GetAttribute("TrimGlow");
    end;

    TextLabel.TextColor3 = (typeof(p22) == "Color3" and p22 and p22 or Color3_fromRGB_ret):Lerp(Color3.new(1, 1, 1), 0.25);
    TextLabel.TextStrokeColor3 = Color3.fromRGB(28, 20, 10);
    TextLabel.TextStrokeTransparency = 0.2;
    TextLabel.Parent = BillboardGui;
    BillboardGui.Parent = HumanoidRootPart;
    TweenService:Create(TextLabel, GameSpeed.TweenInfo(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(0.62, 0.62)
    }):Play();
    GameSpeed.Delay(1.1, function() -- Line: 113
        -- upvalues: BillboardGui (copy), TweenService (ref), TextLabel (copy), GameSpeed (ref)
        if not BillboardGui.Parent then
            return;
        end;

        TweenService:Create(TextLabel, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            TextTransparency = 1,
            TextStrokeTransparency = 1,
            Position = UDim2.fromScale(0.5, 0.2)
        }):Play();
    end);
    game.Debris:AddItem(BillboardGui, 1.7);
end;

function v1.FallenAuraOff(p25, p26) -- Line: 120
    local v27 = p25.FallenAuras and p25.FallenAuras[p26];

    if not v27 then
        return;
    end;

    p25.FallenAuras[p26] = nil;

    for _, descendant in v27:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
        end;
    end;

    game.Debris:AddItem(v27, 2);
end;

function v1.FallenWrathBurst(u28, u29) -- Line: 132
    -- upvalues: backCFrame (copy), FX (copy), trimEffect (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), Players (copy)
    local v30 = u29 and u29.Parent and backCFrame(u29);

    if not v30 then
        return;
    end;

    local Fallen = FX.Skills:FindFirstChild("Fallen");

    if Fallen then
        Fallen = Fallen:FindFirstChild("WrathBurst");
    end;

    if Fallen then
        local v31 = u28:PlaceEffect(Fallen, workspace.Terrain, v30);
        local v32;

        if u29 then
            v32 = u29:GetAttribute("TrimGlow");
        else
            v32 = u29;
        end;

        trimEffect(v31, typeof(v32) == "Color3" and v32 and v32 or Color3_fromRGB_ret);
        u28:TriggerEmitters(v31);
        game.Debris:AddItem(v31, 4);
    end;

    local Fallen2 = FX.Skills:FindFirstChild("Fallen");

    if Fallen2 then
        Fallen2 = Fallen2:FindFirstChild("WrathAura");
    end;

    local v33 = u29:FindFirstChild("Torso") or u29:FindFirstChild("HumanoidRootPart");

    if Fallen2 and v33 then
        u28.FallenAuras = u28.FallenAuras or {};
        local v34 = u28.FallenAuras[u29];

        if v34 then
            v34:Destroy();
        end;

        local u35 = Fallen2:Clone();
        local v36;

        if u29 then
            v36 = u29:GetAttribute("TrimGlow");
        else
            v36 = u29;
        end;

        trimEffect(u35, typeof(v36) == "Color3" and v36 and v36 or Color3_fromRGB_ret);
        u35.Parent = v33;
        u28.FallenAuras[u29] = u35;
        GameSpeed.Delay(8, function() -- Line: 154
            -- upvalues: u28 (copy), u29 (copy), u35 (copy)
            if u28.FallenAuras[u29] == u35 then
                u28:FallenAuraOff(u29);
            end;
        end);
    end;

    u28:FallenHaloPulse(u29);
    u28:FallenFallLook(u29);
    u28:FallenCallout(u29);
    local Position = v30.Position;
    local v37;

    if u29 then
        v37 = u29:GetAttribute("TrimGlow");
    else
        v37 = u29;
    end;

    u28:FallenFlash(Position, 14, 4, 0.7, typeof(v37) == "Color3" and v37 and v37 or Color3_fromRGB_ret);

    if Players.LocalPlayer.Character == u29 then
        u28:CameraShake(0.35, 0.35);
    end;
end;

function v1.FallenWrath(u38, u39) -- Line: 169
    -- upvalues: u2 (ref), GameSpeed (copy)
    if not u39 then
        return;
    end;

    if not u2 then
        u2 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    local v40 = u2;
    local v41 = v40:RigOf(u39);
    u38:PlaySound("FallenWrath", u39:FindFirstChild("Torso") or u39:FindFirstChild("HumanoidRootPart"));
    local v42;

    if v41 then
        v40:Play(v41, "Hold", 0.15);
        v42 = v40:Play(v41, "Flare", 0.08);
    else
        v42 = nil;
    end;

    local u43 = false;

    local function fire() -- Line: 180
        -- upvalues: u43 (ref), u38 (copy), u39 (copy)
        if u43 then
            return;
        end;

        u43 = true;
        u38:FallenWrathBurst(u39);
    end;

    if v42 then
        local u44 = v42:GetMarkerReachedSignal("Open"):Connect(fire);
        GameSpeed.Delay(0.45, function() -- Line: 187
            -- upvalues: u44 (copy), u43 (ref), u38 (copy), u39 (copy)
            u44:Disconnect();

            if u43 then
                return;
            end;

            u43 = true;
            u38:FallenWrathBurst(u39);
        end);
    elseif not u43 then
        u43 = true;
        u38:FallenWrathBurst(u39);
    end;
end;

function v1.FallenGrace(p45, p46) -- Line: 196
    -- upvalues: u2 (ref)
    if not p46 then
        return;
    end;

    if not u2 then
        u2 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    local v47 = u2;
    local v48 = v47:RigOf(p46);

    if v48 then
        v47:Play(v48, "Idle", 0.3);
    end;

    p45:FallenAuraOff(p46);
    p45:FallenRestore(p46);
    p45:FallenHaloPulse(p46, true);
end;

function v1.FallenGraceAbsorb(p49, p50, p51, p52) -- Line: 208
    -- upvalues: Color3_fromRGB_ret (copy)
    if not p50 then
        return;
    end;

    local v53 = p50:FindFirstChild("Torso") or p50:FindFirstChild("HumanoidRootPart");

    if not v53 then
        return;
    end;

    p49:FallenHaloPulse(p50, not p52);
    local Position = v53.Position;

    if p50 then
        p50 = p50:GetAttribute("TrimGlow");
    end;

    p49:FallenFlash(Position, p52 and 12 or 7, p52 and 3 or 1.4, p52 and 0.6 or 0.35, typeof(p50) == "Color3" and p50 and p50 or Color3_fromRGB_ret);
    p49:PlaySound(p52 and "FallenHaloCrack" or "FallenGraceAbsorb", v53);
end;

function v1.FallenWrathEnd(p54, p55) -- Line: 217
    -- upvalues: u2 (ref)
    if not p55 then
        return;
    end;

    if not u2 then
        u2 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    local v56 = u2;
    local v57 = v56:RigOf(p55);

    if v57 then
        v56:Play(v57, "Idle", 0.25);
        v56:Play(v57, "Fold", 0.1);
    end;

    p54:FallenAuraOff(p55);
    p54:FallenRestore(p55);
end;

local function haloOf(p58) -- Line: 229
    for _, child in p58:GetChildren() do
        if child:GetAttribute("FallenHalo") then
            return child;
        end;
    end;

    return nil;
end;

local function tint(p59, p60, p61) -- Line: 238
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local v62 = p59:IsA("Decal") and "Color3" or ((p59:IsA("ImageLabel") or p59:IsA("ImageButton")) and "ImageColor3" or nil);

    if not v62 then
        return;
    end;

    if p59:GetAttribute("GraceTint") == nil then
        p59:SetAttribute("GraceTint", p59[v62]);
    end;

    local v63 = p60 or p59:GetAttribute("GraceTint");

    if not p60 then
        p59:SetAttribute("GraceTint", nil);
    end;

    TweenService:Create(p59, GameSpeed.TweenInfo(p61, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        [v62] = v63
    }):Play();
end;

function v1.FallenEyes(p64, p65, p66) -- Line: 251
    -- upvalues: Color3_fromRGB_ret2 (copy), tint (copy)
    local Head = p65:FindFirstChild("Head");

    if not Head then
        return;
    end;

    local v67 = p66 and Color3_fromRGB_ret2 or nil;
    local GWFace_Iris = Head:FindFirstChild("GWFace_Iris");

    if GWFace_Iris and (p66 or GWFace_Iris:GetAttribute("GraceTint") ~= nil) then
        tint(GWFace_Iris, v67, 0.35);
    end;

    for _, child in Head:GetChildren() do
        if child.Name == "GWEyeStrip" then
            local GWEyeGlow = child:FindFirstChild("GWEyeGlow");

            if GWEyeGlow then
                for _, descendant in GWEyeGlow:GetDescendants() do
                    if descendant:IsA("ImageLabel") and (p66 or descendant:GetAttribute("GraceTint") ~= nil) then
                        tint(descendant, v67, 0.35);
                    end;
                end;
            end;
        end;
    end;
end;

function v1.FallenHaloShown(p68, p69, p70) -- Line: 271
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    local v71 = nil;

    for _, child in p69:GetChildren() do
        if child:GetAttribute("FallenHalo") then
            v71 = child;
            break;
        end;
    end;

    if not v71 then
        return;
    end;

    for _, descendant in v71:GetDescendants() do
        if descendant:IsA("BasePart") then
            if p70 or descendant:GetAttribute("GraceTransparency") ~= nil then
                if p70 and descendant:GetAttribute("GraceTransparency") ~= nil then
                    descendant.Transparency = descendant:GetAttribute("GraceTransparency");
                    descendant:SetAttribute("GraceTransparency", nil);
                end;
            else
                descendant:SetAttribute("GraceTransparency", descendant.Transparency);
                descendant.Transparency = 1;
            end;
        elseif descendant:IsA("ParticleEmitter") and descendant.Name ~= "Crackle" then
            if p70 or descendant:GetAttribute("GraceEnabled") ~= nil then
                if p70 and descendant:GetAttribute("GraceEnabled") ~= nil then
                    descendant.Enabled = descendant:GetAttribute("GraceEnabled");
                    descendant:SetAttribute("GraceEnabled", nil);
                end;
            else
                descendant:SetAttribute("GraceEnabled", descendant.Enabled);
                descendant.Enabled = false;
            end;
        elseif descendant:IsA("PointLight") then
            local v72;

            if p70 then
                local v73;

                if p69 then
                    v73 = p69:GetAttribute("TrimGlow");
                else
                    v73 = p69;
                end;

                v72 = typeof(v73) == "Color3" and v73 and v73 or Color3_fromRGB_ret or Color3_fromRGB_ret3;
            else
                v72 = Color3_fromRGB_ret3;
            end;

            descendant.Color = v72;
        end;
    end;
end;

function v1.FallenCrownOff(p74, p75) -- Line: 297
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local v76 = p74.FallenCrowns and p74.FallenCrowns[p75];

    if not v76 then
        return;
    end;

    p74.FallenCrowns[p75] = nil;
    v76.Connection:Disconnect();

    for _, v in v76.Shards do
        TweenService:Create(v, GameSpeed.TweenInfo(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Transparency = 1,
            Size = v.Size * 0.3
        }):Play();
        game.Debris:AddItem(v, 0.5);
    end;
end;

function v1.FallenCrown(u77, u78) -- Line: 308
    -- upvalues: Color3_fromRGB_ret3 (copy), TweenService (copy), GameSpeed (copy), RunService (copy)
    local Head = u78:FindFirstChild("Head");
    local RaceParts = game.ReplicatedStorage.Storage:FindFirstChild("RaceParts");
    local v79 = RaceParts and RaceParts:FindFirstChild("Fallen") and RaceParts.Fallen:FindFirstChild("Shattered Halo");

    if v79 then
        v79 = v79:FindFirstChild("Handle");
    end;

    if not (Head and v79) then
        return;
    end;

    u77.FallenCrowns = u77.FallenCrowns or {};
    u77:FallenCrownOff(u78);
    local u80 = v79:Clone();
    u80:ClearAllChildren();
    u80.Name = "FallenCrown";
    u80.Anchored = true;
    u80.CanCollide = false;
    u80.CanQuery = false;
    u80.CanTouch = false;
    u80.Massless = true;
    u80.CastShadow = false;
    u80.Material = Enum.Material.Neon;
    u80.Color = Color3_fromRGB_ret3;
    local Size = u80.Size;
    u80.Size = Size * 0.2;
    u80.Transparency = 1;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret3;
    PointLight.Brightness = 1.2;
    PointLight.Range = 6;
    PointLight.Shadows = false;
    PointLight.Parent = u80;
    local Motes = v79:FindFirstChild("Motes", true);

    if Motes then
        local v81 = Motes:Clone();
        v81.Color = ColorSequence.new(Color3_fromRGB_ret3);
        v81.Enabled = true;
        v81.Parent = u80;
    end;

    u80.Parent = workspace.Terrain;
    TweenService:Create(u80, GameSpeed.TweenInfo(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Transparency = 0,
        Size = Size * 1.15
    }):Play();
    local u82 = 0;
    local u83 = 0;
    local v87 = {
        Shards = { u80 },
        Connection = RunService.Heartbeat:Connect(function(p84) -- Line: 348
            -- upvalues: Head (copy), u78 (copy), u77 (copy), GameSpeed (ref), u82 (ref), u83 (ref), u80 (copy)
            if not (Head.Parent and u78.Parent) then
                u77:FallenCrownOff(u78);

                return;
            end;

            local v85 = p84 * GameSpeed.Get();
            u82 = u82 + v85 * 0.6;
            u83 = u83 + v85;
            local v86 = math.sin(u83 * 2.2) * 0.05;
            u80.CFrame = Head.CFrame * CFrame.new(0, v86 + 0.95, 0.1) * CFrame.Angles(0.20943951023931956, u82, 0);
        end)
    };
    u77.FallenCrowns[u78] = v87;
end;

function v1.FallenWingGlow(p88, p89, u90) -- Line: 362
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local FallenWings = p89:FindFirstChild("FallenWings");

    if not FallenWings then
        return;
    end;

    for _, descendant in FallenWings:GetDescendants() do
        if descendant:IsA("SurfaceAppearance") then
            local Attribute = descendant:GetAttribute(u90 and "FallenGlow" or "GraceGlow");

            if type(Attribute) == "number" then
                pcall(function() -- Line: 369
                    -- upvalues: TweenService (ref), descendant (copy), GameSpeed (ref), u90 (copy), Attribute (copy)
                    TweenService:Create(descendant, GameSpeed.TweenInfo(u90 and 0.4 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        EmissiveStrength = Attribute
                    }):Play();
                end);
            end;
        end;
    end;
end;

function v1.FallenRestore(p91, p92) -- Line: 376
    p91:FallenCrownOff(p92);
    p91:FallenHaloShown(p92, true);
    p91:FallenEyes(p92, false);
    p91:FallenWingGlow(p92, false);
end;

function v1.FallenFallLook(p93, p94) -- Line: 383
    p93:FallenHaloShown(p94, false);
    p93:FallenCrown(p94);
    p93:FallenEyes(p94, true);
    p93:FallenWingGlow(p94, true);
end;

function v1.FallenShard(u95, u96, p97, p98) -- Line: 390
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), RunService (copy), GameSpeed (copy), FX (copy), trimEffect (copy)
    local u99 = p98 or Color3_fromRGB_ret;

    if p97 then
        p97 = p97:FindFirstChild("Torso") or p97:FindFirstChild("HumanoidRootPart");
    end;

    if not p97 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "FallenShard";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = u99;
    Part.Size = Vector3.new(0.12, 0.12, 0.7);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0.05, 0.3);
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -0.05, 0.3);
    Attachment2.Parent = Part;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Color = ColorSequence.new(u99, Color3_fromRGB_ret3);
    Trail.Transparency = NumberSequence.new(0.1, 1);
    Trail.Lifetime = 0.18;
    Trail.LightEmission = 1;
    Trail.WidthScale = NumberSequence.new(1, 0);
    Trail.Parent = Part;
    local Position = p97.Position;
    Part.CFrame = CFrame.lookAt(u96, Position);
    Part.Parent = workspace.Terrain;
    local u100 = (u96 + Position) / 2 + Vector3.new(0, 2.5, 0);
    local u101 = 0;
    local u102 = nil;
    u102 = RunService.Heartbeat:Connect(function(p103) -- Line: 425
        -- upvalues: u101 (ref), GameSpeed (ref), u96 (copy), u100 (copy), Position (copy), Part (copy), u102 (ref), u95 (copy), u99 (ref), FX (ref), trimEffect (ref)
        u101 = u101 + p103 * GameSpeed.Get();
        local math_min_ret = math.min(u101 / 0.32, 1);
        local v104 = (1 - math_min_ret) ^ 2 * u96 + (1 - math_min_ret) * 2 * math_min_ret * u100 + math_min_ret ^ 2 * Position;
        local math_min_ret2 = math.min(math_min_ret + 0.05, 1);
        local v105 = (1 - math_min_ret2) ^ 2 * u96 + (1 - math_min_ret2) * 2 * math_min_ret2 * u100 + math_min_ret2 ^ 2 * Position;

        if (v105 - v104).Magnitude > 0.001 then
            Part.CFrame = CFrame.lookAt(v104, v105);
        else
            Part.Position = v104;
        end;

        if math_min_ret >= 1 then
            u102:Disconnect();
            Part.Transparency = 1;
            game.Debris:AddItem(Part, 0.3);
            u95:FallenFlash(Position, 8, 3, 0.35, u99);
            local Fallen = FX.Skills:FindFirstChild("Fallen");

            if Fallen then
                Fallen = Fallen:FindFirstChild("WrathBurst");
            end;

            if Fallen then
                local v106 = u95:PlaceEffect(Fallen, workspace.Terrain, CFrame.new(Position));
                trimEffect(v106, u99);
                u95:TriggerEmitters(v106);
                game.Debris:AddItem(v106, 3);
            end;
        end;
    end);
end;

function v1.FallenShatter(u107, p108, p109, p110) -- Line: 452
    -- upvalues: Color3_fromRGB_ret (copy), Players (copy), GameSpeed (copy)
    if not p108 then
        return;
    end;

    local Head = p108:FindFirstChild("Head");

    if not Head then
        return;
    end;

    local Position = (Head.CFrame * CFrame.new(0, 0.95, 0)).Position;
    local v111;

    if p108 then
        v111 = p108:GetAttribute("TrimGlow");
    else
        v111 = p108;
    end;

    local u112 = typeof(v111) == "Color3" and v111 and v111 or Color3_fromRGB_ret;
    u107:FallenFlash(Position, p110 and 16 or 11, p110 and 5 or 3, 0.5, u112);
    u107:PlaySound("FallenHaloCrack", Head);

    if Players.LocalPlayer.Character == p108 then
        u107:CameraShake(p110 and 0.4 or 0.25, 0.3);
    end;

    for i, v in p109 or {} do
        GameSpeed.Delay((i - 1) * 0.04, function() -- Line: 464
            -- upvalues: u107 (copy), Position (copy), v (copy), u112 (copy)
            u107:FallenShard(Position, v, u112);
        end);
    end;
end;

return v1;
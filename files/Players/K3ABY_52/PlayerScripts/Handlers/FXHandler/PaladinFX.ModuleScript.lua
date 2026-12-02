-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = {
    Aegis = {
        Main = Color3.fromRGB(207, 224, 255),
        Deep = Color3.fromRGB(130, 168, 236),
        Core = Color3.fromRGB(255, 255, 255)
    },
    Zeal = {
        Main = Color3.fromRGB(255, 196, 96),
        Deep = Color3.fromRGB(238, 128, 44),
        Core = Color3.fromRGB(255, 246, 222)
    }
};
local u2 = {
    Cut = 0.9,
    Stand = 1,
    Smite = 1.15,
    Judgement = 1.35,
    Rebuke = 1.05,
    Verdict = 1.7
};
local u3 = {
    Cut = 25,
    Stand = 20,
    Smite = -70,
    Judgement = 35,
    Rebuke = -20,
    Verdict = 5
};
local u4 = {};
local u5 = {};
local u6 = setmetatable({}, {
    __mode = "k"
});
local v7 = {};

local function library() -- Line: 35
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild("Paladin");
end;

local function tintColour(p8, p9) -- Line: 39
    -- upvalues: u1 (copy)
    local v10 = u1[p8] or u1.Aegis;

    if p9 then
        p9 = v10[p9];
    end;

    return p9;
end;

local function tint(p11, p12) -- Line: 44
    -- upvalues: u1 (copy)
    for _, descendant in ipairs(p11:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
            local Attribute = descendant:GetAttribute("Tint");
            local v13 = u1[p12] or u1.Aegis;

            if Attribute then
                Attribute = v13[Attribute];
            end;

            if Attribute then
                descendant.Color = ColorSequence.new(Attribute);
            end;
        end;
    end;
end;

local function scale(p14, p15) -- Line: 55
    if not p15 or p15 == 1 then
        return;
    end;

    for _, descendant in ipairs(p14:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v16 = descendant;
            local v17 = {};

            for _, v in ipairs(descendant.Size.Keypoints) do
                table.insert(v17, NumberSequenceKeypoint.new(v.Time, v.Value * p15, v.Envelope * p15));
            end;

            v16.Size = NumberSequence.new(v17);
            v16.Speed = NumberRange.new(v16.Speed.Min * p15, v16.Speed.Max * p15);
        end;
    end;
end;

local function blade(p18) -- Line: 71
    for _, child in ipairs(p18:GetChildren()) do
        if child:IsA("Model") then
            local Blade = child:FindFirstChild("Blade");

            if Blade and Blade:IsA("BasePart") then
                return Blade;
            end;
        end;
    end;

    return nil;
end;

local function bladeEnds(p19) -- Line: 83
    local Size = p19.Size;
    local v20, v21;

    if Size.X >= Size.Y and Size.X >= Size.Z then
        v20 = Size.X / 2;
        v21 = Vector3.new(1, 0, 0);
    elseif Size.Y >= Size.Z then
        v20 = Size.Y / 2;
        v21 = Vector3.new(0, 1, 0);
    else
        v20 = Size.Z / 2;
        v21 = Vector3.new(0, 0, 1);
    end;

    local v22 = v21 * -v20 * 0.92;
    local v23 = v21 * v20 * 0.92;
    local v24 = p19:FindFirstAncestorOfClass("Model");

    if v24 then
        v24 = v24.Parent;
    end;

    if v24 then
        v24 = v24:FindFirstChild("Right Arm") or v24:FindFirstChild("RightHand");
    end;

    if v24 then
        if (p19.CFrame * v23 - v24.Position).Magnitude >= (p19.CFrame * v22 - v24.Position).Magnitude then
            local v25 = v22;
            v22 = v23;
            v23 = v25;
        end;
    else
        local v26 = v22;
        v22 = v23;
        v23 = v26;
    end;

    return v23, v22;
end;

local function tipOnScreen(p27) -- Line: 103
    -- upvalues: blade (copy), bladeEnds (copy)
    if p27 then
        p27 = blade(p27);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (p27 and (p27.Parent and workspace_CurrentCamera)) then
        return nil;
    end;

    local _, v28 = bladeEnds(p27);
    local v29 = workspace_CurrentCamera:WorldToViewportPoint((p27.CFrame * CFrame.new(v28)).Position);

    return Vector2.new(v29.X, v29.Y);
end;

local function beamTemplate(p30) -- Line: 114
    -- upvalues: FX (copy)
    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild("Beams");
    end;

    if Paladin then
        Paladin = Paladin:FindFirstChild(p30);
    end;

    return Paladin;
end;

local u31 = {};
local u32 = setmetatable({}, {
    __mode = "k"
});
local u33 = setmetatable({}, {
    __mode = "k"
});

local function emblemTexture(p34) -- Line: 124
    -- upvalues: FX (copy)
    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild(p34 == "Zeal" and "RelicSun" or "RelicShield");
    end;

    if Paladin then
        Paladin = Paladin:FindFirstChild("Form");
    end;

    if Paladin then
        Paladin = Paladin.Texture;
    end;

    return Paladin;
end;

local function carrier(p35) -- Line: 131
    local Part = Instance.new("Part");
    Part.Name = "PaladinCarrier";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p35);
    Part.Parent = workspace.CurrentCamera;

    return Part;
end;

local function flatCFrame(p36, p37) -- Line: 146
    local v38 = p37 * Vector3.new(1, 0, 1);
    local Unit = (v38.Magnitude < 0.01 and Vector3.new(1, 0, 0) or v38).Unit;
    local Unit2 = (Vector3.new(0, 1, 0)):Cross(Unit).Unit;

    return CFrame.fromMatrix(p36, Unit, Unit2);
end;

function v7.PaladinPiece(p39, p40, p41, p42, p43, p44) -- Line: 156
    -- upvalues: FX (copy), tint (copy), scale (copy), GameSpeed (copy)
    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild(p40);
    end;

    if not Paladin then
        return nil;
    end;

    local v45 = Paladin:Clone();
    tint(v45, p42);
    scale(v45, p43);

    if p44 then
        for _, descendant in ipairs(v45:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") and not descendant:GetAttribute("FreeSpin") then
                descendant.Rotation = NumberRange.new(p44);
            end;
        end;
    end;

    v45.Parent = workspace.Terrain;
    v45.WorldCFrame = p41;
    p39:TriggerEmitters(v45);
    game.Debris:AddItem(v45, GameSpeed.Time(Paladin:GetAttribute("Lifetime") or 2));

    return v45;
end;

function v7.PaladinFollow(p46, p47, p48, p49, p50, p51, p52) -- Line: 179
    -- upvalues: FX (copy), tint (copy), scale (copy), GameSpeed (copy)
    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild(p47);
    end;

    if not (Paladin and (p48 and p48.Parent)) then
        return nil;
    end;

    local v53 = Paladin:Clone();
    tint(v53, p50);
    scale(v53, p51);

    for _, descendant in ipairs(v53:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.LockedToPart = true;
        end;
    end;

    v53.CFrame = p49;
    v53.Parent = p48;
    p46:TriggerEmitters(v53);
    local game_Debris = game.Debris;
    local Time = GameSpeed.Time;
    local v54 = Paladin:GetAttribute("Lifetime") or 2;
    game_Debris:AddItem(v53, Time((math.max(p52 or 1, v54))));

    return v53;
end;

function v7.PaladinFacing(p55, p56, p57, p58) -- Line: 200
    local v59 = p55:BodyPart(p56);

    if not v59 then
        return nil;
    end;

    if p57 then
        p57 = p55:BodyPart(p57);
    end;

    local v60 = p57 and ((p57.Position - v59.Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

    if v60.Magnitude < 0.05 then
        return CFrame.new(v59.Position);
    end;

    return CFrame.new(v59.Position + v60.Unit * (p58 or 1));
end;

function v7.PaladinGround(p61, p62) -- Line: 213
    local v63;

    if p62 then
        v63 = p62:FindFirstChild("HumanoidRootPart");
    else
        v63 = p62;
    end;

    if v63 then
        return p61:GroundCFrame(v63, { p62 }) + Vector3.new(0, 0.08, 0);
    end;

    return nil;
end;

function v7.PaladinAura(p64, p65, p66) -- Line: 221
    -- upvalues: u4 (copy), blade (copy), FX (copy), u1 (copy), bladeEnds (copy)
    if not p65 then
        return;
    end;

    local v67 = u4[p65];

    if v67 and (v67.Stance == p66 and (v67.Blade and v67.Blade.Parent)) then
        return;
    end;

    if v67 then
        for _, v in ipairs(v67.Emitters) do
            if v:IsA("ParticleEmitter") then
                v.Enabled = false;
                game.Debris:AddItem(v, 2);
            else
                v:Destroy();
            end;
        end;

        u4[p65] = nil;
    end;

    if not p66 then
        return;
    end;

    local v68 = blade(p65);
    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild(p66 .. "Blade");
    end;

    if not (v68 and Paladin) then
        return;
    end;

    for _, child in ipairs(v68:GetChildren()) do
        if child.Name == "PaladinLick" or (child.Name == "PaladinSheen0" or child.Name == "PaladinSheen1") then
            child:Destroy();
        end;
    end;

    local v69 = {};

    for _, child in ipairs(Paladin:GetChildren()) do
        if child:IsA("ParticleEmitter") and not child:GetAttribute("Lick") then
            local v70 = child:Clone();
            local Attribute = v70:GetAttribute("Tint");
            local v71 = u1[p66] or u1.Aegis;

            if Attribute then
                Attribute = v71[Attribute];
            end;

            if Attribute then
                v70.Color = ColorSequence.new(Attribute);
            end;

            v70.Enabled = true;
            v70.Parent = v68;
            table.insert(v69, v70);
        end;
    end;

    local Attribute = Paladin:GetAttribute("Beam");

    if Attribute then
        local Attribute2 = Paladin:GetAttribute("Beam");
        Attribute = FX.Skills:FindFirstChild("Paladin");

        if Attribute then
            Attribute = Attribute:FindFirstChild("Beams");
        end;

        if Attribute then
            Attribute = Attribute:FindFirstChild(Attribute2);
        end;
    end;

    if Attribute then
        local v72, v73 = bladeEnds(v68);
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "PaladinSheen0";
        Attachment.Position = v72;
        Attachment.Parent = v68;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Name = "PaladinSheen1";
        Attachment2.Position = v73;
        Attachment2.Parent = v68;
        local v74 = Attribute:Clone();
        local Attribute2 = v74:GetAttribute("Tint");
        local v75 = u1[p66] or u1.Aegis;

        if Attribute2 then
            Attribute2 = v75[Attribute2];
        end;

        if Attribute2 then
            v74.Color = ColorSequence.new(Attribute2);
        end;

        v74.Attachment0 = Attachment;
        v74.Attachment1 = Attachment2;
        v74.Enabled = true;
        v74.Parent = v68;
        table.insert(v69, v74);
        table.insert(v69, Attachment);
        table.insert(v69, Attachment2);
    end;

    local Attribute2 = Paladin:GetAttribute("Licks");

    if Attribute2 then
        local v76 = v68.Size.Y / 2;
        local v77 = p65:FindFirstChild("Right Arm") or p65:FindFirstChild("RightHand");

        if v77 then
            v77 = (v68.CFrame * Vector3.new(0, v76, 0) - v77.Position).Magnitude < (v68.CFrame * Vector3.new(0, -v76, 0) - v77.Position).Magnitude;
        end;

        for i = 1, Attribute2 do
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "PaladinLick";
            local v78 = -v76 * 0.85 + v76 * 1.78 * ((i - 0.5) / Attribute2);

            if v77 then
                v78 = -v78 or v78;
            end;

            Attachment.Position = Vector3.new((i % 2 == 0 and 1 or -1) * v68.Size.X * 0.35, v78, 0);
            Attachment.Parent = v68;
            local _ = i;

            for _, child in ipairs(Paladin:GetChildren()) do
                if child:IsA("ParticleEmitter") and child:GetAttribute("Lick") then
                    local v79 = child:Clone();
                    v79.Enabled = true;
                    v79.Parent = Attachment;
                end;
            end;

            table.insert(v69, Attachment);
        end;
    end;

    local Attribute3 = Paladin:GetAttribute("Shell");

    if Attribute3 then
        Attribute3 = v68.Parent:FindFirstChild(Attribute3) or v68;
    end;

    if Attribute3 and Attribute3:IsA("BasePart") then
        local v80 = Attribute3:Clone();
        v80:ClearAllChildren();
        v80.Name = "PaladinShell";
        v80.Size = Attribute3.Size * Vector3.new(1.18, 1.02, 2.4);
        v80.Material = Enum.Material.Neon;
        v80.Color = Paladin:GetAttribute("ShellColour") or u1[p66].Deep;
        v80.Transparency = Paladin:GetAttribute("ShellTransparency") or 0.45;
        v80.CanCollide = false;
        v80.CanQuery = false;
        v80.CanTouch = false;
        v80.Massless = true;
        v80.CastShadow = false;
        v80.Anchored = false;
        v80.CFrame = Attribute3.CFrame;
        local WeldConstraint = Instance.new("WeldConstraint");
        WeldConstraint.Part0 = Attribute3;
        WeldConstraint.Part1 = v80;
        WeldConstraint.Parent = v80;
        local PointLight = Instance.new("PointLight");
        PointLight.Color = u1[p66].Main;
        PointLight.Brightness = 1.5;
        PointLight.Range = 6;
        PointLight.Shadows = false;
        PointLight.Parent = v80;
        v80.Parent = v68.Parent;
        table.insert(v69, v80);
    end;

    u4[p65] = {
        Stance = p66,
        Emitters = v69,
        Blade = v68
    };
end;

function v7.PaladinWatch(u81, u82) -- Line: 346
    -- upvalues: u6 (copy)
    if not u82 or u6[u82] then
        return;
    end;

    u6[u82] = true;
    u81:PaladinOathWatch(u82);
    u82:GetAttributeChangedSignal("PaladinStance"):Connect(function() -- Line: 352
        -- upvalues: u82 (copy), u81 (copy)
        u81:PaladinAura(u82, (u82:GetAttribute("PaladinStance")));
        u81:PaladinLastingTint(u82);
    end);
    u82:GetAttributeChangedSignal("Consecrated"):Connect(function() -- Line: 357
        -- upvalues: u81 (copy), u82 (copy)
        u81:PaladinLasting(u82, u82:GetAttribute("Consecrated") == true);
    end);
    u82.AncestryChanged:Connect(function() -- Line: 360
        -- upvalues: u82 (copy), u81 (copy)
        if not u82.Parent then
            u81:PaladinAura(u82, nil);
            u81:PaladinLasting(u82, false);
        end;
    end);

    if u82:GetAttribute("Consecrated") == true then
        u81:PaladinLasting(u82, true);
    end;
end;

function v7.PaladinLasting(p83, p84, p85) -- Line: 371
    -- upvalues: u5 (copy), TweenService (copy), FX (copy), RunService (copy), GameSpeed (copy)
    local v86 = u5[p84];

    if not p85 then
        if v86 then
            u5[p84] = nil;
            v86.Alive = false;

            if v86.Circle.Parent then
                TweenService:Create(v86.Circle, TweenInfo.new(0.6), {
                    Transparency = 1
                }):Play();

                if v86.Light then
                    TweenService:Create(v86.Light, TweenInfo.new(0.6), {
                        Brightness = 0
                    }):Play();
                end;

                game.Debris:AddItem(v86.Model, 2);
            end;
        end;

        return;
    end;

    if v86 and v86.Model.Parent then
        return;
    end;

    local HumanoidRootPart = p84:FindFirstChild("HumanoidRootPart");
    local v87 = FX.Skills:FindFirstChild("Consecrate") and FX.Skills.Consecrate:FindFirstChild("Forge");

    if not (HumanoidRootPart and (v87 and v87:FindFirstChild("PaladinSmite"))) then
        return;
    end;

    local u88 = v87.PaladinSmite:Clone();

    for _, child in ipairs(u88:GetChildren()) do
        if child.Name ~= "Light Circle" and child:IsA("BasePart") then
            child:Destroy();
        end;
    end;

    local u89 = u88:FindFirstChild("Light Circle");

    if not u89 then
        u88:Destroy();

        return;
    end;

    for _, descendant in ipairs(u88:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
        end;
    end;

    local Color3_fromRGB_ret = Color3.fromRGB(255, 222, 130);
    u89.Color = Color3_fromRGB_ret;
    u89.Transparency = 1;
    local v90 = {};

    for _, descendant in ipairs(u89:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
            descendant.Color = ColorSequence.new(Color3_fromRGB_ret);
            table.insert(v90, descendant);
        end;
    end;

    local v91 = u89:FindFirstChildWhichIsA("PointLight", true);
    local v92;

    if v91 then
        v92 = v91.Brightness * 0.35;
    else
        v92 = v91;
    end;

    if v91 then
        v91.Color = Color3_fromRGB_ret;
        v91.Brightness = 0;
    end;

    u88:ScaleTo(0.85);
    local v93 = p83:PaladinGround(p84);
    local Y = u88:GetPivot():PointToObjectSpace(u89.Position).Y;
    u89.CFrame = CFrame.new((Vector3.new(HumanoidRootPart.Position.X, (v93 and v93.Position or HumanoidRootPart.Position - Vector3.new(0, 3, 0)).Y + Y, HumanoidRootPart.Position.Z))) * u89.CFrame.Rotation;
    u88.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    TweenService:Create(u89, TweenInfo.new(0.8), {
        Transparency = 0.85
    }):Play();

    if v91 then
        TweenService:Create(v91, TweenInfo.new(0.8), {
            Brightness = v92
        }):Play();
    end;

    u5[p84] = {
        Alive = true,
        Model = u88,
        Circle = u89,
        Light = v91,
        Emitters = v90
    };
    local u94 = u89.Position.Y - (v93 and v93.Position.Y or HumanoidRootPart.Position.Y - 3);
    local u95 = u89.Position.Y - u94;
    local Rotation = u89.CFrame.Rotation;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local Enemies = workspace:FindFirstChild("Enemies");
    local Players = workspace:FindFirstChild("Players");
    RaycastParams_new_ret.FilterDescendantsInstances = {
        u88,
        p84,
        workspace:FindFirstChild("IgnoreFolder"),
        Enemies,
        Players
    };
    local u96 = 0;
    local u97 = nil;
    u97 = RunService.Heartbeat:Connect(function(p98) -- Line: 456
        -- upvalues: u88 (copy), u97 (ref), GameSpeed (ref), u96 (ref), HumanoidRootPart (copy), RaycastParams_new_ret (copy), u95 (ref), u89 (copy), u94 (copy), Rotation (copy)
        if not u88.Parent then
            u97:Disconnect();

            return;
        end;

        u96 = u96 + 0.7853981633974483 * (p98 * GameSpeed.Get());

        if HumanoidRootPart.Parent then
            local v99 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -40, 0), RaycastParams_new_ret);

            if v99 then
                u95 = v99.Position.Y;
            end;

            u89.CFrame = CFrame.new(HumanoidRootPart.Position.X, u95 + u94, HumanoidRootPart.Position.Z) * Rotation * CFrame.Angles(0, u96, 0);
        end;
    end);
end;

function v7.PaladinLastingTint(p100, p101) -- Line: 473
end;

function v7.PaladinStance(p102, p103, p104, p105) -- Line: 477
    -- upvalues: blade (copy)
    p102:PaladinWatch(p103);
    p102:PaladinAura(p103, p104);
    p102:PaladinLastingTint(p103);
    local v106 = p102:BodyPart(p103);

    if not (v106 and p105) then
        return;
    end;

    if p104 == "Zeal" then
        local v107 = blade(p103);

        if v107 then
            p102:PaladinFollow("SunTurn", v107, CFrame.new(), "Zeal", 1, 0.6);
        else
            p102:PaladinPiece("SunTurn", CFrame.new(v106.Position), "Zeal", 1);
        end;

        p102:PlaySound("PaladinZealTurn", v106);

        return;
    end;

    local v108 = p102:PaladinGround(p103);

    if v108 then
        p102:PaladinPiece("WardTurn", v108, "Aegis", 1);
    end;

    p102:PlaySound("PaladinAegisTurn", v106);
end;

function v7.PaladinTemper(p109, p110, p111) -- Line: 502
    -- upvalues: blade (copy)
    local v112 = p109:BodyPart(p110);

    if not v112 then
        return;
    end;

    if p111 == "Zeal" then
        local v113 = blade(p110);
        p109:PaladinPiece("SunTurn", CFrame.new(v113 and v113.Position or v112.Position), "Zeal", 0.6);

        return;
    end;

    local v114 = p109:PaladinGround(p110);

    if v114 then
        p109:PaladinPiece("WardTurn", v114, "Aegis", 0.7);
    end;

    if p109.WardChime then
        p109:WardChime(p110);
    end;
end;

function v7.PaladinHit(p115, p116, p117, p118, p119) -- Line: 521
    if not (p116 and p116.Parent) then
        return;
    end;

    local v120 = p115:PaladinFacing(p116, p119, 1);

    if v120 then
        p115:PaladinPiece("Impact", v120, p117, p118 or 0.8);
    end;
end;

function v7.PaladinSlash(p121, p122, p123, p124, p125, p126) -- Line: 531
    -- upvalues: u3 (copy), u2 (copy)
    if not (p123 and (p123.Parent and (p122 and p122.Parent))) then
        return;
    end;

    local v127 = p121:PaladinFacing(p123, p122, 1.2);
    local v128 = p121:BodyPart(p122);
    local v129 = p121:BodyPart(p123);

    if v127 and (v128 and v129) then
        local v130 = p121:ScreenAngle(v128.Position, v129.Position);
        local v131 = math.abs(v130) > 90;
        p121:PaladinPiece(p126 or "Slash", v127, p124, u2[p125] or 1, -v130 + (u3[p125] or 0) * (v131 and -1 or 1));
    end;
end;

function v7.PaladinBladeTrail(p132, u133, u134, u135, u136) -- Line: 546
    -- upvalues: GameSpeed (copy), blade (copy), FX (copy), bladeEnds (copy), u1 (copy)
    GameSpeed.Delay(math.max(0, u134), function() -- Line: 547
        -- upvalues: u133 (copy), blade (ref), FX (ref), bladeEnds (ref), u1 (ref), u136 (copy), GameSpeed (ref), u135 (copy), u134 (copy)
        local v137 = u133 and blade(u133);
        local Paladin = FX.Skills:FindFirstChild("Paladin");

        if Paladin then
            Paladin = Paladin:FindFirstChild("Beams");
        end;

        if Paladin then
            Paladin = Paladin:FindFirstChild("BladeTrail");
        end;

        if not (v137 and (v137.Parent and Paladin)) then
            return;
        end;

        local v138, v139 = bladeEnds(v137);
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "PaladinTrail0";
        Attachment.Position = v138:Lerp(v139, 0.25);
        Attachment.Parent = v137;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Name = "PaladinTrail1";
        Attachment2.Position = v139 * 1.06;
        Attachment2.Parent = v137;
        local v140 = u1[u136] or u1.Aegis;
        local u141 = Paladin:Clone();
        u141.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v140.Core), ColorSequenceKeypoint.new(0.3, v140.Main), ColorSequenceKeypoint.new(1, v140.Deep) });
        u141.Lifetime = GameSpeed.Time(Paladin.Lifetime);
        u141.Attachment0 = Attachment;
        u141.Attachment1 = Attachment2;
        u141.Enabled = true;
        u141.Parent = v137;
        GameSpeed.Delay(math.max(0.05, u135 - u134), function() -- Line: 574
            -- upvalues: u141 (copy), Attachment (copy), Attachment2 (copy)
            u141.Enabled = false;
            game.Debris:AddItem(u141, 1);
            game.Debris:AddItem(Attachment, 1);
            game.Debris:AddItem(Attachment2, 1);
        end);
    end);
end;

function v7.PaladinTrackedSlash(u142, u143, u144, p145, u146, u147, p148) -- Line: 583
    -- upvalues: GameSpeed (copy), tipOnScreen (copy), u2 (copy)
    local u149 = { 0.3, 0.19, 0.08 };
    local u150 = p148 or "Slash";
    local u151 = {};

    for i, v in ipairs(u149) do
        GameSpeed.Delay(math.max(0, p145 - v), function() -- Line: 588
            -- upvalues: u151 (copy), i (copy), tipOnScreen (ref), u143 (copy), u149 (copy), u144 (copy), u142 (copy), u146 (copy), u147 (copy), u150 (ref), u2 (ref)
            u151[i] = tipOnScreen(u143);

            if i < #u149 then
                return;
            end;

            if not (u144 and (u144.Parent and (u143 and u143.Parent))) then
                return;
            end;

            local v152 = u151[1];
            local v153 = u151[2];
            local v154 = u151[3];
            local v155;

            if v152 then
                if v154 then
                    v155 = v154 - v152;
                else
                    v155 = v154;
                end;
            else
                v155 = v152;
            end;

            if not (v155 and (v153 and v155.Magnitude > 4)) then
                u142:PaladinSlash(u143, u144, u146, u147, u150);

                return;
            end;

            local v156 = v153 - v152;
            local v157 = v154 - v153;
            local v158 = v156.X * v157.Y - v156.Y * v157.X;
            local math_atan2_ret = math.atan2(v155.Y, v155.X);
            local math_deg_ret = math.deg(math_atan2_ret);
            local v159 = v158 < 0;
            local v160 = v159 and 180 - math_deg_ret or -math_deg_ret;
            local v161 = u142:PaladinFacing(u144, u143, 1.2);

            if v161 then
                u142:PaladinPiece(v159 and u150 .. "M" or u150, v161, u146, u2[u147] or 1, v160);
            end;
        end);
    end;
end;

function v7.PaladinSwing(u162, u163, u164, p165, u166, u167) -- Line: 616
    -- upvalues: u2 (copy), GameSpeed (copy)
    u162:PaladinWatch(u163);
    local v168 = p165 or 0.4;
    local u169;

    if u163 then
        u169 = u163:FindFirstChild("HumanoidRootPart");
    else
        u169 = u163;
    end;

    local u170 = u2[u167] or 1;
    GameSpeed.Delay(math.max(0, v168 - 0.18), function() -- Line: 621
        -- upvalues: u169 (copy), u162 (copy)
        if u169 and u169.Parent then
            u162:PlaySound("PaladinSwing", u169);
        end;
    end);

    if u167 == "Smite" then
        u162:PaladinLance(u164, v168, u166);
    end;

    u162:PaladinBladeTrail(u163, v168 - 0.32, v168 + 0.06, u166);

    if u167 == "Cut" then
        u162:PaladinTrackedSlash(u163, u164, v168, u166, u167, "Slash");
    else
        GameSpeed.Delay(math.max(0, v168 - 0.08), function() -- Line: 633
            -- upvalues: u162 (copy), u163 (copy), u164 (copy), u166 (copy), u167 (copy)
            u162:PaladinSlash(u163, u164, u166, u167);
        end);
    end;

    GameSpeed.Delay(v168, function() -- Line: 637
        -- upvalues: u164 (copy), u162 (copy), u166 (copy), u170 (copy), u163 (copy), u167 (copy)
        if not (u164 and u164.Parent) then
            return;
        end;

        u162:PaladinHit(u164, u166, u170 * 0.85, u163);

        if u167 ~= "Smite" and u167 ~= "Judgement" then
            u162:CameraShake(0.12, 0.12);

            return;
        end;

        local v171 = u162:BodyPart(u164);
        u162:PlaySound(u167 == "Judgement" and "PaladinJudgement" or "PaladinSmite", v171);
        u162:CameraShake(u167 == "Judgement" and 0.45 or 0.3, 0.22);
    end);
end;

function v7.PaladinRebuke(u172, u173, u174, p175, u176, p177) -- Line: 652
    -- upvalues: GameSpeed (copy), blade (copy), bladeEnds (copy)
    u172:PaladinWatch(u173);
    local u178;

    if u173 then
        u178 = u173:FindFirstChild("HumanoidRootPart");
    else
        u178 = u173;
    end;

    GameSpeed.Delay(p177 or 0.27, function() -- Line: 655
        -- upvalues: u173 (copy), blade (ref), bladeEnds (ref), u172 (copy), u176 (copy)
        local v179 = u173 and blade(u173);

        if v179 and v179.Parent then
            local _, v180 = bladeEnds(v179);
            u172:PaladinPiece("Glint", v179.CFrame * CFrame.new(v180 * 0.6), u176, 1);
            u172:PlaySound("PaladinBrace", v179);
        end;
    end);
    GameSpeed.Delay(math.max(0, p175 - 0.18), function() -- Line: 663
        -- upvalues: u178 (copy), u172 (copy)
        if u178 and u178.Parent then
            u172:PlaySound("PaladinSwing", u178);
        end;
    end);
    u172:PaladinBladeTrail(u173, (p177 or 0.27) - 0.12, (p177 or 0.27) + 0.08, u176);
    u172:PaladinBladeTrail(u173, p175 - 0.32, p175 + 0.06, u176);
    u172:PaladinTrackedSlash(u173, u174, p175, u176, "Rebuke", "Arc");
    GameSpeed.Delay(p175, function() -- Line: 671
        -- upvalues: u174 (copy), u172 (copy), u176 (copy), u173 (copy)
        if not (u174 and u174.Parent) then
            return;
        end;

        u172:PaladinHit(u174, u176, 0.95, u173);
        local v181 = u172:PaladinGround(u174);

        if v181 then
            u172:PaladinPiece("PressRing", v181, u176, 1);
        end;

        u172:CameraShake(0.18, 0.14);
    end);
end;

function v7.PaladinBrand(p182, p183) -- Line: 684
    if p183 then
        p183 = p182:BodyPart(p183);
    end;

    if not p183 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v184 = workspace_CurrentCamera and (workspace_CurrentCamera.CFrame.Position - p183.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    p182:PaladinPiece("Brand", CFrame.new(p183.Position + (v184.Magnitude > 0.1 and v184.Unit * 0.9 or Vector3.new(0, 0, 0)) + Vector3.new(0, 0.3, 0)), "Aegis", 1);
    p182:PlaySound("PaladinShield", p183);
end;

function v7.PaladinThreads(u185, p186, p187, p188, p189) -- Line: 696
    -- upvalues: FX (copy), u33 (copy), GameSpeed (copy), u1 (copy), RunService (copy)
    local u190 = p189 == "Zeal" and "Zeal" or "Aegis";

    if p186 then
        p186 = u185:BodyPart(p186);
    end;

    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild("Beams");
    end;

    if Paladin then
        Paladin = Paladin:FindFirstChild("Thread");
    end;

    if not (p186 and Paladin) then
        return;
    end;

    local u191 = p188 or 0.3;

    for _, v in ipairs(p187 or {}) do
        local u192;

        if v then
            u192 = u185:BodyPart(v);
        else
            u192 = v;
        end;

        if u192 then
            u185:PaladinOathWatch(v);
            u33[v] = GameSpeed.Clock() + u191;
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = p186.Position;
            Attachment.Parent = workspace.Terrain;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = p186.Position;
            Attachment2.Parent = workspace.Terrain;
            local v193 = Paladin:Clone();
            local Attribute = v193:GetAttribute("Tint");
            local v194 = u1[u190] or u1.Aegis;

            if Attribute then
                Attribute = v194[Attribute];
            end;

            if Attribute then
                v193.Color = ColorSequence.new(Attribute);
            end;

            v193.Attachment0 = Attachment;
            v193.Attachment1 = Attachment2;
            v193.Parent = Attachment;
            local u195 = GameSpeed.Clock();
            local Position = p186.Position;
            local u196 = nil;
            u196 = RunService.Heartbeat:Connect(function() -- Line: 726
                -- upvalues: GameSpeed (ref), u195 (copy), u191 (ref), u192 (copy), u196 (ref), Attachment (copy), Attachment2 (copy), Position (copy)
                local v197 = (GameSpeed.Clock() - u195) / u191;
                local math_clamp_ret = math.clamp(v197, 0, 1);

                if not u192.Parent then
                    u196:Disconnect();
                    Attachment:Destroy();
                    Attachment2:Destroy();

                    return;
                end;

                local v198 = 1 - (1 - math_clamp_ret) ^ 2;
                local v199 = Position:Lerp(u192.Position, v198);
                local v200 = math.sin(v198 * 3.141592653589793) * 2;
                Attachment2.WorldPosition = v199 + Vector3.new(0, v200, 0);
                local v201 = (GameSpeed.Clock() - u195 - u191 * 0.6) / (u191 * 0.9);
                local math_clamp_ret2 = math.clamp(v201, 0, 1);
                Attachment.WorldPosition = Position:Lerp(u192.Position, math_clamp_ret2);

                if math_clamp_ret2 >= 1 then
                    u196:Disconnect();
                    Attachment:Destroy();
                    Attachment2:Destroy();
                end;
            end);
            GameSpeed.Delay(u191, function() -- Line: 744
                -- upvalues: v (copy), u185 (copy), u192 (copy), u190 (ref)
                if v.Parent then
                    u185:PaladinPiece("ShieldBurst", CFrame.new(u192.Position), u190, 0.6);

                    if u185.WardChime then
                        u185:WardChime(v);
                    end;
                end;
            end);
        end;
    end;
end;

function v7.PaladinColumn(p202, p203, p204, u205, p206) -- Line: 756
    -- upvalues: FX (copy), u1 (copy), GameSpeed (copy), RunService (copy)
    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild("Beams");
    end;

    if Paladin then
        Paladin = Paladin:FindFirstChild("Column");
    end;

    if not Paladin then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p203 + Vector3.new(0, 22, 0);
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = p203;
    Attachment2.Parent = workspace.Terrain;
    local u207 = Paladin:Clone();
    local Attribute = u207:GetAttribute("Tint");
    local v208 = Attribute and (u1[p204] or u1.Aegis)[Attribute];

    if v208 then
        u207.Color = ColorSequence.new(v208);
    end;

    u207.Attachment0 = Attachment;
    u207.Attachment1 = Attachment2;
    u207.Parent = Attachment;
    local u209 = Paladin:Clone();
    u209.Color = ColorSequence.new(u1[p204].Core);
    u209.Attachment0 = Attachment;
    u209.Attachment1 = Attachment2;
    u209.Parent = Attachment;
    local u210 = GameSpeed.Clock();
    local u211 = p206 or 0.75;
    local u212 = nil;
    u212 = RunService.Heartbeat:Connect(function() -- Line: 783
        -- upvalues: GameSpeed (ref), u210 (copy), u211 (ref), u212 (ref), Attachment (copy), Attachment2 (copy), u205 (copy), u207 (copy), u209 (copy)
        local v213 = (GameSpeed.Clock() - u210) / u211;

        if v213 >= 1 then
            u212:Disconnect();
            Attachment:Destroy();
            Attachment2:Destroy();

            return;
        end;

        local v214 = u205 * (v213 < 0.12 and 0.4 + v213 / 0.12 * 0.6 or (1 - (v213 - 0.12) / 0.88) ^ 1.6);
        u207.Width0 = v214 * 1.2;
        u207.Width1 = v214;
        u209.Width0 = v214 * 0.35;
        u209.Width1 = v214 * 0.3;
        u207.Transparency = NumberSequence.new((math.clamp(v213 * 0.7, 0, 1)));
        u209.Transparency = NumberSequence.new((math.clamp(v213 * 0.9, 0, 1)));
    end);
end;

local function judgeClone(p215) -- Line: 806
    -- upvalues: FX (copy)
    local v216 = FX.Skills:FindFirstChild("FinalJudgement") and FX.Skills.FinalJudgement:FindFirstChild("Forge");

    if v216 then
        v216 = v216:FindFirstChild(p215);
    end;

    if not v216 then
        return nil;
    end;

    local v217 = v216:Clone();
    local v218 = v217:IsA("Model") and v217 and v217 or Instance.new("Model");

    if v218 ~= v217 then
        v217.Parent = v218;
        v218.PrimaryPart = v217;
    end;

    v218:ScaleTo(0.7);

    if v218 ~= v217 then
        v217.Parent = nil;
        v218:Destroy();
    end;

    for _, v in ipairs(v217:IsA("BasePart") and { v217, unpack(v217:GetDescendants()) } or v217:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Anchored = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;
        end;
    end;

    return v217;
end;

function v7.PaladinJudgeSky(p219, p220, p221) -- Line: 835
    -- upvalues: judgeClone (copy), GameSpeed (copy), TweenService (copy)
    local v222 = p220 and p220.Parent and p219:PaladinGround(p220);
    local shared_vfx = shared.vfx;

    if not (v222 and shared_vfx) then
        return;
    end;

    local u223 = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u224 = judgeClone("FinalJudgement");

    if not u224 then
        return;
    end;

    local v225 = u224:GetPivot():ToObjectSpace(u224.Bottom.CFrame);
    u224:PivotTo(CFrame.new(v222.Position) * v222.Rotation * v225:Inverse());
    u224.Parent = u223;
    game.Debris:AddItem(u224, GameSpeed.Time(p221 + 3));
    local CFrame2 = u224.Top.CFrame;
    local CFrame3 = u224.Bottom.CFrame;

    local function wait(p226) -- Line: 847
        -- upvalues: GameSpeed (ref)
        task.wait(GameSpeed.Time(p226));
    end;

    local u227 = judgeClone("mring");

    if u227 then
        u227.CFrame = CFrame2 * CFrame.new(0, 0.06999999999999999, 0);
        u227.Parent = u223;
        game.Debris:AddItem(u227, GameSpeed.Time(3));

        for _, child in ipairs(u227.att:GetChildren()) do
            if child:IsA("ParticleEmitter") and child.Name ~= "star" then
                child:Emit(1);
            end;
        end;

        GameSpeed.Delay(math.max(0, p221 - 0.2), function() -- Line: 861
            -- upvalues: u227 (copy)
            u227.att.star:Emit(1);
        end);
    end;

    GameSpeed.Delay(math.max(0, p221 - 0.4), function() -- Line: 865
        -- upvalues: shared_vfx (copy), u224 (copy)
        shared_vfx.emit(u224.Top);
    end);
    GameSpeed.Delay(math.max(0, p221 - 0.1), function() -- Line: 868
        -- upvalues: shared_vfx (copy), u224 (copy)
        shared_vfx.emit(u224.Bottom);
    end);
    GameSpeed.Delay(math.max(0, p221 - 0.2), function() -- Line: 872
        -- upvalues: judgeClone (ref), CFrame3 (copy), u223 (copy), GameSpeed (ref), TweenService (ref)
        local u228 = judgeClone("blade");

        if not u228 then
            return;
        end;

        u228.CFrame = CFrame3 * CFrame.new(0, 84, 0) * CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966);
        u228.Parent = u223;
        game.Debris:AddItem(u228, GameSpeed.Time(3));
        TweenService:Create(u228, GameSpeed.TweenInfo(1, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false, 0.8), {
            Transparency = 1
        }):Play();
        local v229 = TweenService:Create(u228, GameSpeed.TweenInfo(0.2, Enum.EasingStyle.Linear), {
            CFrame = u228.CFrame * CFrame.new(0, 0, -77)
        });
        v229:Play();
        v229.Completed:Once(function() -- Line: 881
            -- upvalues: judgeClone (ref), CFrame3 (ref), u223 (ref), GameSpeed (ref), TweenService (ref)
            local v230 = judgeClone("imp");

            if not v230 then
                return;
            end;

            v230:PivotTo(CFrame3 * CFrame.new(0, 0.175, 0));
            v230.Parent = u223;
            game.Debris:AddItem(v230, GameSpeed.Time(3));
            task.wait(0.01);
            TweenService:Create(v230.shock, GameSpeed.TweenInfo(1, Enum.EasingStyle.Linear), {
                Transparency = 1,
                Size = Vector3.new(16.4416, 2.4472, 16.435999)
            }):Play();
            TweenService:Create(v230.outer, GameSpeed.TweenInfo(0.15, Enum.EasingStyle.Linear), {
                Transparency = 1,
                Size = Vector3.new(23.2302, 50.754196, 50.7514),
                CFrame = v230.outer.CFrame * CFrame.new(10.5, 0, 0)
            }):Play();
            TweenService:Create(v230.fl, GameSpeed.TweenInfo(0.15, Enum.EasingStyle.Linear), {
                Transparency = 1,
                Size = Vector3.new(12.9836, 39.438, 14.0658),
                CFrame = v230.fl.CFrame * CFrame.new(0, 14, 0)
            }):Play();
            local impact = v230.impact;
            impact.lines:Emit(math.random(15, 20));
            impact.lines2:Emit(math.random(15, 20));
            impact.orbs:Emit(math.random(20, 30));
            impact.stars:Emit(math.random(14, 20));
            impact.spi.cresc:Emit(1);
            impact.spi.cresc2:Emit(1);
            impact.spi.cresc3:Emit(1);
            v230.start.dust:Emit(40);

            for _, child in ipairs(impact.att:GetChildren()) do
                child:Emit(1);

                if child.Name == "imp2" then
                    child:Emit(1);
                elseif child.Name == "sw" or (child.Name == "sw2" or (child.Name == "cresc1" or child.Name == "cresc2")) then
                    child:Emit(2);
                end;
            end;

            for i = 0, 4 do
                if not v230.Parent then
                    break;
                end;

                TweenService:Create(v230.shock, GameSpeed.TweenInfo(0.5, Enum.EasingStyle.Linear), {
                    CFrame = v230.shock.CFrame * CFrame.Angles(0, 2.181661564992912, 0)
                }):Play();
                task.wait(GameSpeed.Time(0.5));
                local _ = i;
            end;
        end);
        task.spawn(function() -- Line: 914
            -- upvalues: u228 (copy), GameSpeed (ref)
            for i = 1, 14 do
                u228.lines:Emit(math.random(1, 3));
                u228.lines2:Emit(math.random(1, 3));
                u228.orbs:Emit(math.random(3, 6));
                task.wait(GameSpeed.Time(0.02));
                local _ = i;
            end;
        end);
        task.spawn(function() -- Line: 922
            -- upvalues: u228 (copy), GameSpeed (ref)
            for i = 1, 18 do
                u228.att.sw:Emit(1);
                u228.att2.sw2:Emit(1);
                u228.sw.shockwave:Emit(1);
                task.wait(GameSpeed.Time(0.01));
                local _ = i;
            end;
        end);
        task.spawn(function() -- Line: 930
            -- upvalues: u228 (copy), GameSpeed (ref)
            for i = 1, 4 do
                u228.tip.fire:Emit(1);
                task.wait(GameSpeed.Time(0.1));
                local _ = i;
            end;
        end);
    end);
end;

local CFrame_Angles_ret = CFrame.Angles(0, 0, 1.5707963267948966);

function v7.PaladinJudgeBolt(u231, u232, u233, u234, u235) -- Line: 942
    -- upvalues: FX (copy), CFrame_Angles_ret (copy), RunService (copy), GameSpeed (copy), TweenService (copy)
    local u236;

    if u234 then
        u236 = u231:BodyPart(u234);
    else
        u236 = u234;
    end;

    local u237 = FX.Skills:FindFirstChild("FinalJudgement") and FX.Skills.FinalJudgement:FindFirstChild("Forge");

    if not (u236 and (u237 and u231.WarriorForgeEmit)) then
        return;
    end;

    local Position = u236.Position;
    local v238 = Position - u232;
    local u239 = v238.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v238;
    local u240 = u231:WarriorForgeEmit(u237.FinalJudgementProjectile, CFrame.lookAt(u232, u232 + u239.Unit) * CFrame_Angles_ret, 4, 0.4);

    if not u240 then
        return;
    end;

    local u241 = {};

    for _, descendant in ipairs(u240:GetDescendants()) do
        if descendant:IsA("Beam") then
            table.insert(u241, descendant);
        end;
    end;

    local u242 = 0;
    local u243 = nil;
    u243 = RunService.Heartbeat:Connect(function(p244) -- Line: 961
        -- upvalues: u240 (copy), u243 (ref), u242 (ref), GameSpeed (ref), u235 (copy), u236 (copy), Position (ref), u239 (ref), u232 (copy), CFrame_Angles_ret (ref), u241 (copy), TweenService (ref), u231 (copy), u234 (copy), u233 (copy), u237 (copy)
        if not u240.Parent then
            u243:Disconnect();

            return;
        end;

        u242 = u242 + p244 * GameSpeed.Get();
        local v245 = u242 / math.max(u235, 0.01);
        local math_clamp_ret = math.clamp(v245, 0, 1);

        if u236.Parent then
            Position = u236.Position;
        end;

        u239 = Position - u232;

        if u239.Magnitude < 0.01 then
            u239 = Vector3.new(0, 0, -1);
        end;

        local v246 = u232:Lerp(Position, math_clamp_ret * math_clamp_ret * (1.4 - math_clamp_ret * 0.4));
        u240.CFrame = CFrame.lookAt(v246, v246 + u239.Unit) * CFrame_Angles_ret;

        if math_clamp_ret < 1 then
            return;
        end;

        u243:Disconnect();

        for _, v in ipairs(u241) do
            TweenService:Create(v, GameSpeed.TweenInfo(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Width0 = 0
            }):Play();
        end;

        local v247 = u240:FindFirstChildWhichIsA("PointLight");

        if v247 then
            TweenService:Create(v247, GameSpeed.TweenInfo(0.25), {
                Brightness = 0
            }):Play();
        end;

        if u236.Parent then
            local v248 = u231:AttackDirection(u234, u233);
            u231:WarriorForgeEmit(u237.FinalJudgementProjectileExplosion, CFrame.lookAt(u236.Position, u236.Position + v248), 4, 0.4);
        end;

        game.Debris:AddItem(u240, GameSpeed.Time(0.25) + 0.5);
    end);
end;

function v7.PaladinVerdict(u249, u250, u251, u252, p253, u254, p255) -- Line: 994
    -- upvalues: GameSpeed (copy), blade (copy), bladeEnds (copy), FX (copy), tint (copy)
    u249:PaladinWatch(u250);
    local u256 = u249:BodyPart(u250);
    local u257;

    if u250 then
        u257 = u250:FindFirstChild("HumanoidRootPart");
    else
        u257 = u250;
    end;

    if not (u256 and u257) then
        return;
    end;

    if (p253 == "Zeal" and "Zeal" or "Aegis") == "Zeal" then
        GameSpeed.Delay(0.3, function() -- Line: 1003
            -- upvalues: blade (ref), u250 (copy), bladeEnds (ref), u249 (copy)
            local v258 = blade(u250);

            if v258 then
                local _, v259 = bladeEnds(v258);
                u249:PaladinFollow("SunGather", v258, CFrame.new(v259 * 0.5), "Zeal", 1, 0.8);
            end;
        end);
        u249:PaladinBladeTrail(u250, 1.05, u252 + 0.06, "Zeal");
        GameSpeed.Delay(1.2, function() -- Line: 1011
            -- upvalues: blade (ref), u250 (copy), bladeEnds (ref), u249 (copy), u252 (copy)
            local v260 = blade(u250);

            if v260 then
                local _, v261 = bladeEnds(v260);
                u249:PaladinFollow("SunOrb", v260, CFrame.new(v261 * 1.05), "Zeal", 1, (math.max(0.2, u252 - 1.2)));
            end;
        end);
        GameSpeed.Delay(math.max(0, u252 - 0.18), function() -- Line: 1018
            -- upvalues: u249 (copy), u257 (copy)
            u249:PlaySound("PaladinSwing", u257);
        end);
        GameSpeed.Delay(math.max(0, u252 - 0.75), function() -- Line: 1022
            -- upvalues: u249 (copy), u251 (copy), u252 (copy)
            u249:PaladinJudgeSky(u251, u252 - math.max(0, u252 - 0.75));
        end);
        GameSpeed.Delay(u252, function() -- Line: 1025
            -- upvalues: u251 (copy), u249 (copy), u254 (copy)
            if not (u251 and u251.Parent) then
                return;
            end;

            u249:PlaySound("PaladinJudgement", u249:BodyPart(u251));
            u249:CameraShake(u254 and 0.7 or 0.55, 0.3);
        end);
    else
        local math_max_ret = math.max(0, u252 - 1.9);
        GameSpeed.Delay(math_max_ret, function() -- Line: 1034
            -- upvalues: u250 (copy), u256 (copy), u249 (copy), u252 (copy), math_max_ret (copy)
            if u250.Parent and u256.Parent then
                u249:PaladinFollow("Halo", u256, CFrame.new(0, 2.6, 0.6), "Aegis", 1, (math.max(0.3, u252 - math_max_ret)));
            end;
        end);
        local u262 = p255 or 0.35;
        local math_min_ret = math.min(1, u252 * 0.4);
        GameSpeed.Delay(math_min_ret, function() -- Line: 1041
            -- upvalues: blade (ref), u250 (copy), FX (ref), bladeEnds (ref), tint (ref), GameSpeed (ref), u252 (copy), math_min_ret (copy), u249 (copy)
            local v263 = blade(u250);
            local Paladin = FX.Skills:FindFirstChild("Paladin");

            if Paladin then
                Paladin = Paladin:FindFirstChild("BlastCharge");
            end;

            if not (v263 and (v263.Parent and Paladin)) then
                return;
            end;

            local _, v264 = bladeEnds(v263);
            local v265 = Paladin:Clone();
            tint(v265, "Aegis");
            local v266 = GameSpeed.Time(u252 - math_min_ret);

            for _, descendant in ipairs(v265:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.LockedToPart = not descendant:GetAttribute("Free");

                    if descendant:GetAttribute("Grow") then
                        descendant.Lifetime = NumberRange.new(v266 + 0.05);
                    end;

                    if descendant:GetAttribute("EmitDuration") then
                        descendant:SetAttribute("EmitDuration", u252 - math_min_ret);
                    end;
                end;
            end;

            v265.CFrame = CFrame.new(v264 * 1.08);
            v265.Parent = v263;
            u249:TriggerEmitters(v265);
            game.Debris:AddItem(v265, v266 + 1);
        end);
        u249:PaladinBladeTrail(u250, u252 - 0.3, u252 + 0.06, "Aegis");
        GameSpeed.Delay(math.max(0, u252 - 0.18), function() -- Line: 1069
            -- upvalues: u249 (copy), u257 (copy)
            u249:PlaySound("PaladinSwing", u257);
        end);
        GameSpeed.Delay(u252, function() -- Line: 1072
            -- upvalues: blade (ref), u250 (copy), bladeEnds (ref), u256 (copy), u249 (copy), u251 (copy), u262 (ref)
            local v267 = blade(u250);
            local v268;

            if v267 and v267.Parent then
                local _, v269 = bladeEnds(v267);
                v268 = (v267.CFrame * CFrame.new(v269 * 1.08)).Position;
            else
                v268 = u256.Position;
            end;

            u249:PaladinJudgeBolt(v268, u250, u251, u262);
        end);
        GameSpeed.Delay(u252 + u262, function() -- Line: 1083
            -- upvalues: u251 (copy), u249 (copy)
            if not (u251 and u251.Parent) then
                return;
            end;

            u249:PlaySound("PaladinJudgement", u249:BodyPart(u251));
            u249:CameraShake(0.5, 0.28);
        end);
    end;
end;

function v7.PaladinBlast(p270, u271, p272, u273, u274) -- Line: 1093
    -- upvalues: FX (copy), GameSpeed (copy), u1 (copy), tint (copy), RunService (copy)
    local Paladin = FX.Skills:FindFirstChild("Paladin");
    local v275;

    if Paladin then
        v275 = Paladin:FindFirstChild("BlastBolt");
    else
        v275 = Paladin;
    end;

    if p272 then
        p272 = p270:BodyPart(p272);
    end;

    if not (v275 and (p272 and u271)) then
        return;
    end;

    local u276 = p272.Position + Vector3.new(0, 0.2, 0);
    local u277 = GameSpeed.Time(u273);
    local Magnitude = (u276 - u271).Magnitude;
    local u278 = -90 - p270:ScreenAngle(u271, u276);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldCFrame = CFrame.lookAt(u271 + Vector3.new(0, -1.8, 0), u276 + Vector3.new(0, -1.8, 0));
    Attachment.Parent = workspace.Terrain;
    local u279 = {};

    local function fly(p280, p281, p282, p283) -- Line: 1109
        -- upvalues: u274 (copy), u1 (ref), u277 (copy), u278 (copy), Magnitude (copy), Attachment (copy), u279 (copy)
        local v284 = p280:Clone();
        local ColorSequence_new = ColorSequence.new;

        if not p282 then
            local Attribute = v284:GetAttribute("Tint");
            local v285 = u1[u274] or u1.Aegis;

            if Attribute then
                Attribute = v285[Attribute];
            end;

            p282 = Attribute or u1[u274].Main;
        end;

        v284.Color = ColorSequence_new(p282);
        local v286 = {};

        for _, v in ipairs(v284.Size.Keypoints) do
            table.insert(v286, NumberSequenceKeypoint.new(v.Time, v.Value * p281));
        end;

        v284.Size = NumberSequence.new(v286);
        v284.Lifetime = NumberRange.new(p283 or u277 * 2.2);
        v284.Rotation = NumberRange.new(u278);
        v284.RotSpeed = NumberRange.new(0);
        v284.Speed = NumberRange.new(Magnitude / u277);
        v284.SpreadAngle = Vector2.zero;
        v284.Acceleration = Vector3.new(0, 0, 0);
        v284.Drag = 0;
        v284.EmissionDirection = Enum.NormalId.Front;
        v284.LockedToPart = false;
        v284.Parent = Attachment;
        v284:Emit(1);
        table.insert(u279, v284);

        return v284;
    end;

    local Arc = Paladin:FindFirstChild("Arc");
    local Slash = Paladin:FindFirstChild("Slash");

    if Slash then
        fly(Slash.SmearGlow, 1.25);
        fly(Slash.SmearBody, 1.15);
    end;

    if Arc then
        fly(Arc.ArcGlow, 1.55);
        fly(Arc.ArcBody, 1.5);
        fly(Arc.ArcCore, 1.5);
    end;

    local Part = Instance.new("Part");
    Part.Name = "PaladinCarrier";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(u271);
    Part.Parent = workspace.CurrentCamera;
    local v287 = v275:Clone();
    tint(v287, u274);

    for _, descendant in ipairs(v287:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.LockedToPart = not descendant:GetAttribute("Free");
        end;
    end;

    if Arc then
        Arc = Arc.ArcBody:Clone();
    end;

    if Arc then
        Arc.Name = "Ghost";
        Arc.Color = ColorSequence.new(u1[u274].Deep);
        local v288 = {};

        for _, v in ipairs(Arc.Size.Keypoints) do
            table.insert(v288, NumberSequenceKeypoint.new(v.Time, v.Value * 1.35));
        end;

        Arc.Size = NumberSequence.new(v288);
        Arc.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) });
        Arc.Lifetime = NumberRange.new(0.2);
        Arc.Rotation = NumberRange.new(u278);
        Arc.Speed = NumberRange.new(0);
        Arc.FlipbookMode = Enum.ParticleFlipbookMode.OneShot;
        Arc.LockedToPart = false;
        Arc:SetAttribute("EmitCount", nil);
        Arc.Parent = v287;
    end;

    local Impact = Paladin:FindFirstChild("Impact");

    if Impact then
        Impact = Impact:FindFirstChild("Shrapnel");
    end;

    if Impact then
        local v289 = Impact:Clone();
        v289.Name = "Shed";
        v289.Color = ColorSequence.new(u1[u274].Core);
        v289.Rate = 160;
        v289.Speed = NumberRange.new(5, 12);
        v289.SpreadAngle = Vector2.new(70, 70);
        v289.Acceleration = Vector3.new(0, -14, 0);
        v289.Lifetime = NumberRange.new(0.18, 0.35);
        v289.LockedToPart = false;
        v289.Enabled = true;
        v289:SetAttribute("EmitCount", nil);
        v289.Parent = v287;
    end;

    v287.Parent = Part;
    local Paladin2 = FX.Skills:FindFirstChild("Paladin");
    local v290 = Paladin2 and Paladin2:FindFirstChild("Beams");

    if v290 then
        v290 = v290:FindFirstChild("Trail");
    end;

    if v290 then
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Position = Vector3.new(0, 1.6, 0);
        Attachment2.Parent = Part;
        local Attachment3 = Instance.new("Attachment");
        Attachment3.Position = Vector3.new(0, -1.6, 0);
        Attachment3.Parent = Part;
        local v291 = v290:Clone();
        v291.Color = ColorSequence.new((u1[u274] or u1.Aegis).Main);
        v291.Lifetime = GameSpeed.Time(0.25);
        v291.Attachment0 = Attachment2;
        v291.Attachment1 = Attachment3;
        v291.Enabled = true;
        v291.Parent = Part;
    end;

    p270:TriggerEmitters(v287);

    for _, descendant in ipairs(v287:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("Hold") then
            descendant.Enabled = true;
        end;
    end;

    local u292 = GameSpeed.Clock();
    local u293 = -1;
    local u294 = nil;
    u294 = RunService.Heartbeat:Connect(function() -- Line: 1210
        -- upvalues: GameSpeed (ref), u292 (copy), u273 (copy), Part (copy), u271 (copy), u276 (copy), Arc (copy), u293 (ref), u294 (ref), u279 (copy), Attachment (copy)
        local v295 = GameSpeed.Clock() - u292;
        local math_clamp_ret = math.clamp(v295 / u273, 0, 1);
        Part.CFrame = CFrame.new(u271:Lerp(u276, math_clamp_ret));

        if Arc and (v295 - u293 >= 0.035 and math_clamp_ret < 1) then
            u293 = v295;
            Arc:Emit(1);
        end;

        if math_clamp_ret >= 1 then
            u294:Disconnect();

            for _, descendant in ipairs(Part:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                    descendant.Enabled = false;
                end;
            end;

            for _, v in ipairs(u279) do
                v:Clear();
            end;

            game.Debris:AddItem(Part, 1.2);
            game.Debris:AddItem(Attachment, 0.2);
        end;
    end);
end;

function v7.PaladinShelter(p296, p297, p298, p299, p300) -- Line: 1233
    if not (p297 and p298) then
        return;
    end;

    p296:PaladinOathWatch(p298);
    local v301 = p296:BodyPart(p297);

    if v301 then
        p296:PaladinRelicFly(v301.Position, p298, p299 or 0.3, p300);
    end;
end;

function v7.PaladinShield(u302, u303, u304, p305, p306) -- Line: 1244
    -- upvalues: GameSpeed (copy), blade (copy), bladeEnds (copy)
    local u307 = p306 == "Zeal" and "Zeal" or "Aegis";
    u302:PaladinWatch(u303);
    u302:PaladinOathWatch(u304);
    local v308 = p305 or 0.4;
    GameSpeed.Delay(math.max(0, v308 - 0.35), function() -- Line: 1249
        -- upvalues: u303 (copy), blade (ref), bladeEnds (ref), u302 (copy), u307 (ref)
        local v309 = u303 and blade(u303);

        if v309 and v309.Parent then
            local _, v310 = bladeEnds(v309);
            u302:PaladinFollow(u307 == "Zeal" and "RelicSun" or "RelicShield", v309, CFrame.new(v310), u307, 1, 0.5);
        end;
    end);
    GameSpeed.Delay(v308, function() -- Line: 1256
        -- upvalues: u302 (copy), u303 (copy), u307 (ref), blade (ref), bladeEnds (ref), u304 (copy)
        local v311 = u302:PaladinGround(u303);

        if v311 then
            u302:PaladinPiece("GroundRing", v311, u307, 0.4);
        end;

        local v312 = u303 and blade(u303);
        local v313;

        if v312 and v312.Parent then
            local _, v314 = bladeEnds(v312);
            v313 = (v312.CFrame * CFrame.new(v314)).Position;
        else
            v313 = u302:BodyPart(u303);

            if v313 then
                v313 = v313.Position;
            end;
        end;

        if v313 and (u304 and u304.Parent) then
            u302:PaladinRelicFly(v313, u304, 0.4, u307);
            u302:PlaySound("PaladinShield", u302:BodyPart(u304));
        end;
    end);
end;

function v7.PaladinBrace(p315, p316) -- Line: 1277
    local v317 = p315:BodyPart(p316);
    local v318;

    if p316 then
        v318 = p316:FindFirstChild("HumanoidRootPart");
    else
        v318 = p316;
    end;

    if not (v317 and v318) then
        return;
    end;

    p315:PaladinPiece("SealBurst", p315:GroundCFrame(v318, { p316 }) + Vector3.new(0, 0.1, 0), "Aegis", 0.45);
    p315:PaladinPiece("Sigil", CFrame.new(v317.Position), "Aegis", 0.9);
    p315:PlaySound("PaladinBrace", v317);
end;

function v7.PaladinConsecrateWind(u319, u320, u321) -- Line: 1288
    -- upvalues: FX (copy), GameSpeed (copy), scale (copy), RunService (copy)
    local v322 = FX.Skills:FindFirstChild("Consecrate") and FX.Skills.Consecrate:FindFirstChild("Forge");
    local u323;

    if u320 then
        u323 = u320:FindFirstChild("Torso") or u320:FindFirstChild("HumanoidRootPart");
    else
        u323 = u320;
    end;

    if not (v322 and u323) then
        return;
    end;

    GameSpeed.Delay(math.max(0, (u321 or 2) - 0.05), function() -- Line: 1298
        -- upvalues: u320 (copy), u319 (copy), FX (ref), scale (ref), GameSpeed (ref)
        local v324 = u320.Parent and u319:PaladinGround(u320);
        local v325 = FX.Skills:FindFirstChild("Paladin") and FX.Skills:FindFirstChild("Paladin"):FindFirstChild("CrackBurst");

        if not (v324 and v325) then
            return;
        end;

        local v326 = v325:Clone();
        scale(v326, 0.5);

        for _, descendant in ipairs(v326:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Color = ColorSequence.new(descendant.Name == "Dust" and Color3.fromRGB(225, 210, 160) or Color3.fromRGB(255, 232, 160));
            end;
        end;

        v326.Parent = workspace.Terrain;
        v326.WorldCFrame = v324 + v324.LookVector * 2.2;
        u319:TriggerEmitters(v326);
        game.Debris:AddItem(v326, GameSpeed.Time(v325:GetAttribute("Lifetime") or 2));
    end);
    local u327 = v322.PaladinCharge:Clone();
    local v328 = u327:FindFirstChildOfClass("Weld");
    u327.Anchored = false;
    u327.CanCollide = false;
    u327.CanQuery = false;
    u327.CanTouch = false;
    u327.Massless = true;
    v328.C0 = v328.C0.Rotation;
    u327.CFrame = u323.CFrame * v328.C0;
    v328.Part0 = u323;
    v328.Part1 = u327;
    u327.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u329 = {};
    local u330 = {};

    for _, descendant in ipairs(u327:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
            table.insert(u329, descendant);
            u330[descendant] = 0;
        end;
    end;

    local u331 = 0;
    local u332 = 0;

    for _, v in ipairs(u329) do
        u331 = math.max(u331, v.Lifetime.Max);
    end;

    local u333 = nil;
    u333 = RunService.Heartbeat:Connect(function(p334) -- Line: 1343
        -- upvalues: GameSpeed (ref), u332 (ref), u321 (copy), u327 (copy), u323 (copy), u333 (ref), u331 (ref), u329 (copy), u330 (copy)
        local v335 = p334 * GameSpeed.Get();
        u332 = u332 + v335;

        if (u321 or 2) > u332 and (u327.Parent and u323.Parent) then
            for _, v in ipairs(u329) do
                local v336 = u330;
                v336[v] = v336[v] + v.Rate * v335;
                local math_floor_ret = math.floor(u330[v]);

                if math_floor_ret > 0 then
                    v:Emit(math_floor_ret);
                    local v337 = u330;
                    v337[v] = v337[v] - math_floor_ret;
                end;
            end;

            return;
        end;

        u333:Disconnect();
        game.Debris:AddItem(u327, u331 + 0.3);
    end);
end;

function v7.PaladinConsecrate(u338, p339, p340, p341, p342) -- Line: 1362
    -- upvalues: FX (copy), TweenService (copy), GameSpeed (copy), RunService (copy)
    u338:PaladinWatch(p339);
    local u343 = u338:BodyPart(p339);
    local v344 = FX.Skills:FindFirstChild("Consecrate") and FX.Skills.Consecrate:FindFirstChild("Forge");

    if not (u343 and v344) then
        return;
    end;

    u338:PlaySound("PaladinConsecrateSlam", u343);
    local v345 = p342 or 0.45;

    for _, v in ipairs(p341 or {}) do
        local v346 = v and v.Parent and u338:PaladinGround(v);

        if v346 then
            local u347 = v344.PaladinSmite:Clone();

            for _, descendant in ipairs(u347:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;
                end;
            end;

            u347:PivotTo(CFrame.new(v346.Position) * v346.Rotation);
            u347.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local u348 = u347:FindFirstChild("Light Circle");
            local u349;

            if u348 then
                u349 = u348:FindFirstChildWhichIsA("PointLight");
            else
                u349 = u348;
            end;

            local v350;

            if u349 then
                v350 = u349.Brightness;
            else
                v350 = u349;
            end;

            if u349 then
                u349.Brightness = 0;
                TweenService:Create(u349, GameSpeed.TweenInfo(0.3), {
                    Brightness = v350
                }):Play();
            end;

            if u348 then
                u348.Transparency = 1;
                TweenService:Create(u348, GameSpeed.TweenInfo(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Transparency = 0.6
                }):Play();
                local CFrame2 = u348.CFrame;
                local u351 = 0;
                local u352 = nil;
                u352 = RunService.Heartbeat:Connect(function(p353) -- Line: 1402
                    -- upvalues: u348 (copy), u352 (ref), u351 (ref), GameSpeed (ref), CFrame2 (copy)
                    if not u348.Parent then
                        u352:Disconnect();

                        return;
                    end;

                    u351 = u351 + p353 * GameSpeed.Get() * 1.5707963267948966;
                    u348.CFrame = CFrame2 * CFrame.Angles(0, u351, 0);
                end);
            end;

            GameSpeed.Delay(0.3, function() -- Line: 1411
                -- upvalues: u348 (copy)
                if u348 and (u348.Parent and shared.vfx) then
                    shared.vfx.emit(u348);
                end;
            end);
            GameSpeed.Delay(v345, function() -- Line: 1416
                -- upvalues: u347 (copy), u348 (copy)
                if not (u347.Parent and shared.vfx) then
                    return;
                end;

                for _, child in ipairs(u347:GetChildren()) do
                    if child ~= u348 then
                        shared.vfx.emit(child);
                    end;
                end;
            end);
            GameSpeed.Delay(v345 + 1.2, function() -- Line: 1424
                -- upvalues: u348 (copy), TweenService (ref), GameSpeed (ref), u349 (copy)
                if u348 and u348.Parent then
                    TweenService:Create(u348, GameSpeed.TweenInfo(0.5), {
                        Transparency = 1
                    }):Play();
                end;

                if u349 and u349.Parent then
                    TweenService:Create(u349, GameSpeed.TweenInfo(0.5), {
                        Brightness = 0
                    }):Play();
                end;
            end);
            game.Debris:AddItem(u347, GameSpeed.Time(v345 + 2.5));
        end;
    end;

    GameSpeed.Delay(v345 + 0.22, function() -- Line: 1435
        -- upvalues: u338 (copy), u343 (copy)
        u338:CameraShake(0.35, 0.3);
        u338:PlaySound("PaladinConsecrateWave", u343);
    end);
end;

function v7.PaladinPulse(u354, p355, p356, u357) -- Line: 1441
    -- upvalues: u5 (copy), GameSpeed (copy)
    local u358 = p356 == "Zeal" and "Zeal" or "Aegis";
    local v359 = u354:BodyPart(p355);
    local v360;

    if p355 then
        v360 = u354:PaladinGround(p355);
    else
        v360 = p355;
    end;

    if v359 and v360 then
        u354:PaladinPiece("Vent", v360, u358, 1);
        local v361 = u5[p355];

        if v361 and v361.Alive then
            for _, v in ipairs(v361.Emitters) do
                local v362 = (v:GetAttribute("EmitCount") or 4) * 0.5;
                local math_floor_ret = math.floor(v362);
                v:Emit((math.max(1, math_floor_ret)));
            end;
        end;

        u354:PlaySound(u358 == "Zeal" and "PaladinPulseZeal" or "PaladinPulseAegis", v359);
    end;

    GameSpeed.Delay(0.2, function() -- Line: 1456
        -- upvalues: u357 (copy), u358 (ref), u354 (copy)
        for _, v in ipairs(u357 or {}) do
            if v and v.Parent then
                if u358 == "Zeal" then
                    u354:PaladinErupt(v, "Zeal", 0.6);
                else
                    local v363 = u354:PaladinGround(v);

                    if v363 then
                        u354:PaladinPiece("Vent", v363, "Aegis", 0.7);
                    end;

                    u354:HealLand(v, 0.6);
                end;
            end;
        end;
    end);
end;

function v7.PaladinExecute(u364, u365, p366) -- Line: 1473
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(math.max(0, (p366 or 0) - 0.06), function() -- Line: 1474
        -- upvalues: u365 (copy), u364 (copy)
        local v367 = u365 and u364:PaladinGround(u365);

        if v367 then
            u364:PaladinColumn(v367.Position, "Zeal", 3.2, 0.6);
            u364:PaladinPiece("SunBrand", v367, "Zeal", 0.8);
        end;
    end);
    GameSpeed.Delay(p366 or 0, function() -- Line: 1481
        -- upvalues: u365 (copy), u364 (copy)
        local v368 = u365 and u364:BodyPart(u365);

        if v368 then
            u364:PaladinPiece("Ascend", CFrame.new(v368.Position), "Zeal", 1);
        end;

        u364:CameraShake(0.5, 0.25);
    end);
end;

function v7.PaladinVerdictWave(p369, p370, p371, p372) -- Line: 1490
    if typeof(p371) ~= "Vector3" then
        return;
    end;

    local v373 = {};

    for _, v in { "Enemies", "Players" } do
        local v374 = workspace:FindFirstChild(v);

        if v374 then
            table.insert(v373, v374);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v373;
    local v375 = workspace:Raycast(p371, Vector3.new(0, -14, 0), RaycastParams_new_ret);
    p369:PaladinPiece("WardTurn", CFrame.new((v375 and v375.Position or p371 - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.1, 0)), p372 or "Aegis", 1.3);
    p369:PaladinPiece("ShieldBurst", CFrame.new(p371), p372 or "Aegis", 1.2);
    p369:CameraShake(0.35, 0.3);

    if p370 then
        p370 = p369:BodyPart(p370);
    end;

    if p370 then
        p369:PlaySound("PaladinConsecrateWave", p370);
    end;
end;

function v7.PaladinRelicFly(u376, u377, u378, p379, p380) -- Line: 1515
    -- upvalues: FX (copy), u33 (copy), GameSpeed (copy), tint (copy), RunService (copy)
    local u381 = p380 == "Zeal" and "Zeal" or "Aegis";
    local u382;

    if u378 then
        u382 = u378:FindFirstChild("Head") or u376:BodyPart(u378);
    else
        u382 = u378;
    end;

    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild("RelicFly");
    end;

    if not (u382 and (Paladin and u377)) then
        return;
    end;

    local u383 = p379 or 0.4;
    u33[u378] = GameSpeed.Clock() + u383;
    local Part = Instance.new("Part");
    Part.Name = "PaladinCarrier";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(u377);
    Part.Parent = workspace.CurrentCamera;
    local u384 = Paladin:Clone();
    tint(u384, u381);
    local v385 = u381;
    local Paladin2 = FX.Skills:FindFirstChild("Paladin");

    if Paladin2 then
        Paladin2 = Paladin2:FindFirstChild(v385 == "Zeal" and "RelicSun" or "RelicShield");
    end;

    if Paladin2 then
        Paladin2 = Paladin2:FindFirstChild("Form");
    end;

    if Paladin2 then
        Paladin2 = Paladin2.Texture;
    end;

    for _, descendant in ipairs(u384:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            if descendant.Name == "Spin" and Paladin2 then
                descendant.Texture = Paladin2;
            end;

            if descendant.Name == "Spin" or descendant.Name == "Halo" then
                descendant.Lifetime = NumberRange.new(GameSpeed.Time(u383) + 0.12);
            end;

            descendant.LockedToPart = not descendant:GetAttribute("Free");
        end;
    end;

    u384.Parent = Part;
    u376:TriggerEmitters(u384);
    local u386 = GameSpeed.Clock();
    local u387 = nil;
    u387 = RunService.Heartbeat:Connect(function() -- Line: 1544
        -- upvalues: GameSpeed (ref), u386 (copy), u383 (ref), u382 (copy), u387 (ref), Part (copy), u377 (copy), u384 (copy)
        local v388 = (GameSpeed.Clock() - u386) / u383;
        local math_clamp_ret = math.clamp(v388, 0, 1);

        if not u382.Parent then
            u387:Disconnect();
            Part:Destroy();

            return;
        end;

        local v389 = 1 - (1 - math_clamp_ret) ^ 2;
        local CFrame_new = CFrame.new;
        local v390 = u377:Lerp(u382.Position + Vector3.new(0, 1.9, 0), v389);
        local v391 = math.sin(v389 * 3.141592653589793) * 2.5;
        Part.CFrame = CFrame_new(v390 + Vector3.new(0, v391, 0));

        if math_clamp_ret >= 1 then
            u387:Disconnect();

            for _, descendant in ipairs(u384:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            game.Debris:AddItem(Part, 1.5);
        end;
    end);
    GameSpeed.Delay(u383, function() -- Line: 1564
        -- upvalues: u378 (copy), u382 (copy), u376 (copy), u381 (ref)
        if u378.Parent and u382.Parent then
            local CFrame_new_ret = CFrame.new(u382.Position + Vector3.new(0, 1.9, 0));
            u376:PaladinPiece(u381 == "Zeal" and "SunTurn" or "ShieldBurst", CFrame_new_ret, u381, u381 == "Zeal" and 0.55 or 0.4);

            if u376.WardChime then
                u376:WardChime(u378);
            end;
        end;

        u376:PaladinOathMark(u378);
    end);
end;

function v7.PaladinOathWatch(u392, u393) -- Line: 1576
    -- upvalues: u32 (copy)
    if not u393 or u32[u393] then
        return;
    end;

    u32[u393] = true;
    u393:GetAttributeChangedSignal("PaladinOath"):Connect(function() -- Line: 1581
        -- upvalues: u392 (copy), u393 (copy)
        u392:PaladinOathMark(u393);
    end);
    u393.AncestryChanged:Connect(function() -- Line: 1584
        -- upvalues: u393 (copy), u392 (copy)
        if not u393.Parent then
            u392:PaladinOathMark(u393);
        end;
    end);
    u392:PaladinOathMark(u393);
end;

function v7.PaladinOathMark(p394, p395) -- Line: 1592
    -- upvalues: u33 (copy), GameSpeed (copy), u31 (copy), FX (copy), tint (copy)
    if not p395 then
        return;
    end;

    local v396 = p395.Parent and p395:GetAttribute("PaladinOath");
    local v397 = u33[p395] and u33[p395] - GameSpeed.Clock();

    if v396 and (v397 and v397 > 0) then
        return;
    end;

    local v398 = u31[p395];

    if v398 and (v398.Oath == v396 and v398.Item.Parent) then
        return;
    end;

    if v398 then
        for _, descendant in ipairs(v398.Item:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        game.Debris:AddItem(v398.Item, 2);
        u31[p395] = nil;
    end;

    if not v396 then
        return;
    end;

    local HumanoidRootPart = p395:FindFirstChild("HumanoidRootPart");
    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild("RelicHold");
    end;

    if not (HumanoidRootPart and Paladin) then
        return;
    end;

    local v399 = v396 == "Anointed" and "Zeal" or "Aegis";
    local v400 = Paladin:Clone();
    tint(v400, v399);
    local Paladin2 = FX.Skills:FindFirstChild("Paladin");

    if Paladin2 then
        Paladin2 = Paladin2:FindFirstChild(v399 == "Zeal" and "RelicSun" or "RelicShield");
    end;

    if Paladin2 then
        Paladin2 = Paladin2:FindFirstChild("Form");
    end;

    if Paladin2 then
        Paladin2 = Paladin2.Texture;
    end;

    for _, descendant in ipairs(v400:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            if descendant.Name == "Emblem" and Paladin2 then
                descendant.Texture = Paladin2;
            end;

            descendant.LockedToPart = not descendant:GetAttribute("Free");
            descendant.Enabled = true;
        end;
    end;

    v400.CFrame = CFrame.new(0, 3.5, 0);
    v400.Parent = HumanoidRootPart;
    u31[p395] = {
        Oath = v396,
        Item = v400
    };
end;

function v7.PaladinFissure(p401, u402, u403, p404, p405) -- Line: 1641
    -- upvalues: FX (copy), u1 (copy), GameSpeed (copy), RunService (copy)
    local Paladin = FX.Skills:FindFirstChild("Paladin");

    if Paladin then
        Paladin = Paladin:FindFirstChild("Beams");
    end;

    if Paladin then
        Paladin = Paladin:FindFirstChild("Fissure");
    end;

    if not Paladin then
        return;
    end;

    local v406 = (u403 - u402) * Vector3.new(1, 0, 1);
    local Unit = (v406.Magnitude < 0.01 and Vector3.new(1, 0, 0) or v406).Unit;
    local Unit2 = (Vector3.new(0, 1, 0)):Cross(Unit).Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit, Unit2);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldCFrame = CFrame_fromMatrix_ret + u402;
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldCFrame = CFrame_fromMatrix_ret + u402;
    Attachment2.Parent = workspace.Terrain;
    local Main = (u1[p405] or u1.Aegis).Main;
    local u407 = Paladin:Clone();
    u407.Color = ColorSequence.new(Main);
    u407.Attachment0 = Attachment;
    u407.Attachment1 = Attachment2;
    u407.Parent = Attachment;
    local u408 = Paladin:Clone();
    u408.Color = ColorSequence.new((u1[p405] or u1.Aegis).Deep);
    u408.Width0 = 2.6;
    u408.Width1 = 2.6;
    u408.Brightness = 1.4;
    u408.Transparency = NumberSequence.new(0.7);
    u408.Attachment0 = Attachment;
    u408.Attachment1 = Attachment2;
    u408.Parent = Attachment;
    local Paladin2 = FX.Skills:FindFirstChild("Paladin");

    if Paladin2 then
        Paladin2 = Paladin2:FindFirstChild("CrackLasting");
    end;

    local u409;

    if Paladin2 then
        u409 = Instance.new("Attachment");
        u409.WorldPosition = u402;
        u409.Parent = workspace.Terrain;

        for _, v in { "Vents", "Motes" } do
            local v410 = Paladin2:FindFirstChild(v);

            if v410 then
                local v411 = v410:Clone();
                v411.Color = ColorSequence.new(Main);
                v411.Rate = v == "Vents" and 60 or 25;
                v411.Enabled = true;
                v411.Parent = u409;
            end;
        end;
    else
        u409 = nil;
    end;

    local u412 = GameSpeed.Clock();
    local math_max_ret = math.max(0.05, p404 or 0.3);
    local u413 = nil;
    u413 = RunService.Heartbeat:Connect(function() -- Line: 1692
        -- upvalues: GameSpeed (ref), u412 (copy), math_max_ret (ref), u402 (copy), u403 (copy), Attachment2 (copy), CFrame_fromMatrix_ret (copy), u409 (ref), u407 (copy), u408 (copy), u413 (ref), Attachment (copy)
        local v414 = GameSpeed.Clock() - u412;
        local math_clamp_ret = math.clamp(v414 / math_max_ret, 0, 1);
        local v415 = u402:Lerp(u403, math_clamp_ret);
        Attachment2.WorldCFrame = CFrame_fromMatrix_ret + v415;

        if u409 then
            u409.WorldPosition = v415;

            if math_clamp_ret >= 1 then
                for _, child in ipairs(u409:GetChildren()) do
                    child.Enabled = false;
                end;

                game.Debris:AddItem(u409, 1.2);
                u409 = nil;
            end;
        end;

        local math_clamp_ret2 = math.clamp((v414 - math_max_ret - 1.1) / 0.9, 0, 1);
        u407.Transparency = NumberSequence.new(math_clamp_ret2);
        u408.Transparency = NumberSequence.new(math_clamp_ret2 * 0.3 + 0.7);

        if math_clamp_ret2 >= 1 then
            u413:Disconnect();
            Attachment:Destroy();
            Attachment2:Destroy();
        end;
    end);
end;

function v7.PaladinFlame(p416, p417, p418) -- Line: 1718
    local v419;

    if p417 then
        v419 = p416:BodyPart(p417);
    else
        v419 = p417;
    end;

    if not v419 then
        return;
    end;

    if not p418 then
        p416:PaladinPiece("SunTurn", CFrame.new(v419.Position), "Zeal", 0.35);

        return;
    end;

    p416:PaladinErupt(p417, "Zeal", 0.55);
    p416:PlaySound("PaladinPulseZeal", v419);
end;

function v7.PaladinErupt(p420, p421, p422, p423) -- Line: 1731
    if p421 then
        p421 = p420:PaladinGround(p421);
    end;

    if not p421 then
        return;
    end;

    local v424 = p423 or 1;
    p420:PaladinPiece("CrackBurst", p421, p422, 0.4 * v424);

    if p422 == "Zeal" then
        p420:PaladinPiece("Geyser", p421, "Zeal", v424);

        return;
    end;

    p420:PaladinColumn(p421.Position, "Aegis", 2 * v424, 0.55);
    p420:PaladinPiece("Vent", p421, "Aegis", v424);
end;

function v7.PaladinLance(u425, u426, p427, p428) -- Line: 1746
    -- upvalues: GameSpeed (copy), FX (copy), u1 (copy), RunService (copy)
    local u429 = p428 == "Zeal" and "Zeal" or "Aegis";
    GameSpeed.Delay(math.max(0, p427 - 0.18), function() -- Line: 1749
        -- upvalues: u426 (copy), u425 (copy), FX (ref), u429 (ref), u1 (ref), GameSpeed (ref), RunService (ref)
        local v430 = u426 and u425:PaladinGround(u426);
        local Paladin = FX.Skills:FindFirstChild("Paladin");

        if Paladin then
            Paladin = Paladin:FindFirstChild("Beams");
        end;

        if Paladin then
            Paladin = Paladin:FindFirstChild("Column");
        end;

        if not (v430 and Paladin) then
            return;
        end;

        local Position = v430.Position;
        local u431 = Position + Vector3.new(0, 30, 0);
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = u431;
        Attachment.Parent = workspace.Terrain;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = u431;
        Attachment2.Parent = workspace.Terrain;
        local u432 = Paladin:Clone();
        u432.Color = ColorSequence.new((u1[u429] or u1.Aegis).Main);
        u432.Attachment0 = Attachment;
        u432.Attachment1 = Attachment2;
        u432.Parent = Attachment;
        local u433 = Paladin:Clone();
        u433.Color = ColorSequence.new((u1[u429] or u1.Aegis).Core);
        u433.Attachment0 = Attachment;
        u433.Attachment1 = Attachment2;
        u433.Parent = Attachment;
        local u434 = GameSpeed.Clock();
        local u435 = nil;
        u435 = RunService.Heartbeat:Connect(function() -- Line: 1776
            -- upvalues: GameSpeed (ref), u434 (copy), Attachment2 (copy), u431 (copy), Position (copy), u432 (copy), u433 (copy), u435 (ref), Attachment (copy)
            local v436 = GameSpeed.Clock() - u434;

            if v436 < 0.18 then
                local v437 = v436 / 0.18;
                Attachment2.WorldPosition = u431:Lerp(Position, v437 * v437);
                u432.Width0 = 0.5;
                u432.Width1 = 1;
                u433.Width0 = 0.2;
                u433.Width1 = 0.4;

                return;
            end;

            local v438 = (v436 - 0.18) / 0.55;

            if v438 >= 1 then
                u435:Disconnect();
                Attachment:Destroy();
                Attachment2:Destroy();

                return;
            end;

            Attachment2.WorldPosition = Position;
            local v439 = 5.5 * (v438 < 0.1 and 0.45 + v438 / 0.1 * 0.55 or (1 - (v438 - 0.1) / 0.9) ^ 1.8);
            u432.Width0 = v439 * 0.7;
            u432.Width1 = v439;
            u433.Width0 = v439 * 0.25;
            u433.Width1 = v439 * 0.35;
            u432.Transparency = NumberSequence.new((math.clamp(v438 * 0.6, 0, 1)));
            u433.Transparency = NumberSequence.new((math.clamp(v438 * 0.8, 0, 1)));
        end);
    end);
    GameSpeed.Delay(p427, function() -- Line: 1802
        -- upvalues: u426 (copy), u425 (copy), u429 (ref)
        local v440 = u426 and u425:PaladinGround(u426);

        if not v440 then
            return;
        end;

        u425:PaladinPiece("LanceImpact", v440 + Vector3.new(0, 0.3, 0), u429, 1);
        u425:PaladinPiece("CrackBurst", v440, u429, 0.55);
        u425:PaladinPiece("GroundRing", v440, u429, 0.45);
    end);
end;

return v7;
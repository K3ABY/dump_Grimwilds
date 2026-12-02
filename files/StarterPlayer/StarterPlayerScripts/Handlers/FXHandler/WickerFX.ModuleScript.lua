-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
game:GetService("TweenService");
local Players = game:GetService("Players");
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(170, 255, 110);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 196, 120);
local v1 = {};
local u2 = {};

local function skills(p3) -- Line: 15
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild(p3);
end;

local function holder(p4, ...) -- Line: 19
    -- upvalues: FX (copy)
    local v5 = FX.Skills:FindFirstChild(p4);

    for _, v in ipairs({ ... }) do
        if v5 then
            v5 = v5:FindFirstChild(v);
        end;
    end;

    return v5;
end;

local function heroCharacter(p6) -- Line: 27
    -- upvalues: Players (copy)
    if p6 then
        p6 = Players:FindFirstChild(p6);
    end;

    if p6 then
        p6 = p6.Character;
    end;

    return p6;
end;

local function anchorPart(p7) -- Line: 32
    if p7 then
        p7 = p7:FindFirstChild("Torso") or p7:FindFirstChild("UpperTorso") or (p7:FindFirstChild("MainBody") or p7:FindFirstChild("HumanoidRootPart"));
    end;

    return p7;
end;

local function clearThread(p8) -- Line: 36
    -- upvalues: u2 (copy)
    local v9 = u2[p8];

    if not v9 then
        return;
    end;

    u2[p8] = nil;

    for _, v in ipairs(v9.Items) do
        if v.Parent then
            v:Destroy();
        end;
    end;

    for _, v in ipairs(v9.Connections) do
        v:Disconnect();
    end;
end;

local function buildThread(u10) -- Line: 50
    -- upvalues: clearThread (copy), Players (copy), Color3_fromRGB_ret (copy), u2 (copy), buildThread (copy)
    clearThread(u10);
    local Attribute = u10:GetAttribute("BoundTo");

    if Attribute then
        Attribute = Players:FindFirstChild(Attribute);
    end;

    if Attribute then
        Attribute = Attribute.Character;
    end;

    local v11;

    if u10 then
        v11 = u10:FindFirstChild("Torso") or u10:FindFirstChild("UpperTorso") or (u10:FindFirstChild("MainBody") or u10:FindFirstChild("HumanoidRootPart"));
    else
        v11 = u10;
    end;

    if Attribute then
        Attribute = Attribute:FindFirstChild("Torso") or Attribute:FindFirstChild("UpperTorso") or (Attribute:FindFirstChild("MainBody") or Attribute:FindFirstChild("HumanoidRootPart"));
    end;

    if not (v11 and Attribute) then
        return;
    end;

    local Heart = u10:FindFirstChild("Heart", true);
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "WickerThreadA";

    if Heart and Heart:IsA("Attachment") then
        Attachment.Parent = Heart.Parent;
        Attachment.CFrame = Heart.CFrame;
    else
        Attachment.Parent = v11;
    end;

    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "WickerThreadB";
    Attachment2.Parent = Attribute;
    local Beam = Instance.new("Beam");
    Beam.Name = "WickerThread";
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.Texture = "rbxassetid://116771627401470";
    Beam.TextureMode = Enum.TextureMode.Wrap;
    Beam.TextureLength = 3;
    Beam.TextureSpeed = 0.6;
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.FaceCamera = true;
    Beam.Segments = 24;
    Beam.CurveSize0 = 1.4;
    Beam.CurveSize1 = -1.4;
    Beam.Width0 = 0.18;
    Beam.Width1 = 0.18;
    Beam.Color = ColorSequence.new(Color3_fromRGB_ret);
    Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 0.15) });
    Beam.Parent = Attachment;
    local v12 = {
        Beam = Beam,
        Items = { Attachment, Attachment2 },
        Connections = {}
    };
    u2[u10] = v12;
    local Connections = v12.Connections;
    local AttributeChangedSignal = u10:GetAttributeChangedSignal("Dead");
    table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 89
        -- upvalues: u10 (copy), clearThread (ref)
        if u10:GetAttribute("Dead") then
            clearThread(u10);
        end;
    end));
    table.insert(v12.Connections, u10.AncestryChanged:Connect(function() -- Line: 94
        -- upvalues: u10 (copy), clearThread (ref)
        if not u10:IsDescendantOf(workspace) then
            clearThread(u10);
        end;
    end));
    table.insert(v12.Connections, Attachment2.AncestryChanged:Connect(function() -- Line: 99
        -- upvalues: Attachment2 (copy), u10 (copy), buildThread (ref)
        if not Attachment2:IsDescendantOf(workspace) then
            task.defer(function() -- Line: 101
                -- upvalues: u10 (ref), buildThread (ref)
                if u10.Parent and not u10:GetAttribute("Dead") then
                    buildThread(u10);
                end;
            end);
        end;
    end));
end;

local function bossName(p13) -- Line: 110
    return p13:GetAttribute("Name") or string.gsub(p13.Name, "%d+$", "");
end;

local function syncBoss(p14) -- Line: 114
    -- upvalues: Color3_fromRGB_ret (copy)
    local v15 = p14:GetAttribute("CandleState") == "Lit";
    local v16 = p14:GetAttribute("WickerDormant") == true;
    local CandleFlame = p14:FindFirstChild("CandleFlame");

    if CandleFlame and CandleFlame:IsA("BasePart") then
        CandleFlame.Transparency = v15 and 0 or 1;
        local WickerCandleLight = CandleFlame:FindFirstChild("WickerCandleLight");

        if not WickerCandleLight then
            WickerCandleLight = Instance.new("PointLight");
            WickerCandleLight.Name = "WickerCandleLight";
            WickerCandleLight.Color = Color3_fromRGB_ret;
            WickerCandleLight.Range = 10;
            WickerCandleLight.Brightness = 1.4;
            WickerCandleLight.Shadows = false;
            WickerCandleLight.Parent = CandleFlame;
        end;

        WickerCandleLight.Enabled = v15;
    end;

    for _, child in ipairs(p14:GetChildren()) do
        if child:IsA("BasePart") and (child:GetAttribute("Mat") == "Witchfire" and string.sub(child.Name, 1, 4) == "Head") then
            child.Transparency = v16 and 1 or 0;
        end;
    end;
end;

local function watchBoss(u17) -- Line: 139
    -- upvalues: syncBoss (copy)
    if u17:GetAttribute("WickerBossWatched") then
        return;
    end;

    u17:SetAttribute("WickerBossWatched", true);
    syncBoss(u17);
    u17:GetAttributeChangedSignal("CandleState"):Connect(function() -- Line: 143
        -- upvalues: syncBoss (ref), u17 (copy)
        syncBoss(u17);
    end);
    u17:GetAttributeChangedSignal("WickerDormant"):Connect(function() -- Line: 146
        -- upvalues: syncBoss (ref), u17 (copy)
        syncBoss(u17);
    end);
end;

local function watchEffigy(p18) -- Line: 151
    -- upvalues: watchBoss (copy), buildThread (copy)
    if not p18:IsA("Model") then
        return;
    end;

    if (p18:GetAttribute("Name") or string.gsub(p18.Name, "%d+$", "")) == "Wickermother" then
        watchBoss(p18);

        return;
    end;

    if p18:GetAttribute("BoundTo") and not p18:GetAttribute("Dead") then
        task.defer(buildThread, p18);
    end;
end;

function v1.WickerWatch(p19) -- Line: 162
    -- upvalues: watchEffigy (copy)
    if p19.WickerWatching then
        return;
    end;

    p19.WickerWatching = true;
    local Enemies = workspace:WaitForChild("Enemies", 30);

    if not Enemies then
        return;
    end;

    for _, child in ipairs(Enemies:GetChildren()) do
        watchEffigy(child);
    end;

    Enemies.ChildAdded:Connect(function(p20) -- Line: 170
        -- upvalues: watchEffigy (ref)
        task.wait(0.2);
        watchEffigy(p20);
    end);
end;

function v1.WickerPulse(p21, u22, u23, p24) -- Line: 176
    -- upvalues: u2 (copy), Color3_fromRGB_ret (copy), GameSpeed (copy)
    if u22 then
        u22 = u2[u22];
    end;

    if u22 then
        u22 = u22.Beam;
    end;

    if not (u22 and u22.Parent) then
        return;
    end;

    u22.Width0 = u23 or 0.55;
    u22.Width1 = u23 or 0.55;
    u22.Color = ColorSequence.new(p24 or Color3.new(1, 1, 1), Color3_fromRGB_ret);
    local u25 = GameSpeed.Clock();
    local u26 = nil;
    u26 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 185
        -- upvalues: GameSpeed (ref), u25 (copy), u22 (copy), u26 (ref), u23 (copy), Color3_fromRGB_ret (ref)
        local v27 = (GameSpeed.Clock() - u25) / 0.45;
        local math_clamp_ret = math.clamp(v27, 0, 1);

        if not u22.Parent then
            u26:Disconnect();

            return;
        end;

        local v28 = (u23 or 0.55) + (0.18 - (u23 or 0.55)) * math_clamp_ret;
        u22.Width0 = v28;
        u22.Width1 = v28;

        if math_clamp_ret >= 1 then
            u22.Color = ColorSequence.new(Color3_fromRGB_ret);
            u26:Disconnect();
        end;
    end);
end;

function v1.WickerBurst(p29, p30, p31, p32, p33) -- Line: 201
    -- upvalues: holder (copy)
    local v34 = holder(p30, p31);

    if p32 then
        p32 = p32:FindFirstChild("Torso") or p32:FindFirstChild("UpperTorso") or (p32:FindFirstChild("MainBody") or p32:FindFirstChild("HumanoidRootPart"));
    end;

    if not (v34 and p32) then
        return;
    end;

    p29:TriggerEmitters(p29:PlaceEffect(v34, workspace.Terrain, CFrame.new(p32.Position + (p33 or Vector3.new(0, 0, 0)))));
end;

function v1.WickerWeaveCast(p35, p36) -- Line: 208
    p35:SkillEffect("HedgeWard", p36, p36, "Cast");
end;

function v1.WickerWeave(u37, p38, u39, p40) -- Line: 212
    -- upvalues: holder (copy), Color3_fromRGB_ret (copy)
    local v41 = holder("HedgeWard", "Glyph");
    local _, v42 = u37:StaffHead(p38);
    local u43;

    if u39 then
        u43 = u39:FindFirstChild("Torso") or u39:FindFirstChild("UpperTorso") or (u39:FindFirstChild("MainBody") or u39:FindFirstChild("HumanoidRootPart"));
    else
        u43 = u39;
    end;

    if not (v42 and u43) then
        return;
    end;

    u37:FlyBolt(v42.Position, function() -- Line: 217
        -- upvalues: u43 (copy)
        return u43.Position;
    end, 0.5, v41, "rbxassetid://116771627401470", Color3_fromRGB_ret, 0.4, 1.6, function() -- Line: 219
        -- upvalues: u37 (copy), u39 (copy), u43 (copy)
        u37:WickerBurst("HedgeThornhex", "Crumble", u39, Vector3.new(0, -1.5, 0));
        u37:PlaySound("HedgeWispPop", u43);
    end);
end;

function v1.WickerPrick(p44, p45, p46) -- Line: 225
    p44:WickerPulse(p45);
    p44:WickerBurst("HedgeHex", "Curse", p46);

    if p46 then
        p46 = p46:FindFirstChild("Torso") or p46:FindFirstChild("UpperTorso") or (p46:FindFirstChild("MainBody") or p46:FindFirstChild("HumanoidRootPart"));
    end;

    if p46 then
        p44:PlaySound("HedgeWispPop", p46);
    end;
end;

function v1.WickerSnap(u47, p48, u49, p50) -- Line: 234
    -- upvalues: GameSpeed (copy)
    u47:WickerBurst("HedgeThornhex", "Crumble", p48, Vector3.new(0, -1.5, 0));

    if p50 and u49 then
        GameSpeed.Delay(0.35, function() -- Line: 237
            -- upvalues: u47 (copy), u49 (copy)
            u47:WickerBurst("HedgeWitchfire", "Impact", u49);
            local v51 = u49;

            if v51 then
                v51 = v51:FindFirstChild("Torso") or v51:FindFirstChild("UpperTorso") or (v51:FindFirstChild("MainBody") or v51:FindFirstChild("HumanoidRootPart"));
            end;

            if v51 then
                u47:PlaySound("HedgeWitchfireImpact", v51);
            end;
        end);
    end;
end;

function v1.WickerSpeak(u52, p53, u54) -- Line: 247
    -- upvalues: holder (copy), GameSpeed (copy)
    local u55 = holder("HedgeWard", "Glyph");
    local _, u56 = u52:StaffHead(p53);
    local u57;

    if u54 then
        u57 = u54:FindFirstChild("Torso") or u54:FindFirstChild("UpperTorso") or (u54:FindFirstChild("MainBody") or u54:FindFirstChild("HumanoidRootPart"));
    else
        u57 = u54;
    end;

    if not (u56 and (u57 and u55)) then
        return;
    end;

    for i = 0, 3 do
        GameSpeed.Delay(i * 0.15, function() -- Line: 253
            -- upvalues: u52 (copy), u56 (copy), u57 (copy), u55 (copy)
            u52:FlyBolt(u56.Position, function() -- Line: 254
                -- upvalues: u57 (ref)
                return u57.Position;
            end, 0.6, u55, "rbxassetid://116771627401470", Color3.fromRGB(140, 150, 130), 0.3, 1.2);
        end);
        local _ = i;
    end;

    GameSpeed.Delay(1, function() -- Line: 259
        -- upvalues: u52 (copy), u54 (copy)
        u52:WickerBurst("HedgeHex", "Curse", u54);
    end);
end;

function v1.WickerCrownSigil(p58, p59, p60) -- Line: 264
    p58:SkillEffect("HedgeThornhex", p59, p60, "Cast");
end;

function v1.WickerCall(p61, p62) -- Line: 268
    p61:SkillEffect("HedgeWisplight", p62, nil, "Cast");
end;

function v1.WickerCallArrive(p63, p64) -- Line: 272
    p63:WickerBurst("HedgeHex", "Curse", p64);
end;

function v1.WickerBargainFan(p65, p66) -- Line: 276
    p65:SkillEffect("HedgeWisplight", p66, nil, "Cast");
end;

function v1.WickerNameTaken(p67, p68, p69) -- Line: 280
    if p67.HedgeHexWisp then
        p67:HedgeHexWisp(p69, p68);
    end;
end;

function v1.WickerCandle(p70, p71) -- Line: 286
    p70:SkillEffect("HedgeWitchfire", p71, p71, "Cast");
end;

function v1.WickerUnmaking(u72, p73, u74) -- Line: 290
    -- upvalues: u2 (copy), Color3_fromRGB_ret2 (copy), GameSpeed (copy)
    u72:SkillEffect("HedgeWitchfire", p73, p73, "Cast");

    for i in pairs(u2) do
        u72:WickerPulse(i, 0.9, Color3_fromRGB_ret2);
    end;

    GameSpeed.Delay(1.4, function() -- Line: 295
        -- upvalues: u74 (copy), u72 (copy)
        for _, v in ipairs(u74 or {}) do
            u72:WickerBurst("HedgeWitchfire", "Impact", v);
            local v75;

            if v then
                v75 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("MainBody") or v:FindFirstChild("HumanoidRootPart"));
            else
                v75 = v;
            end;

            if v75 then
                u72:PlaySound("HedgeWitchfireImpact", v75);
            end;
        end;

        u72:CameraShake(0.45, 0.4);
    end);
end;

function v1.WickerUnravel(p76, p77) -- Line: 307
    p76:WickerBurst("HedgeThornhex", "Crumble", p77, Vector3.new(0, -1.2, 0));
end;

function v1.WickerReturn(p78, p79) -- Line: 311
    p78:WickerBurst("HedgeWard", "Snap", p79);
end;

function v1.WickerAwaken(u80, u81) -- Line: 315
    -- upvalues: holder (copy), GameSpeed (copy)
    if u81 then
        u81 = u81:FindFirstChild("Head");
    end;

    local u82 = holder("HedgeHex", "Curse");

    if u81 and u82 then
        GameSpeed.Delay(1.2, function() -- Line: 319
            -- upvalues: u81 (copy), u80 (copy), u82 (copy)
            if u81.Parent then
                u80:TriggerEmitters(u80:PlaceEffect(u82, workspace.Terrain, CFrame.new(u81.Position)));
            end;
        end);
    end;
end;

function v1.WickerDeath(p83, p84) -- Line: 327
    p83:SkillEffect("HedgeHex", p84, nil, "Death");
end;

function v1.WickerCharm(p85, p86) -- Line: 331
    p85:WickerBurst("HedgeThornhex", "Crumble", p86, Vector3.new(0, -0.6, 0));
    p85:WickerBurst("HedgeWard", "Snap", p86);

    if p86 then
        p86 = p86:FindFirstChild("Torso") or p86:FindFirstChild("UpperTorso") or (p86:FindFirstChild("MainBody") or p86:FindFirstChild("HumanoidRootPart"));
    end;

    if p86 then
        p85:PlaySound("HedgeWispPop", p86);
    end;
end;

function v1.WickerRibbon(p87, p88, p89) -- Line: 340
    if p89 then
        p87:WickerBurst("HedgeWitchfire", "Impact", p89);
    end;

    p87:WickerBurst("HedgeWard", "Snap", p88);
end;

return v1;
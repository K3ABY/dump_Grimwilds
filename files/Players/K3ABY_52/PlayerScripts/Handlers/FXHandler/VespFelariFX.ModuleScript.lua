-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local FX = game.ReplicatedStorage.Storage.FX;
local v1 = {};

local function rootOf(p2) -- Line: 11
    if p2 and p2:IsDescendantOf(workspace) then
        return p2:FindFirstChild("HumanoidRootPart");
    end;

    return nil;
end;

local function skillFolder(p3) -- Line: 18
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild(p3);
end;

local function streamAlpha(p4, p5, p6) -- Line: 22
    local v7 = math.clamp(p5, 0, 1) * p6;
    p4.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1 - v7 * 0.5),
        NumberSequenceKeypoint.new(0.12, 1 - v7),
        NumberSequenceKeypoint.new(0.88, 1 - v7),
        NumberSequenceKeypoint.new(1, 1 - v7 * 0.6)
    });
end;

local function scaleSize(p8, p9) -- Line: 32
    local v10 = {};

    for _, v in p8.Size.Keypoints do
        table.insert(v10, NumberSequenceKeypoint.new(v.Time, v.Value * p9, v.Envelope * p9));
    end;

    p8.Size = NumberSequence.new(v10);
end;

function v1.BloodStream(p11, p12, p13, p14) -- Line: 40
    -- upvalues: streamAlpha (copy), GameSpeed (copy), RunService (copy)
    local v15 = p11:BodyPart(p13);
    local v16 = p11:BodyPart(p14);

    if p12 and (v15 and v16) then
        local v17;

        if p13 and p13:IsDescendantOf(workspace) then
            v17 = p13:FindFirstChild("HumanoidRootPart");
        else
            v17 = nil;
        end;

        if v17 then
            local v18;

            if p14 and p14:IsDescendantOf(workspace) then
                v18 = p14:FindFirstChild("HumanoidRootPart");
            else
                v18 = nil;
            end;

            if v18 then
                local v19 = (v16.Position - v15.Position) * Vector3.new(1, 0, 1);
                local v20 = v19.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or v19.Unit;
                local v21 = p12:GetAttribute("Toward") or 0.5;
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "BloodStreamFrom";
                Attachment.Parent = v15;
                local Position = v15.Position;
                local v22 = p12:GetAttribute("FromHeight") or 0;
                Attachment.WorldPosition = Position + Vector3.new(0, v22, 0) + v20 * v21;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.Name = "BloodStreamTo";
                Attachment2.Parent = v16;
                local Position2 = v16.Position;
                local v23 = p12:GetAttribute("ToHeight") or 0;
                Attachment2.WorldPosition = Position2 + Vector3.new(0, v23, 0) - v20 * v21;
                local u24 = p12:Clone();
                u24.Attachment0 = Attachment;
                u24.Attachment1 = Attachment2;
                local u25 = p12:GetAttribute("FadeIn") or 0.15;
                local u26 = p12:GetAttribute("Hold") or 0.5;
                local u27 = p12:GetAttribute("FadeOut") or 0.2;
                local u28 = p12:GetAttribute("Opacity") or 0.85;
                streamAlpha(u24, 0, u28);
                u24.Parent = Attachment;
                local u29 = u25 + u26 + u27;
                local u30 = GameSpeed.Clock();
                local u31 = nil;
                u31 = RunService.RenderStepped:Connect(function() -- Line: 69
                    -- upvalues: GameSpeed (ref), u30 (copy), u29 (copy), u24 (copy), u31 (ref), Attachment (copy), Attachment2 (copy), u25 (copy), u26 (copy), u27 (copy), streamAlpha (ref), u28 (copy)
                    local v32 = GameSpeed.Clock() - u30;

                    if u29 > v32 and u24.Parent then
                        local v33;

                        if v32 < u25 then
                            v33 = v32 / u25;
                        else
                            v33 = v32 < u25 + u26 and 1 or 1 - (v32 - u25 - u26) / u27;
                        end;

                        streamAlpha(u24, v33, u28);

                        return;
                    end;

                    u31:Disconnect();
                    Attachment:Destroy();
                    Attachment2:Destroy();
                end);
            end;
        end;
    end;
end;

function v1.VespertilDrink(u34, u35, u36) -- Line: 82
    -- upvalues: FX (copy), GameSpeed (copy)
    local v37;

    if u35 and u35:IsDescendantOf(workspace) then
        v37 = u35:FindFirstChild("HumanoidRootPart");
    else
        v37 = nil;
    end;

    if v37 then
        local v38;

        if u36 and u36:IsDescendantOf(workspace) then
            v38 = u36:FindFirstChild("HumanoidRootPart");
        else
            v38 = nil;
        end;

        if v38 then
            u34:SkillEffect("VespertilBite", u35, u36, "Drink");
            local VespertilBite = FX.Skills:FindFirstChild("VespertilBite");

            if VespertilBite then
                VespertilBite = VespertilBite:FindFirstChild("Drink");
            end;

            if VespertilBite then
                VespertilBite = VespertilBite:FindFirstChildOfClass("Beam");
            end;

            if VespertilBite then
                GameSpeed.Delay(VespertilBite:GetAttribute("Delay") or 0, function() -- Line: 91
                    -- upvalues: u34 (copy), VespertilBite (copy), u36 (copy), u35 (copy)
                    u34:BloodStream(VespertilBite, u36, u35);
                end);
            end;
        end;
    end;
end;

function v1.BloodDrink(u39, u40, u41) -- Line: 97
    -- upvalues: FX (copy), GameSpeed (copy)
    local v42;

    if u41 and u41:IsDescendantOf(workspace) then
        v42 = u41:FindFirstChild("HumanoidRootPart");
    else
        v42 = nil;
    end;

    if v42 then
        local v43;

        if u40 and u40:IsDescendantOf(workspace) then
            v43 = u40:FindFirstChild("HumanoidRootPart");
        else
            v43 = nil;
        end;

        if v43 then
            u39:SkillEffect("BloodDrink", u41, u40);
            local BloodDrink = FX.Skills:FindFirstChild("BloodDrink");

            if BloodDrink then
                BloodDrink = BloodDrink:FindFirstChildOfClass("Beam");
            end;

            if BloodDrink then
                GameSpeed.Delay(BloodDrink:GetAttribute("Delay") or 0, function() -- Line: 105
                    -- upvalues: u39 (copy), BloodDrink (copy), u40 (copy), u41 (copy)
                    u39:BloodStream(BloodDrink, u40, u41);
                end);
            end;
        end;
    end;
end;

function v1.StalkMark(u44, p45, p46) -- Line: 111
    -- upvalues: FX (copy), GameSpeed (copy), scaleSize (copy)
    local u47;

    if p45 and p45:IsDescendantOf(workspace) then
        u47 = p45:FindFirstChild("HumanoidRootPart");
    else
        u47 = nil;
    end;

    local StalkMark = FX.Skills:FindFirstChild("StalkMark");

    if not (u47 and StalkMark) then
        return;
    end;

    local math_clamp_ret = math.clamp((p46 or 2) - 2, 0, 2);
    local u48 = u44:BodyPart(p45) or u47;
    local Mark = StalkMark:FindFirstChild("Mark");

    if Mark then
        for _, child in Mark:GetChildren() do
            if child:IsA("Attachment") then
                GameSpeed.Delay(child:GetAttribute("Delay") or 0, function() -- Line: 123
                    -- upvalues: u48 (copy), u44 (copy), child (copy), u47 (copy), scaleSize (ref), math_clamp_ret (copy)
                    if not u48.Parent then
                        return;
                    end;

                    local v49 = u44:PlaceEffect(child, workspace.Terrain, CFrame.new(u48.Position) * u47.CFrame.Rotation * child.CFrame);

                    for _, descendant in v49:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            scaleSize(descendant, math_clamp_ret * 0.225 + 1);
                            local Attribute = descendant:GetAttribute("GlowPerStreak");

                            if Attribute then
                                local v50 = 1 - Attribute * (math_clamp_ret + 2);
                                descendant.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.15, v50),
                                    NumberSequenceKeypoint.new(0.6, v50),
                                    NumberSequenceKeypoint.new(1, 1)
                                });
                            end;
                        end;
                    end;

                    u44:TriggerEmitters(v49);
                end);
            end;
        end;
    end;

    local Streak = StalkMark:FindFirstChild("Streak");

    if not Streak then
        return;
    end;

    for _, child in Streak:GetChildren() do
        if child:IsA("Sound") then
            GameSpeed.Delay(child:GetAttribute("Delay") or 0, function() -- Line: 154
                -- upvalues: u44 (copy), child (copy), u47 (copy), math_clamp_ret (copy)
                local v51 = u44:PlaySkillSound(child, u47);

                if v51 then
                    v51.PlaybackSpeed = v51.PlaybackSpeed * (math_clamp_ret * 0.05 + 1);
                end;
            end);
        end;
    end;
end;

local u52 = {
    Head = 3,
    Torso = 7,
    ["Left Arm"] = 3,
    ["Right Arm"] = 3,
    ["Left Leg"] = 3,
    ["Right Leg"] = 3
};
local Color3_fromRGB_ret = Color3.fromRGB(60, 8, 18);
local Color3_fromRGB_ret2 = Color3.fromRGB(140, 16, 36);

local function bezier(p53, p54, p55, p56, p57) -- Line: 176
    local v58 = 1 - p57;

    return p53 * (v58 * v58 * v58) + p54 * (3 * v58 * v58 * p57) + p55 * (3 * v58 * p57 * p57) + p56 * (p57 * p57 * p57);
end;

local function smooth(p59) -- Line: 181
    return p59 * p59 * (3 - 2 * p59);
end;

local function bodyPool(p60) -- Line: 185
    -- upvalues: u52 (copy)
    local v61 = {};

    for i, v in u52 do
        local v62 = p60:FindFirstChild(i);

        if v62 and v62:IsA("BasePart") then
            for i2 = 1, v do
                table.insert(v61, {
                    Spread = 0.42,
                    Part = v62
                });
                local _ = i2;
            end;
        end;
    end;

    for _, child in p60:GetChildren() do
        if child:IsA("Model") and (child.Name:find("Wings") and child.PrimaryPart) then
            local v63 = child;

            for i = 1, 6 do
                table.insert(v61, {
                    Spread = 0.36,
                    Part = v63.PrimaryPart
                });
                local _ = i;
            end;
        end;
    end;

    return v61;
end;

local function pointOn(p64, p65) -- Line: 205
    local v66 = p64.Part.Size * p64.Spread;

    return (p64.Part.CFrame * CFrame.new(p65:NextNumber(-1, 1) * v66.X, p65:NextNumber(-1, 1) * v66.Y, p65:NextNumber(-1, 1) * v66.Z)).Position;
end;

local function batAgent(p67, p68, p69, p70, p71, p72) -- Line: 210
    local Part = Instance.new("Part");
    Part.Name = "BatAgent";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.05, 0.05, 0.05);
    Part.CFrame = CFrame.new(p69);
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local v73 = p67:Clone();
    v73.Size = NumberSequence.new(p70);
    v73.Rotation = NumberRange.new(p72:NextNumber(-25, 25));
    v73.Parent = Attachment;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, 0.035, 0);
    Attachment2.Parent = Part;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = Vector3.new(0, -0.035, 0);
    Attachment3.Parent = Part;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment2;
    Trail.Attachment1 = Attachment3;
    Trail.Color = ColorSequence.new(p68);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.1) });
    Trail.Lifetime = p71;
    Trail.MinLength = 0.05;
    Trail.LightEmission = 0.25;
    Trail.LightInfluence = 0.5;
    Trail.FaceCamera = true;
    Trail.Enabled = false;
    Trail.Parent = Part;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    v73:Emit(1);

    return {
        Part = Part,
        Emitter = v73,
        Trail = Trail
    };
end;

local function fadeBody(p74, p75) -- Line: 251
    for i, v in p74 do
        if i.Parent and type(v) == "number" then
            i.LocalTransparencyModifier = v + (1 - v) * p75;
        end;
    end;
end;

function v1.BatDodge(u76, u77, u78) -- Line: 259
    -- upvalues: FX (copy), bodyPool (copy), pointOn (copy), batAgent (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), GameSpeed (copy), RunService (copy), fadeBody (copy)
    local u79;

    if u77 and u77:IsDescendantOf(workspace) then
        u79 = u77:FindFirstChild("HumanoidRootPart");
    else
        u79 = nil;
    end;

    local v80 = u76:BodyPart(u77);
    local BatSwarmDodge = FX.Skills:FindFirstChild("BatSwarmDodge");
    local v81;

    if BatSwarmDodge then
        v81 = BatSwarmDodge:FindFirstChild("Bat");
    else
        v81 = BatSwarmDodge;
    end;

    if not (u79 and (v80 and v81)) then
        return false;
    end;

    if u77:GetAttribute("BatDodging") then
        return true;
    end;

    u77:SetAttribute("BatDodging", true);
    local Random_new_ret = Random.new();
    local u82 = {};

    for _, descendant in u77:GetDescendants() do
        if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant.LocalTransparencyModifier < 1 then
            u82[descendant] = descendant.LocalTransparencyModifier;
        elseif descendant:IsA("ParticleEmitter") and descendant.Enabled then
            u82[descendant] = true;
            descendant.Enabled = false;
        end;
    end;

    local Position = v80.Position;
    local v83 = u76:BodyPart(u78);
    local v84 = v83 and (Position - v83.Position) * Vector3.new(1, 0, 1) or u79.CFrame.LookVector * -1;
    local v85 = v84.Magnitude > 0.001 and v84.Unit or Vector3.new(1, 0, 0);
    local v86 = v85:Cross(Vector3.new(0, 1, 0)).Unit * (Random_new_ret:NextNumber() < 0.5 and -1 or 1);
    local v87 = v85 * 0.7 + v86 * 1.1;
    u76:TriggerEmitters((u76:PlaceEffect(BatSwarmDodge.Dissolve, workspace.Terrain, CFrame.new(Position))));
    u76:PlaySound("Dodge", v80);
    local BatFlutter = BatSwarmDodge:FindFirstChild("BatFlutter");

    if BatFlutter then
        local v88 = BatFlutter:Clone();
        v88.Parent = v80;
        v88:Play();
        game:GetService("Debris"):AddItem(v88, 3);
    end;

    local v89 = bodyPool(u77);
    local v90 = Position.Y + 1.6;
    local u91 = {};

    for i = 1, 30 do
        local v92 = pointOn(v89[Random_new_ret:NextInteger(1, #v89)], Random_new_ret);
        local v93 = (v92 - Position) * Vector3.new(1, 0.35, 1);
        local v94;

        if v93.Magnitude > 0.001 then
            v94 = v93.Unit or v86;
        else
            v94 = v86;
        end;

        local v95 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local math_cos_ret = math.cos(v95);
        local math_sin_ret = math.sin(v95);
        local v96 = Position + Vector3.new(math_cos_ret, 0, math_sin_ret) * Random_new_ret:NextNumber(1.9, 3.2);
        local v97 = Random_new_ret:NextNumber(-0.3, 2.4);
        local v98 = v96 + Vector3.new(0, v97, 0);
        local v99 = batAgent(v81, Color3_fromRGB_ret, v92, Random_new_ret:NextNumber(0.42, 0.6), 0.09, Random_new_ret);
        v99.A = v92;
        local v100 = v92 + v94 * Random_new_ret:NextNumber(1, 1.8);
        local v101 = Random_new_ret:NextNumber(0.3, 1);
        v99.B = v100 + Vector3.new(0, v101, 0) + v87 * 0.4;
        v99.C = v98 + v87;
        v99.Home = u79.CFrame:ToObjectSpace(CFrame.new((pointOn(v89[Random_new_ret:NextInteger(1, #v89)], Random_new_ret)))).Position;
        v99.Delay = math.clamp((v90 - v92.Y) / 3.2, 0, 1) * 0.06 + 0.07 + Random_new_ret:NextNumber(0, 0.03);
        v99.Duration = Random_new_ret:NextNumber(0.5, 0.66);
        table.insert(u91, v99);
        local _ = i;
    end;

    if v83 then
        for i = 1, 4 do
            local v102 = pointOn(v89[Random_new_ret:NextInteger(1, #v89)], Random_new_ret);
            local Position2 = v83.Position;
            local v103 = Random_new_ret:NextNumber(-0.5, 0.5);
            local v104 = Random_new_ret:NextNumber(-0.3, 0.8);
            local v105 = Position2 + Vector3.new(v103, v104, Random_new_ret:NextNumber(-0.5, 0.5));
            local v106 = batAgent(v81, Color3_fromRGB_ret2, v102, Random_new_ret:NextNumber(0.5, 0.62), 0.06, Random_new_ret);
            v106.A = v102;
            local v107 = Random_new_ret:NextNumber(1, 1.8);
            v106.B = v102 + Vector3.new(0, v107, 0) + v86 * Random_new_ret:NextNumber(-1.2, 1.2);
            local v108 = Random_new_ret:NextNumber(0.8, 1.4);
            v106.C = v105 - (v105 - v102) * 0.3 + Vector3.new(0, v108, 0);
            v106.D = v105;
            v106.Delay = (i - 1) * 0.035 + 0.11000000000000001;
            v106.Duration = 0.3;
            v106.Biter = i == 1;
            table.insert(u91, v106);
            local _ = i;
        end;
    end;

    local u109 = GameSpeed.Clock();
    local u110 = 0;
    local u111 = false;

    for _, v in u91 do
        u110 = math.max(u110, v.Delay + v.Duration);
    end;

    local u112 = nil;
    u112 = RunService.RenderStepped:Connect(function() -- Line: 338
        -- upvalues: GameSpeed (ref), u109 (copy), u79 (copy), u91 (copy), u78 (copy), u76 (copy), BatSwarmDodge (copy), fadeBody (ref), u82 (copy), u110 (ref), u111 (ref), u77 (copy), u112 (ref)
        local v113 = GameSpeed.Clock() - u109;
        local v114 = u79.Parent and u79.CFrame or nil;
        local v115 = false;

        for _, v in u91 do
            local math_clamp_ret = math.clamp((v113 - v.Delay) / v.Duration, 0, 1);
            local v116 = v.D or (v114 and v114:PointToWorldSpace(v.Home) or v.A);

            if math_clamp_ret > 0 and not (v.Trail.Enabled or v.DoneAt) then
                v.Trail.Enabled = true;
            end;

            if v.Part.Parent then
                local v117 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                local v118 = 1 - v117;
                v.Part.CFrame = CFrame.new(v.A * (v118 * v118 * v118) + v.B * (3 * v118 * v118 * v117) + v.C * (3 * v118 * v117 * v117) + v116 * (v117 * v117 * v117));
            end;

            if math_clamp_ret >= 1 then
                if not v.DoneAt then
                    v.DoneAt = v113;
                    v.Trail.Enabled = false;

                    if v.Biter and (u78 and u78.Parent) then
                        u76:TriggerEmitters((u76:PlaceEffect(BatSwarmDodge.Bitten, workspace.Terrain, CFrame.new(v116))));
                    end;
                end;

                local math_clamp_ret2 = math.clamp((v113 - v.DoneAt) / 0.08, 0, 1);
                v.Emitter.Transparency = NumberSequence.new(math_clamp_ret2);

                if math_clamp_ret2 >= 1 then
                    if v.Part.Parent then
                        v.Part:Destroy();
                    end;
                else
                    v115 = true;
                end;
            else
                v115 = true;
            end;
        end;

        if v113 < 0.1 then
            fadeBody(u82, v113 / 0.1);
        elseif v113 < u110 - 0.14 then
            fadeBody(u82, 1);
        else
            if not u111 then
                u111 = true;
                local v119 = u76:BodyPart(u77);

                if v119 then
                    u76:TriggerEmitters((u76:PlaceEffect(BatSwarmDodge.Reform, workspace.Terrain, CFrame.new(v119.Position))));
                end;
            end;

            fadeBody(u82, 1 - math.clamp((v113 - (u110 - 0.14)) / 0.14, 0, 1));
        end;

        if not v115 and u110 <= v113 then
            u112:Disconnect();
            fadeBody(u82, 0);

            for i, v in u82 do
                if i.Parent and v == true then
                    i.Enabled = true;
                end;
            end;

            for _, v in u91 do
                if v.Part.Parent then
                    v.Part:Destroy();
                end;
            end;

            u77:SetAttribute("BatDodging", nil);
        end;
    end);

    return true;
end;

return v1;
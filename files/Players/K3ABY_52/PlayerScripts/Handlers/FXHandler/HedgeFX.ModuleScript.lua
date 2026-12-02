-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(170, 255, 110);
local Color3_fromRGB_ret2 = Color3.fromRGB(80, 228, 210);
local v1 = {};

local function skills(p2) -- Line: 20
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild(p2);
end;

local function ignoreFolder() -- Line: 24
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function setEmitters(p3, p4) -- Line: 28
    for _, descendant in ipairs(p3:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant.Rate > 0 then
            descendant.Enabled = p4;
        end;
    end;
end;

local function newCarrier(p5) -- Line: 36
    local Part = Instance.new("Part");
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.CFrame = CFrame.new(p5);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Part;
end;

local function addTrail(p6, p7, p8) -- Line: 50
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, p7 / 2, 0);
    Attachment.Parent = p6;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -p7 / 2, 0);
    Attachment2.Parent = p6;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Texture = "rbxassetid://116771627401470";
    Trail.Lifetime = 0.22;
    Trail.FaceCamera = true;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.Color = ColorSequence.new(Color3.new(1, 1, 1), p8);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.5), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new(1, 0.1);
    Trail.Parent = p6;

    return Trail;
end;

local function addLight(p9, p10) -- Line: 72
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p10;
    PointLight.Range = 8;
    PointLight.Brightness = 1.6;
    PointLight.Shadows = false;
    PointLight.Parent = p9;

    return PointLight;
end;

local function retire(p11) -- Line: 82
    -- upvalues: setEmitters (copy)
    setEmitters(p11, false);

    for _, descendant in ipairs(p11:GetDescendants()) do
        if descendant:IsA("Trail") or descendant:IsA("Light") then
            descendant.Enabled = false;
        end;
    end;

    game.Debris:AddItem(p11, 1);
end;

local function bezier(p12, p13, p14, p15) -- Line: 92
    local v16 = 1 - p15;

    return p12 * v16 * v16 + p13 * 2 * v16 * p15 + p14 * p15 * p15;
end;

function v1.HedgeWitchfireBolt(u17, p18, p19, p20) -- Line: 97
    -- upvalues: FX (copy), Color3_fromRGB_ret (copy)
    local HedgeWitchfire = FX.Skills:FindFirstChild("HedgeWitchfire");
    local u21 = u17:BodyPart(p19);
    local _, v22 = u17:StaffHead(p18);

    if not (HedgeWitchfire and (u21 and v22)) then
        return;
    end;

    local Impact = HedgeWitchfire:FindFirstChild("Impact");
    u17:FlyBolt(v22.Position, function() -- Line: 103
        -- upvalues: u21 (copy)
        return u21.Position;
    end, p20 or 0.32, HedgeWitchfire:FindFirstChild("Projectile"), "rbxassetid://116771627401470", Color3_fromRGB_ret, 0.75, 0.7, function(p23) -- Line: 105
        -- upvalues: Impact (copy), u17 (copy), u21 (copy)
        if Impact then
            u17:TriggerEmitters(u17:PlaceEffect(Impact, workspace.Terrain, CFrame.new(p23)));
        end;

        u17:PlaySound("HedgeWitchfireImpact", u21);
        u17:CameraShake(0.14, 0.15);
    end);
end;

function v1.HedgeWardStream(u24, u25, u26) -- Line: 114
    -- upvalues: FX (copy), GameSpeed (copy), Random_new_ret (copy), Color3_fromRGB_ret2 (copy)
    local HedgeWard = FX.Skills:FindFirstChild("HedgeWard");

    if HedgeWard then
        HedgeWard = HedgeWard:FindFirstChild("Glyph");
    end;

    if not HedgeWard then
        return;
    end;

    for i = 0, 4 do
        GameSpeed.Delay(i * 0.18, function() -- Line: 119
            -- upvalues: u24 (copy), u25 (copy), u26 (copy), Random_new_ret (ref), HedgeWard (copy), Color3_fromRGB_ret2 (ref)
            local v27 = u24:LeftHand(u25);
            local u28 = u24:BodyPart(u26);

            if not (v27 and u28) then
                return;
            end;

            local v29 = Random_new_ret:NextNumber(-0.5, 0.5);
            local v30 = Random_new_ret:NextNumber(-0.8, 0.8);
            local Vector3_new_ret = Vector3.new(v29, v30, Random_new_ret:NextNumber(-0.5, 0.5));
            u24:FlyBolt(v27, function() -- Line: 124
                -- upvalues: u28 (copy), Vector3_new_ret (copy)
                return u28.Position + Vector3_new_ret;
            end, 0.55, HedgeWard, "rbxassetid://116771627401470", Color3_fromRGB_ret2, 0.32, Random_new_ret:NextNumber(1.2, 2.2));
        end);
        local _ = i;
    end;
end;

function v1.HedgeWisps(u31, p32, p33) -- Line: 131
    -- upvalues: FX (copy), GameSpeed (copy), setEmitters (copy), addTrail (copy), Color3_fromRGB_ret (copy), RunService (copy), retire (copy)
    local HedgeWisplight = FX.Skills:FindFirstChild("HedgeWisplight");
    local u34;

    if p32 then
        u34 = p32:FindFirstChild("HumanoidRootPart");
    else
        u34 = p32;
    end;

    local u35;

    if HedgeWisplight then
        u35 = HedgeWisplight:FindFirstChild("Wisp");
    else
        u35 = HedgeWisplight;
    end;

    if not (u34 and u35) then
        return;
    end;

    local Pop = HedgeWisplight:FindFirstChild("Pop");
    local Lantern = p32:FindFirstChild("Lantern", true);

    for i, v in ipairs(p33) do
        local u36 = i - 1;
        local v37 = u36 * 0.12;
        local u38 = 2.08 + u36 * 0.05 - 0.35 - v37;
        local u39 = 0.34 + u36 * 0.06;
        GameSpeed.Delay(v37, function() -- Line: 143
            -- upvalues: u34 (copy), Lantern (copy), u35 (copy), setEmitters (ref), addTrail (ref), Color3_fromRGB_ret (ref), u36 (copy), GameSpeed (ref), RunService (ref), retire (ref), u38 (copy), u31 (copy), v (copy), u39 (copy), Pop (copy)
            if not u34.Parent then
                return;
            end;

            local u40 = Lantern and (Lantern:IsA("Attachment") and Lantern.WorldPosition) or u34.Position;
            local Part = Instance.new("Part");
            Part.Size = Vector3.new(0.2, 0.2, 0.2);
            Part.Transparency = 1;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.CFrame = CFrame.new(u40);
            Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local v41 = u35:Clone();
            v41.Parent = Part;
            setEmitters(v41, true);
            addTrail(Part, 0.45, Color3_fromRGB_ret);
            local PointLight = Instance.new("PointLight");
            PointLight.Color = Color3_fromRGB_ret;
            PointLight.Range = 8;
            PointLight.Brightness = 1.6;
            PointLight.Shadows = false;
            PointLight.Parent = Part;
            local u42 = u36 * 2.1;
            local u43 = GameSpeed.Clock();
            local u44 = nil;
            local u45 = nil;
            local u46 = nil;
            u46 = RunService.Heartbeat:Connect(function() -- Line: 156
                -- upvalues: GameSpeed (ref), u43 (copy), u34 (ref), Part (copy), u46 (ref), retire (ref), u38 (ref), u42 (copy), u40 (copy), u31 (ref), v (ref), u44 (ref), u45 (ref), u36 (ref), u39 (ref), Pop (ref)
                local v47 = GameSpeed.Clock() - u43;

                if not (u34.Parent and Part.Parent) then
                    u46:Disconnect();

                    if Part.Parent then
                        retire(Part);
                    end;

                    return;
                end;

                if v47 < u38 then
                    local v48 = u42 + v47 * 4.6;
                    local v49 = math.min(v47 / 1.4, 1) * 0.9;
                    local v50 = (u34.CFrame * CFrame.new(0, 0.6, 0)).Position + u34.CFrame.RightVector * math.cos(v48) * 2.1 + u34.CFrame.LookVector * math.sin(v48) * 2.1;
                    local v51 = v49 + math.sin(v48 * 2) * 0.15;
                    local v52 = v50 + Vector3.new(0, v51, 0);
                    local math_min_ret = math.min(v47 / 0.28, 1);
                    Part.CFrame = CFrame.new(u40:Lerp(v52, math_min_ret));

                    return;
                end;

                local v53 = u31:BodyPart(v);
                local v54 = v53 and v53.Position or Part.Position;

                if not u44 then
                    u44 = Part.Position;
                    u45 = (u44 + v54) / 2 + Vector3.new(0, 3 - u36 * 0.6, 0);
                end;

                local math_clamp_ret = math.clamp((v47 - u38) / u39, 0, 1);
                local v55 = 1 - math_clamp_ret;
                Part.CFrame = CFrame.new(u44 * v55 * v55 + u45 * 2 * v55 * math_clamp_ret + v54 * math_clamp_ret * math_clamp_ret);

                if math_clamp_ret >= 1 then
                    u46:Disconnect();
                    retire(Part);

                    if Pop then
                        u31:TriggerEmitters(u31:PlaceEffect(Pop, workspace.Terrain, CFrame.new(v54)));
                    end;

                    if v53 then
                        u31:PlaySound("HedgeWispPop", v53);
                    end;
                end;
            end);
        end);
    end;
end;

function v1.HedgeHexWisp(u56, u57, u58) -- Line: 195
    -- upvalues: FX (copy), GameSpeed (copy), setEmitters (copy), addTrail (copy), Color3_fromRGB_ret (copy), RunService (copy), retire (copy)
    local HedgeHex = FX.Skills:FindFirstChild("HedgeHex");

    if u57 then
        u57 = u57:FindFirstChild("HumanoidRootPart");
    end;

    local u59;

    if HedgeHex then
        u59 = HedgeHex:FindFirstChild("Wisp");
    else
        u59 = HedgeHex;
    end;

    if not (u57 and u59) then
        return;
    end;

    local Curse = HedgeHex:FindFirstChild("Curse");
    GameSpeed.Delay(0.5, function() -- Line: 201
        -- upvalues: u57 (copy), u59 (copy), setEmitters (ref), addTrail (ref), Color3_fromRGB_ret (ref), GameSpeed (ref), RunService (ref), u56 (copy), u58 (copy), retire (ref), Curse (copy)
        local u60 = u57.Position + Vector3.new(0, 0.5, 0);
        local Part = Instance.new("Part");
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.Transparency = 1;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.CFrame = CFrame.new(u60);
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v61 = u59:Clone();
        v61.Parent = Part;
        setEmitters(v61, true);
        addTrail(Part, 0.5, Color3_fromRGB_ret);
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret;
        PointLight.Range = 8;
        PointLight.Brightness = 1.6;
        PointLight.Shadows = false;
        PointLight.Parent = Part;
        local u62 = GameSpeed.Clock();
        local u63 = nil;
        local u64 = nil;
        local u65 = nil;
        u65 = RunService.Heartbeat:Connect(function() -- Line: 212
            -- upvalues: GameSpeed (ref), u62 (copy), Part (copy), u65 (ref), u60 (copy), u56 (ref), u58 (ref), u63 (ref), u64 (ref), retire (ref), Curse (ref)
            local v66 = GameSpeed.Clock() - u62;

            if not Part.Parent then
                u65:Disconnect();

                return;
            end;

            if v66 < 0.4 then
                local v67 = v66 / 0.4;
                Part.CFrame = CFrame.new(u60 + Vector3.new(0, 1.8 * (1 - (1 - v67) * (1 - v67)), 0));

                return;
            end;

            local v68 = u56:BodyPart(u58);
            local v69 = v68 and v68.Position or Part.Position;

            if not u63 then
                u63 = Part.Position;
                u64 = (u63 + v69) / 2 + Vector3.new(0, 3, 0);
            end;

            local math_clamp_ret = math.clamp((v66 - 0.4) / 0.4, 0, 1);
            local v70 = 1 - math_clamp_ret;
            Part.CFrame = CFrame.new(u63 * v70 * v70 + u64 * 2 * v70 * math_clamp_ret + v69 * math_clamp_ret * math_clamp_ret);

            if math_clamp_ret >= 1 then
                u65:Disconnect();
                retire(Part);

                if Curse then
                    u56:TriggerEmitters(u56:PlaceEffect(Curse, workspace.Terrain, CFrame.new(v69)));
                end;

                if v68 then
                    u56:PlaySound("HedgeWitchfireImpact", v68);
                end;
            end;
        end);
    end);
end;

return v1;
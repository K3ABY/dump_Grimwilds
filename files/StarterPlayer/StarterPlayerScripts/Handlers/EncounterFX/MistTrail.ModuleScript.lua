-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local Color3_fromRGB_ret = Color3.fromRGB(206, 196, 236);
local Color3_fromRGB_ret2 = Color3.fromRGB(92, 88, 114);
local Color3_fromRGB_ret3 = Color3.fromRGB(206, 198, 232);
local v1 = {};

local function markFolder() -- Line: 22
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("PaleHedge");
    end;

    if Map then
        Map = Map:FindFirstChild("Markers");
    end;

    local v2;

    if Map then
        v2 = Map:FindFirstChild("Trail");
    else
        v2 = Map;
    end;

    return v2, Map;
end;

local function flat(p3, p4) -- Line: 29
    return Vector2.new(p3.X - p4.X, p3.Z - p4.Z).Magnitude;
end;

local function order(p5, p6) -- Line: 33
    local v7 = {};

    for _, child in ipairs(p5:GetChildren()) do
        if child:IsA("BasePart") then
            table.insert(v7, child);
        end;
    end;

    if #v7 == 0 then
        return {};
    end;

    local TurnBack = p6:FindFirstChild("TurnBack");
    local v8 = TurnBack and TurnBack.Position or v7[1].Position;
    local v9 = (1 / 0);
    local v10 = nil;

    for _, v in ipairs(v7) do
        local Position = v.Position;
        local Magnitude = Vector2.new(Position.X - v8.X, Position.Z - v8.Z).Magnitude;

        if Magnitude < v9 then
            v10 = v;
            v9 = Magnitude;
        end;
    end;

    local v11 = { v10 };
    local v12 = {
        [v10] = true
    };

    while #v11 < #v7 do
        local v13 = v11[#v11];
        local v14 = (1 / 0);
        local v15 = nil;

        for _, v in ipairs(v7) do
            if not v12[v] then
                local Position = v.Position;
                local Position2 = v13.Position;
                local Magnitude = Vector2.new(Position.X - Position2.X, Position.Z - Position2.Z).Magnitude;

                if Magnitude < v14 then
                    v15 = v;
                    v14 = Magnitude;
                end;
            end;
        end;

        if not v15 or v14 > 72 then
            break;
        end;

        v12[v15] = true;
        table.insert(v11, v15);
    end;

    return v11;
end;

local function makeVisual(p16, p17) -- Line: 74
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy)
    local Folder = Instance.new("Folder");
    Folder.Name = "MistTrailMark";
    local Position = p16.Position;
    local v18 = {};

    for i = 1, 2 do
        local Part = Instance.new("Part");
        Part.Name = "CloakScrap";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Fabric;
        Part.Color = Color3_fromRGB_ret2;
        local v19 = p17:NextNumber(0.7, 1.2);
        Part.Size = Vector3.new(v19, 0.05, p17:NextNumber(0.35, 0.6));
        local CFrame_new = CFrame.new;
        local v20 = p17:NextNumber(-2.4, 2.4);
        local v21 = CFrame_new(Position + Vector3.new(v20, 0.06, p17:NextNumber(-2.4, 2.4)));
        local CFrame_Angles = CFrame.Angles;
        local v22 = p17:NextNumber(0, 6.283185307179586);
        local v23 = p17:NextNumber(-6, 6);
        Part.CFrame = v21 * CFrame_Angles(0, v22, (math.rad(v23)));
        Part.Transparency = 1;
        Part.Parent = Folder;
        local Part2 = Instance.new("Part");
        Part2.Name = "Trim";
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Material = Enum.Material.Neon;
        Part2.Color = Color3_fromRGB_ret3;
        Part2.Size = Vector3.new(Part.Size.X, 0.06, 0.08);
        Part2.CFrame = Part.CFrame * CFrame.new(0, 0, Part.Size.Z / 2);
        Part2.Transparency = 1;
        Part2.Parent = Folder;
        table.insert(v18, Part);
        table.insert(v18, Part2);
        local _ = i;
    end;

    local Part = Instance.new("Part");
    Part.Name = "MistDrop";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(3, 0.2, 3);
    Part.CFrame = CFrame.new(Position + Vector3.new(0, 0.3, 0));
    Part.Parent = Folder;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 11;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = Part;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://97541009960492";
    ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret);
    ParticleEmitter.LightEmission = 0.7;
    ParticleEmitter.LightInfluence = 0.15;
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.2), NumberSequenceKeypoint.new(1, 3.4) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.35), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(2, 3);
    ParticleEmitter.Speed = NumberRange.new(0.3, 0.8);
    ParticleEmitter.Acceleration = Vector3.new(0, 0.6, 0);
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-10, 10);
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Parent = Part;
    Folder.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return {
        Holder = Folder,
        Parts = v18,
        Light = PointLight,
        Emitter = ParticleEmitter
    };
end;

local function show(p24, p25) -- Line: 145
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(p25 and 0.6 or 0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

    for _, v in ipairs(p24.Parts) do
        TweenService:Create(v, TweenInfo_new_ret, {
            Transparency = p25 and 0 or 1
        }):Play();
    end;

    TweenService:Create(p24.Light, TweenInfo_new_ret, {
        Brightness = p25 and 2 or 0
    }):Play();
    p24.Emitter.Rate = p25 and 9 or 0;
    p24.On = p25;
end;

function v1.Start() -- Line: 155
    -- upvalues: show (copy), LocalPlayer (copy), order (copy), makeVisual (copy)
    local Random_new_ret = Random.new();
    local u26 = {};

    local function clear() -- Line: 160
        -- upvalues: u26 (copy), show (ref)
        for i, v in pairs(u26) do
            show(v, false);
            task.delay(1, function() -- Line: 163
                -- upvalues: v (copy)
                v.Holder:Destroy();
            end);
            u26[i] = nil;
        end;
    end;

    local v27 = nil;
    local v28 = nil;
    local v29 = 0;
    local v30 = {};

    while true do
        task.wait(0.25);
        local Attribute = LocalPlayer:GetAttribute("MistTrail");
        local Map = workspace:FindFirstChild("Map");

        if Map then
            Map = Map:FindFirstChild("PaleHedge");
        end;

        if Map then
            Map = Map:FindFirstChild("Markers");
        end;

        local v31;

        if Map then
            v31 = Map:FindFirstChild("Trail");
        else
            v31 = Map;
        end;

        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart");
        end;

        if Attribute and (v31 and Character) then
            if v27 == v31 then
                v31 = v27;
            else
                clear();
                v30 = order(v31, Map);
            end;

            v29 = (not v28 or (Character.Position - v28).Magnitude >= 0.6) and 0 or v29 + 0.25;
            v28 = Character.Position;
            local v32 = {};

            if v29 < 8 and #v30 > 0 then
                local v33 = (1 / 0);
                local v34 = 1;

                for i, v in ipairs(v30) do
                    local Position = v.Position;
                    local Position2 = Character.Position;
                    local Magnitude = Vector2.new(Position.X - Position2.X, Position.Z - Position2.Z).Magnitude;

                    if Magnitude < v33 then
                        v34 = i;
                        v33 = Magnitude;
                    end;
                end;

                for i = v34, math.min(#v30, v34 + Attribute) do
                    v32[v30[i]] = true;
                    local _ = i;
                end;
            end;

            for i in pairs(v32) do
                local v35 = u26[i];

                if not v35 then
                    v35 = makeVisual(i, Random_new_ret);
                    u26[i] = v35;
                end;

                if not v35.On then
                    show(v35, true);
                end;
            end;

            v27 = v31;

            for i, v in pairs(u26) do
                if v32[i] or not v.On then
                    v31 = v27;
                else
                    show(v, false);
                    v31 = v27;
                end;

                v27 = v31;
            end;
        else
            clear();
            v27 = nil;
            v30 = {};
        end;
    end;
end;

return v1;
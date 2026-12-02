-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(226, 228, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(132, 138, 152);
local Color3_fromRGB_ret3 = Color3.fromRGB(160, 196, 238);
local Color3_fromRGB_ret4 = Color3.fromRGB(236, 230, 214);
local Color3_fromRGB_ret5 = Color3.fromRGB(168, 196, 146);
local Color3_fromRGB_ret6 = Color3.fromRGB(198, 202, 212);
local Color3_fromRGB_ret7 = Color3.fromRGB(214, 218, 228);
local Color3_fromRGB_ret8 = Color3.fromRGB(104, 88, 70);
local u1 = { 0.8, 1.2, 1.9, 2.37 };
local Color3_fromRGB_ret9 = Color3.fromRGB(176, 164, 214);
local Color3_fromRGB_ret10 = Color3.fromRGB(206, 198, 232);
local u2 = {
    Give = "GiveAnim",
    Shroud = "ShroudAnim",
    Spent = "SpentAnim"
};
local u3 = {
    Give = 0.85,
    Shroud = 0.5
};
local u4 = { "StarvedVictimMauled", 94400728830662, "StarvedMaul", "StarvedDevour" };
local v5 = {
    SkillHooks = {}
};
local SkillHooks = v5.SkillHooks;

local function holder() -- Line: 45
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function rootOf(p6) -- Line: 50
    if p6 then
        p6 = p6:FindFirstChild("HumanoidRootPart");
    end;

    return p6;
end;

local function partOf(p7, p8) -- Line: 54
    if p7 then
        p7 = p7:FindFirstChild(p8);
    end;

    if p7 and p7:IsA("BasePart") then
        return p7;
    end;

    return nil;
end;

local function chestOf(p9) -- Line: 62
    local v10;

    if p9 then
        v10 = p9:FindFirstChild("Torso");
    else
        v10 = p9;
    end;

    if not (v10 and v10:IsA("BasePart")) then
        v10 = nil;
    end;

    if v10 then
        p9 = v10;
    else
        local v11;

        if p9 then
            v11 = p9:FindFirstChild("UpperTorso");
        else
            v11 = p9;
        end;

        if not (v11 and v11:IsA("BasePart")) then
            v11 = nil;
        end;

        if v11 then
            p9 = v11;
        else
            local v12;

            if p9 then
                v12 = p9:FindFirstChild("Chest");
            else
                v12 = p9;
            end;

            if not (v12 and v12:IsA("BasePart")) then
                v12 = nil;
            end;

            if v12 then
                p9 = v12;
            elseif p9 then
                p9 = p9:FindFirstChild("HumanoidRootPart");
            end;
        end;
    end;

    return p9 and p9.Position or nil;
end;

local function mouthOf(p13) -- Line: 67
    local v14;

    if p13 then
        v14 = p13:FindFirstChild("Head");
    else
        v14 = p13;
    end;

    if not (v14 and v14:IsA("BasePart")) then
        v14 = nil;
    end;

    local v15;

    if p13 then
        v15 = p13:FindFirstChild("Jaw");
    else
        v15 = p13;
    end;

    if not (v15 and v15:IsA("BasePart")) then
        v15 = nil;
    end;

    if v14 and v15 then
        return v14.Position:Lerp(v15.Position, 0.6);
    end;

    local v16 = v14 and v14.Position;

    if not v16 then
        local v17;

        if p13 then
            v17 = p13:FindFirstChild("Torso");
        else
            v17 = p13;
        end;

        if not (v17 and v17:IsA("BasePart")) then
            v17 = nil;
        end;

        if v17 then
            p13 = v17;
        else
            local v18;

            if p13 then
                v18 = p13:FindFirstChild("UpperTorso");
            else
                v18 = p13;
            end;

            if not (v18 and v18:IsA("BasePart")) then
                v18 = nil;
            end;

            if v18 then
                p13 = v18;
            else
                local v19;

                if p13 then
                    v19 = p13:FindFirstChild("Chest");
                else
                    v19 = p13;
                end;

                if not (v19 and v19:IsA("BasePart")) then
                    v19 = nil;
                end;

                if v19 then
                    p13 = v19;
                elseif p13 then
                    p13 = p13:FindFirstChild("HumanoidRootPart");
                end;
            end;
        end;

        v16 = p13 and p13.Position or nil;
    end;

    return v16;
end;

local function mapParams() -- Line: 75
    local RaycastParams_new_ret = RaycastParams.new();
    local Map = workspace:FindFirstChild("Map");

    if Map then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { Map };

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v20 = {};

    for _, v in { "Enemies", "Players", "Allies", "IgnoreFolder" } do
        local v21 = workspace:FindFirstChild(v);

        if v21 then
            table.insert(v20, v21);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v20;

    return RaycastParams_new_ret;
end;

local function groundAt(p22) -- Line: 95
    -- upvalues: mapParams (copy)
    local v23 = workspace:Raycast(p22 + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));

    return v23 and v23.Position or Vector3.new(p22.X, p22.Y - 3, p22.Z);
end;

local function feetOf(p24) -- Line: 100
    -- upvalues: mapParams (copy)
    if p24 then
        p24 = p24:FindFirstChild("HumanoidRootPart");
    end;

    local v25;

    if p24 then
        local Position = p24.Position;
        local v26 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));
        v25 = v26 and v26.Position or Vector3.new(Position.X, Position.Y - 3, Position.Z) or nil;
    else
        v25 = nil;
    end;

    return v25;
end;

local function point(p27, p28) -- Line: 105
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p27;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, p28 or 5);

    return Attachment;
end;

local function zone(p29, p30, p31) -- Line: 113
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = p30;
    Part.CFrame = p29;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(Part, p31 or 5);

    return Part;
end;

local function seq(p32) -- Line: 127
    local v33 = {};

    for _, v in ipairs(p32) do
        table.insert(v33, NumberSequenceKeypoint.new(v[1], v[2]));
    end;

    return NumberSequence.new(v33);
end;

local function mist(p34, p35) -- Line: 135
    -- upvalues: Color3_fromRGB_ret (copy), seq (copy), GameSpeed (copy)
    if not (p34 and p34.Parent) then
        return nil;
    end;

    local v36 = p35.Life or 0.8;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = p35.Texture or "rbxassetid://97541009960492";
    ParticleEmitter.Color = ColorSequence.new(p35.Colour or Color3_fromRGB_ret);
    ParticleEmitter.LightEmission = p35.Light or 0.25;
    ParticleEmitter.LightInfluence = p35.Influence or 0.5;
    ParticleEmitter.Transparency = seq({
        { 0, 1 },
        { 0.15, p35.Alpha or 0.35 },
        { 1, 1 }
    });
    ParticleEmitter.Size = seq({
        { 0, p35.From or 1 },
        { 1, p35.To or 4 }
    });
    ParticleEmitter.Lifetime = NumberRange.new(v36, v36 * 1.4);
    ParticleEmitter.Speed = NumberRange.new(p35.Speed or 2, (p35.Speed or 2) * 1.8);
    ParticleEmitter.SpreadAngle = Vector2.new(p35.Spread or 180, p35.Spread or 180);
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-40, 40);
    ParticleEmitter.Acceleration = p35.Accel or Vector3.new(0, 1.5, 0);
    ParticleEmitter.Drag = p35.Drag or 2;
    ParticleEmitter.EmissionDirection = p35.Direction or Enum.NormalId.Top;
    ParticleEmitter.Shape = p35.Shape or Enum.ParticleEmitterShape.Box;
    ParticleEmitter.ShapeStyle = p35.Style or Enum.ParticleEmitterShapeStyle.Volume;
    ParticleEmitter.ShapeInOut = p35.InOut or Enum.ParticleEmitterShapeInOut.Outward;
    ParticleEmitter.LockedToPart = p35.Locked or false;
    ParticleEmitter.ZOffset = p35.ZOffset or 0;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Parent = p34;

    if p35.Count then
        ParticleEmitter:Emit(p35.Count);
    end;

    local v37;

    if p35.Rate then
        v37 = p35.For or 0.5;
        ParticleEmitter.Rate = p35.Rate;
        ParticleEmitter.Enabled = true;
        GameSpeed.Delay(v37, function() -- Line: 171
            -- upvalues: ParticleEmitter (copy)
            ParticleEmitter.Enabled = false;
        end);
    else
        v37 = 0;
    end;

    if not p35.Keep then
        game.Debris:AddItem(ParticleEmitter, GameSpeed.Time(v37) + v36 * 1.5 + 1);
    end;

    return ParticleEmitter;
end;

local function kit(p38) -- Line: 181
    -- upvalues: FX (copy)
    local Thorn = FX:FindFirstChild("Thorn");

    if Thorn then
        Thorn = Thorn:FindFirstChild(p38);
    end;

    if Thorn and Thorn:IsA("ParticleEmitter") then
        return Thorn;
    end;

    return nil;
end;

local function eyeFlare(p39, p40, p41) -- Line: 190
    -- upvalues: Color3_fromRGB_ret3 (copy), TweenService (copy), GameSpeed (copy), mist (copy)
    local v42;

    if p39 then
        v42 = p39:FindFirstChild("Head");
    else
        v42 = p39;
    end;

    if not (v42 and v42:IsA("BasePart")) then
        v42 = nil;
    end;

    if not v42 then
        return;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret3;
    PointLight.Range = 12;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = v42;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = p40 or 4
    }):Play();
    GameSpeed.Delay(p41 or 1, function() -- Line: 202
        -- upvalues: PointLight (copy), TweenService (ref), GameSpeed (ref)
        if PointLight.Parent then
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Brightness = 0
            }):Play();
        end;
    end);
    game.Debris:AddItem(PointLight, GameSpeed.Time((p41 or 1) + 0.5) + 0.2);

    for _, v in ipairs({ "EyeHL", "EyeHR" }) do
        local v43 = p39:FindFirstChild(v, true);

        if v43 and v43:IsA("BasePart") then
            local Position = v43.Position;
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Position;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, 3);
            mist(Attachment, {
                Count = 4,
                From = 0.3,
                To = 1.2,
                Life = 0.6,
                Speed = 1,
                Light = 0.6,
                Alpha = 0.4,
                Colour = Color3_fromRGB_ret3
            });
        end;
    end;
end;

local function breath(p44, p45, p46) -- Line: 216
    -- upvalues: mist (copy)
    local v47;

    if p44 then
        v47 = p44:FindFirstChild("Head");
    else
        v47 = p44;
    end;

    if not (v47 and v47:IsA("BasePart")) then
        v47 = nil;
    end;

    local v48;

    if p44 then
        v48 = p44:FindFirstChild("Head");
    else
        v48 = p44;
    end;

    if not (v48 and v48:IsA("BasePart")) then
        v48 = nil;
    end;

    local v49;

    if p44 then
        v49 = p44:FindFirstChild("Jaw");
    else
        v49 = p44;
    end;

    if not (v49 and v49:IsA("BasePart")) then
        v49 = nil;
    end;

    local v50;

    if v48 and v49 then
        v50 = v48.Position:Lerp(v49.Position, 0.6);
    else
        v50 = v48 and v48.Position;

        if not v50 then
            local v51;

            if p44 then
                v51 = p44:FindFirstChild("Torso");
            else
                v51 = p44;
            end;

            if not (v51 and v51:IsA("BasePart")) then
                v51 = nil;
            end;

            if v51 then
                p44 = v51;
            else
                local v52;

                if p44 then
                    v52 = p44:FindFirstChild("UpperTorso");
                else
                    v52 = p44;
                end;

                if not (v52 and v52:IsA("BasePart")) then
                    v52 = nil;
                end;

                if v52 then
                    p44 = v52;
                else
                    local v53;

                    if p44 then
                        v53 = p44:FindFirstChild("Chest");
                    else
                        v53 = p44;
                    end;

                    if not (v53 and v53:IsA("BasePart")) then
                        v53 = nil;
                    end;

                    if v53 then
                        p44 = v53;
                    elseif p44 then
                        p44 = p44:FindFirstChild("HumanoidRootPart");
                    end;
                end;
            end;

            v50 = p44 and p44.Position or nil;
        end;
    end;

    if not (v47 and v50) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v50;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, 3);
    Attachment.WorldCFrame = CFrame.lookAt(v50, v50 + v47.CFrame.LookVector);
    mist(Attachment, {
        From = 0.6,
        To = 3,
        Life = 0.9,
        Spread = 25,
        Accel = Vector3.new(0, 0.8, 0),
        Alpha = 0.3,
        Count = p45 or 8,
        Speed = p46 or 4,
        Direction = Enum.NormalId.Front
    });
end;

local function mouthBlast(p54, p55, p56) -- Line: 227
    -- upvalues: mist (copy)
    local v57;

    if p54 then
        v57 = p54:FindFirstChild("Head");
    else
        v57 = p54;
    end;

    if not (v57 and v57:IsA("BasePart")) then
        v57 = nil;
    end;

    local v58;

    if p54 then
        v58 = p54:FindFirstChild("Jaw");
    else
        v58 = p54;
    end;

    if not (v58 and v58:IsA("BasePart")) then
        v58 = nil;
    end;

    local v59;

    if v57 and v58 then
        v59 = v57.Position:Lerp(v58.Position, 0.6);
    else
        v59 = v57 and v57.Position;

        if not v59 then
            local v60;

            if p54 then
                v60 = p54:FindFirstChild("Torso");
            else
                v60 = p54;
            end;

            if not (v60 and v60:IsA("BasePart")) then
                v60 = nil;
            end;

            if not v60 then
                if p54 then
                    v60 = p54:FindFirstChild("UpperTorso");
                else
                    v60 = p54;
                end;

                if not (v60 and v60:IsA("BasePart")) then
                    v60 = nil;
                end;

                if not v60 then
                    if p54 then
                        v60 = p54:FindFirstChild("Chest");
                    else
                        v60 = p54;
                    end;

                    if not (v60 and v60:IsA("BasePart")) then
                        v60 = nil;
                    end;

                    if not v60 then
                        if p54 then
                            v60 = p54:FindFirstChild("HumanoidRootPart");
                        else
                            v60 = p54;
                        end;
                    end;
                end;
            end;

            v59 = v60 and v60.Position or nil;
        end;
    end;

    if p54 then
        p54 = p54:FindFirstChild("HumanoidRootPart");
    end;

    if not (v59 and p54) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v59;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, 3);
    Attachment.WorldCFrame = CFrame.lookAt(v59, v59 + p54.CFrame.LookVector);
    mist(Attachment, {
        From = 1,
        To = 5,
        Life = 0.9,
        Spread = 35,
        Drag = 4,
        Accel = Vector3.new(0, 1, 0),
        Alpha = 0.25,
        Count = p55 or 24,
        Speed = p56 or 12,
        Direction = Enum.NormalId.Front
    });
end;

local function rake(p61, p62, p63, p64, p65, p66) -- Line: 238
    -- upvalues: FX (copy), Color3_fromRGB_ret4 (copy), mist (copy)
    local v67;

    if p63 then
        v67 = p63:FindFirstChild("Torso");
    else
        v67 = p63;
    end;

    if not (v67 and v67:IsA("BasePart")) then
        v67 = nil;
    end;

    if not v67 then
        if p63 then
            v67 = p63:FindFirstChild("UpperTorso");
        else
            v67 = p63;
        end;

        if not (v67 and v67:IsA("BasePart")) then
            v67 = nil;
        end;

        if not v67 then
            if p63 then
                v67 = p63:FindFirstChild("Chest");
            else
                v67 = p63;
            end;

            if not (v67 and v67:IsA("BasePart")) then
                v67 = nil;
            end;

            if not v67 then
                if p63 then
                    v67 = p63:FindFirstChild("HumanoidRootPart");
                else
                    v67 = p63;
                end;
            end;
        end;
    end;

    local v68 = v67 and v67.Position or nil;

    if p62 then
        p62 = p62:FindFirstChild("HumanoidRootPart");
    end;

    if not (v68 and p62) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v68;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, 3);
    local Thorn = FX:FindFirstChild("Thorn");

    if Thorn then
        Thorn = Thorn:FindFirstChild("Rake");
    end;

    if not (Thorn and Thorn:IsA("ParticleEmitter")) then
        Thorn = nil;
    end;

    if Thorn then
        local v69 = Thorn:Clone();
        v69.Color = ColorSequence.new(Color3_fromRGB_ret4);
        v69.Rotation = p64 and NumberRange.new(150, 160) or NumberRange.new(-25, -15);
        v69.Parent = Attachment;
        v69:Emit(1);
    end;

    local v70 = (v68 - p62.Position) * Vector3.new(1, 0, 1);

    if v70.Magnitude > 0.01 then
        Attachment.WorldCFrame = CFrame.lookAt(v68, v68 + v70.Unit);
    end;

    mist(Attachment, {
        Count = 12,
        From = 0.6,
        To = 2.6,
        Life = 0.6,
        Speed = 6,
        Spread = 50,
        Drag = 5,
        Alpha = 0.3,
        Direction = Enum.NormalId.Front
    });

    if p61.StarvedHit and not p66 then
        p61:StarvedHit(p63, "Rake", p65);
    end;
end;

local function clawTrail(p71, p72, p73) -- Line: 263
    -- upvalues: mist (copy)
    local v74 = "Finger" .. p72 .. "2C";

    if p71 then
        p71 = p71:FindFirstChild(v74);
    end;

    if not (p71 and p71:IsA("BasePart")) then
        p71 = nil;
    end;

    if not p71 then
        return;
    end;

    mist(p71, {
        Rate = 70,
        From = 0.4,
        To = 1.4,
        Life = 0.35,
        Speed = 0.5,
        Accel = Vector3.new(0, 0, 0),
        Drag = 6,
        Alpha = 0.4,
        Light = 0.4,
        For = p73 or 0.25
    });
end;

local function ring(p75, p76, p77, p78) -- Line: 271
    -- upvalues: mist (copy), Color3_fromRGB_ret8 (copy)
    local v79 = CFrame.new(p75 + Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Vector3_new_ret = Vector3.new(0.4, p76 * 2, p76 * 2);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3_new_ret;
    Part.CFrame = v79;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(Part, 4);
    mist(Part, {
        From = 1.5,
        To = 5,
        Life = 1.1,
        Speed = 5,
        Spread = 15,
        Drag = 3,
        Accel = Vector3.new(0, 0.6, 0),
        Light = 0,
        Influence = 1,
        Alpha = 0.3,
        Count = p77 or 30,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        Style = Enum.ParticleEmitterShapeStyle.Surface,
        Direction = Enum.NormalId.Top,
        Colour = p78 or Color3_fromRGB_ret8
    });
end;

local function shockwave(u80, p81, u82) -- Line: 276
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    GameSpeed.Delay(p81, function() -- Line: 277
        -- upvalues: Color3_fromRGB_ret (ref), u80 (copy), TweenService (ref), GameSpeed (ref), u82 (copy)
        local Part = Instance.new("Part");
        Part.Shape = Enum.PartType.Ball;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Material = Enum.Material.ForceField;
        Part.Color = Color3_fromRGB_ret;
        Part.Transparency = 0.1;
        Part.Size = Vector3.new(3, 3, 3);
        Part.CFrame = CFrame.new(u80);
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        TweenService:Create(Part, GameSpeed.TweenInfo(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1,
            Size = Vector3.new(1, 1, 1) * (u82 or 34)
        }):Play();
        game.Debris:AddItem(Part, GameSpeed.Time(0.7) + 0.2);
    end);
end;

local u83 = setmetatable({}, {
    __mode = "k"
});

local function handModel(p84) -- Line: 297
    -- upvalues: u83 (copy), Color3_fromRGB_ret7 (copy)
    if u83[p84] then
        return u83[p84];
    end;

    local v85;

    if p84 then
        v85 = p84:FindFirstChild("HandR");
    else
        v85 = p84;
    end;

    if not (v85 and v85:IsA("BasePart")) then
        v85 = nil;
    end;

    if not v85 then
        return nil;
    end;

    local v86 = { "ForearmR", "HandR" };

    for i = 1, 4 do
        local v87 = i;

        for _, v in ipairs({ "A", "B", "C" }) do
            table.insert(v86, "FingerR" .. v87 .. v);
        end;
    end;

    local Model = Instance.new("Model");
    Model.Name = "StarvingHand";
    local CFrame2 = v85.CFrame;

    for _, v in ipairs(v86) do
        local v88 = {};
        local v89;

        if p84 then
            v89 = p84:FindFirstChild(v);
        else
            v89 = p84;
        end;

        if not (v89 and v89:IsA("BasePart")) then
            v89 = nil;
        end;

        if v89 then
            table.insert(v88, v89);
        end;

        local v90 = p84:FindFirstChild(v .. "_Parts");

        if v90 then
            for _, descendant in ipairs(v90:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    table.insert(v88, descendant);
                end;
            end;
        end;

        for _, v2 in ipairs(v88) do
            if v2.Transparency < 1 then
                local v91 = v2:Clone();
                v91:ClearAllChildren();
                v91.Anchored = true;
                v91.CanCollide = false;
                v91.CanQuery = false;
                v91.CanTouch = false;
                v91.CastShadow = false;
                v91.Material = Enum.Material.SmoothPlastic;
                v91.Color = Color3_fromRGB_ret7;
                v91.Transparency = 0.72;
                v91.CFrame = CFrame2:ToObjectSpace(v2.CFrame);
                v91.Parent = Model;
            end;
        end;
    end;

    if #Model:GetChildren() == 0 then
        return nil;
    end;

    Model.WorldPivot = CFrame.new();
    Model:ScaleTo(0.85);
    u83[p84] = Model;

    return Model;
end;

local function fade(p92, p93, p94) -- Line: 354
    -- upvalues: TweenService (copy), GameSpeed (copy)
    for _, child in ipairs(p92:GetChildren()) do
        if child:IsA("BasePart") then
            TweenService:Create(child, GameSpeed.TweenInfo(p94, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Transparency = p93
            }):Play();
        end;
    end;
end;

local function slide(u95, p96, p97, p98, p99) -- Line: 362
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = u95:GetPivot();
    CFrameValue.Changed:Connect(function(p100) -- Line: 365
        -- upvalues: u95 (copy)
        if u95.Parent then
            u95:PivotTo(p100);
        end;
    end);
    local v101 = TweenService:Create(CFrameValue, GameSpeed.TweenInfo(p97, p98, p99), {
        Value = p96
    });
    v101.Completed:Once(function() -- Line: 371
        -- upvalues: CFrameValue (copy)
        CFrameValue:Destroy();
    end);
    v101:Play();
end;

local function hands(p102, p103, p104) -- Line: 377
    -- upvalues: handModel (copy), GameSpeed (copy), slide (copy), fade (copy), mist (copy), Color3_fromRGB_ret6 (copy)
    local v105 = handModel(p102);

    if not v105 then
        return;
    end;

    local v106 = math.random() * 3.141592653589793 * 2;

    for i = 1, p104 do
        local u107 = v105:Clone();
        local v108 = v106 + i / p104 * 3.141592653589793 * 2 + (math.random() - 0.5) * 0.4;
        local math_cos_ret = math.cos(v108);
        local math_sin_ret = math.sin(v108);
        local v109 = p103 + Vector3.new(math_cos_ret, 0, math_sin_ret) * (2 + math.random() * 0.5);
        local u110 = CFrame.lookAt(v109, (Vector3.new(p103.X, v109.Y, p103.Z))) * CFrame.Angles(-0.3141592653589793, 0, 0) * CFrame.Angles(3.141592653589793, 0, 0) + Vector3.new(0, 1.2, 0);
        local u111 = u110 - Vector3.new(0, 6, 0);
        u107:PivotTo(u111);

        for _, child in ipairs(u107:GetChildren()) do
            if child:IsA("BasePart") then
                child.Transparency = 1;
            end;
        end;

        u107.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v112 = (i - 1) * 0.06;
        GameSpeed.Delay(v112, function() -- Line: 398
            -- upvalues: slide (ref), u107 (copy), u110 (copy), fade (ref), mist (ref), Color3_fromRGB_ret6 (ref)
            slide(u107, u110, 0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            fade(u107, 0.72, 0.25);

            for _, v in ipairs({ "HandR", "ForearmR" }) do
                local v113 = u107:FindFirstChild(v);

                if v113 then
                    mist(v113, {
                        Rate = 9,
                        For = 1.2999999999999998,
                        From = 0.6,
                        To = 2.2,
                        Life = 0.9,
                        Speed = 0.4,
                        Accel = Vector3.new(0, 1.4, 0),
                        Drag = 1,
                        Light = 0.2,
                        Alpha = 0.45,
                        Colour = Color3_fromRGB_ret6
                    });
                end;
            end;
        end);
        GameSpeed.Delay(v112 + 1.4, function() -- Line: 408
            -- upvalues: slide (ref), u107 (copy), u111 (copy), fade (ref)
            slide(u107, u111, 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            fade(u107, 1, 0.45);
        end);
        game.Debris:AddItem(u107, GameSpeed.Time(v112 + 1.4 + 0.6) + 0.3);
    end;
end;

local function fogWall(p114) -- Line: 416
    -- upvalues: mist (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret2 (copy)
    local v115 = CFrame.new(p114 + Vector3.new(0, 2.6, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(5, 6.6, 6.6);
    Part.CFrame = v115;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(Part, 5.4);
    mist(Part, {
        Count = 26,
        Rate = 46,
        For = 1.4,
        From = 2.4,
        To = 5,
        Life = 1.3,
        Speed = 0.6,
        Spread = 30,
        Accel = Vector3.new(0, 0.8, 0),
        Drag = 1,
        Light = 0.15,
        Influence = 0.8,
        Alpha = 0.3,
        ZOffset = -1,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        Style = Enum.ParticleEmitterShapeStyle.Surface,
        Direction = Enum.NormalId.Top,
        Colour = Color3_fromRGB_ret6
    });
    local v116 = CFrame.new(p114 + Vector3.new(0, 0.4, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Part2 = Instance.new("Part");
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.Transparency = 1;
    Part2.Size = Vector3.new(0.4, 7.5, 7.5);
    Part2.CFrame = v116;
    Part2.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(Part2, 5.4);
    mist(Part2, {
        Count = 14,
        Rate = 20,
        For = 1.4,
        From = 2.5,
        To = 4.5,
        Life = 1.4,
        Speed = 0.4,
        Accel = Vector3.new(0, 0.3, 0),
        Drag = 1,
        Light = 0,
        Influence = 1,
        Alpha = 0.35,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        Style = Enum.ParticleEmitterShapeStyle.Volume,
        Colour = Color3_fromRGB_ret2
    });
end;

function SkillHooks.StarvedRend(u117, u118, u119, u120) -- Line: 423
    -- upvalues: GameSpeed (copy), rake (copy), clawTrail (copy)
    if u120 == "Second" or u120 == "SecondMiss" then
        GameSpeed.Delay(0.67, function() -- Line: 425
            -- upvalues: rake (ref), u117 (copy), u118 (copy), u119 (copy), u120 (copy)
            rake(u117, u118, u119, true, 168, u120 == "SecondMiss");
        end);

        if u119 then
            u119 = u119:FindFirstChild("HumanoidRootPart");
        end;

        u117:PlaySoundOnBeat("StarvedRake", u119, 0.67);

        return;
    end;

    GameSpeed.Delay(0.3, function() -- Line: 431
        -- upvalues: clawTrail (ref), u118 (copy)
        clawTrail(u118, "R", 0.32);
    end);
    GameSpeed.Delay(0.55, function() -- Line: 434
        -- upvalues: rake (ref), u117 (copy), u118 (copy), u119 (copy), u120 (copy)
        rake(u117, u118, u119, false, -12, u120 == "SwingMiss");
    end);

    if u119 then
        u119 = u119:FindFirstChild("HumanoidRootPart");
    end;

    u117:PlaySoundOnBeat("StarvedRake", u119, 0.55);
end;

function SkillHooks.StarvedScreech(u121, u122, u123, p124) -- Line: 440
    -- upvalues: GameSpeed (copy), mist (copy), Color3_fromRGB_ret2 (copy), eyeFlare (copy), mouthBlast (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    if p124 == "Fear" then
        GameSpeed.Delay(0.9, function() -- Line: 442
            -- upvalues: u123 (copy), mist (ref), Color3_fromRGB_ret2 (ref)
            local v125 = u123;

            if v125 then
                v125 = v125:FindFirstChild("Head");
            end;

            if not (v125 and v125:IsA("BasePart")) then
                v125 = nil;
            end;

            if v125 then
                local Position = v125.Position;
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, 3);
                mist(Attachment, {
                    Count = 10,
                    From = 0.5,
                    To = 2,
                    Life = 0.8,
                    Speed = 2,
                    Alpha = 0.35,
                    Colour = Color3_fromRGB_ret2
                });
            end;
        end);

        return;
    end;

    GameSpeed.Delay(0.4, function() -- Line: 450
        -- upvalues: eyeFlare (ref), u122 (copy)
        eyeFlare(u122, 3, 1.2);
    end);
    local v126;

    if u122 then
        v126 = u122:FindFirstChild("HumanoidRootPart");
    else
        v126 = u122;
    end;

    u121:PlaySoundOnBeat("StarvedScream", v126, 0.67);
    GameSpeed.Delay(0.67, function() -- Line: 454
        -- upvalues: mouthBlast (ref), u122 (copy), GameSpeed (ref), Color3_fromRGB_ret (ref), TweenService (ref), u121 (copy)
        mouthBlast(u122, 30, 16);
        local v127 = u122;
        local v128;

        if v127 then
            v128 = v127:FindFirstChild("Head");
        else
            v128 = v127;
        end;

        if not (v128 and v128:IsA("BasePart")) then
            v128 = nil;
        end;

        local v129;

        if v127 then
            v129 = v127:FindFirstChild("Jaw");
        else
            v129 = v127;
        end;

        if not (v129 and v129:IsA("BasePart")) then
            v129 = nil;
        end;

        local u130;

        if v128 and v129 then
            u130 = v128.Position:Lerp(v129.Position, 0.6);
        else
            u130 = v128 and v128.Position;

            if not u130 then
                local v131;

                if v127 then
                    v131 = v127:FindFirstChild("Torso");
                else
                    v131 = v127;
                end;

                if not (v131 and v131:IsA("BasePart")) then
                    v131 = nil;
                end;

                if v131 then
                    v127 = v131;
                else
                    local v132;

                    if v127 then
                        v132 = v127:FindFirstChild("UpperTorso");
                    else
                        v132 = v127;
                    end;

                    if not (v132 and v132:IsA("BasePart")) then
                        v132 = nil;
                    end;

                    if v132 then
                        v127 = v132;
                    else
                        local v133;

                        if v127 then
                            v133 = v127:FindFirstChild("Chest");
                        else
                            v133 = v127;
                        end;

                        if not (v133 and v133:IsA("BasePart")) then
                            v133 = nil;
                        end;

                        if v133 then
                            v127 = v133;
                        elseif v127 then
                            v127 = v127:FindFirstChild("HumanoidRootPart");
                        end;
                    end;
                end;

                u130 = v127 and v127.Position or nil;
            end;
        end;

        if u130 then
            local u134 = 34;
            GameSpeed.Delay(0, function() -- Line: 277
                -- upvalues: Color3_fromRGB_ret (ref), u130 (copy), TweenService (ref), GameSpeed (ref), u134 (copy)
                local Part = Instance.new("Part");
                Part.Shape = Enum.PartType.Ball;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Material = Enum.Material.ForceField;
                Part.Color = Color3_fromRGB_ret;
                Part.Transparency = 0.1;
                Part.Size = Vector3.new(3, 3, 3);
                Part.CFrame = CFrame.new(u130);
                Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
                TweenService:Create(Part, GameSpeed.TweenInfo(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(1, 1, 1) * (u134 or 34)
                }):Play();
                game.Debris:AddItem(Part, GameSpeed.Time(0.7) + 0.2);
            end);
            local u135 = 30;
            GameSpeed.Delay(0.14, function() -- Line: 277
                -- upvalues: Color3_fromRGB_ret (ref), u130 (copy), TweenService (ref), GameSpeed (ref), u135 (copy)
                local Part = Instance.new("Part");
                Part.Shape = Enum.PartType.Ball;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Material = Enum.Material.ForceField;
                Part.Color = Color3_fromRGB_ret;
                Part.Transparency = 0.1;
                Part.Size = Vector3.new(3, 3, 3);
                Part.CFrame = CFrame.new(u130);
                Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
                TweenService:Create(Part, GameSpeed.TweenInfo(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(1, 1, 1) * (u135 or 34)
                }):Play();
                game.Debris:AddItem(Part, GameSpeed.Time(0.7) + 0.2);
            end);
            local u136 = 26;
            GameSpeed.Delay(0.28, function() -- Line: 277
                -- upvalues: Color3_fromRGB_ret (ref), u130 (copy), TweenService (ref), GameSpeed (ref), u136 (copy)
                local Part = Instance.new("Part");
                Part.Shape = Enum.PartType.Ball;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Material = Enum.Material.ForceField;
                Part.Color = Color3_fromRGB_ret;
                Part.Transparency = 0.1;
                Part.Size = Vector3.new(3, 3, 3);
                Part.CFrame = CFrame.new(u130);
                Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
                TweenService:Create(Part, GameSpeed.TweenInfo(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(1, 1, 1) * (u136 or 34)
                }):Play();
                game.Debris:AddItem(Part, GameSpeed.Time(0.7) + 0.2);
            end);
        end;

        u121:CameraShake(0.6, 0.7);
    end);
end;

local function stalk(p137, p138, p139, p140) -- Line: 466
    -- upvalues: mapParams (copy), mist (copy)
    if p138 then
        p138 = p138:FindFirstChild("HumanoidRootPart");
    end;

    local v141;

    if p138 then
        local Position = p138.Position;
        local v142 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));
        v141 = v142 and v142.Position or Vector3.new(Position.X, Position.Y - 3, Position.Z) or nil;
    else
        v141 = nil;
    end;

    if v141 then
        local v143 = CFrame.new(v141 + Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.4, 6, 6);
        Part.CFrame = v143;
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        game.Debris:AddItem(Part, p140 + 3 or 5);
        mist(Part, {
            Rate = 22,
            From = 1,
            To = 3.5,
            Life = 1.2,
            Speed = 1.2,
            Spread = 10,
            Accel = Vector3.new(0, 1.2, 0),
            Light = 0.1,
            Influence = 1,
            Alpha = 0.3,
            For = p140,
            Shape = Enum.ParticleEmitterShape.Cylinder,
            Style = Enum.ParticleEmitterShapeStyle.Surface,
            Direction = Enum.NormalId.Top,
            Colour = p139
        });
    end;
end;

local function hasEffect(p144, p145) -- Line: 474
    -- upvalues: HttpService (copy)
    if p144 then
        p144 = p144:GetAttribute("Effects");
    end;

    if not p144 then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p144);

    if success then
        if type(result) == "table" then
            success = result[p145] ~= nil;
        else
            success = false;
        end;
    end;

    return success;
end;

local u146 = setmetatable({}, {
    __mode = "k"
});

local function terrorAura(p147) -- Line: 485
    -- upvalues: mist (copy), Color3_fromRGB_ret9 (copy)
    if p147 then
        p147 = p147:FindFirstChild("Head");
    end;

    if not (p147 and p147:IsA("BasePart")) then
        p147 = nil;
    end;

    if not p147 then
        return nil;
    end;

    local v148 = mist(p147, {
        From = 0.5,
        To = 1.6,
        Life = 1.1,
        Speed = 0.6,
        Accel = Vector3.new(0, 1.2, 0),
        Drag = 1,
        Light = 0.3,
        Alpha = 0.45,
        Keep = true,
        Colour = Color3_fromRGB_ret9
    });
    v148.Rate = 7;
    v148.Enabled = true;

    return { v148 };
end;

local function chokeAura(p149) -- Line: 496
    -- upvalues: mist (copy), Color3_fromRGB_ret6 (copy)
    local v150;

    if p149 then
        v150 = p149:FindFirstChild("HumanoidRootPart");
    else
        v150 = p149;
    end;

    if not v150 then
        return nil;
    end;

    local Part = Instance.new("Part");
    Part.Name = "StarvedChokeRing";
    Part.Anchored = false;
    Part.Massless = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1.2, 4.6, 4.6);
    Part.CFrame = v150.CFrame * CFrame.new(0, -2.2, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = Part;
    WeldConstraint.Part1 = v150;
    WeldConstraint.Parent = Part;
    Part.Parent = p149;
    local v151 = mist(Part, {
        From = 1.4,
        To = 3.2,
        Life = 1.4,
        Speed = 0.5,
        Spread = 15,
        Accel = Vector3.new(0, 0.7, 0),
        Drag = 1,
        Light = 0.15,
        Influence = 0.8,
        Alpha = 0.35,
        Keep = true,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        Style = Enum.ParticleEmitterShapeStyle.Surface,
        Direction = Enum.NormalId.Top,
        Colour = Color3_fromRGB_ret6
    });
    v151.Rate = 14;
    v151.Enabled = true;

    return { v151, Part };
end;

local function clearAura(p152) -- Line: 522
    for _, v in ipairs(p152 or {}) do
        if v:IsA("ParticleEmitter") then
            v.Enabled = false;
            game.Debris:AddItem(v, 2);
        else
            game.Debris:AddItem(v, 2);
        end;
    end;
end;

local function watch(u153) -- Line: 533
    -- upvalues: u146 (copy), terrorAura (copy), chokeAura (copy), HttpService (copy), clearAura (copy)
    if u146[u153] then
        return;
    end;

    local u154 = {};
    u146[u153] = u154;
    local u155 = {
        Terrified = terrorAura,
        Briared = chokeAura
    };

    local function refresh() -- Line: 540
        -- upvalues: u153 (copy), u155 (copy), HttpService (ref), u154 (copy), clearAura (ref)
        local Attribute = u153:GetAttribute("Dead");

        for i, v in pairs(u155) do
            local v156 = not Attribute;

            if v156 then
                local v157 = u153;

                if v157 then
                    v157 = v157:GetAttribute("Effects");
                end;

                if v157 then
                    local v158;
                    v156, v158 = pcall(HttpService.JSONDecode, HttpService, v157);

                    if v156 then
                        if type(v158) == "table" then
                            v156 = v158[i] ~= nil;
                        else
                            v156 = false;
                        end;
                    end;
                else
                    v156 = false;
                end;
            end;

            if v156 and not u154[i] then
                u154[i] = v(u153) or {};
            elseif not v156 and u154[i] then
                clearAura(u154[i]);
                u154[i] = nil;
            end;
        end;
    end;

    u153:GetAttributeChangedSignal("Effects"):Connect(refresh);
    u153:GetAttributeChangedSignal("Dead"):Connect(refresh);
    refresh();
end;

function SkillHooks.StarvedWatch(p159, p160, p161, p162) -- Line: 557
    -- upvalues: watch (copy)
    watch(p160);
end;

function SkillHooks.StarvedChoke(p163, p164, p165, p166) -- Line: 561
    -- upvalues: mist (copy), Color3_fromRGB_ret6 (copy)
    local v167;

    if p164 then
        v167 = p164:FindFirstChild("Torso");
    else
        v167 = p164;
    end;

    if not (v167 and v167:IsA("BasePart")) then
        v167 = nil;
    end;

    if v167 then
        p164 = v167;
    else
        local v168;

        if p164 then
            v168 = p164:FindFirstChild("UpperTorso");
        else
            v168 = p164;
        end;

        if not (v168 and v168:IsA("BasePart")) then
            v168 = nil;
        end;

        if v168 then
            p164 = v168;
        else
            local v169;

            if p164 then
                v169 = p164:FindFirstChild("Chest");
            else
                v169 = p164;
            end;

            if not (v169 and v169:IsA("BasePart")) then
                v169 = nil;
            end;

            if v169 then
                p164 = v169;
            elseif p164 then
                p164 = p164:FindFirstChild("HumanoidRootPart");
            end;
        end;
    end;

    local v170 = p164 and p164.Position or nil;

    if v170 then
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v170;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, 3);
        mist(Attachment, {
            Count = 14,
            From = 0.8,
            To = 2.6,
            Life = 0.7,
            Speed = 3,
            Drag = 3,
            Alpha = 0.3,
            Colour = Color3_fromRGB_ret6
        });
    end;
end;

function SkillHooks.StarvedHunt(p171, u172, u173, p174) -- Line: 568
    -- upvalues: eyeFlare (copy), mist (copy), Color3_fromRGB_ret3 (copy), GameSpeed (copy), stalk (copy), Color3_fromRGB_ret2 (copy)
    eyeFlare(u172, 2.5, 0.8);
    local v175;

    if u172 then
        v175 = u172:FindFirstChild("Head");
    else
        v175 = u172;
    end;

    if not (v175 and v175:IsA("BasePart")) then
        v175 = nil;
    end;

    local v176;

    if u173 then
        v176 = u173:FindFirstChild("Torso");
    else
        v176 = u173;
    end;

    if not (v176 and v176:IsA("BasePart")) then
        v176 = nil;
    end;

    if not v176 then
        if u173 then
            v176 = u173:FindFirstChild("UpperTorso");
        else
            v176 = u173;
        end;

        if not (v176 and v176:IsA("BasePart")) then
            v176 = nil;
        end;

        if not v176 then
            if u173 then
                v176 = u173:FindFirstChild("Chest");
            else
                v176 = u173;
            end;

            if not (v176 and v176:IsA("BasePart")) then
                v176 = nil;
            end;

            if not v176 then
                if u173 then
                    v176 = u173:FindFirstChild("HumanoidRootPart");
                else
                    v176 = u173;
                end;
            end;
        end;
    end;

    local v177 = v176 and v176.Position or nil;

    if v175 and v177 then
        local v178;

        if u172 then
            v178 = u172:FindFirstChild("Head");
        else
            v178 = u172;
        end;

        if not (v178 and v178:IsA("BasePart")) then
            v178 = nil;
        end;

        local v179;

        if u172 then
            v179 = u172:FindFirstChild("Jaw");
        else
            v179 = u172;
        end;

        if not (v179 and v179:IsA("BasePart")) then
            v179 = nil;
        end;

        local v180;

        if v178 and v179 then
            v180 = v178.Position:Lerp(v179.Position, 0.6);
        else
            v180 = v178 and v178.Position;

            if not v180 then
                local v181;

                if u172 then
                    v181 = u172:FindFirstChild("Torso");
                else
                    v181 = u172;
                end;

                if not (v181 and v181:IsA("BasePart")) then
                    v181 = nil;
                end;

                if not v181 then
                    if u172 then
                        v181 = u172:FindFirstChild("UpperTorso");
                    else
                        v181 = u172;
                    end;

                    if not (v181 and v181:IsA("BasePart")) then
                        v181 = nil;
                    end;

                    if not v181 then
                        if u172 then
                            v181 = u172:FindFirstChild("Chest");
                        else
                            v181 = u172;
                        end;

                        if not (v181 and v181:IsA("BasePart")) then
                            v181 = nil;
                        end;

                        if not v181 then
                            if u172 then
                                v181 = u172:FindFirstChild("HumanoidRootPart");
                            else
                                v181 = u172;
                            end;
                        end;
                    end;
                end;

                v180 = v181 and v181.Position or nil;
            end;
        end;

        local v182 = v180 or v175.Position;
        local v183 = {};

        for _, v in ipairs({ "EyeHL", "EyeHR" }) do
            local v184 = u172:FindFirstChild(v, true);

            if v184 and v184:IsA("BasePart") then
                table.insert(v183, v184.Position);
            end;
        end;

        if #v183 > 0 then
            v182 = v183[1]:Lerp(v183[#v183], 0.5);
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v182;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, 3);
        Attachment.WorldCFrame = CFrame.lookAt(v182, v177);
        mist(Attachment, {
            Count = 16,
            From = 0.5,
            To = 1.4,
            Life = 0.7,
            Spread = 3,
            Accel = Vector3.new(0, 0, 0),
            Drag = 0,
            Light = 0.5,
            Alpha = 0.4,
            Speed = (v177 - v182).Magnitude / 0.7,
            Direction = Enum.NormalId.Front,
            Colour = Color3_fromRGB_ret3
        });
    end;

    GameSpeed.Delay(0.7, function() -- Line: 589
        -- upvalues: u173 (copy), mist (ref), Color3_fromRGB_ret3 (ref), stalk (ref), u172 (copy), Color3_fromRGB_ret2 (ref)
        local v185 = u173;

        if v185 then
            v185 = v185:FindFirstChild("Head");
        end;

        if not (v185 and v185:IsA("BasePart")) then
            v185 = nil;
        end;

        if v185 then
            local Position = v185.Position;
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Position;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, 3);
            mist(Attachment, {
                Count = 8,
                From = 0.5,
                To = 1.8,
                Life = 0.8,
                Speed = 1.5,
                Light = 0.5,
                Alpha = 0.4,
                Colour = Color3_fromRGB_ret3
            });
        end;

        stalk(u172, u173, Color3_fromRGB_ret2, 0.8);
    end);
end;

function SkillHooks.StarvedMaul(p186, u187, p188, p189) -- Line: 598
    -- upvalues: eyeFlare (copy), GameSpeed (copy), breath (copy), stalk (copy), Color3_fromRGB_ret2 (copy)
    eyeFlare(u187, 2.5, 1.4);
    local v190;

    if u187 then
        v190 = u187:FindFirstChild("HumanoidRootPart");
    else
        v190 = u187;
    end;

    p186:PlaySoundOnBeat("StarvedSnarl", v190, 0.45);

    for _, v in ipairs({ 0, 0.35, 0.7 }) do
        GameSpeed.Delay(v, function() -- Line: 602
            -- upvalues: breath (ref), u187 (copy)
            breath(u187, 6, 3);
        end);
    end;

    stalk(u187, p188, Color3_fromRGB_ret2, 0.9);
end;

function SkillHooks.StarvedDevour(p191, p192, p193, p194) -- Line: 609
    -- upvalues: eyeFlare (copy), mist (copy), stalk (copy), Color3_fromRGB_ret (copy)
    eyeFlare(p192, 3.5, 1.8);
    local v195;

    if p192 then
        v195 = p192:FindFirstChild("HumanoidRootPart");
    else
        v195 = p192;
    end;

    p191:PlaySoundOnBeat("StarvedGrowl", v195, 0.5);
    local v196;

    if p192 then
        v196 = p192:FindFirstChild("Head");
    else
        v196 = p192;
    end;

    if not (v196 and v196:IsA("BasePart")) then
        v196 = nil;
    end;

    local v197;

    if p192 then
        v197 = p192:FindFirstChild("Jaw");
    else
        v197 = p192;
    end;

    if not (v197 and v197:IsA("BasePart")) then
        v197 = nil;
    end;

    local v198;

    if v196 and v197 then
        v198 = v196.Position:Lerp(v197.Position, 0.6);
    else
        v198 = v196 and v196.Position;

        if not v198 then
            local v199;

            if p192 then
                v199 = p192:FindFirstChild("Torso");
            else
                v199 = p192;
            end;

            if not (v199 and v199:IsA("BasePart")) then
                v199 = nil;
            end;

            if not v199 then
                if p192 then
                    v199 = p192:FindFirstChild("UpperTorso");
                else
                    v199 = p192;
                end;

                if not (v199 and v199:IsA("BasePart")) then
                    v199 = nil;
                end;

                if not v199 then
                    if p192 then
                        v199 = p192:FindFirstChild("Chest");
                    else
                        v199 = p192;
                    end;

                    if not (v199 and v199:IsA("BasePart")) then
                        v199 = nil;
                    end;

                    if not v199 then
                        if p192 then
                            v199 = p192:FindFirstChild("HumanoidRootPart");
                        else
                            v199 = p192;
                        end;
                    end;
                end;
            end;

            v198 = v199 and v199.Position or nil;
        end;
    end;

    local v200;

    if p192 then
        v200 = p192:FindFirstChild("Head");
    else
        v200 = p192;
    end;

    if not (v200 and v200:IsA("BasePart")) then
        v200 = nil;
    end;

    if v198 and v200 then
        mist(v200, {
            Rate = 26,
            For = 1.4,
            From = 0.6,
            To = 2.8,
            Life = 1.1,
            Speed = 1,
            Accel = Vector3.new(0, -2.5, 0),
            Drag = 1,
            Alpha = 0.35,
            Locked = false
        });
    end;

    stalk(p192, p193, Color3_fromRGB_ret, 1.2);
end;

function SkillHooks.StarvedMaulGrab(u201, u202, u203, p204) -- Line: 620
    -- upvalues: u1 (copy), GameSpeed (copy), clawTrail (copy), rake (copy), mouthBlast (copy), mapParams (copy), ring (copy)
    local v205;

    if u203 then
        v205 = u203:FindFirstChild("HumanoidRootPart");
    else
        v205 = u203;
    end;

    local u206 = p204 == "GrabMiss";

    for i, v in ipairs(u1) do
        if i <= 2 then
            GameSpeed.Delay(v - 0.22, function() -- Line: 625
                -- upvalues: clawTrail (ref), u202 (copy), i (copy)
                clawTrail(u202, i == 1 and "R" or "L", 0.25);
            end);
            GameSpeed.Delay(v, function() -- Line: 628
                -- upvalues: rake (ref), u201 (copy), u202 (copy), u203 (copy), i (copy), u206 (copy)
                rake(u201, u202, u203, i == 2, i == 2 and 168 or -12, u206);
            end);
            u201:PlaySoundOnBeat("StarvedRake", v205, v);
        elseif i == 3 then
            GameSpeed.Delay(v, function() -- Line: 633
                -- upvalues: mouthBlast (ref), u202 (copy), u201 (copy), u206 (copy), u203 (copy)
                mouthBlast(u202, 12, 6);

                if u201.StarvedHit and not u206 then
                    u201:StarvedHit(u203, "Bite");
                end;
            end);
            u201:PlaySoundOnBeat("StarvedBite", v205, v);
            local v207;

            if u202 then
                v207 = u202:FindFirstChild("HumanoidRootPart");
            else
                v207 = u202;
            end;

            u201:PlaySoundOnBeat("StarvedSnarl", v207, v + 0.12 + 0.41);
        else
            GameSpeed.Delay(v, function() -- Line: 642
                -- upvalues: u203 (copy), mapParams (ref), ring (ref), u201 (copy), u206 (copy)
                local v208 = u203;

                if v208 then
                    v208 = v208:FindFirstChild("HumanoidRootPart");
                end;

                local v209;

                if v208 then
                    local Position = v208.Position;
                    local v210 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));
                    v209 = v210 and v210.Position or Vector3.new(Position.X, Position.Y - 3, Position.Z) or nil;
                else
                    v209 = nil;
                end;

                if v209 then
                    ring(v209, 4, 30);
                end;

                if u201.StarvedHit and not u206 then
                    u201:StarvedHit(u203, "Slam");
                end;

                u201:CameraShake(0.35, 0.35);
            end);
            u201:PlaySoundOnBeat("StarvedBriarSlam", v205, v);
        end;
    end;
end;

function SkillHooks.StarvedDevourBite(u211, u212, u213, p214) -- Line: 657
    -- upvalues: mist (copy), mapParams (copy), Color3_fromRGB_ret2 (copy), mouthBlast (copy), GameSpeed (copy), SkillHooks (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret (copy), eyeFlare (copy)
    local u215;

    if u213 then
        u215 = u213:FindFirstChild("HumanoidRootPart");
    else
        u215 = u213;
    end;

    if p214 == "Spit" then
        local v216;

        if u213 then
            v216 = u213:FindFirstChild("Torso");
        else
            v216 = u213;
        end;

        if not (v216 and v216:IsA("BasePart")) then
            v216 = nil;
        end;

        if v216 then
            u213 = v216;
        else
            local v217;

            if u213 then
                v217 = u213:FindFirstChild("UpperTorso");
            else
                v217 = u213;
            end;

            if not (v217 and v217:IsA("BasePart")) then
                v217 = nil;
            end;

            if v217 then
                u213 = v217;
            else
                local v218;

                if u213 then
                    v218 = u213:FindFirstChild("Chest");
                else
                    v218 = u213;
                end;

                if not (v218 and v218:IsA("BasePart")) then
                    v218 = nil;
                end;

                if v218 then
                    u213 = v218;
                elseif u213 then
                    u213 = u213:FindFirstChild("HumanoidRootPart");
                end;
            end;
        end;

        local v219 = u213 and u213.Position or nil;

        if v219 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v219;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, 3);
            mist(Attachment, {
                Count = 26,
                From = 1,
                To = 4.5,
                Life = 1,
                Speed = 7,
                Drag = 3,
                Alpha = 0.3
            });
            local v220 = workspace:Raycast(v219 + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));
            local v221 = (v220 and v220.Position or Vector3.new(v219.X, v219.Y - 3, v219.Z)) + Vector3.new(0, 0.4, 0);
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = v221;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, 3);
            mist(Attachment2, {
                Count = 12,
                From = 1.5,
                To = 4,
                Life = 1,
                Speed = 3,
                Spread = 80,
                Light = 0,
                Influence = 1,
                Alpha = 0.35,
                Colour = Color3_fromRGB_ret2
            });
        end;

        u211:CameraShake(0.3, 0.3);

        return;
    end;

    if p214 == "Retch" then
        mouthBlast(u212, 26, 9);
        local v222;

        if u212 then
            v222 = u212:FindFirstChild("HumanoidRootPart");
        else
            v222 = u212;
        end;

        u211:PlaySoundOnBeat("StarvedSnarl", v222, 0);
        u211:CameraShake(0.25, 0.3);
        local v223;

        if u212 then
            v223 = u212:FindFirstChild("Head");
        else
            v223 = u212;
        end;

        if not (v223 and v223:IsA("BasePart")) then
            v223 = nil;
        end;

        local v224;

        if u212 then
            v224 = u212:FindFirstChild("Jaw");
        else
            v224 = u212;
        end;

        if not (v224 and v224:IsA("BasePart")) then
            v224 = nil;
        end;

        local u225;

        if v223 and v224 then
            u225 = v223.Position:Lerp(v224.Position, 0.6);
        else
            u225 = v223 and v223.Position;

            if not u225 then
                local v226;

                if u212 then
                    v226 = u212:FindFirstChild("Torso");
                else
                    v226 = u212;
                end;

                if not (v226 and v226:IsA("BasePart")) then
                    v226 = nil;
                end;

                if not v226 then
                    if u212 then
                        v226 = u212:FindFirstChild("UpperTorso");
                    else
                        v226 = u212;
                    end;

                    if not (v226 and v226:IsA("BasePart")) then
                        v226 = nil;
                    end;

                    if not v226 then
                        if u212 then
                            v226 = u212:FindFirstChild("Chest");
                        else
                            v226 = u212;
                        end;

                        if not (v226 and v226:IsA("BasePart")) then
                            v226 = nil;
                        end;

                        if not v226 then
                            if u212 then
                                v226 = u212:FindFirstChild("HumanoidRootPart");
                            else
                                v226 = u212;
                            end;
                        end;
                    end;
                end;

                u225 = v226 and v226.Position or nil;
            end;
        end;

        if not (u215 and u225) then
            return;
        end;

        local CFrame2 = u215.CFrame;
        local u227 = mist(u215, {
            Rate = 40,
            For = 0.6,
            From = 0.8,
            To = 2.2,
            Life = 0.6,
            Speed = 0.5,
            Accel = Vector3.new(0, 0, 0),
            Drag = 2,
            Alpha = 0.35
        });
        local os_clock_ret = os.clock();
        local u228 = GameSpeed.Time(0.6);
        local u229 = nil;
        u229 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 681
            -- upvalues: u215 (copy), u229 (ref), os_clock_ret (copy), u228 (copy), u225 (copy), CFrame2 (copy), u227 (copy), SkillHooks (ref), u211 (copy), u212 (copy), u213 (copy)
            if not u215.Parent then
                u229:Disconnect();

                return;
            end;

            local v230 = (os.clock() - os_clock_ret) / u228;
            local math_min_ret = math.min(v230, 1);
            local v231 = u225:Lerp(CFrame2.Position, math_min_ret) + Vector3.new(0, math_min_ret * 14 * (1 - math_min_ret), 0);
            u215.CFrame = CFrame.new(v231) * CFrame2.Rotation * CFrame.Angles(-6.283185307179586 * math_min_ret, 0, 0);

            if math_min_ret >= 1 then
                u229:Disconnect();
                u215.CFrame = CFrame2;

                if u227 then
                    u227.Enabled = false;
                end;

                SkillHooks.StarvedDevourBite(u211, u212, u213, "Spit");
                u211:PlaySoundOnBeat("StarvedBriarSlam", u215, 0);
            end;
        end);

        return;
    end;

    if p214 == "Lost" then
        local v232;

        if u213 then
            v232 = u213:FindFirstChild("Torso");
        else
            v232 = u213;
        end;

        if not (v232 and v232:IsA("BasePart")) then
            v232 = nil;
        end;

        if v232 then
            u213 = v232;
        else
            local v233;

            if u213 then
                v233 = u213:FindFirstChild("UpperTorso");
            else
                v233 = u213;
            end;

            if not (v233 and v233:IsA("BasePart")) then
                v233 = nil;
            end;

            if v233 then
                u213 = v233;
            else
                local v234;

                if u213 then
                    v234 = u213:FindFirstChild("Chest");
                else
                    v234 = u213;
                end;

                if not (v234 and v234:IsA("BasePart")) then
                    v234 = nil;
                end;

                if v234 then
                    u213 = v234;
                elseif u213 then
                    u213 = u213:FindFirstChild("HumanoidRootPart");
                end;
            end;
        end;

        local v235 = u213 and u213.Position or nil;

        if v235 then
            local v236 = CFrame.new(v235) * CFrame.Angles(0, 0, 1.5707963267948966);
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Transparency = 1;
            Part.Size = Vector3.new(5, 5, 5);
            Part.CFrame = v236;
            Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            game.Debris:AddItem(Part, 4);
            mist(Part, {
                Count = 30,
                From = 1.5,
                To = 4,
                Life = 1.2,
                Speed = 1.5,
                Accel = Vector3.new(0, 1, 0),
                Alpha = 0.25,
                Shape = Enum.ParticleEmitterShape.Cylinder,
                Style = Enum.ParticleEmitterShapeStyle.Surface
            });
        end;

        u211:PlaySoundOnBeat("StarvedVanish", u215, 0.45);

        return;
    end;

    GameSpeed.Delay(0.27, function() -- Line: 710
        -- upvalues: u213 (copy), mist (ref), u212 (copy), mapParams (ref), Color3_fromRGB_ret8 (ref)
        local v237 = u213;
        local v238;

        if v237 then
            v238 = v237:FindFirstChild("Torso");
        else
            v238 = v237;
        end;

        if not (v238 and v238:IsA("BasePart")) then
            v238 = nil;
        end;

        if v238 then
            v237 = v238;
        else
            local v239;

            if v237 then
                v239 = v237:FindFirstChild("UpperTorso");
            else
                v239 = v237;
            end;

            if not (v239 and v239:IsA("BasePart")) then
                v239 = nil;
            end;

            if v239 then
                v237 = v239;
            else
                local v240;

                if v237 then
                    v240 = v237:FindFirstChild("Chest");
                else
                    v240 = v237;
                end;

                if not (v240 and v240:IsA("BasePart")) then
                    v240 = nil;
                end;

                if v240 then
                    v237 = v240;
                elseif v237 then
                    v237 = v237:FindFirstChild("HumanoidRootPart");
                end;
            end;
        end;

        local v241 = v237 and v237.Position or nil;

        if v241 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v241;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, 3);
            mist(Attachment, {
                Count = 16,
                From = 0.8,
                To = 3,
                Life = 0.7,
                Speed = 5,
                Alpha = 0.3
            });
        end;

        for _, v in ipairs({ "L", "R" }) do
            local v242 = u212;
            local v243 = "Hand" .. v;

            if v242 then
                v242 = v242:FindFirstChild(v243);
            end;

            if not (v242 and v242:IsA("BasePart")) then
                v242 = nil;
            end;

            if v242 then
                local Position = v242.Position;
                local v244 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));
                local v245 = (v244 and v244.Position or Vector3.new(Position.X, Position.Y - 3, Position.Z)) + Vector3.new(0, 0.3, 0);
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v245;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, 3);
                mist(Attachment, {
                    Count = 8,
                    From = 1,
                    To = 3,
                    Life = 0.8,
                    Speed = 3,
                    Spread = 70,
                    Light = 0,
                    Influence = 1,
                    Alpha = 0.35,
                    Colour = Color3_fromRGB_ret8
                });
            end;
        end;
    end);
    GameSpeed.Delay(1.17, function() -- Line: 722
        -- upvalues: mouthBlast (ref), u212 (copy), u211 (copy), u213 (copy)
        mouthBlast(u212, 10, 5);

        if u211.StarvedHit then
            u211:StarvedHit(u213, "Bite");
        end;
    end);
    u211:PlaySoundOnBeat("StarvedBite", u215, 1.17);
    local v246;

    if u212 then
        v246 = u212:FindFirstChild("HumanoidRootPart");
    else
        v246 = u212;
    end;

    u211:PlaySoundOnBeat("StarvedSnarl", v246, 1.67);
    local v247;

    if u212 then
        v247 = u212:FindFirstChild("HumanoidRootPart");
    else
        v247 = u212;
    end;

    u211:PlaySoundOnBeat("StarvedToss", v247, 1.73);
    GameSpeed.Delay(1.63, function() -- Line: 731
        -- upvalues: u213 (copy), u215 (copy), mist (ref)
        local v248 = u213;

        if v248 then
            v248 = v248:FindFirstChild("Torso");
        end;

        if not (v248 and v248:IsA("BasePart")) then
            v248 = nil;
        end;

        local v249 = v248 or u215;

        if v249 then
            mist(v249, {
                Rate = 40,
                For = 0.45,
                From = 0.6,
                To = 2.4,
                Life = 0.7,
                Speed = 1,
                Accel = Vector3.new(0, 0, 0),
                Drag = 3,
                Alpha = 0.3
            });
        end;
    end);
    GameSpeed.Delay(2.2, function() -- Line: 737
        -- upvalues: mouthBlast (ref), u212 (copy), u211 (copy), u213 (copy)
        mouthBlast(u212, 30, 10);

        if u211.StarvedHit then
            u211:StarvedHit(u213, "Devour");
        end;

        u211:CameraShake(0.5, 0.5);
    end);
    u211:PlaySoundOnBeat("StarvedSnap", u215, 2.2);
    local v250;

    if u212 then
        v250 = u212:FindFirstChild("HumanoidRootPart");
    else
        v250 = u212;
    end;

    u211:PlaySoundOnBeat("StarvedGulp", v250, 2.33);
    GameSpeed.Delay(2.33, function() -- Line: 746
        -- upvalues: GameSpeed (ref), u212 (copy), mist (ref), Color3_fromRGB_ret (ref), eyeFlare (ref)
        for i, v in ipairs({ "Neck", "Chest" }) do
            GameSpeed.Delay((i - 1) * 0.25, function() -- Line: 748
                -- upvalues: u212 (ref), v (copy), mist (ref), Color3_fromRGB_ret (ref)
                local v251 = u212;
                local v252 = v;

                if v251 then
                    v251 = v251:FindFirstChild(v252);
                end;

                if not (v251 and v251:IsA("BasePart")) then
                    v251 = nil;
                end;

                if v251 then
                    mist(v251, {
                        Rate = 30,
                        For = 0.4,
                        From = 0.8,
                        To = 3,
                        Life = 0.9,
                        Speed = 1.5,
                        Light = 0.4,
                        Alpha = 0.3,
                        Colour = Color3_fromRGB_ret
                    });
                end;
            end);
        end;

        eyeFlare(u212, 3.5, 0.6);
    end);
end;

function SkillHooks.StarvedBriarWall(u253, u254, u255, p256) -- Line: 759
    -- upvalues: handModel (copy), GameSpeed (copy), mapParams (copy), fogWall (copy), hands (copy), mist (copy), Color3_fromRGB_ret6 (copy), ring (copy)
    if p256 == "Thorns" then
        local v257;

        if u255 then
            v257 = u255:FindFirstChild("HumanoidRootPart");
        else
            v257 = u255;
        end;

        handModel(u254);
        u253:PlaySoundOnBeat("StarvedVanish", v257, 0.68);
        GameSpeed.Delay(0.68, function() -- Line: 764
            -- upvalues: u255 (copy), mapParams (ref), fogWall (ref), hands (ref), u254 (copy)
            local v258 = u255;

            if v258 then
                v258 = v258:FindFirstChild("HumanoidRootPart");
            end;

            local v259;

            if v258 then
                local Position = v258.Position;
                local v260 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));
                v259 = v260 and v260.Position or Vector3.new(Position.X, Position.Y - 3, Position.Z) or nil;
            else
                v259 = nil;
            end;

            if not v259 then
                return;
            end;

            fogWall(v259);
            hands(u254, v259, 3);
        end);

        return;
    end;

    local v261;

    if u254 then
        v261 = u254:FindFirstChild("HumanoidRootPart");
    else
        v261 = u254;
    end;

    u253:PlaySoundOnBeat("StarvedBriarSlam", v261, 0.6);
    GameSpeed.Delay(0.6, function() -- Line: 775
        -- upvalues: u254 (copy), mapParams (ref), mist (ref), Color3_fromRGB_ret6 (ref), ring (ref), u253 (copy)
        local v262 = {};

        for _, v in ipairs({ "L", "R" }) do
            local v263 = u254;
            local v264 = "Hand" .. v;

            if v263 then
                v263 = v263:FindFirstChild(v264);
            end;

            if not (v263 and v263:IsA("BasePart")) then
                v263 = nil;
            end;

            if v263 then
                local Position = v263.Position;
                local v265 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));
                local v266 = v265 and v265.Position or Vector3.new(Position.X, Position.Y - 3, Position.Z);
                table.insert(v262, v266);
            end;
        end;

        for _, v in ipairs(v262) do
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v + Vector3.new(0, 0.6, 0);
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, 4);
            mist(Attachment, {
                Count = 18,
                From = 1,
                To = 4,
                Life = 0.9,
                Speed = 9,
                Spread = 80,
                Drag = 4,
                Accel = Vector3.new(0, 1, 0),
                Alpha = 0.3,
                Colour = Color3_fromRGB_ret6
            });
        end;

        if #v262 > 0 then
            ring(v262[1]:Lerp(v262[#v262], 0.5), 5, 44, Color3_fromRGB_ret6);
        end;

        u253:CameraShake(0.55, 0.45);
    end);
end;

function SkillHooks.StarvedRegrowth(p267, p268, p269, p270) -- Line: 794
    -- upvalues: mist (copy), Color3_fromRGB_ret5 (copy), TweenService (copy), GameSpeed (copy)
    local v271;

    if p268 then
        v271 = p268:FindFirstChild("Chest");
    else
        v271 = p268;
    end;

    if not (v271 and v271:IsA("BasePart")) then
        v271 = nil;
    end;

    if not v271 then
        if p268 then
            v271 = p268:FindFirstChild("HumanoidRootPart");
        else
            v271 = p268;
        end;
    end;

    if not v271 then
        return;
    end;

    if p268 then
        p268 = p268:FindFirstChild("HumanoidRootPart");
    end;

    p267:PlaySoundOnBeat("StarvedRegrowth", p268, 0);
    local CFrame2 = v271.CFrame;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(7, 7, 7);
    Part.CFrame = CFrame2;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(Part, 4);
    mist(Part, {
        Rate = 34,
        For = 0.9,
        From = 1.2,
        To = 0.3,
        Life = 0.7,
        Speed = 5,
        Accel = Vector3.new(0, 0, 0),
        Drag = 0,
        Light = 0.4,
        Alpha = 0.3,
        Shape = Enum.ParticleEmitterShape.Sphere,
        Style = Enum.ParticleEmitterShapeStyle.Surface,
        InOut = Enum.ParticleEmitterShapeInOut.Inward,
        Colour = Color3_fromRGB_ret5
    });
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret5;
    PointLight.Range = 10;
    PointLight.Brightness = 0;
    PointLight.Parent = v271;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {
        Brightness = 2.5
    }):Play();
    game.Debris:AddItem(PointLight, GameSpeed.Time(1.1) + 0.2);
end;

function SkillHooks.StarvedMistRise(p272, p273, p274, p275) -- Line: 811
    -- upvalues: mapParams (copy), mist (copy)
    local v276;

    if p273 then
        v276 = p273:FindFirstChild("HumanoidRootPart");
    else
        v276 = p273;
    end;

    local v277;

    if v276 then
        local Position = v276.Position;
        local v278 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));
        v277 = v278 and v278.Position or Vector3.new(Position.X, Position.Y - 3, Position.Z) or nil;
    else
        v277 = nil;
    end;

    if not v277 then
        return;
    end;

    if p275 == "Rise" then
        if p273 then
            p273 = p273:FindFirstChild("HumanoidRootPart");
        end;

        p272:PlaySoundOnBeat("StarvedMistRise", p273, 0);
    end;

    local v279 = CFrame.new(v277 + Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.4, 5, 5);
    Part.CFrame = v279;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(Part, 5);
    mist(Part, {
        Rate = 24,
        For = 1.1,
        From = 1.5,
        To = 4.5,
        Life = 1.6,
        Speed = 1.2,
        Spread = 12,
        Accel = Vector3.new(0, 1.6, 0),
        Drag = 0.6,
        Alpha = 0.4,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        Style = Enum.ParticleEmitterShapeStyle.Volume,
        Direction = Enum.NormalId.Top
    });
end;

function SkillHooks.StarvedShroud(p280, p281, p282, p283) -- Line: 823
    -- upvalues: mist (copy)
    local v284;

    if p281 then
        v284 = p281:FindFirstChild("Torso");
    else
        v284 = p281;
    end;

    if not (v284 and v284:IsA("BasePart")) then
        v284 = nil;
    end;

    if not v284 then
        if p281 then
            v284 = p281:FindFirstChild("UpperTorso");
        else
            v284 = p281;
        end;

        if not (v284 and v284:IsA("BasePart")) then
            v284 = nil;
        end;

        if not v284 then
            if p281 then
                v284 = p281:FindFirstChild("Chest");
            else
                v284 = p281;
            end;

            if not (v284 and v284:IsA("BasePart")) then
                v284 = nil;
            end;

            if not v284 then
                if p281 then
                    v284 = p281:FindFirstChild("HumanoidRootPart");
                else
                    v284 = p281;
                end;
            end;
        end;
    end;

    local v285 = v284 and v284.Position or nil;

    if not v285 then
        return;
    end;

    if p281 then
        p281 = p281:FindFirstChild("HumanoidRootPart");
    end;

    p280:PlaySoundOnBeat("StarvedVanish", p281, 0.45);
    local v286 = CFrame.new(v285) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(6, 4, 4);
    Part.CFrame = v286;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(Part, 5);
    mist(Part, {
        Count = 30,
        Rate = 18,
        For = 1.2,
        From = 1.5,
        To = 4,
        Life = 1.4,
        Speed = 0.8,
        Accel = Vector3.new(0, 0.6, 0),
        Drag = 1,
        Light = 0.35,
        Alpha = 0.3,
        Shape = Enum.ParticleEmitterShape.Cylinder,
        Style = Enum.ParticleEmitterShapeStyle.Volume
    });
end;

local u287 = setmetatable({}, {
    __mode = "k"
});

local function masterTrack(p288, p289) -- Line: 835
    -- upvalues: u2 (copy), u287 (copy)
    local v290;

    if p288 then
        v290 = p288:FindFirstChildOfClass("Humanoid");
    else
        v290 = p288;
    end;

    if v290 then
        v290 = v290:FindFirstChildOfClass("Animator");
    end;

    local v291 = p288 and u2[p289] and p288:GetAttribute(u2[p289]);

    if not (v290 and v291) then
        return nil;
    end;

    u287[p288] = u287[p288] or {};
    local v292 = u287[p288][p289];

    if not v292 then
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. tostring(v291);
        v292 = v290:LoadAnimation(Animation);
        v292.Priority = Enum.AnimationPriority.Action;
        v292.Looped = false;
        u287[p288][p289] = v292;
    end;

    return v292;
end;

local function masterHand(p293) -- Line: 855
    local v294;

    if p293 then
        v294 = p293:FindFirstChild("Right Arm");
    else
        v294 = p293;
    end;

    if not (v294 and v294:IsA("BasePart")) then
        v294 = nil;
    end;

    local v295 = v294 and (v294.CFrame * CFrame.new(0, -1.1, 0)).Position;

    if not v295 then
        local v296;

        if p293 then
            v296 = p293:FindFirstChild("Torso");
        else
            v296 = p293;
        end;

        if not (v296 and v296:IsA("BasePart")) then
            v296 = nil;
        end;

        if v296 then
            p293 = v296;
        else
            local v297;

            if p293 then
                v297 = p293:FindFirstChild("UpperTorso");
            else
                v297 = p293;
            end;

            if not (v297 and v297:IsA("BasePart")) then
                v297 = nil;
            end;

            if v297 then
                p293 = v297;
            else
                local v298;

                if p293 then
                    v298 = p293:FindFirstChild("Chest");
                else
                    v298 = p293;
                end;

                if not (v298 and v298:IsA("BasePart")) then
                    v298 = nil;
                end;

                if v298 then
                    p293 = v298;
                elseif p293 then
                    p293 = p293:FindFirstChild("HumanoidRootPart");
                end;
            end;
        end;

        v295 = p293 and p293.Position or nil;
    end;

    return v295;
end;

local function masterGlow(p299, p300, p301) -- Line: 860
    -- upvalues: Color3_fromRGB_ret10 (copy), TweenService (copy), GameSpeed (copy)
    if p299 then
        p299 = p299:FindFirstChild("Right Arm");
    end;

    if not (p299 and p299:IsA("BasePart")) then
        p299 = nil;
    end;

    if not p299 then
        return;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret10;
    PointLight.Range = 10;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = p299;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = p300
    }):Play();
    GameSpeed.Delay(p301, function() -- Line: 872
        -- upvalues: PointLight (copy), TweenService (ref), GameSpeed (ref)
        if PointLight.Parent then
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Brightness = 0
            }):Play();
        end;
    end);
    game.Debris:AddItem(PointLight, GameSpeed.Time(p301 + 0.6) + 0.2);
end;

local function masterGesture(p302, p303) -- Line: 880
    -- upvalues: masterTrack (copy), GameSpeed (copy)
    local v304 = masterTrack(p302, p303);

    if v304 then
        v304:Play(0.15, 1, GameSpeed.Rate(1));
    end;
end;

function SkillHooks.StarvedPreload(p305, p306, p307, p308) -- Line: 887
    -- upvalues: u4 (copy)
    local AnimationData = require(game.ReplicatedStorage.Data.AnimationData);
    local u309 = {};

    for _, v in ipairs(u4) do
        local v310 = AnimationData[v] or v;
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. tostring(v310);
        table.insert(u309, Animation);
    end;

    task.spawn(function() -- Line: 896
        -- upvalues: u309 (copy)
        game:GetService("ContentProvider"):PreloadAsync(u309);
    end);
end;

function SkillHooks.OldMasterReady(p311, p312, p313, p314) -- Line: 901
    -- upvalues: u2 (copy), masterTrack (copy)
    local u315 = {};

    for i in pairs(u2) do
        local v316 = masterTrack(p312, i);

        if v316 and v316.Animation then
            table.insert(u315, v316.Animation);
        end;
    end;

    if #u315 > 0 then
        task.spawn(function() -- Line: 910
            -- upvalues: u315 (copy)
            game:GetService("ContentProvider"):PreloadAsync(u315);
        end);
    end;
end;

function SkillHooks.OldMasterGive(u317, u318, p319, p320) -- Line: 916
    -- upvalues: masterTrack (copy), GameSpeed (copy), masterGlow (copy), mist (copy), Color3_fromRGB_ret10 (copy)
    local v321 = masterTrack(u318, "Give");

    if v321 then
        v321:Play(0.15, 1, GameSpeed.Rate(1));
    end;

    GameSpeed.Delay(0.7, function() -- Line: 918
        -- upvalues: masterGlow (ref), u318 (copy), mist (ref), Color3_fromRGB_ret10 (ref), u317 (copy)
        masterGlow(u318, 2.5, 0.9);
        local v322 = u318;
        local v323;

        if v322 then
            v323 = v322:FindFirstChild("Right Arm");
        else
            v323 = v322;
        end;

        if not (v323 and v323:IsA("BasePart")) then
            v323 = nil;
        end;

        local v324 = v323 and (v323.CFrame * CFrame.new(0, -1.1, 0)).Position;

        if not v324 then
            local v325;

            if v322 then
                v325 = v322:FindFirstChild("Torso");
            else
                v325 = v322;
            end;

            if not (v325 and v325:IsA("BasePart")) then
                v325 = nil;
            end;

            if v325 then
                v322 = v325;
            else
                local v326;

                if v322 then
                    v326 = v322:FindFirstChild("UpperTorso");
                else
                    v326 = v322;
                end;

                if not (v326 and v326:IsA("BasePart")) then
                    v326 = nil;
                end;

                if v326 then
                    v322 = v326;
                else
                    local v327;

                    if v322 then
                        v327 = v322:FindFirstChild("Chest");
                    else
                        v327 = v322;
                    end;

                    if not (v327 and v327:IsA("BasePart")) then
                        v327 = nil;
                    end;

                    if v327 then
                        v322 = v327;
                    elseif v322 then
                        v322 = v322:FindFirstChild("HumanoidRootPart");
                    end;
                end;
            end;

            v324 = v322 and v322.Position or nil;
        end;

        if v324 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v324;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, 3);
            mist(Attachment, {
                Count = 10,
                From = 0.5,
                To = 2,
                Life = 0.9,
                Speed = 1.5,
                Light = 0.5,
                Alpha = 0.35,
                Colour = Color3_fromRGB_ret10
            });
        end;

        local v328 = u318;

        if v328 then
            v328 = v328:FindFirstChild("HumanoidRootPart");
        end;

        u317:PlaySoundOnBeat("StarvedMistRise", v328, 0);
    end);
end;

function SkillHooks.OldMasterShroud(p329, u330, p331, p332) -- Line: 928
    -- upvalues: masterTrack (copy), GameSpeed (copy), masterGlow (copy), mist (copy), Color3_fromRGB_ret10 (copy)
    local v333 = masterTrack(u330, "Shroud");

    if v333 then
        v333:Play(0.15, 1, GameSpeed.Rate(1));
    end;

    GameSpeed.Delay(0.4, function() -- Line: 930
        -- upvalues: masterGlow (ref), u330 (copy), mist (ref), Color3_fromRGB_ret10 (ref)
        masterGlow(u330, 4, 0.8);
        local v334 = u330;
        local v335;

        if v334 then
            v335 = v334:FindFirstChild("Right Arm");
        else
            v335 = v334;
        end;

        if not (v335 and v335:IsA("BasePart")) then
            v335 = nil;
        end;

        local v336 = v335 and (v335.CFrame * CFrame.new(0, -1.1, 0)).Position;

        if not v336 then
            local v337;

            if v334 then
                v337 = v334:FindFirstChild("Torso");
            else
                v337 = v334;
            end;

            if not (v337 and v337:IsA("BasePart")) then
                v337 = nil;
            end;

            if v337 then
                v334 = v337;
            else
                local v338;

                if v334 then
                    v338 = v334:FindFirstChild("UpperTorso");
                else
                    v338 = v334;
                end;

                if not (v338 and v338:IsA("BasePart")) then
                    v338 = nil;
                end;

                if v338 then
                    v334 = v338;
                else
                    local v339;

                    if v334 then
                        v339 = v334:FindFirstChild("Chest");
                    else
                        v339 = v334;
                    end;

                    if not (v339 and v339:IsA("BasePart")) then
                        v339 = nil;
                    end;

                    if v339 then
                        v334 = v339;
                    elseif v334 then
                        v334 = v334:FindFirstChild("HumanoidRootPart");
                    end;
                end;
            end;

            v336 = v334 and v334.Position or nil;
        end;

        if v336 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v336;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, 3);
            mist(Attachment, {
                Count = 18,
                From = 0.6,
                To = 2.5,
                Life = 1,
                Speed = 3,
                Light = 0.6,
                Alpha = 0.3,
                Colour = Color3_fromRGB_ret10
            });
        end;
    end);
end;

function SkillHooks.OldMasterSpent(p340, u341, p342, p343) -- Line: 939
    -- upvalues: masterTrack (copy), GameSpeed (copy), mist (copy), Color3_fromRGB_ret10 (copy)
    local v344 = masterTrack(u341, "Spent");

    if v344 then
        v344:Play(0.15, 1, GameSpeed.Rate(1));
    end;

    GameSpeed.Delay(1, function() -- Line: 941
        -- upvalues: u341 (copy), mist (ref), Color3_fromRGB_ret10 (ref)
        local v345 = u341;
        local v346;

        if v345 then
            v346 = v345:FindFirstChild("Right Arm");
        else
            v346 = v345;
        end;

        if not (v346 and v346:IsA("BasePart")) then
            v346 = nil;
        end;

        local v347 = v346 and (v346.CFrame * CFrame.new(0, -1.1, 0)).Position;

        if not v347 then
            local v348;

            if v345 then
                v348 = v345:FindFirstChild("Torso");
            else
                v348 = v345;
            end;

            if not (v348 and v348:IsA("BasePart")) then
                v348 = nil;
            end;

            if v348 then
                v345 = v348;
            else
                local v349;

                if v345 then
                    v349 = v345:FindFirstChild("UpperTorso");
                else
                    v349 = v345;
                end;

                if not (v349 and v349:IsA("BasePart")) then
                    v349 = nil;
                end;

                if v349 then
                    v345 = v349;
                else
                    local v350;

                    if v345 then
                        v350 = v345:FindFirstChild("Chest");
                    else
                        v350 = v345;
                    end;

                    if not (v350 and v350:IsA("BasePart")) then
                        v350 = nil;
                    end;

                    if v350 then
                        v345 = v350;
                    elseif v345 then
                        v345 = v345:FindFirstChild("HumanoidRootPart");
                    end;
                end;
            end;

            v347 = v345 and v345.Position or nil;
        end;

        if v347 then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v347;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, 3);
            mist(Attachment, {
                Count = 6,
                From = 0.4,
                To = 1.6,
                Life = 1.4,
                Speed = 0.6,
                Light = 0.2,
                Alpha = 0.5,
                Accel = Vector3.new(0, 0.5, 0),
                Colour = Color3_fromRGB_ret10
            });
        end;
    end);
end;

function SkillHooks.OldMasterStream(u351, u352, u353, u354) -- Line: 949
    -- upvalues: u3 (copy), GameSpeed (copy), mist (copy), Color3_fromRGB_ret10 (copy), SkillHooks (copy)
    GameSpeed.Delay(u3[u354] or 0.5, function() -- Line: 951
        -- upvalues: u352 (copy), u353 (copy), u354 (copy), mist (ref), Color3_fromRGB_ret10 (ref), GameSpeed (ref), SkillHooks (ref), u351 (copy)
        local v355 = u352;
        local v356;

        if v355 then
            v356 = v355:FindFirstChild("Right Arm");
        else
            v356 = v355;
        end;

        if not (v356 and v356:IsA("BasePart")) then
            v356 = nil;
        end;

        local v357 = v356 and (v356.CFrame * CFrame.new(0, -1.1, 0)).Position;

        if not v357 then
            local v358;

            if v355 then
                v358 = v355:FindFirstChild("Torso");
            else
                v358 = v355;
            end;

            if not (v358 and v358:IsA("BasePart")) then
                v358 = nil;
            end;

            if v358 then
                v355 = v358;
            else
                local v359;

                if v355 then
                    v359 = v355:FindFirstChild("UpperTorso");
                else
                    v359 = v355;
                end;

                if not (v359 and v359:IsA("BasePart")) then
                    v359 = nil;
                end;

                if v359 then
                    v355 = v359;
                else
                    local v360;

                    if v355 then
                        v360 = v355:FindFirstChild("Chest");
                    else
                        v360 = v355;
                    end;

                    if not (v360 and v360:IsA("BasePart")) then
                        v360 = nil;
                    end;

                    if v360 then
                        v355 = v360;
                    elseif v355 then
                        v355 = v355:FindFirstChild("HumanoidRootPart");
                    end;
                end;
            end;

            v357 = v355 and v355.Position or nil;
        end;

        local v361 = u353;
        local v362;

        if v361 then
            v362 = v361:FindFirstChild("Torso");
        else
            v362 = v361;
        end;

        if not (v362 and v362:IsA("BasePart")) then
            v362 = nil;
        end;

        if v362 then
            v361 = v362;
        else
            local v363;

            if v361 then
                v363 = v361:FindFirstChild("UpperTorso");
            else
                v363 = v361;
            end;

            if not (v363 and v363:IsA("BasePart")) then
                v363 = nil;
            end;

            if v363 then
                v361 = v363;
            else
                local v364;

                if v361 then
                    v364 = v361:FindFirstChild("Chest");
                else
                    v364 = v361;
                end;

                if not (v364 and v364:IsA("BasePart")) then
                    v364 = nil;
                end;

                if v364 then
                    v361 = v364;
                elseif v361 then
                    v361 = v361:FindFirstChild("HumanoidRootPart");
                end;
            end;
        end;

        local v365 = v361 and v361.Position or nil;

        if not (v357 and v365) then
            return;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v357;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, 3);
        Attachment.WorldCFrame = CFrame.lookAt(v357, v365);
        local u366 = u354 == "Shroud";
        mist(Attachment, {
            Life = 0.55,
            Accel = Vector3.new(0, 0, 0),
            Drag = 0,
            Light = 0.5,
            Alpha = 0.35,
            Count = u366 and 30 or 18,
            From = u366 and 0.8 or 0.5,
            To = u366 and 2.2 or 1.5,
            Speed = (v365 - v357).Magnitude / 0.55,
            Spread = u366 and 5 or 3,
            Direction = Enum.NormalId.Front,
            Colour = Color3_fromRGB_ret10
        });
        GameSpeed.Delay(0.55, function() -- Line: 961
            -- upvalues: u366 (copy), SkillHooks (ref), u351 (ref), u353 (ref)
            if u366 then
                SkillHooks.StarvedShroud(u351, u353, nil, "Wrap");

                return;
            end;

            SkillHooks.StarvedMistRise(u351, u353, nil, "RiseQuiet");
        end);
    end);
end;

function SkillHooks.StarvedFall(u367, u368, p369, p370) -- Line: 971
    -- upvalues: GameSpeed (copy), mist (copy), Color3_fromRGB_ret3 (copy), mapParams (copy), ring (copy)
    GameSpeed.Delay(0.5, function() -- Line: 972
        -- upvalues: u368 (copy), mist (ref), Color3_fromRGB_ret3 (ref)
        for _, v in ipairs({ "EyeHL", "EyeHR" }) do
            local v371 = u368:FindFirstChild(v, true);

            if v371 and v371:IsA("BasePart") then
                local Position = v371.Position;
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, 3);
                mist(Attachment, {
                    Count = 6,
                    From = 0.3,
                    To = 1.4,
                    Life = 0.9,
                    Speed = 0.8,
                    Light = 0.5,
                    Alpha = 0.35,
                    Colour = Color3_fromRGB_ret3
                });
            end;
        end;
    end);
    local v372;

    if u368 then
        v372 = u368:FindFirstChild("HumanoidRootPart");
    else
        v372 = u368;
    end;

    u367:PlaySoundOnBeat("StarvedCollapse", v372, 0.93);
    GameSpeed.Delay(0.93, function() -- Line: 981
        -- upvalues: u368 (copy), mapParams (ref), ring (ref), mist (ref), u367 (copy)
        local v373 = u368;

        if v373 then
            v373 = v373:FindFirstChild("Chest");
        end;

        if not (v373 and v373:IsA("BasePart")) then
            v373 = nil;
        end;

        if not v373 then
            v373 = u368;

            if v373 then
                v373 = v373:FindFirstChild("HumanoidRootPart");
            end;
        end;

        if v373 then
            local Position = v373.Position;
            local v374 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), (mapParams()));
            local v375 = v374 and v374.Position or Vector3.new(Position.X, Position.Y - 3, Position.Z);
            ring(v375, 5, 36);
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v375 + Vector3.new(0, 1, 0);
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, 4);
            mist(Attachment, {
                Count = 20,
                From = 1.5,
                To = 5,
                Life = 1.2,
                Speed = 3,
                Spread = 80,
                Alpha = 0.35
            });
        end;

        u367:CameraShake(0.4, 0.4);
    end);
end;

return v5;
-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    Stormbreak = {
        Ceiling = 144,
        Ignore = { "Roof", "RoofFlora" }
    }
};

function v1.Start() -- Line: 12
    -- upvalues: u2 (copy)
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local SoundService = game:GetService("SoundService");
    local TweenService = game:GetService("TweenService");
    local LocalPlayer = Players.LocalPlayer;
    local UserGameSettings = UserSettings():GetService("UserGameSettings");
    local Color3_fromRGB_ret = Color3.fromRGB(206, 216, 236);
    local u3 = {
        Low = {
            Radius = 1,
            Near = 40,
            Far = 0,
            Veil = 0,
            Splash = false
        },
        Medium = {
            Radius = 3,
            Near = 55,
            Far = 26,
            Veil = 10,
            Splash = true
        },
        High = {
            Radius = 3,
            Near = 72,
            Far = 40,
            Veil = 16,
            Splash = true
        }
    };
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Medium = u3.Medium;
    local Folder = Instance.new("Folder");
    Folder.Name = "MapRain";
    Folder.Parent = workspace;
    local Sound = Instance.new("Sound");
    Sound.Name = "MapRainBed";
    Sound.SoundId = "rbxassetid://9112855479";
    Sound.Looped = true;
    Sound.Volume = 0;
    Sound.SoundGroup = SoundService:FindFirstChild("Effects");
    Sound.Parent = SoundService;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.IgnoreWater = true;

    local function newPart(p4) -- Line: 61
        -- upvalues: Folder (copy)
        local Part = Instance.new("Part");
        Part.Name = p4;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(24, 0.2, 24);
        Part.Parent = Folder;

        return Part;
    end;

    local function rainEmitter(p5) -- Line: 75
        -- upvalues: Color3_fromRGB_ret (copy)
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Name = "Rain";
        ParticleEmitter.Texture = "rbxassetid://135389496531189";
        ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel;
        ParticleEmitter.EmissionDirection = Enum.NormalId.Bottom;
        ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
        ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
        ParticleEmitter.Speed = NumberRange.new(98.69999999999999, 111.30000000000001);
        ParticleEmitter.SpreadAngle = Vector2.new(1.5, 1.5);
        ParticleEmitter.Rotation = NumberRange.new(90);
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.25, 0.4), NumberSequenceKeypoint.new(1, 1.25, 0.4) });
        ParticleEmitter.Squash = NumberSequence.new(2.2);
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.1, 0.5, 0.15),
            NumberSequenceKeypoint.new(0.85, 0.55, 0.15),
            NumberSequenceKeypoint.new(1, 1)
        });
        ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret);
        ParticleEmitter.LightEmission = 0.35;
        ParticleEmitter.LightInfluence = 0.6;
        ParticleEmitter.Brightness = 2.6;
        ParticleEmitter.Lifetime = NumberRange.new(1);
        ParticleEmitter.Rate = 0;
        ParticleEmitter.Enabled = false;
        ParticleEmitter.Parent = p5;

        return ParticleEmitter;
    end;

    local function veilEmitter(p6) -- Line: 105
        -- upvalues: rainEmitter (copy)
        local v7 = rainEmitter(p6);
        v7.Name = "Veil";
        v7.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 4, 1.2), NumberSequenceKeypoint.new(1, 4, 1.2) });
        v7.Squash = NumberSequence.new(2.6);
        v7.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.15, 0.82, 0.06),
            NumberSequenceKeypoint.new(0.85, 0.85, 0.06),
            NumberSequenceKeypoint.new(1, 1)
        });

        return v7;
    end;

    local function splashEmitter(p8) -- Line: 119
        -- upvalues: Color3_fromRGB_ret (copy)
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Name = "Splash";
        ParticleEmitter.Texture = "rbxassetid://135389496531189";
        ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel;
        ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
        ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
        ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
        ParticleEmitter.Speed = NumberRange.new(5, 11);
        ParticleEmitter.SpreadAngle = Vector2.new(42, 42);
        ParticleEmitter.Rotation = NumberRange.new(90);
        ParticleEmitter.Squash = NumberSequence.new(1.2);
        ParticleEmitter.Acceleration = Vector3.new(0, -75, 0);
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 0.08) });
        ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret);
        ParticleEmitter.LightEmission = 0.2;
        ParticleEmitter.LightInfluence = 0.4;
        ParticleEmitter.Brightness = 1.5;
        ParticleEmitter.Lifetime = NumberRange.new(0.1, 0.2);
        ParticleEmitter.Rate = 0;
        ParticleEmitter.Enabled = false;
        ParticleEmitter.Parent = p8;

        return ParticleEmitter;
    end;

    local function rippleEmitter(p9) -- Line: 145
        -- upvalues: Color3_fromRGB_ret (copy)
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Name = "Ripple";
        ParticleEmitter.Texture = "rbxassetid://6679618752";
        ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular;
        ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
        ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
        ParticleEmitter.Speed = NumberRange.new(0.01);
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 0.75) });
        ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret);
        ParticleEmitter.LightEmission = 0.4;
        ParticleEmitter.LightInfluence = 0.25;
        ParticleEmitter.Brightness = 1.6;
        ParticleEmitter.Lifetime = NumberRange.new(0.25, 0.4);
        ParticleEmitter.Rate = 0;
        ParticleEmitter.Enabled = false;
        ParticleEmitter.Parent = p9;

        return ParticleEmitter;
    end;

    local u10 = {};
    local u11 = "";
    local u12 = nil;
    local u13 = 0;
    local u14 = {};

    for i = 1, 49 do
        local Part = Instance.new("Part");
        Part.Name = "Rain" .. i;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(24, 0.2, 24);
        Part.Parent = Folder;
        local Part2 = Instance.new("Part");
        Part2.Name = "Splash" .. i;
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Transparency = 1;
        Part2.Size = Vector3.new(24, 0.2, 24);
        Part2.Parent = Folder;
        local v15 = {
            RainPart = Part,
            Rain = rainEmitter(Part),
            Veil = veilEmitter(Part),
            SplashPart = Part2,
            Splash = splashEmitter(Part2),
            Ripple = rippleEmitter(Part2)
        };
        table.insert(u10, v15);
        local _ = i;
    end;

    local function pickTier() -- Line: 179
        -- upvalues: u3 (copy), LocalPlayer (copy), UserGameSettings (copy)
        local Attribute = workspace:GetAttribute("RainQuality");

        if type(Attribute) == "string" and u3[Attribute] then
            return u3[Attribute];
        end;

        if LocalPlayer:GetAttribute("LowGraphics") then
            return u3.Low;
        end;

        local Value = UserGameSettings.SavedQualityLevel.Value;

        if Value == 0 then
            return u3.Medium;
        end;

        if Value <= 3 then
            return u3.Low;
        end;

        if Value <= 7 then
            return u3.Medium;
        end;

        return u3.High;
    end;

    local function hideCell(p16) -- Line: 190
        p16.Rain.Enabled = false;
        p16.Veil.Enabled = false;
        p16.Splash.Enabled = false;
        p16.Ripple.Enabled = false;
    end;

    local function hideAll() -- Line: 197
        -- upvalues: u14 (copy), u11 (ref)
        for i, v in u14 do
            u14[i] = nil;
            v.Key = nil;
            v.Rain.Enabled = false;
            v.Veil.Enabled = false;
            v.Splash.Enabled = false;
            v.Ripple.Enabled = false;
        end;

        u11 = "";
    end;

    local function findMap() -- Line: 206
        -- upvalues: u2 (ref)
        local Map = workspace:FindFirstChild("Map");

        if not Map then
            return nil;
        end;

        for i, v in u2 do
            local v17 = Map:FindFirstChild(i);

            if v17 then
                return v17, v;
            end;
        end;

        return nil;
    end;

    local function excludeList(p18, p19) -- Line: 218
        -- upvalues: Folder (copy), Players (copy)
        local v20 = { Folder };

        for _, v in Players:GetPlayers() do
            if v.Character then
                table.insert(v20, v.Character);
            end;
        end;

        for _, v in p19.Ignore do
            local v21 = p18:FindFirstChild(v);

            if v21 then
                table.insert(v20, v21);
            end;
        end;

        return v20;
    end;

    local function opaqueHit(p22, p23, p24) -- Line: 234
        -- upvalues: RaycastParams_new_ret (copy)
        local table_clone_ret = table.clone(p24);

        for i = 1, 6 do
            RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
            local v25 = workspace:Raycast(p22, p23, RaycastParams_new_ret);

            if not v25 then
                return nil;
            end;

            if v25.Instance.Transparency < 0.9 then
                return v25.Position;
            end;

            table.insert(table_clone_ret, v25.Instance);
            local _ = i;
        end;

        return nil;
    end;

    local function castCell(p26, p27, p28) -- Line: 246
        -- upvalues: opaqueHit (copy)
        local Vector3_new_ret = Vector3.new(p26.X, p27, p26.Z);
        p26.Top = p27;
        p26.Dirty = false;

        if opaqueHit(Vector3_new_ret, Vector3.new(0, 320, 0), p28) then
            p26.Covered = true;
            p26.Surface = nil;

            return;
        end;

        p26.Covered = false;
        local v29 = opaqueHit(Vector3_new_ret, Vector3.new(0, -225, 0), p28);
        p26.Surface = v29 and v29.Y or nil;
    end;

    local function regrid(p30, p31) -- Line: 260
        -- upvalues: Medium (ref), u14 (copy), u10 (copy)
        local Radius = Medium.Radius;
        local v32 = {};

        for i = -Radius, Radius do
            local v33 = i;

            for i2 = -Radius, Radius do
                local v34 = {};
                local math_abs_ret = math.abs(v33);
                local math_abs_ret2 = math.abs(i2);
                v34[1], v34[2], v34[3] = (p30 + v33) * 24, (p31 + i2) * 24, math.max(math_abs_ret, math_abs_ret2);
                v32[p30 + v33 .. ":" .. p31 + i2] = v34;
                local _ = i2;
            end;
        end;

        for i, v in u14 do
            if not v32[i] then
                u14[i] = nil;
                v.Key = nil;
                v.Rain.Enabled = false;
                v.Veil.Enabled = false;
                v.Splash.Enabled = false;
                v.Ripple.Enabled = false;
            end;
        end;

        local v35 = {};

        for _, v in u10 do
            if not v.Key then
                table.insert(v35, v);
            end;
        end;

        for i, v in v32 do
            local v36 = u14[i];

            if not v36 then
                v36 = table.remove(v35);

                if v36 then
                    v36.Key = i;
                    local v37 = v[2];
                    v36.X = v[1];
                    v36.Z = v37;
                    v36.Dirty = true;
                    v36.Rain.Enabled = false;
                    v36.Veil.Enabled = false;
                    v36.Splash.Enabled = false;
                    v36.Ripple.Enabled = false;
                    u14[i] = v36;
                end;
            end;

            if v36 then
                v36.Ring = v[3];
            end;
        end;
    end;

    local CFrame_Angles_ret = CFrame.Angles(0, 0, 0.15707963267948966);

    local function applyCell(p38) -- Line: 300
        -- upvalues: Medium (ref), CFrame_Angles_ret (copy)
        if p38.Dirty or p38.Covered then
            p38.Rain.Enabled = false;
            p38.Veil.Enabled = false;
            p38.Splash.Enabled = false;
            p38.Ripple.Enabled = false;

            return;
        end;

        local v39 = p38.Surface or p38.Top - 170;
        local v40 = (p38.Top - v39) / 105;
        local v41 = p38.Ring <= 1 and Medium.Near or (p38.Ring == 2 and (Medium.Far or 0) or 0);
        local v42 = p38.Ring >= 2 and Medium.Veil or 0;

        if v40 < 0.12 or v41 <= 0 and v42 <= 0 then
            p38.Rain.Enabled = false;
            p38.Veil.Enabled = false;
            p38.Splash.Enabled = false;
            p38.Ripple.Enabled = false;

            return;
        end;

        local NumberRange_new_ret = NumberRange.new(v40 * 0.96, v40);
        p38.RainPart.CFrame = CFrame.new(p38.X, p38.Top, p38.Z) * CFrame_Angles_ret;
        p38.Rain.Lifetime = NumberRange_new_ret;
        p38.Rain.Rate = v41;
        p38.Rain.Enabled = v41 > 0;
        p38.Veil.Lifetime = NumberRange_new_ret;
        p38.Veil.Rate = v42;
        p38.Veil.Enabled = v42 > 0;

        if not (Medium.Splash and (p38.Surface and p38.Ring <= 1)) then
            p38.Splash.Enabled = false;
            p38.Ripple.Enabled = false;

            return;
        end;

        p38.SplashPart.CFrame = CFrame.new(p38.X + 0.15838444032453627 * (p38.Top - v39) * 0.5, p38.Surface + 0.15, p38.Z);
        p38.Splash.Rate = v41 * 0.55;
        p38.Ripple.Rate = v41 * 0.4;
        p38.Splash.Enabled = true;
        p38.Ripple.Enabled = true;
    end;

    local function setBed(p43) -- Line: 333
        -- upvalues: Sound (copy), TweenService (copy)
        if p43 and not Sound.IsPlaying then
            Sound:Play();
        end;

        TweenService:Create(Sound, TweenInfo.new(p43 and 2 or 1.2), {
            Volume = p43 and 0.4 or 0
        }):Play();

        if not p43 then
            task.delay(1.3, function() -- Line: 339
                -- upvalues: Sound (ref)
                if Sound.Volume <= 0.01 then
                    Sound:Stop();
                end;
            end);
        end;
    end;

    local u44 = 0;
    RunService.RenderStepped:Connect(function(p45) -- Line: 348
        -- upvalues: u44 (ref), findMap (copy), u12 (ref), u14 (copy), u11 (ref), setBed (copy), u13 (ref), pickTier (copy), Medium (ref), workspace_CurrentCamera (copy), regrid (copy), excludeList (copy), opaqueHit (copy), applyCell (copy)
        u44 = u44 + p45;
        local v46, v47 = findMap();

        if workspace:GetAttribute("MapRain") == false then
            v46 = nil;
        end;

        if v46 ~= u12 then
            u12 = v46;

            for i, v in u14 do
                u14[i] = nil;
                v.Key = nil;
                v.Rain.Enabled = false;
                v.Veil.Enabled = false;
                v.Splash.Enabled = false;
                v.Ripple.Enabled = false;
            end;

            u11 = "";
            setBed(v46 ~= nil);
        end;

        if not v46 then
            return;
        end;

        if u44 - u13 > 3 then
            u13 = u44;
            local v48 = pickTier();

            if v48 ~= Medium then
                Medium = v48;

                for i, v in u14 do
                    u14[i] = nil;
                    v.Key = nil;
                    v.Rain.Enabled = false;
                    v.Veil.Enabled = false;
                    v.Splash.Enabled = false;
                    v.Ripple.Enabled = false;
                end;

                u11 = "";
            end;
        end;

        local Position = workspace_CurrentCamera.CFrame.Position;
        local LookVector = workspace_CurrentCamera.CFrame.LookVector;
        local v49 = Position + Vector3.new(LookVector.X, 0, LookVector.Z) * 24 * 0.9;
        local math_floor_ret = math.floor(v49.X / 24 + 0.5);
        local math_floor_ret2 = math.floor(v49.Z / 24 + 0.5);
        local v50 = math_floor_ret .. ":" .. math_floor_ret2;

        if v50 ~= u11 then
            u11 = v50;
            regrid(math_floor_ret, math_floor_ret2);
        end;

        local v51 = Position.Y + 55;
        local v52 = v46:GetPivot().Position.Y + v47.Ceiling;
        local math_min_ret = math.min(v51, v52);
        local v53 = 0;
        local v54 = nil;

        for _, v in u14 do
            if v53 < 6 and (v.Dirty or math.abs((v.Top or 0) - math_min_ret) > 10) then
                v54 = v54 or excludeList(v46, v47);
                local Vector3_new_ret = Vector3.new(v.X, math_min_ret, v.Z);
                v.Top = math_min_ret;
                v.Dirty = false;

                if opaqueHit(Vector3_new_ret, Vector3.new(0, 320, 0), v54) then
                    v.Covered = true;
                    v.Surface = nil;
                else
                    v.Covered = false;
                    local v55 = opaqueHit(Vector3_new_ret, Vector3.new(0, -225, 0), v54);
                    v.Surface = v55 and v55.Y or nil;
                end;

                v53 = v53 + 1;
            end;

            applyCell(v);
        end;
    end);
end;

return v1;
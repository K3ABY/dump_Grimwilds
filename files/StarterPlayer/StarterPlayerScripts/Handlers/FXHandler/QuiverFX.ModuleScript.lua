-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local ArrowData = require(game.ReplicatedStorage.Data.ArrowData);
local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
game:GetService("HttpService");
local v1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = setmetatable({}, {
    __mode = "k"
});

local function folder() -- Line: 15
    local QuiverFXParts = workspace:FindFirstChild("QuiverFXParts");

    if not QuiverFXParts then
        QuiverFXParts = Instance.new("Folder");
        QuiverFXParts.Name = "QuiverFXParts";
        QuiverFXParts.Parent = workspace;
    end;

    return QuiverFXParts;
end;

local function rootOf(p4) -- Line: 25
    if p4 then
        p4 = p4:FindFirstChild("Torso") or (p4:FindFirstChild("UpperTorso") or p4:FindFirstChild("HumanoidRootPart"));
    end;

    return p4;
end;

local function colourOf(p5) -- Line: 29
    -- upvalues: ArrowData (copy)
    local v6 = ArrowData.Arrows[p5];

    return v6 and v6.Tint or Color3.new(1, 1, 1);
end;

local function signal(p7, p8, p9) -- Line: 34
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer:SetAttribute("QuiverEvent", p7 .. "|" .. tostring(p8 or "") .. "|" .. tostring(p9 or 0) .. "|" .. tostring(os.clock()));
    end;
end;

local function blast2D(p10, p11, p12) -- Line: 44
    -- upvalues: GameSpeed (copy)
    local Quiver = game.ReplicatedStorage.Storage.FX.Skills:FindFirstChild("Quiver");

    if Quiver then
        Quiver = Quiver:FindFirstChild("ExplosiveBlast");
    end;

    if not Quiver then
        return false;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v13 = Quiver:Clone();
    v13.CFrame = workspace_CurrentCamera and CFrame.lookAt(p11, workspace_CurrentCamera.CFrame.Position) or CFrame.new(p11);
    v13.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v14 = GameSpeed.Get();
    local v15 = p12 and 0.5 or 1;

    for _, descendant in v13:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.TimeScale = v14;
            local u16 = descendant:GetAttribute("EmitCount") or 0;

            if u16 > 1 then
                local math_round_ret = math.round(u16 * v15);
                u16 = math.max(1, math_round_ret);
            end;

            local v17 = descendant:GetAttribute("EmitDelay") or 0;

            if v17 > 0 then
                GameSpeed.Delay(v17, function() -- Line: 64
                    -- upvalues: descendant (copy), u16 (ref)
                    if descendant.Parent then
                        descendant:Emit(u16);
                    end;
                end);
            elseif u16 > 0 then
                descendant:Emit(u16);
            end;
        end;
    end;

    game.Debris:AddItem(v13, GameSpeed.Time(Quiver:GetAttribute("Lifetime") or 2.6) + 0.2);

    if not p12 and p10.CameraShake then
        p10:CameraShake(0.15, 0.2);
    end;

    return true;
end;

local function flash(p18, p19, p20, p21, p22) -- Line: 79
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Part = Instance.new("Part");
    Part.Shape = Enum.PartType.Ball;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p19;
    Part.Transparency = 0.15;
    Part.Size = Vector3.new(1, 1, 1) * p20 * 0.25;
    Part.CFrame = CFrame.new(p18);
    local QuiverFXParts = workspace:FindFirstChild("QuiverFXParts");

    if not QuiverFXParts then
        QuiverFXParts = Instance.new("Folder");
        QuiverFXParts.Name = "QuiverFXParts";
        QuiverFXParts.Parent = workspace;
    end;

    Part.Parent = QuiverFXParts;

    if p22 then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = p19;
        PointLight.Range = p20 * 3;
        PointLight.Brightness = 3;
        PointLight.Parent = Part;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(p21), {
            Brightness = 0
        }):Play();
    end;

    TweenService:Create(Part, GameSpeed.TweenInfo(p21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(1, 1, 1) * p20
    }):Play();
    game.Debris:AddItem(Part, GameSpeed.Time(p21) + 0.1);
end;

local function ring(p23, p24, p25, p26) -- Line: 105
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Part = Instance.new("Part");
    Part.Shape = Enum.PartType.Cylinder;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p24;
    Part.Transparency = 0.3;
    Part.Size = Vector3.new(0.15, p25 * 0.3, p25 * 0.3);
    Part.CFrame = CFrame.new(p23) * CFrame.Angles(0, 0, 1.5707963267948966);
    local QuiverFXParts = workspace:FindFirstChild("QuiverFXParts");

    if not QuiverFXParts then
        QuiverFXParts = Instance.new("Folder");
        QuiverFXParts.Name = "QuiverFXParts";
        QuiverFXParts.Parent = workspace;
    end;

    Part.Parent = QuiverFXParts;
    TweenService:Create(Part, GameSpeed.TweenInfo(p26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(0.05, p25, p25)
    }):Play();
    game.Debris:AddItem(Part, GameSpeed.Time(p26) + 0.1);
end;

local function sparks(p27, p28, p29, p30, p31) -- Line: 123
    -- upvalues: GameSpeed (copy)
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p27);
    local QuiverFXParts = workspace:FindFirstChild("QuiverFXParts");

    if not QuiverFXParts then
        QuiverFXParts = Instance.new("Folder");
        QuiverFXParts.Name = "QuiverFXParts";
        QuiverFXParts.Parent = workspace;
    end;

    Part.Parent = QuiverFXParts;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://6679618752";
    ParticleEmitter.Color = ColorSequence.new(p28);
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Lifetime = NumberRange.new(p31 * 0.6, p31);
    ParticleEmitter.Speed = NumberRange.new(p30 * 0.5, p30);
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
    ParticleEmitter.Drag = 4;
    ParticleEmitter.Rate = 0;
    local v32 = GameSpeed.Get();
    ParticleEmitter.TimeScale = math.clamp(v32, 1, 1.5);
    ParticleEmitter.Parent = Part;
    ParticleEmitter:Emit(p29);
    game.Debris:AddItem(Part, p31 + 0.3);
end;

function v1.QuiverTintNow(p33) -- Line: 149
    -- upvalues: u2 (copy)
    local v34 = -1;
    local v35 = nil;

    for i, v in pairs(u2) do
        if i.Parent and (i:GetAttribute("QuiverArrow") and v34 < v.At) then
            v35 = v.Colour;
            v34 = v.At;
        end;
    end;

    return v35;
end;

function v1.QuiverArrowFly(p36, p37, u38, p39, p40, p41) -- Line: 159
    local v42;

    if u38 then
        v42 = u38:FindFirstChild("Torso") or (u38:FindFirstChild("UpperTorso") or u38:FindFirstChild("HumanoidRootPart"));
    else
        v42 = u38;
    end;

    if not (v42 and p36.RangerArrow) then
        return;
    end;

    p36:RangerArrow(p37, v42.Position - p37, function() -- Line: 163
        -- upvalues: u38 (copy)
        local v43 = u38;

        if v43 then
            v43 = v43:FindFirstChild("Torso") or (v43:FindFirstChild("UpperTorso") or v43:FindFirstChild("HumanoidRootPart"));
        end;

        if v43 then
            v43 = v43.Position;
        end;

        return v43;
    end, {
        Width = 0.32,
        TrailLife = 0.16,
        Flight = p41 or 0.22,
        Arc = p40 or 0.6,
        Tint = p39
    });
end;

function v1.QuiverDecoy(p44, u45, p46) -- Line: 169
    -- upvalues: u3 (copy), flash (copy), sparks (copy)
    local v47 = u3[u45];

    if v47 then
        u3[u45] = nil;

        if v47.Parent then
            local Position = v47:GetPivot().Position;
            flash(Position, Color3.fromRGB(200, 200, 215), 4, 0.35);
            sparks(Position, Color3.fromRGB(220, 220, 235), 18, 12, 0.6);
            v47:Destroy();
        end;
    end;

    if not p46 then
        return;
    end;

    local v48;

    if u45 then
        v48 = u45:FindFirstChild("HumanoidRootPart");
    else
        v48 = u45;
    end;

    if not v48 then
        return;
    end;

    local Archivable = u45.Archivable;
    u45.Archivable = true;
    local u49 = u45:Clone();
    u45.Archivable = Archivable;

    if not u49 then
        return;
    end;

    for _, descendant in ipairs(u49:GetDescendants()) do
        if descendant:IsA("Script") or (descendant:IsA("LocalScript") or (descendant:IsA("ModuleScript") or (descendant:IsA("Sound") or (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("BillboardGui") or descendant:IsA("Light")))))))) then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.CastShadow = false;
            descendant.Transparency = descendant.Transparency >= 1 and 1 or 0.55;
        end;
    end;

    local v50 = u49:FindFirstChildOfClass("Humanoid");

    if v50 then
        v50.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3.fromRGB(190, 195, 215);
    Highlight.FillTransparency = 0.45;
    Highlight.OutlineColor = Color3.fromRGB(235, 240, 255);
    Highlight.OutlineTransparency = 0.2;
    Highlight.Parent = u49;
    u49.Name = "QuiverDecoy";
    u49:PivotTo(v48.CFrame * CFrame.new(0, 0, -2.4));
    local QuiverFXParts = workspace:FindFirstChild("QuiverFXParts");

    if not QuiverFXParts then
        QuiverFXParts = Instance.new("Folder");
        QuiverFXParts.Name = "QuiverFXParts";
        QuiverFXParts.Parent = workspace;
    end;

    u49.Parent = QuiverFXParts;
    u3[u45] = u49;
    flash(v48.Position + v48.CFrame.LookVector * 2.4, Color3.fromRGB(200, 205, 225), 3, 0.3);
    task.spawn(function() -- Line: 215
        -- upvalues: u3 (ref), u45 (copy), u49 (copy)
        local os_clock_ret = os.clock();

        while u3[u45] == u49 and (u49.Parent and os.clock() - os_clock_ret < 120) do
            task.wait(0.5);
            local v51 = u45.Parent and u45:GetAttribute("Effects");

            if not ((type(v51) ~= "string" or (v51:find("Decoyed") or os.clock() - os_clock_ret <= 1.5)) and u45.Parent) then
                break;
            end;
        end;

        if u3[u45] == u49 then
            u3[u45] = nil;

            if u49.Parent then
                u49:Destroy();
            end;
        end;
    end);
end;

function v1.QuiverFX(p52, p53, p54, p55, p56, p57) -- Line: 236
    -- upvalues: ArrowData (copy), Players (copy), u2 (copy), sparks (copy), blast2D (copy), flash (copy), TweenService (copy), GameSpeed (copy)
    local v58 = ArrowData.Arrows[p56];
    local v59 = v58 and v58.Tint or Color3.new(1, 1, 1);
    local v60;

    if p54 then
        v60 = p54:FindFirstChild("Torso") or (p54:FindFirstChild("UpperTorso") or p54:FindFirstChild("HumanoidRootPart"));
    else
        v60 = p54;
    end;

    local v61 = Players.LocalPlayer and Players.LocalPlayer.Character;

    if p53 == "Add" or (p53 == "Lost" or (p53 == "Discard" or p53 == "Fire")) then
        local v62 = p54 and p54 == v61 and Players.LocalPlayer;

        if v62 then
            v62:SetAttribute("QuiverEvent", p53 .. "|" .. tostring(p56 or "") .. "|" .. tostring(p55 or 0) .. "|" .. tostring(os.clock()));
        end;

        if p53 == "Fire" and p54 then
            u2[p54] = {
                Colour = v59,
                At = os.clock()
            };
            local v63 = ArrowData.Arrows[p56];

            if v63 and p52.ActionCallout then
                p52:ActionCallout(p54, v63.Name, false);
            end;

            if v60 then
                sparks(v60.Position + Vector3.new(0, 1.5, 0), v59, 14, 6, 0.6);
            end;
        end;

        return;
    end;

    if p53 == "Blast" and v60 then
        blast2D(p52, v60.Position, p57 == "Rain");

        return;
    end;

    if p53 == "Bounce" and v60 then
        flash(v60.Position, v59, 2.5, 0.25);
        p52:QuiverArrowFly(v60.Position + Vector3.new(0, 1, 0), p57, v59, 1.4, 0.24);

        return;
    end;

    if p53 == "Cluster" and v60 then
        flash(v60.Position, v59, 2.5, 0.25);

        for _, v in ipairs(p57 or {}) do
            p52:QuiverArrowFly(v60.Position + Vector3.new(0, 2.5, 0), v, v59, 2.2, 0.28);
        end;

        return;
    end;

    if p53 == "Split" and v60 then
        sparks(v60.Position + Vector3.new(0, 1, 0), v59, 16, 8, 0.5);

        for _, v in ipairs(p57 or {}) do
            p52:QuiverArrowFly(v60.Position + Vector3.new(0, 1.2, 0), v, v59, 0.8, 0.25);
        end;

        return;
    end;

    if p53 == "Home" and v60 then
        p52:QuiverArrowFly(v60.Position + Vector3.new(0, 1.2, 0), p57, v59, 4, 0.32);

        return;
    end;

    if p53 == "Phantom" and p54 then
        u2[p54] = {
            Colour = v59,
            At = os.clock()
        };
        local Highlight = Instance.new("Highlight");
        Highlight.FillColor = v59;
        Highlight.FillTransparency = 0.6;
        Highlight.OutlineColor = Color3.fromRGB(230, 245, 255);
        Highlight.Parent = p54;
        TweenService:Create(Highlight, GameSpeed.TweenInfo(1.2), {
            FillTransparency = 1,
            OutlineTransparency = 1
        }):Play();
        game.Debris:AddItem(Highlight, GameSpeed.Time(1.2) + 0.1);

        if p52.ActionCallout then
            p52:ActionCallout(p54, "Phantom", false);
        end;
    elseif p53 == "Tether" and v60 then
        flash(v60.Position, v59, 3, 0.3);

        if p57 then
            p57 = p57:FindFirstChild("Torso") or (p57:FindFirstChild("UpperTorso") or p57:FindFirstChild("HumanoidRootPart"));
        end;

        if p57 then
            flash(p57.Position, v59, 3, 0.3);
        end;
    elseif p53 == "TetherPulse" then
        if p57 then
            p57 = p57:FindFirstChild("Torso") or (p57:FindFirstChild("UpperTorso") or p57:FindFirstChild("HumanoidRootPart"));
        end;

        if p57 then
            flash(p57.Position, v59, 2.2, 0.25);
        end;
    elseif p53 == "Steal" and v60 then
        sparks(v60.Position, v59, 16, 8, 0.6);

        if p57 then
            p57 = p57:FindFirstChild("Torso") or (p57:FindFirstChild("UpperTorso") or p57:FindFirstChild("HumanoidRootPart"));
        end;

        if p57 then
            flash(p57.Position, v59, 2.4, 0.3);
        end;
    else
        if p53 == "Decoy" and p54 then
            p52:QuiverDecoy(p54, true);

            return;
        end;

        if p53 == "DecoyHit" and p54 then
            p52:QuiverDecoy(p54, false);

            return;
        end;

        if p53 == "Gambit" and (p54 and p52.ActionCallout) then
            p52:ActionCallout(p54, "x" .. tostring(p57), false);
        end;
    end;
end;

return v1;
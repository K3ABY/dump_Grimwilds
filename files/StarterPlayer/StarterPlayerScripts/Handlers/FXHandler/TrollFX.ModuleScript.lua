-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local CFrame_new_ret = CFrame.new(0, -1.1, -0.2);
local Color3_fromRGB_ret = Color3.fromRGB(212, 168, 62);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 110, 36);
local v1 = {};

local function ignoreFolder() -- Line: 16
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function fadeAndRemove(u2, p3) -- Line: 20
    -- upvalues: GameSpeed (copy), TweenService (copy), Debris (copy)
    GameSpeed.Delay(p3, function() -- Line: 21
        -- upvalues: u2 (copy), TweenService (ref), GameSpeed (ref)
        if u2.Parent then
            TweenService:Create(u2, GameSpeed.TweenInfo(0.5), {
                Transparency = 1
            }):Play();
        end;
    end);
    Debris:AddItem(u2, p3 + 0.6);
end;

local function attachTemplate(p4, p5) -- Line: 29
    -- upvalues: FX (copy)
    local BridgeTrollBoulder = FX.Skills:FindFirstChild("BridgeTrollBoulder");

    if BridgeTrollBoulder then
        BridgeTrollBoulder = BridgeTrollBoulder:FindFirstChild(p5);
    end;

    if not (BridgeTrollBoulder and p4) then
        return nil;
    end;

    local v6 = BridgeTrollBoulder:Clone();
    v6.Parent = p4;

    for _, child in ipairs(v6:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Enabled = true;
        end;
    end;

    return v6;
end;

local function dropAttachment(p7) -- Line: 45
    -- upvalues: Debris (copy)
    if not (p7 and p7.Parent) then
        return;
    end;

    local WorldCFrame = p7.WorldCFrame;

    for _, child in ipairs(p7:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Enabled = false;
        end;
    end;

    p7.Parent = workspace.Terrain;
    p7.WorldCFrame = WorldCFrame;
    Debris:AddItem(p7, 1.5);
end;

local function bodyPosition(p8, p9) -- Line: 60
    local v10;

    if p9 then
        v10 = p8:BodyPart(p9);
    else
        v10 = p9;
    end;

    if v10 then
        return v10.Position;
    end;

    if p9 then
        p9 = p9:FindFirstChild("HumanoidRootPart");
    end;

    if p9 then
        p9 = p9.Position;
    end;

    return p9;
end;

local function shatter(p11, p12, p13) -- Line: 69
    -- upvalues: Random_new_ret (copy), GameSpeed (copy), TweenService (copy), Debris (copy)
    local v14 = {};

    for _, descendant in ipairs(p11:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(v14, descendant.Color);
        end;
    end;

    p11:Destroy();

    for i = 1, 9 do
        local Part = Instance.new("Part");
        Part.Name = "BoulderShard";
        local v15 = Random_new_ret:NextNumber(0.35, 0.8);
        local v16 = v15 * Random_new_ret:NextNumber(0.6, 1);
        local v17 = v15 * Random_new_ret:NextNumber(0.6, 1.2);
        Part.Size = Vector3.new(v15, v16, v17);
        Part.Color = v14[Random_new_ret:NextInteger(1, #v14)];
        Part.Material = Enum.Material.SmoothPlastic;
        local CFrame_new = CFrame.new;
        local v18 = Random_new_ret:NextNumber(-0.6, 0.6);
        local v19 = Random_new_ret:NextNumber(-0.4, 0.6);
        Part.CFrame = CFrame_new(p12 + Vector3.new(v18, v19, Random_new_ret:NextNumber(-0.6, 0.6))) * CFrame.Angles(Random_new_ret:NextNumber(0, 6), Random_new_ret:NextNumber(0, 6), Random_new_ret:NextNumber(0, 6));
        Part.CanCollide = true;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v20 = Random_new_ret:NextNumber(-1, 1);
        local Vector3_new_ret = Vector3.new(v20, 0, Random_new_ret:NextNumber(-1, 1));
        local v21 = (p13 * 0.6 + Vector3_new_ret).Unit * Random_new_ret:NextNumber(10, 20);
        local v22 = Random_new_ret:NextNumber(10, 18);
        Part.AssemblyLinearVelocity = v21 + Vector3.new(0, v22, 0);
        local v23 = Random_new_ret:NextNumber(-12, 12);
        local v24 = Random_new_ret:NextNumber(-12, 12);
        Part.AssemblyAngularVelocity = Vector3.new(v23, v24, Random_new_ret:NextNumber(-12, 12));
        local v25 = Random_new_ret:NextNumber(1.4, 2);
        GameSpeed.Delay(v25, function() -- Line: 21
            -- upvalues: Part (copy), TweenService (ref), GameSpeed (ref)
            if Part.Parent then
                TweenService:Create(Part, GameSpeed.TweenInfo(0.5), {
                    Transparency = 1
                }):Play();
            end;
        end);
        Debris:AddItem(Part, v25 + 0.6);
        local _ = i;
    end;
end;

function v1.BridgeTrollBoulderThrow(u26, u27, u28, p29, p30, u31) -- Line: 97
    -- upvalues: FX (copy), GameSpeed (copy), CFrame_new_ret (copy), attachTemplate (copy), dropAttachment (copy), RunService (copy), shatter (copy)
    local u32 = FX.Skills:FindFirstChild("BridgeTrollBoulder") and FX.Skills.BridgeTrollBoulder:FindFirstChild("TrollBoulder");
    local u33;

    if u27 then
        u33 = u27:FindFirstChild("LeftFist");
    else
        u33 = u27;
    end;

    local u34;

    if u33 then
        u34 = u33:FindFirstChild("LeftHand");
    else
        u34 = u33;
    end;

    if not (u32 and u34) then
        return;
    end;

    local u35 = nil;
    local u36 = nil;
    local u37 = nil;
    GameSpeed.Delay(p29 or 0.6, function() -- Line: 107
        -- upvalues: u34 (copy), u27 (copy), u35 (ref), u32 (copy), CFrame_new_ret (ref), u36 (ref), u33 (copy), u37 (ref), attachTemplate (ref)
        if not (u34.Parent and u27.Parent) then
            return;
        end;

        u35 = u32:Clone();

        for _, descendant in ipairs(u35:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false;
                descendant.CanCollide = false;
            end;
        end;

        u35:PivotTo(u34.WorldCFrame * CFrame_new_ret);
        u36 = Instance.new("WeldConstraint");
        u36.Part0 = u33;
        u36.Part1 = u35.PrimaryPart;
        u36.Parent = u35.PrimaryPart;
        u35.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        u37 = attachTemplate(u35.PrimaryPart, "Carry");
    end);
    GameSpeed.Delay(p30 or 1.42, function() -- Line: 126
        -- upvalues: u35 (ref), u36 (ref), dropAttachment (ref), u37 (ref), attachTemplate (ref), u26 (copy), u28 (copy), u31 (copy), GameSpeed (ref), RunService (ref), shatter (ref)
        if not u35 then
            return;
        end;

        if u36 then
            u36:Destroy();
        end;

        for _, descendant in ipairs(u35:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true;
            end;
        end;

        dropAttachment(u37);
        local u38 = attachTemplate(u35.PrimaryPart, "Trail");
        local Pivot = u35:GetPivot();
        local v39 = u26;
        local v40 = u28;
        v40 = v40;
        local v41;

        if v40 then
            v41 = v39:BodyPart(v40);
        else
            v41 = v40;
        end;

        local v42;

        if v41 then
            v42 = v41.Position;
        else
            v42 = v40 and v40:FindFirstChild("HumanoidRootPart");

            if v42 then
                v42 = v42.Position;
            end;
        end;

        local u43 = v42 or Pivot.Position + Pivot.LookVector * 12;
        local Position = Pivot.Position;
        local u44 = u31 or 0.45;
        local v45 = (u43 - Position).Unit:Cross(Vector3.new(0, 1, 0));
        local u46 = v45.Magnitude < 0.1 and Vector3.new(1, 0, 0) or v45;
        local u47 = GameSpeed.Clock();
        local u48 = nil;
        u48 = RunService.Heartbeat:Connect(function() -- Line: 150
            -- upvalues: GameSpeed (ref), u47 (copy), u44 (copy), Position (copy), u43 (copy), u35 (ref), Pivot (copy), u46 (ref), u48 (ref), dropAttachment (ref), u38 (copy), shatter (ref)
            local v49 = (GameSpeed.Clock() - u47) / u44;
            local math_clamp_ret = math.clamp(v49, 0, 1);
            local v50 = Position:Lerp(u43, math_clamp_ret) + Vector3.new(0, math_clamp_ret * 28 * (1 - math_clamp_ret), 0);

            if u35.Parent then
                u35:PivotTo(CFrame.new(v50) * Pivot.Rotation * CFrame.fromAxisAngle(u46.Unit, -math_clamp_ret * 3.141592653589793 * 2.2));
            end;

            if math_clamp_ret >= 1 then
                u48:Disconnect();

                if u35.Parent then
                    dropAttachment(u38);
                    shatter(u35, u43, ((u43 - Position) * Vector3.new(1, 0, 1)).Unit);
                end;
            end;
        end);
    end);
end;

function v1.BridgeTrollDustWave(u51, p52, p53, p54) -- Line: 167
    -- upvalues: FX (copy), GameSpeed (copy), Debris (copy)
    local BridgeTrollBreaker = FX.Skills:FindFirstChild("BridgeTrollBreaker");

    if BridgeTrollBreaker then
        BridgeTrollBreaker = BridgeTrollBreaker:FindFirstChild("WavePuff");
    end;

    local v55;

    if p52 then
        v55 = p52:FindFirstChild("Club");
    else
        v55 = p52;
    end;

    if v55 then
        v55 = v55:FindFirstChild("ClubHead");
    end;

    local v56;

    if p53 then
        v56 = p53:FindFirstChild("HumanoidRootPart");
    else
        v56 = p53;
    end;

    if not (BridgeTrollBreaker and (v55 and v56)) then
        return;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p52, p53, workspace:FindFirstChild("IgnoreFolder") or workspace };

    local function ground(p57) -- Line: 179
        -- upvalues: RaycastParams_new_ret (copy)
        local v58 = workspace:Raycast(p57 + Vector3.new(0, 4, 0), Vector3.new(0, -20, 0), RaycastParams_new_ret);

        if v58 then
            p57 = v58.Position or p57;
        end;

        return p57;
    end;

    local WorldPosition = v55.WorldPosition;
    local v59 = workspace:Raycast(WorldPosition + Vector3.new(0, 4, 0), Vector3.new(0, -20, 0), RaycastParams_new_ret);

    if v59 then
        WorldPosition = v59.Position or WorldPosition;
    end;

    local Position = v56.Position;
    local v60 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -20, 0), RaycastParams_new_ret);

    if v60 then
        Position = v60.Position or Position;
    end;

    local u61 = (Position - WorldPosition) * Vector3.new(1, 0, 1);

    if u61.Magnitude < 1 then
        return;
    end;

    local math_floor_ret = math.floor(u61.Magnitude / 1.8);
    local math_clamp_ret = math.clamp(math_floor_ret, 4, 16);
    local v62 = p54 or 0.5;

    for i = 1, math_clamp_ret do
        GameSpeed.Delay(v62 * i / math_clamp_ret, function() -- Line: 192
            -- upvalues: WorldPosition (copy), Position (copy), i (copy), math_clamp_ret (copy), BridgeTrollBreaker (copy), u61 (copy), u51 (copy), Debris (ref)
            local v63 = WorldPosition:Lerp(Position, i / math_clamp_ret) + Vector3.new(0, 0.1, 0);
            local v64 = BridgeTrollBreaker:Clone();
            v64.Parent = workspace.Terrain;
            v64.WorldCFrame = CFrame.lookAt(v63, v63 + u61.Unit);
            u51:TriggerEmitters(v64);
            Debris:AddItem(v64, BridgeTrollBreaker:GetAttribute("Lifetime") or 1.5);
        end);
        local _ = i;
    end;
end;

function v1.BridgeTrollCoins(p65, u66, p67, p68, p69) -- Line: 203
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Random_new_ret (copy), GameSpeed (copy), RunService (copy)
    local v70;

    if u66 then
        v70 = u66:FindFirstChild("Hips");
    else
        v70 = u66;
    end;

    local v71 = v70 and v70:FindFirstChild("Pouch");

    if v71 then
        u66 = v71;
    elseif u66 then
        u66 = u66:FindFirstChild("Sack_Sack") or u66:FindFirstChild("Torso");
    end;

    local v72;

    if p67 then
        v72 = p65:BodyPart(p67);
    else
        v72 = p67;
    end;

    if v72 then
        p67 = v72.Position;
    else
        if p67 then
            p67 = p67:FindFirstChild("HumanoidRootPart");
        end;

        if p67 then
            p67 = p67.Position;
        end;
    end;

    if not (u66 and p67) then
        return;
    end;

    local math_floor_ret = math.floor((p68 or 10) / 3);
    local u73 = p69 or 0.9;

    for i = 1, math.clamp(math_floor_ret, 4, 10) do
        local Part = Instance.new("Part");
        Part.Name = "TollCoin";
        Part.Size = Vector3.new(0.42, 0.1, 0.42);
        Part.Color = i % 3 == 0 and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        local v74 = Random_new_ret:NextNumber(-0.8, 0.8);
        local v75 = Random_new_ret:NextNumber(-0.6, 0.8);
        local u76 = p67 + Vector3.new(v74, v75, Random_new_ret:NextNumber(-0.8, 0.8));
        Part.CFrame = CFrame.new(u76);
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v77 = Random_new_ret:NextNumber(-2.5, 2.5);
        local v78 = Random_new_ret:NextNumber(2, 4.5);
        local Vector3_new_ret = Vector3.new(v77, v78, Random_new_ret:NextNumber(-2.5, 2.5));
        local u79 = Random_new_ret:NextNumber(8, 16);
        GameSpeed.Delay((i - 1) * 0.05, function() -- Line: 230
            -- upvalues: GameSpeed (ref), RunService (ref), u73 (copy), u66 (copy), u76 (copy), Vector3_new_ret (copy), Part (copy), u79 (copy)
            local u80 = GameSpeed.Clock();
            local u81 = nil;
            u81 = RunService.Heartbeat:Connect(function() -- Line: 233
                -- upvalues: GameSpeed (ref), u80 (copy), u73 (ref), u66 (ref), u76 (ref), Vector3_new_ret (ref), Part (ref), u79 (ref), u81 (ref)
                local v82 = (GameSpeed.Clock() - u80) / u73;
                local math_clamp_ret = math.clamp(v82, 0, 1);
                local v83 = u76:Lerp(u66.Parent and (u66:IsA("Attachment") and u66.WorldPosition or u66.Position) or u76, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) + Vector3_new_ret * math.sin(math_clamp_ret * 3.141592653589793) * (1 - math_clamp_ret * 0.4);
                Part.CFrame = CFrame.new(v83) * CFrame.Angles(math_clamp_ret * u79, math_clamp_ret * u79 * 0.6, 0);

                if math_clamp_ret >= 1 then
                    u81:Disconnect();
                    Part:Destroy();
                end;
            end);
        end);
        local _ = i;
    end;
end;

return v1;
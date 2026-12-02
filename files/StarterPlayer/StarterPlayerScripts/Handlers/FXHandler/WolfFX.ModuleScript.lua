-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local u1 = {
    Leather = true,
    LeatherDark = true,
    Iron = true,
    IronLight = true,
    Rust = true
};
local Color3_fromRGB_ret = Color3.fromRGB(235, 40, 30);
local v2 = {};

local function ignoreFolder() -- Line: 13
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function fadeAndRemove(u3, p4) -- Line: 17
    -- upvalues: GameSpeed (copy), TweenService (copy), Debris (copy)
    GameSpeed.Delay(p4, function() -- Line: 18
        -- upvalues: u3 (copy), TweenService (ref), GameSpeed (ref)
        if u3.Parent then
            TweenService:Create(u3, GameSpeed.TweenInfo(0.6), {
                Transparency = 1
            }):Play();
        end;
    end);
    Debris:AddItem(u3, p4 + 0.7);
end;

local function throw(u5, p6) -- Line: 26
    -- upvalues: Random_new_ret (copy), GameSpeed (copy), TweenService (copy), Debris (copy)
    u5.Anchored = false;
    u5.CanCollide = true;
    u5.CanQuery = false;
    u5.CanTouch = false;
    u5.Massless = false;
    u5.CastShadow = false;
    u5.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v7 = p6 * Random_new_ret:NextNumber(12, 22);
    local v8 = Random_new_ret:NextNumber(14, 24);
    u5.AssemblyLinearVelocity = v7 + Vector3.new(0, v8, 0);
    local v9 = Random_new_ret:NextNumber(-14, 14);
    local v10 = Random_new_ret:NextNumber(-14, 14);
    u5.AssemblyAngularVelocity = Vector3.new(v9, v10, Random_new_ret:NextNumber(-14, 14));
    local v11 = Random_new_ret:NextNumber(1.8, 2.4);
    GameSpeed.Delay(v11, function() -- Line: 18
        -- upvalues: u5 (copy), TweenService (ref), GameSpeed (ref)
        if u5.Parent then
            TweenService:Create(u5, GameSpeed.TweenInfo(0.6), {
                Transparency = 1
            }):Play();
        end;
    end);
    Debris:AddItem(u5, v11 + 0.7);
end;

function v2.DireWolfCollarBreak(p12, p13) -- Line: 39
    -- upvalues: u1 (copy), Random_new_ret (copy), throw (copy)
    local v14;

    if p13 then
        v14 = p13:FindFirstChild("HumanoidRootPart");
    else
        v14 = p13;
    end;

    local v15;

    if p13 then
        v15 = p13:FindFirstChild("Neck_Leather");
    else
        v15 = p13;
    end;

    if not (v14 and v15) then
        return;
    end;

    local v16 = {};

    for _, child in ipairs(p13:GetChildren()) do
        if child:IsA("BasePart") and (child:GetAttribute("Group") == "Neck" and u1[child:GetAttribute("Mat")]) then
            table.insert(v16, { child.Color, child.Material });
        end;
    end;

    if #v16 == 0 then
        return;
    end;

    local CFrame2 = v15.CFrame;
    local v17 = v15.Size / 2;

    for i = 1, 16 do
        local v18 = i / 16 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.2, 0.2);
        local v19 = math.cos(v18) * v17.X * 0.95;
        local v20 = math.sin(v18) * v17.Y * 0.95;
        local v21 = CFrame2:PointToWorldSpace((Vector3.new(v19, v20, Random_new_ret:NextNumber(-v17.Z, v17.Z))));
        local v22 = v16[Random_new_ret:NextInteger(1, #v16)];
        local Part = Instance.new("Part");
        Part.Name = "CollarPiece";
        local v23 = Random_new_ret:NextNumber(0.22, 0.5);
        local v24 = Random_new_ret:NextNumber(0.18, 0.4);
        Part.Size = Vector3.new(v23, v24, Random_new_ret:NextNumber(0.16, 0.34));
        Part.Color = v22[1];
        Part.Material = v22[2];
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.CFrame = CFrame.new(v21) * CFrame.Angles(Random_new_ret:NextNumber(0, 6.28), Random_new_ret:NextNumber(0, 6.28), Random_new_ret:NextNumber(0, 6.28));
        local v25 = v21 - CFrame2.Position;
        throw(Part, v25.Magnitude > 0.01 and v25.Unit or Vector3.new(0, 1, 0));
        local _ = i;
    end;

    local Neck_Rag = p13:FindFirstChild("Neck_Rag");

    if Neck_Rag then
        local v26 = Neck_Rag:Clone();
        v26:ClearAllChildren();
        v26.Transparency = 0;
        v26.LocalTransparencyModifier = 0;
        v26.CFrame = Neck_Rag.CFrame;
        local v27 = Neck_Rag.Position - CFrame2.Position;
        throw(v26, (v27.Magnitude > 0.01 and v27.Unit or -v14.CFrame.LookVector) * 0.6);
    end;
end;

function v2.DireWolfRage(u28, u29) -- Line: 86
    -- upvalues: FX (copy), TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret (copy), Debris (copy)
    u28.WolfRages = u28.WolfRages or {};

    if not u29 or u28.WolfRages[u29] then
        return;
    end;

    local HumanoidRootPart = u29:FindFirstChild("HumanoidRootPart");
    local Body = u29:FindFirstChild("Body");
    local DireWolfUnchained = FX.Skills:FindFirstChild("DireWolfUnchained");

    if DireWolfUnchained then
        DireWolfUnchained = DireWolfUnchained:FindFirstChild("Aura");
    end;

    if not (HumanoidRootPart and (Body and DireWolfUnchained)) then
        return;
    end;

    u28.WolfRages[u29] = true;
    local Skull_Eye = u29:FindFirstChild("Skull_Eye");

    if Skull_Eye then
        TweenService:Create(Skull_Eye, GameSpeed.TweenInfo(0.35), {
            Color = Color3_fromRGB_ret
        }):Play();
        local PointLight = Instance.new("PointLight");
        PointLight.Name = "RageLight";
        PointLight.Color = Color3_fromRGB_ret;
        PointLight.Range = 7;
        PointLight.Brightness = 1.6;
        PointLight.Shadows = false;
        PointLight.Parent = Skull_Eye;
    end;

    local u30 = {};

    for _, v in ipairs({ -2.2, 1.6 }) do
        local v31 = DireWolfUnchained:Clone();
        v31.Parent = Body;
        v31.Position = Body.CFrame:PointToObjectSpace(HumanoidRootPart.CFrame:PointToWorldSpace((Vector3.new(0, 1.5, v))));

        for _, child in ipairs(v31:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = true;
            end;
        end;

        table.insert(u30, v31);
    end;

    task.spawn(function() -- Line: 122
        -- upvalues: u29 (copy), GameSpeed (ref), u30 (copy), Debris (ref), u28 (copy)
        while u29.Parent and (not u29:GetAttribute("Dead") and (u29:GetAttribute("Health") or 1) > 0) do
            GameSpeed.Wait(0.25);
        end;

        for _, v in ipairs(u30) do
            for _, child in ipairs(v:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;

            Debris:AddItem(v, 2);
        end;

        u28.WolfRages[u29] = nil;
    end);
end;

return v2;
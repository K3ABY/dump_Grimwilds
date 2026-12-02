-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local v1 = {};
local u2 = 0;

local function currentMap() -- Line: 8
    local Map = workspace:FindFirstChild("Map");

    if not Map then
        return nil;
    end;

    for _, child in Map:GetChildren() do
        if child:IsA("Model") and child.Name ~= "CameraPart" then
            return child;
        end;
    end;

    return nil;
end;

local function rumble() -- Line: 19
    -- upvalues: ReplicatedStorage (copy)
    local v3 = ReplicatedStorage:FindFirstChild("Storage") and ReplicatedStorage.Storage:FindFirstChild("FX") and ReplicatedStorage.Storage.FX:FindFirstChild("Sounds");

    if v3 then
        v3 = v3:FindFirstChild("CaveRumble");
    end;

    if not v3 then
        return;
    end;

    local u4 = v3:Clone();
    u4.Volume = v3.Volume * 0.8;
    u4.Parent = workspace.CurrentCamera;
    u4.Ended:Once(function() -- Line: 26
        -- upvalues: u4 (copy)
        u4:Destroy();
    end);
    u4:Play();
end;

function v1.WaterRise(p5, p6) -- Line: 32
    -- upvalues: currentMap (copy), u2 (ref), rumble (copy), RunService (copy)
    local v7 = currentMap();
    local v8;

    if v7 then
        v8 = v7:FindFirstChild("Parts");
    else
        v8 = v7;
    end;

    if not v8 then
        return;
    end;

    u2 = u2 + 1;
    local v9 = {};

    for _, v in { "Water", "Ripples", "Burps" } do
        local v10 = v8:FindFirstChild(v);

        if v10 then
            local Attribute = v10:GetAttribute("WaterHome");

            if not Attribute then
                Attribute = v10:GetPivot();
                v10:SetAttribute("WaterHome", Attribute);
            end;

            table.insert(v9, {
                Group = v10,
                Home = Attribute
            });
        end;
    end;

    rumble();
    local v11 = v7:GetAttribute("WaterLift") or 0;
    local os_clock_ret = os.clock();
    local math_max_ret = math.max(p6 or 2.4, 0.1);

    while u2 == u2 and v7.Parent do
        local v12 = (os.clock() - os_clock_ret) / math_max_ret;
        local math_clamp_ret = math.clamp(v12, 0, 1);
        local v13 = v11 + (p5 - v11) * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
        v7:SetAttribute("WaterLift", v13);

        for _, v in v9 do
            v.Group:PivotTo(v.Home + Vector3.new(0, v13, 0));
        end;

        if math_clamp_ret >= 1 then
            break;
        end;

        RunService.RenderStepped:Wait();
    end;
end;

return v1;
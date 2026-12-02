-- Decompiled with Potassium's decompiler.

local u1 = {};
require(script.Parent.Parent);
local RunService = game:GetService("RunService");
local TheEqual = game:GetService("ReplicatedStorage").Shared.Assets.VFX.Mythic.TheEqual;
local Color3_fromRGB_ret = Color3.fromRGB(170, 215, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(60, 150, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 210, 255);
local u2 = { "Link01", "Link02", "Link03", "Link04", "Link05", "Link06", "Link07", "Link08", "Link09", "Link10", "Link11", "Link12", "Link13" };

function u1.Flow(p3: vector, p4: vector, p5: number, p6: number) -- Line: 31
    local v7 = p4 - p3;
    local Magnitude = v7.Magnitude;
    local v8 = v7:Cross(Vector3.new(0, 1, 0));
    local v9 = v8.Magnitude > 0.01 and v8.Unit or Vector3.new(1, 0, 0);
    local v10 = v9:Cross(v7.Magnitude > 0.01 and v7.Unit or Vector3.new(0, 0, 1));
    local math_sin_ret = math.sin(p5 * 3.141592653589793);
    local v11 = math.min(Magnitude * 0.085, 3.2) * math_sin_ret;
    local v12 = math.sin(p6 * 0.7) * 0.2 + 0.8;

    return p3:Lerp(p4, p5) + Vector3.new(0, 1, 0) * Magnitude * 0.1 * math_sin_ret * (math.sin(p6 * 1.1) * 0.15 + 0.85) + v9 * (math.sin(p5 * 6.3 - p6 * 2.2) + math.sin(p5 * 13 - p6 * 3.7) * 0.3 + math.sin(p5 * 21 - p6 * 5.3) * 0.1) * v11 * v12 + v10 * (math.sin(p5 * 9.4 - p6 * 1.6) + math.sin(p5 * 17 - p6 * 4.1) * 0.22) * v11 * 0.55;
end;

function u1.Shock(p13: vector, p14: vector, p15: number, p16: number) -- Line: 49
    if p16 < 0 or p16 > 3 then
        return Vector3.new(0, 0, 0);
    end;

    local v17 = p14 - p13;
    local Magnitude = v17.Magnitude;
    local v18 = v17:Cross(Vector3.new(0, 1, 0));
    local v19 = v18.Magnitude > 0.01 and v18.Unit or Vector3.new(1, 0, 0);
    local v20 = v19:Cross(Magnitude > 0.01 and v17.Unit or Vector3.new(0, 0, 1));
    local v21 = math.min(Magnitude * 0.14, 4.8) * math.exp(-p16 * 1.5) * math.sin(p15 * 3.141592653589793);
    local v22 = math.abs(p15 - 0.5) * 2 * 10 - p16 * 16;

    return v19 * math.sin(v22) * v21 + v20 * math.sin(v22 * 0.8 + 1) * v21 * 0.65;
end;

local u23 = {};
u23.__index = u23;

function u1.NewPath() -- Line: 64
    -- upvalues: u23 (copy)
    local v24 = {
        Total = 0,
        Points = table.create(61),
        Lengths = table.create(61)
    };

    return setmetatable(v24, u23);
end;

function u23.Build(p25: table, p26: function) -- Line: 68
    local v27 = nil;
    local v28 = 0;

    for i = 0, 60 do
        local v29 = p26(i / 60);

        if v27 then
            v28 = v28 + (v29 - v27).Magnitude;
        end;

        p25.Points[i + 1] = v29;
        p25.Lengths[i + 1] = v28;
        v27 = v29;
        local _ = i;
    end;

    p25.Total = v28;
end;

function u23.At(p30: table, p31: number) -- Line: 80
    local Lengths = p30.Lengths;
    local Points = p30.Points;
    local v32 = 61;
    local v33 = 1;

    while v32 - v33 > 1 do
        local v34 = (v33 + v32) // 2;

        if Lengths[v34] < p31 then
            v33 = v34;
            v34 = v32;
        end;

        v32 = v34;
    end;

    local v35 = Lengths[v32] - Lengths[v33];
    local v36 = Points[v32] - Points[v33];

    return Points[v33]:Lerp(Points[v32], v35 > 0 and math.clamp((p31 - Lengths[v33]) / v35, 0, 1) or 0), v36.Magnitude > 0.001 and v36.Unit or Vector3.new(0, 1, 0);
end;

local u37 = {};
u37.__index = u37;

function u1.NewRig(p38: userdata, p39: number?) -- Line: 100
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u37 (copy)
    local Model = Instance.new("Model");
    Model.Name = "EqualChain";
    Model.Parent = p38;
    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3_fromRGB_ret;
    Highlight.FillTransparency = 0.55;
    Highlight.OutlineColor = Color3_fromRGB_ret2;
    Highlight.OutlineTransparency = 0;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Parent = Model;

    return setmetatable({
        Holder = Model,
        Scale = p39 or 2.5,
        Pieces = {},
        Popped = {}
    }, u37);
end;

function u37.AddPiece(p40) -- Line: 114
    -- upvalues: TheEqual (copy), u2 (copy)
    local Model = Instance.new("Model");
    local v41 = TheEqual.ChainSegment:Clone();
    v41.CFrame = CFrame.identity;
    v41.Parent = Model;
    Model.Parent = p40.Holder;
    Model:ScaleTo(p40.Scale);
    v41.CFrame = CFrame.identity;
    local v42 = {};

    for i, v in ipairs(u2) do
        v42[i] = v41:FindFirstChild(v, true);
    end;

    if not p40.Rest then
        p40.Rest = {};

        for i, v in ipairs(v42) do
            local WorldCFrame = v.WorldCFrame;
            p40.Rest[i] = {
                Y = WorldCFrame.Y,
                Rotation = WorldCFrame.Rotation
            };
        end;

        p40.Span = p40.Rest[1].Y - p40.Rest[#v42].Y;
        p40.Pitch = p40.Span / (#v42 - 1);
    end;

    table.insert(p40.Pieces, {
        Shown = true,
        Model = Model,
        Mesh = v41,
        Bones = v42
    });
end;

local function Frame(p43: vector, p44: vector, p45: vector) -- Line: 140
    local v46 = p44:Cross(p45);

    if v46.Magnitude < 0.001 then
        v46 = p44:Cross(Vector3.new(1, 0, 0));
    end;

    local Unit = v46.Unit;
    local v47 = Unit:Cross(p44);

    return CFrame.fromMatrix(p43, Unit, p44, v47), v47;
end;

function u37.Draw(p48: table, p49: any, p50: number, p51: vector, p52: number, p53: function?) -- Line: 151
    -- upvalues: u2 (copy), Frame (copy)
    if #p48.Pieces == 0 then
        p48:AddPiece();
    end;

    local Rest = p48.Rest;
    local v54 = #u2;
    local v55 = p48.Span + p48.Pitch;
    local math_ceil_ret = math.ceil((p49.Total + p48.Pitch) / v55);
    local math_max_ret = math.max(math_ceil_ret, 1);

    while #p48.Pieces < math_max_ret do
        p48:AddPiece();
    end;

    local table_create_ret = table.create(v54);

    for i, v in ipairs(p48.Pieces) do
        local v56 = (i - 1) * v55;
        local v57;

        if i <= math_max_ret then
            v57 = v56 <= p50;
        else
            v57 = false;
        end;

        if v57 ~= v.Shown then
            v.Shown = v57;
            local v58;

            if v57 then
                v58 = p48.Holder or nil;
            else
                v58 = nil;
            end;

            v.Model.Parent = v58;
        end;

        if v57 then
            local v59 = i % 2 == 0 and CFrame.Angles(0, 1.5707963267948966, 0) or CFrame.identity;
            local v60, v61 = p49:At((math.min(v56 + p48.Span / 2, p50)));
            v.Mesh.CFrame = Frame(v60, v61, p51);
            local v62 = v54;
            local v63 = i;

            for i2 = v54, 1, -1 do
                local v64 = v56 + (Rest[i2].Y - Rest[v54].Y);
                local v65, v66 = p49:At((math.min(v64, p50)));
                local v67;
                v67, p51 = Frame(v65, v66, p51);
                local v68;

                if v64 <= p50 then
                    local v69 = v63 * 100 + i2;
                    local v70 = p48.Popped[v69];

                    if not v70 then
                        v70 = p48.Instant and (-1 / 0) or p52;
                        p48.Popped[v69] = v70;

                        if p53 then
                            p53(v65);
                        end;
                    end;

                    local v71 = CFrame.new(math.sin(v64 * 1.7 - p52 * 5) * 0.035 * p48.Scale, 0, 0) * CFrame.Angles(0, math.sin(v64 * 0.9 - p52 * 4) * 0.28, 0);
                    local v72 = p52 - v70;

                    if v72 < 0.22 then
                        local v73 = (1 - v72 / 0.22) ^ 3;
                        v71 = v71 * CFrame.new(v73 * 0.28 * p48.Scale, 0, 0) * CFrame.Angles(v73 * 0.7, v73 * 2.6, 0);
                    end;

                    table_create_ret[i2] = v67 * v59 * v71 * Rest[i2].Rotation;
                    v62 = i2;
                    v68 = v62;
                    local v74 = v62;
                    v62 = v68;
                    v74 = v68;
                else
                    local v75 = (v62 - i2) % 2 == 1 and CFrame.Angles(0, 1.5707963267948966, 0) or CFrame.identity;
                    table_create_ret[i2] = v67 * v59 * v75 * Rest[i2].Rotation;
                    v68 = i2;
                end;
            end;

            for i2, v2 in ipairs(v.Bones) do
                v2.WorldCFrame = table_create_ret[i2];
            end;
        end;
    end;
end;

function u37.Hide(p76) -- Line: 213
    for _, v in ipairs(p76.Pieces) do
        if v.Shown then
            v.Shown = false;
            v.Model.Parent = nil;
        end;
    end;
end;

function u37.ResetPops(p77) -- Line: 222
    table.clear(p77.Popped);
end;

function u37.Destroy(p78) -- Line: 226
    for _, v in ipairs(p78.Pieces) do
        v.Model:Destroy();
    end;

    p78.Holder:Destroy();
end;

local u79 = nil;
local u80 = nil;

function u1.Pop(p81: vector) -- Line: 238
    -- upvalues: u79 (ref), TheEqual (copy), u80 (ref)
    if not (u79 and u79.Parent) then
        u79 = Instance.new("Part");
        u79.Anchored = true;
        u79.CanCollide = false;
        u79.CanQuery = false;
        u79.CanTouch = false;
        u79.Transparency = 1;
        u79.Size = Vector3.new(0.1, 0.1, 0.1);
        u79.Parent = workspace.Ignore.Visuals;
        local v82 = TheEqual.ChainHead.Impact:Clone();
        v82.Parent = u79;
        u80 = {};

        for _, descendant in ipairs(v82:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.LockedToPart = false;
                table.insert(u80, descendant);
            end;
        end;
    end;

    u79.CFrame = CFrame.new(p81);

    for _, v in ipairs(u80) do
        local v83 = (v:GetAttribute("EmitCount") or 3) * 0.2;
        local math_floor_ret = math.floor(v83);
        v:Emit((math.max(math_floor_ret, 1)));
    end;
end;

local u84 = {};
local u85 = {};

function u1.SetHeld(p86: userdata, p87: boolean) -- Line: 269
    -- upvalues: u85 (copy)
    u85[p86] = p87 or nil;
end;

local function Build(p88: userdata) -- Line: 273
    -- upvalues: Color3_fromRGB_ret3 (copy), u84 (copy), u1 (copy)
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Parent = workspace.Ignore.Visuals;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret3;
    PointLight.Range = 14;
    PointLight.Brightness = 1.5;
    PointLight.Parent = Part;
    u84[p88] = {
        Rig = u1.NewRig(workspace.Ignore.Visuals),
        Route = u1.NewPath(),
        Glow = Part,
        Born = os.clock()
    };
end;

local function Remove(p89) -- Line: 288
    -- upvalues: u84 (copy)
    local v90 = u84[p89];

    if not v90 then
        return;
    end;

    u84[p89] = nil;
    v90.Rig:Destroy();
    v90.Glow:Destroy();
end;

local function Hand(p91: userdata) -- Line: 296
    local v92 = p91:FindFirstChild("Right Arm");

    if v92 then
        return (v92.CFrame * CFrame.new(0, -1, 0)).Position;
    end;

    local HumanoidRootPart = p91:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart then
        HumanoidRootPart = HumanoidRootPart.Position;
    end;

    return HumanoidRootPart;
end;

RunService.RenderStepped:Connect(function() -- Line: 303
    -- upvalues: u84 (copy), Build (copy), u85 (copy), u1 (copy)
    for _, child in ipairs(workspace.Entities:GetChildren()) do
        local EqualLink = child:FindFirstChild("EqualLink");

        if EqualLink and (EqualLink:IsA("ObjectValue") and not u84[EqualLink]) then
            Build(EqualLink);
        end;
    end;

    local os_clock_ret = os.clock();
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i, v in pairs(u84) do
        local Parent = i.Parent;
        local Value = i.Value;
        local u93 = Parent and Parent.Parent;

        if u93 then
            local v94 = Parent:FindFirstChild("Right Arm");

            if v94 then
                u93 = (v94.CFrame * CFrame.new(0, -1, 0)).Position;
            else
                u93 = Parent:FindFirstChild("HumanoidRootPart");

                if u93 then
                    u93 = u93.Position;
                end;
            end;
        end;

        local v95 = Value and Value.Parent and (Value:FindFirstChild("Torso") or Value:FindFirstChild("HumanoidRootPart"));

        if u93 and v95 then
            local Position = v95.Position;

            if u85[Parent] or (workspace_CurrentCamera.CFrame.Position - u93).Magnitude > 220 then
                if u85[Parent] then
                    v.Born = os_clock_ret - 0.5;
                    v.Rig.Instant = true;
                end;

                v.Rig:Hide();
            else
                local u96 = v.Rig.Instant and -1 or os_clock_ret - v.Born - 0.5;
                v.Route:Build(function(p97) -- Line: 327
                    -- upvalues: u1 (ref), u93 (copy), Position (copy), os_clock_ret (copy), u96 (copy)
                    return u1.Flow(u93, Position, p97, os_clock_ret) + u1.Shock(u93, Position, p97, u96);
                end);
                local math_clamp_ret = math.clamp((os_clock_ret - v.Born) / 0.5, 0, 1);
                local v98 = (Position - u93):Cross(Vector3.new(0, 1, 0));
                local v99;

                if v.Rig.Instant then
                    v99 = nil;
                else
                    v99 = u1.Pop or nil;
                end;

                v.Rig:Draw(v.Route, v.Route.Total * math_clamp_ret, v98.Magnitude > 0.01 and v98.Unit or Vector3.new(1, 0, 0), os_clock_ret, v99);
                v.Glow.CFrame = CFrame.new(v.Route:At(v.Route.Total / 2));
                v.Glow.PointLight.Brightness = math.sin(os_clock_ret * 4) * 0.4 + 1.2;
            end;
        else
            local v100 = u84[i];

            if v100 then
                u84[i] = nil;
                v100.Rig:Destroy();
                v100.Glow:Destroy();
            end;
        end;
    end;
end);

return u1;
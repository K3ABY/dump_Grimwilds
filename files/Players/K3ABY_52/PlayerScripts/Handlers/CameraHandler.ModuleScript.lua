-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local u1 = {
    Radius = 1.25,
    Cell = 16,
    MaxCells = 512,
    Batch = 2500,
    Budget = 0.002,
    Rebuild = 2,
    MaxTransparency = 0.5,
    MinLongest = 1.2,
    MinMiddle = 0.4,
    Rise = 2.5,
    Occlude = 0.8,
    OccludeIn = 12,
    OccludeOut = 5,
    OccludeEvery = 0.1,
    OccludeHits = 8,
    MaxReach = 500,
    FloorClear = 1.2,
    GroupParts = 40,
    GroupSize = 40,
    InsidePad = 0.3,
    InsideMax = 60,
    FollowRadius = 1,
    FollowPad = 0.2,
    FollowMin = 1,
    FollowRelease = 6,
    FadeStart = 2,
    FadeFull = 0.5,
    WallAttribute = "CameraWall",
    BoxClear = 60,
    Folders = { "Players", "Enemies", "Allies" }
};
local u2 = {};
u2.__index = u2;

local function same(p3, p4) -- Line: 40
    local v5;

    if (p3.Position - p4.Position).Magnitude < 0.001 and p3.LookVector:Dot(p4.LookVector) > 0.999999 then
        v5 = p3.UpVector:Dot(p4.UpVector) > 0.999999;
    else
        v5 = false;
    end;

    return v5;
end;

local function bounds(p6) -- Line: 44
    local CFrame = p6.CFrame;
    local v7 = p6.Size / 2;
    local RightVector = CFrame.RightVector;
    local UpVector = CFrame.UpVector;
    local LookVector = CFrame.LookVector;
    local v8 = math.abs(RightVector.X) * v7.X + math.abs(UpVector.X) * v7.Y + math.abs(LookVector.X) * v7.Z;
    local v9 = math.abs(RightVector.Y) * v7.X + math.abs(UpVector.Y) * v7.Y + math.abs(LookVector.Y) * v7.Z;
    local v10 = math.abs(RightVector.Z) * v7.X + math.abs(UpVector.Z) * v7.Y + math.abs(LookVector.Z) * v7.Z;
    local Vector3_new_ret = Vector3.new(v8, v9, v10);

    return CFrame.Position - Vector3_new_ret, CFrame.Position + Vector3_new_ret;
end;

local function segmentHits(p11, p12, p13, p14) -- Line: 56
    local v15 = p12 - p11;
    local v16 = 0;
    local v17 = 1;

    for _, v in { "X", "Y", "Z" } do
        local v18 = p11[v];
        local v19 = v15[v];
        local v20 = p13[v];
        local v21 = p14[v];

        if math.abs(v19) < 1e-6 then
            if v18 < v20 or v21 < v18 then
                return false;
            end;
        else
            local v22 = (v20 - v18) / v19;
            local v23 = (v21 - v18) / v19;

            if v23 >= v22 then
                local v24 = v22;
                v22 = v23;
                v23 = v24;
            end;

            v16 = math.max(v16, v23);
            v17 = math.min(v17, v22);

            if v17 < v16 then
                return false;
            end;
        end;
    end;

    return true;
end;

local function blocks(p25, p26) -- Line: 81
    -- upvalues: u1 (copy)
    if p25.Transparency > u1.MaxTransparency or p25.Name == "CameraPart" then
        return false;
    end;

    local Size = p25.Size;
    local X = Size.X;
    local Y = Size.Y;
    local Z = Size.Z;
    local math_max_ret = math.max(X, Y, Z);
    local v27 = X + Y + Z - math_max_ret - math.min(X, Y, Z);

    if math_max_ret < u1.MinLongest or v27 < u1.MinMiddle then
        return false;
    end;

    while p25 and p25 ~= p26 do
        if p25:GetAttribute("CameraIgnore") or (p25:GetAttribute("StageFrame") or p25.Name == "Spawns") then
            return false;
        end;

        p25 = p25.Parent;
    end;

    return true;
end;

local function isWall(p28, p29) -- Line: 102
    -- upvalues: u1 (copy)
    if not p28:IsA("BasePart") then
        return false;
    end;

    while p28 and p28 ~= p29 do
        if p28:GetAttribute(u1.WallAttribute) then
            return true;
        end;

        p28 = p28.Parent;
    end;

    return false;
end;

local function boxEntry(p30, p31, p32, p33, p34) -- Line: 116
    local CFrame = p30.CFrame;
    local v35 = CFrame:PointToObjectSpace(p31);
    local v36 = CFrame:VectorToObjectSpace(p32);
    local v37 = p30.Size / 2;
    local v38 = v37 + Vector3.new(1, 1, 1) * p34;

    if math.abs(v35.X) <= v38.X and math.abs(v35.Y) <= v38.Y then
        if math.abs(v35.Z) > v38.Z then
            v37 = v38;
        end;
    else
        v37 = v38;
    end;

    local v39 = 0;

    for _, v in { "X", "Y", "Z" } do
        local v40 = v35[v];
        local v41 = v36[v];
        local v42 = v37[v];

        if math.abs(v41) < 1e-6 then
            if v42 < math.abs(v40) then
                return nil;
            end;
        else
            local v43 = (-v42 - v40) / v41;
            local v44 = (v42 - v40) / v41;

            if v44 >= v43 then
                local v45 = v43;
                v43 = v44;
                v44 = v45;
            end;

            v39 = math.max(v39, v44);
            p33 = math.min(p33, v43);

            if p33 < v39 then
                return nil;
            end;
        end;
    end;

    return v39;
end;

function u2.new() -- Line: 147
    -- upvalues: u2 (copy), RunService (copy)
    local u46 = setmetatable({}, u2);
    u46.Grid = {};
    u46.Large = {};
    u46.GridMap = nil;
    u46.Job = nil;
    u46.Dirty = false;
    u46.DirtyAt = 0;
    u46.Watched = nil;
    u46.Connections = {};
    u46.Desired = nil;
    u46.Applied = nil;
    u46.AppliedCamera = nil;
    u46.Stamp = 0;
    u46.Walls = {};
    u46.WallsModel = nil;
    u46.FollowLimit = (1 / 0);
    u46.Occluded = {};
    u46.Blocking = {};
    u46.NextOcclude = 0;
    u46.Params = RaycastParams.new();
    u46.Params.FilterType = Enum.RaycastFilterType.Include;
    RunService:BindToRenderStep("StageCameraRestore", Enum.RenderPriority.First.Value, function() -- Line: 169
        -- upvalues: u46 (copy)
        u46:Restore();
    end);
    RunService:BindToRenderStep("StageCameraCollide", Enum.RenderPriority.Last.Value, function(p47) -- Line: 172
        -- upvalues: u46 (copy)
        u46:Step(p47);
    end);

    return u46;
end;

function u2.Restore(p48) -- Line: 178
    local Applied = p48.Applied;
    local AppliedCamera = p48.AppliedCamera;
    p48.Applied = nil;

    if Applied and (AppliedCamera and AppliedCamera == workspace.CurrentCamera) then
        local CFrame = AppliedCamera.CFrame;
        local v49;

        if (CFrame.Position - Applied.Position).Magnitude < 0.001 and CFrame.LookVector:Dot(Applied.LookVector) > 0.999999 then
            v49 = CFrame.UpVector:Dot(Applied.UpVector) > 0.999999;
        else
            v49 = false;
        end;

        if v49 then
            AppliedCamera.CFrame = p48.Desired;
        end;
    end;
end;

function u2.GetDesired(p50, p51) -- Line: 186
    local v52 = p51 or workspace.CurrentCamera;

    if p50.Applied and p50.AppliedCamera == v52 then
        local CFrame = v52.CFrame;
        local Applied = p50.Applied;
        local v53;

        if (CFrame.Position - Applied.Position).Magnitude < 0.001 and CFrame.LookVector:Dot(Applied.LookVector) > 0.999999 then
            v53 = CFrame.UpVector:Dot(Applied.UpVector) > 0.999999;
        else
            v53 = false;
        end;

        if v53 then
            return p50.Desired;
        end;
    end;

    return v52.CFrame;
end;

function u2.Reset(p54) -- Line: 194
    p54.Blocking = {};
    p54.NextOcclude = 0;
end;

function u2.MapModel(p55, p56) -- Line: 199
    for _, child in p56:GetChildren() do
        if child:IsA("Model") then
            return child;
        end;
    end;

    return nil;
end;

function u2.Watch(u57, p58) -- Line: 208
    if u57.Watched == p58 then
        return;
    end;

    for _, v in u57.Connections do
        v:Disconnect();
    end;

    table.clear(u57.Connections);
    u57.Watched = p58;
    table.insert(u57.Connections, p58.DescendantAdded:Connect(function(p59) -- Line: 223
        -- upvalues: u57 (copy)
        if p59:IsA("BasePart") then
            u57.Dirty = true;
            u57.DirtyAt = os.clock();
        end;

        u57:AddWall(p59);
    end));
    table.insert(u57.Connections, p58.DescendantRemoving:Connect(function(p60) -- Line: 217, Name: changed
        -- upvalues: u57 (copy)
        if p60:IsA("BasePart") then
            u57.Dirty = true;
            u57.DirtyAt = os.clock();
        end;
    end));
end;

function u2.AddWall(p61, p62) -- Line: 230
    -- upvalues: isWall (copy)
    local WallsModel = p61.WallsModel;

    if WallsModel and (p62:IsDescendantOf(WallsModel) and isWall(p62, WallsModel)) then
        table.insert(p61.Walls, p62);
    end;
end;

function u2.BuildWalls(p63, p64) -- Line: 237
    -- upvalues: isWall (copy)
    p63.WallsModel = p64;
    p63.Walls = {};
    p63.FollowLimit = (1 / 0);

    if p64 then
        for _, descendant in p64:GetDescendants() do
            if isWall(descendant, p64) then
                table.insert(p63.Walls, descendant);
            end;
        end;
    end;
end;

function u2.Fade(p65, p66) -- Line: 250
    -- upvalues: Players (copy)
    local v67 = math.floor(p66 * 20 + 0.5) / 20;

    if v67 == (p65.Faded or 0) then
        return;
    end;

    p65.Faded = v67 > 0 and v67 and v67 or nil;
    local Character = Players.LocalPlayer.Character;

    for _, v in Character and Character:GetDescendants() or {} do
        if v:IsA("BasePart") or v:IsA("Decal") then
            v.LocalTransparencyModifier = v67;
        end;
    end;
end;

function u2.Follow(p68, p69, p70, p71) -- Line: 264
    -- upvalues: u1 (copy), boxEntry (copy)
    p68:Watch(p70);
    local v72 = p68:MapModel(p70);

    if v72 ~= p68.WallsModel then
        p68:BuildWalls(v72);
    end;

    local Walls = p68.Walls;

    if #Walls == 0 then
        p68:Fade(0);

        return;
    end;

    local Position = p69.Focus.Position;
    local CFrame = p69.CFrame;
    local v73 = CFrame.Position - Position;
    local Magnitude = v73.Magnitude;

    if Magnitude <= u1.FollowMin then
        p68:Fade(0);

        return;
    end;

    local v74 = v73 / Magnitude;
    local v75 = Magnitude + u1.FollowPad;
    local FollowRadius = u1.FollowRadius;
    local v76 = (1 / 0);

    for i = #Walls, 1, -1 do
        local v77 = Walls[i];
        local v78;

        if v77.Parent then
            local v79 = (v77.Position - Position):Dot(v74);

            if (Position + v74 * math.clamp(v79, 0, v75) - v77.Position).Magnitude <= v77.Size.Magnitude / 2 + FollowRadius then
                local v80 = boxEntry(v77, Position, v74, v75, FollowRadius);

                if v80 and v80 < v76 then
                    v78 = i;
                    v76 = v80;
                else
                    v78 = i;
                end;
            else
                v78 = i;
            end;
        else
            Walls[i] = Walls[#Walls];
            Walls[#Walls] = nil;
            v78 = i;
        end;
    end;

    local v81 = v76 == (1 / 0) and (1 / 0) or math.max(v76 - u1.FollowPad, u1.FollowMin);

    if v81 <= p68.FollowLimit then
        p68.FollowLimit = v81;
    else
        p68.FollowLimit = p68.FollowLimit + (math.min(v81, Magnitude + 1) - p68.FollowLimit) * (1 - math.exp(-p71 * u1.FollowRelease));

        if Magnitude <= p68.FollowLimit then
            p68.FollowLimit = (1 / 0);
        end;
    end;

    local math_min_ret = math.min(Magnitude, p68.FollowLimit);
    p68.Pull = Magnitude - math_min_ret;

    if math_min_ret < u1.FadeStart and math_min_ret < Magnitude then
        p68:Fade((math.clamp((u1.FadeStart - math_min_ret) / (u1.FadeStart - u1.FadeFull), 0, 1)));
    else
        p68:Fade(0);
    end;

    if Magnitude - math_min_ret > 0.01 then
        local v82 = CFrame - v74 * (Magnitude - math_min_ret);
        p69.CFrame = v82;
        p68.Desired = CFrame;
        p68.Applied = v82;
        p68.AppliedCamera = p69;
    end;
end;

function u2.StartBuild(p83, p84, p85) -- Line: 327
    p83.Job = {
        Index = 1,
        Map = p84,
        Model = p85,
        List = p84:GetDescendants(),
        Grid = {},
        Large = {}
    };
    p83.Dirty = false;
end;

function u2.ContinueBuild(p86) -- Line: 332
    -- upvalues: u1 (copy), blocks (copy), bounds (copy)
    local Job = p86.Job;
    local Cell = u1.Cell;
    local math_min_ret = math.min(Job.Index + u1.Batch - 1, #Job.List);
    local os_clock_ret = os.clock();

    for i = Job.Index, math_min_ret do
        local v87 = Job.List[i];
        local v88;

        if v87:IsA("BasePart") and (v87:IsDescendantOf(Job.Map) and blocks(v87, Job.Map)) then
            local v89, v90 = bounds(v87);
            local v91 = {
                Stamp = 0,
                Part = v87,
                Min = v89,
                Max = v90
            };
            local math_floor_ret = math.floor(v89.X / Cell);
            local math_floor_ret2 = math.floor(v90.X / Cell);
            local math_floor_ret3 = math.floor(v89.Y / Cell);
            local math_floor_ret4 = math.floor(v90.Y / Cell);
            local math_floor_ret5 = math.floor(v89.Z / Cell);
            local math_floor_ret6 = math.floor(v90.Z / Cell);

            if (math_floor_ret2 - math_floor_ret + 1) * (math_floor_ret4 - math_floor_ret3 + 1) * (math_floor_ret6 - math_floor_ret5 + 1) > u1.MaxCells then
                table.insert(Job.Large, v91);
                v88 = i;
            else
                v88 = i;

                for i2 = math_floor_ret, math_floor_ret2 do
                    local v92 = i2;

                    for i3 = math_floor_ret3, math_floor_ret4 do
                        local v93 = i3;

                        for i4 = math_floor_ret5, math_floor_ret6 do
                            local Vector3_new_ret = Vector3.new(v92, v93, i4);
                            local v94 = Job.Grid[Vector3_new_ret];

                            if not v94 then
                                v94 = {};
                                Job.Grid[Vector3_new_ret] = v94;
                            end;

                            table.insert(v94, v91);
                            local _ = i4;
                        end;
                    end;
                end;
            end;
        else
            v88 = i;
        end;

        if v88 % 50 == 0 and os.clock() - os_clock_ret > u1.Budget then
            math_min_ret = v88;
            break;
        end;
    end;

    Job.Index = math_min_ret + 1;

    if Job.Index > #Job.List then
        p86.Grid = Job.Grid;
        p86.Large = Job.Large;
        p86.GridMap = Job.Model;
        p86.Job = nil;
    end;
end;

function u2.UpdateGrid(p95, p96) -- Line: 378
    -- upvalues: u1 (copy)
    local v97 = p95:MapModel(p96);

    if p95.Job and p95.Job.Model ~= v97 then
        p95.Job = nil;
    end;

    if not p95.Job then
        if v97 == p95.GridMap then
            if p95.Dirty and os.clock() - p95.DirtyAt >= u1.Rebuild then
                p95:StartBuild(p96, v97);
            end;
        else
            p95.Grid = {};
            p95.Large = {};
            p95.GridMap = nil;
            p95:Reset();
            p95:StartBuild(p96, v97);
        end;
    end;

    if p95.Job then
        p95:ContinueBuild();
    end;
end;

function u2.Candidates(p98, u99, u100) -- Line: 399
    -- upvalues: u1 (copy), segmentHits (copy)
    local u101 = Vector3.new(1, 1, 1) * (u1.Radius + 0.1);
    local Cell = u1.Cell;
    p98.Stamp = p98.Stamp + 1;
    local Stamp = p98.Stamp;
    local u102 = {};

    local function consider(p103) -- Line: 406
        -- upvalues: Stamp (copy), segmentHits (ref), u99 (copy), u100 (copy), u101 (copy), u102 (copy)
        if p103.Stamp ~= Stamp then
            p103.Stamp = Stamp;

            if p103.Part.Parent and segmentHits(u99, u100, p103.Min - u101, p103.Max + u101) then
                table.insert(u102, p103.Part);
            end;
        end;
    end;

    local math_ceil_ret = math.ceil((u100 - u99).Magnitude / Cell);
    local math_max_ret = math.max(1, math_ceil_ret);
    local v104 = u99;
    local v105 = {};

    for i = 1, math_max_ret do
        local v106 = u99:Lerp(u100, i / math_max_ret);
        local v107 = v104:Min(v106) - u101;
        local v108 = v104:Max(v106) + u101;
        local _ = i;
        v104 = v106;

        for i2 = math.floor(v107.X / Cell), math.floor(v108.X / Cell) do
            local v109 = i2;
            v106 = v104;

            for i3 = math.floor(v107.Y / Cell), math.floor(v108.Y / Cell) do
                local v110 = i3;
                v104 = v106;

                for i4 = math.floor(v107.Z / Cell), math.floor(v108.Z / Cell) do
                    local Vector3_new_ret = Vector3.new(v109, v110, i4);
                    local v111;

                    if v105[Vector3_new_ret] then
                        v106 = v104;
                        v111 = i4;
                    else
                        v105[Vector3_new_ret] = true;
                        local v112 = p98.Grid[Vector3_new_ret];

                        if v112 then
                            v111 = i4;

                            for _, v in v112 do
                                if v.Stamp ~= Stamp then
                                    v.Stamp = Stamp;

                                    if v.Part.Parent and segmentHits(u99, u100, v.Min - u101, v.Max + u101) then
                                        table.insert(u102, v.Part);
                                    end;
                                end;
                            end;

                            v106 = v104;
                        else
                            v106 = v104;
                            v111 = i4;
                        end;
                    end;

                    v104 = v106;
                end;

                v106 = v104;
            end;

            v104 = v106;
        end;
    end;

    for _, v in p98.Large do
        if v.Stamp ~= Stamp then
            v.Stamp = Stamp;

            if v.Part.Parent and segmentHits(u99, u100, v.Min - u101, v.Max + u101) then
                table.insert(u102, v.Part);
            end;
        end;
    end;

    return u102;
end;

local function offStage(p113) -- Line: 444
    -- upvalues: u1 (copy)
    local Attribute = p113:GetAttribute("Health");

    if type(Attribute) == "number" and Attribute <= 0 then
        return true;
    end;

    local LoadingBox = workspace:FindFirstChild("LoadingBox");
    local v114;

    if LoadingBox == nil or p113.PrimaryPart == nil then
        v114 = false;
    else
        v114 = (p113.PrimaryPart.Position - LoadingBox:GetPivot().Position).Magnitude < u1.BoxClear;
    end;

    return v114;
end;

function u2.Targets(p115) -- Line: 454
    -- upvalues: u1 (copy), offStage (copy)
    local v116 = {};

    for _, v in u1.Folders do
        local v117 = workspace:FindFirstChild(v);

        for _, v2 in v117 and v117:GetChildren() or {} do
            if v2:IsA("Model") and (v2.PrimaryPart and not (v2:GetAttribute("Dead") or (v2:GetAttribute("OffBoard") or (v2:GetAttribute("AimNoBody") or (v2:GetAttribute("InWell") or offStage(v2)))))) then
                local Attribute = v2:GetAttribute("CameraAim");
                local v118;

                if type(Attribute) == "string" then
                    v118 = v2:FindFirstChild(Attribute) or nil;
                else
                    v118 = nil;
                end;

                if not (v118 and (v118:IsA("BasePart") and v118)) then
                    v118 = v2.PrimaryPart;
                end;

                local Position = v118.Position;
                local v119 = Position.Y - 3;
                table.insert(v116, {
                    Point = Position,
                    Floor = v119,
                    Model = v2
                });
                local v120 = {
                    Point = Position + Vector3.new(0, u1.Rise, 0),
                    Floor = v119,
                    Model = v2
                };
                table.insert(v116, v120);
            end;
        end;
    end;

    return v116;
end;

function u2.Group(p121, p122, p123) -- Line: 472
    -- upvalues: u1 (copy)
    local Parent = p122.Parent;

    if Parent and (Parent:IsA("Model") and (Parent ~= p123 and Parent:IsDescendantOf(p123))) then
        local _, v124 = Parent:GetBoundingBox();

        if v124.Magnitude <= u1.GroupSize then
            local v125 = {};

            for _, descendant in Parent:GetDescendants() do
                if descendant:IsA("BasePart") then
                    table.insert(v125, descendant);

                    if #v125 > u1.GroupParts then
                        return { p122 };
                    end;
                end;
            end;

            return v125;
        end;
    end;

    return { p122 };
end;

function u2.Block(p126, p127, p128, p129) -- Line: 492
    if p129[p127] then
        return;
    end;

    for _, v in p126:Group(p127, p128) do
        p129[v] = true;
    end;
end;

function u2.FindBlocking(p130, p131, p132) -- Line: 501
    -- upvalues: u1 (copy)
    local Position = p131.CFrame.Position;
    local InsidePad = u1.InsidePad;
    local v133 = {};

    for _, v in p130:Targets() do
        if (v.Point - Position).Magnitude <= u1.MaxReach then
            local v134 = p130:Candidates(Position, v.Point);

            if #v134 > 0 then
                local v135 = v;

                for _, v2 in v134 do
                    local v136 = v2.CFrame:PointToObjectSpace(Position);
                    local v137 = v2.Size / 2 + Vector3.new(1, 1, 1) * InsidePad;

                    if math.max(v2.Size.X, v2.Size.Y, v2.Size.Z) <= u1.InsideMax and (math.abs(v136.X) <= v137.X and (math.abs(v136.Y) <= v137.Y and math.abs(v136.Z) <= v137.Z)) then
                        p130:Block(v2, p132, v133);
                    end;
                end;

                local v138 = {};

                for _, v2 in v134 do
                    if not v2.CanQuery then
                        v2.CanQuery = true;
                        table.insert(v138, v2);
                    end;
                end;

                local table_clone_ret = table.clone(v134);
                local v139 = v135.Point - Position;

                for i = 1, u1.OccludeHits do
                    p130.Params.FilterDescendantsInstances = table_clone_ret;
                    local v140 = workspace:Raycast(Position, v139, p130.Params);

                    if not v140 then
                        break;
                    end;

                    local Instance = v140.Instance;

                    if v140.Position.Y > v135.Floor + u1.FloorClear then
                        p130:Block(Instance, p132, v133);
                    end;

                    local table_find_ret = table.find(table_clone_ret, Instance);

                    if not table_find_ret then
                        break;
                    end;

                    table.remove(table_clone_ret, table_find_ret);
                    local _ = i;
                end;

                for _, v2 in v138 do
                    v2.CanQuery = false;
                end;
            end;
        end;
    end;

    p130:FindOccluders(Position, v133);

    return v133;
end;

function u2.FindOccluders(p141, p142, p143) -- Line: 556
    local Enemies = workspace:FindFirstChild("Enemies");
    local v144 = {};

    for _, v in Enemies and Enemies:GetChildren() or {} do
        if v:IsA("Model") and v:GetAttribute("Occluder") then
            table.insert(v144, v);
        end;
    end;

    if #v144 == 0 then
        return;
    end;

    local v145 = p141:Targets();
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;

    for _, v in v144 do
        local v146 = v;
        local v147 = {};
        local v148 = {};

        for _, descendant in v:GetDescendants() do
            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                table.insert(v147, descendant);

                if not descendant.CanQuery then
                    descendant.CanQuery = true;
                    table.insert(v148, descendant);
                end;
            end;
        end;

        RaycastParams_new_ret.FilterDescendantsInstances = v147;
        local v149 = false;

        for _, v2 in v145 do
            if v2.Model ~= v146 and workspace:Raycast(p142, v2.Point - p142, RaycastParams_new_ret) then
                v149 = true;
                break;
            end;
        end;

        for _, v2 in v148 do
            v2.CanQuery = false;
        end;

        if v149 then
            local Attribute = v146:GetAttribute("Occluder");
            local v150 = type(Attribute) == "number" and Attribute and Attribute or 0.6;

            for _, v2 in v147 do
                p143[v2] = v150;
            end;
        end;
    end;
end;

function u2.SetOcclusion(p151, p152, p153) -- Line: 602
    p152.LocalTransparencyModifier = p153;

    for _, child in p152:GetChildren() do
        if child:IsA("Decal") or child:IsA("Texture") then
            child.LocalTransparencyModifier = p153;
        end;
    end;
end;

function u2.UpdateOcclusion(p154, p155) -- Line: 611
    -- upvalues: u1 (copy)
    local Occluded = p154.Occluded;
    local Blocking = p154.Blocking;

    for i in Blocking do
        if not Occluded[i] and i.LocalTransparencyModifier == 0 then
            Occluded[i] = 0;
        end;
    end;

    for i, v in Occluded do
        if i.Parent and math.abs(i.LocalTransparencyModifier - v) <= 0.001 then
            local v156 = Blocking[i] and (type(Blocking[i]) == "number" and Blocking[i] or (u1.Occlude or 0)) or 0;
            local v157 = v + (v156 - v) * (1 - math.exp(-p155 * (Blocking[i] and u1.OccludeIn or u1.OccludeOut)));

            if v156 == 0 and v157 < 0.01 then
                p154:SetOcclusion(i, 0);
                Occluded[i] = nil;
            else
                p154:SetOcclusion(i, v157);
                Occluded[i] = v157;
            end;
        else
            Occluded[i] = nil;
        end;
    end;
end;

function u2.Step(p158, p159) -- Line: 637
    -- upvalues: u1 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Map = workspace:FindFirstChild("Map");
    local v160;

    if Map then
        v160 = Map:FindFirstChild("CameraPart");
    else
        v160 = Map;
    end;

    if workspace_CurrentCamera and (Map and workspace_CurrentCamera.CameraType == Enum.CameraType.Custom) then
        p158:Reset();
        p158:UpdateOcclusion(p159);
        p158:Follow(workspace_CurrentCamera, Map, p159);

        return;
    end;

    if p158.Faded then
        p158:Fade(0);
    end;

    if workspace_CurrentCamera and workspace_CurrentCamera:GetAttribute("NoOcclusion") then
        p158:Reset();
        p158:UpdateOcclusion(p159);

        return;
    end;

    if not (workspace_CurrentCamera and (v160 and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable)) then
        p158:Reset();
        p158:UpdateOcclusion(p159);

        return;
    end;

    p158:Watch(Map);
    p158:UpdateGrid(Map);

    if p158.GridMap and os.clock() >= p158.NextOcclude then
        p158.NextOcclude = os.clock() + u1.OccludeEvery;
        p158.Blocking = p158:FindBlocking(workspace_CurrentCamera, p158.GridMap);
    end;

    p158:UpdateOcclusion(p159);
end;

return u2.new();
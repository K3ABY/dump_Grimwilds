-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(128, 222, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(10, 22, 36);
local CFrame_Angles_ret = CFrame.Angles(0, 3.141592653589793, 0);
local u1 = {
    B = Color3.fromRGB(60, 160, 255),
    R = Color3.fromRGB(255, 70, 50),
    G = Color3.fromRGB(60, 230, 110),
    Y = Color3.fromRGB(255, 200, 40)
};
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 160, 180);
local v2 = {};
local u3 = nil;

local function getRigs() -- Line: 35
    -- upvalues: u3 (ref)
    if not u3 then
        u3 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    return u3;
end;

local function template(p4) -- Line: 42
    -- upvalues: FX (copy)
    local Races = FX.Skills:FindFirstChild("Races");

    if Races then
        Races = Races:FindFirstChild(p4);
    end;

    return Races;
end;

local function rootOf(p5) -- Line: 47
    if p5 then
        p5 = p5:FindFirstChild("HumanoidRootPart") or p5.PrimaryPart;
    end;

    return p5;
end;

local function present(p6) -- Line: 51
    local v7;

    if p6 == nil then
        v7 = false;
    else
        v7 = p6:IsDescendantOf(workspace);
    end;

    return v7;
end;

local function isLocal(p8) -- Line: 55
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;
    local v9;

    if p8 == nil or LocalPlayer == nil then
        v9 = false;
    else
        v9 = LocalPlayer.Character == p8;
    end;

    return v9;
end;

local function setHidden(p10, p11) -- Line: 60
    for _, descendant in p10:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p11 and 1 or 0;
        end;
    end;

    if p10:IsA("BasePart") then
        p10.LocalTransparencyModifier = p11 and 1 or 0;
    end;
end;

local function inside(p12, p13) -- Line: 71
    local v14;

    if p12 == nil then
        v14 = false;
    else
        v14 = p12:IsDescendantOf(p13);
    end;

    return v14;
end;

local function crowClone(p15) -- Line: 75
    -- upvalues: CollectionService (copy)
    local v16 = p15:Clone();
    CollectionService:RemoveTag(v16, "GWRaceRig");

    for _, descendant in v16:GetDescendants() do
        if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
            local Part0 = descendant.Part0;
            local v17;

            if Part0 == nil then
                v17 = false;
            else
                v17 = Part0:IsDescendantOf(v16);
            end;

            if v17 then
                local Part1 = descendant.Part1;
                local v18;

                if Part1 == nil then
                    v18 = false;
                else
                    v18 = Part1:IsDescendantOf(v16);
                end;

                if not v18 then
                    descendant:Destroy();
                end;
            else
                descendant:Destroy();
            end;
        elseif descendant:IsA("Constraint") then
            local Attachment0 = descendant.Attachment0;
            local v19;

            if Attachment0 == nil then
                v19 = false;
            else
                v19 = Attachment0:IsDescendantOf(v16);
            end;

            if v19 then
                local Attachment1 = descendant.Attachment1;
                local v20;

                if Attachment1 == nil then
                    v20 = false;
                else
                    v20 = Attachment1:IsDescendantOf(v16);
                end;

                if not v20 then
                    descendant:Destroy();
                end;
            else
                descendant:Destroy();
            end;
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = false;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 0;
        end;
    end;

    local v21 = v16.PrimaryPart or v16:FindFirstChild("Handle");

    if not v21 then
        v16:Destroy();

        return nil;
    end;

    v16.PrimaryPart = v21;
    v21.Anchored = true;
    v16.Name = "CrowFamiliar";
    v16:PivotTo(p15:GetPivot());
    v16.Parent = workspace;

    return v16;
end;

local function loadTracks(p22, p23) -- Line: 108
    local v24 = p22:FindFirstChildOfClass("AnimationController");

    if v24 then
        v24 = v24:FindFirstChildOfClass("Animator");
    end;

    local Animations = p22:FindFirstChild("Animations");
    local v25 = {};

    if not (v24 and Animations) then
        return v25;
    end;

    for _, v in p23 do
        local v26 = Animations:FindFirstChild(v);

        if v26 then
            local success, result = pcall(v24.LoadAnimation, v24, v26);

            if success then
                v25[v] = result;
            end;
        end;
    end;

    return v25;
end;

local function bezier(p27, p28, p29, p30) -- Line: 128
    local v31 = 1 - p30;

    return p27 * (v31 * v31) + p28 * (2 * v31 * p30) + p29 * (p30 * p30);
end;

local function steer(p32, p33, p34, p35, p36) -- Line: 133
    -- upvalues: CFrame_Angles_ret (copy)
    local Pivot = p32:GetPivot();
    local Vector3_new_ret = Vector3.new(p34.X, p34.Y * 0.45, p34.Z);

    if Vector3_new_ret.Magnitude < 0.001 then
        p32:PivotTo(CFrame.new(p33) * Pivot.Rotation);

        return;
    end;

    local v37 = CFrame.lookAt(p33, p33 + Vector3_new_ret) * (p32:GetAttribute("FacesNegZ") and CFrame.identity or CFrame_Angles_ret);
    p32:PivotTo(CFrame.new(p33) * Pivot.Rotation:Lerp(v37.Rotation, (math.min(1, p35 * p36))));
end;

local function flyTo(p38, p39, p40, p41, p42, p43, p44) -- Line: 144
    -- upvalues: RunService (copy), GameSpeed (copy), steer (copy)
    local v45 = p39;
    local v46 = 0;

    while v46 < p42 and p38.Parent do
        local v47 = RunService.Heartbeat:Wait();
        local v48 = v46 + v47 * GameSpeed.Get();
        v46 = math.min(p42, v48);
        local v49 = v46 / p42;
        local v50;

        if typeof(p41) == "function" then
            v50 = p41();
        else
            v50 = p41;
        end;

        local v51 = (v45 + v50) / 2 + Vector3.new(0, p40, 0);
        local v52 = p43(v49);
        local v53 = 1 - v52;
        local v54 = v45 * (v53 * v53) + v51 * (2 * v53 * v52) + v50 * (v52 * v52);
        local v55;

        if p44 and v49 > 0.75 then
            v55 = p44 - v54;
        else
            v55 = v54 - p39;
        end;

        steer(p38, v54, v55, v47, 14);
        p39 = v54;
    end;
end;

local function hover(p56, p57, p58, p59, p60, p61) -- Line: 160
    -- upvalues: RunService (copy), GameSpeed (copy)
    local v62 = 0;

    while v62 < p59 and p56.Parent do
        v62 = v62 + RunService.Heartbeat:Wait() * GameSpeed.Get();
        local v63 = 1 - math.abs(v62 - p61) / 0.12;
        local v64 = math.max(0, v63) * p60;
        local v65 = math.sin(v62 * 18) * 0.04;
        p56:PivotTo(CFrame.new(p57 + p58 * v64 + Vector3.new(0, v65, 0)) * p56:GetPivot().Rotation);
    end;
end;

local function peckPoint(p66, p67) -- Line: 170
    local BoundingBox, v68 = p66:GetBoundingBox();
    local Position = BoundingBox.Position;
    local Vector3_new_ret = Vector3.new(p67.X - Position.X, 0, p67.Z - Position.Z);
    local v69 = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit;
    local v70 = math.min(v68.X, v68.Z) * 0.5;
    local v71 = Position + Vector3.new(0, v68.Y * 0.22, 0);

    return v71 + v69 * (v70 + 0.15) + v69 * 0.75 - Vector3.new(0, 0.5, 0), v71;
end;

local function groundOffset(p72, p73) -- Line: 181
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p72 };
    local v74 = workspace:Raycast(p73.Position, Vector3.new(0, -40, 0), RaycastParams_new_ret);

    if v74 then
        return v74.Position.Y - p73.Position.Y;
    end;

    local BoundingBox, v75 = p72:GetBoundingBox();

    return BoundingBox.Position.Y - v75.Y / 2 - p73.Position.Y;
end;

local function glyphOffset(p76) -- Line: 193
    local v77 = p76 % 16;

    return Vector2.new(v77 % 4 * 256, math.floor(v77 / 4) * 256);
end;

local function shardSlot(p78) -- Line: 198
    return tonumber(string.match(p78.Name, "^Shard(%d)$"));
end;

local function runeRest(p79, p80) -- Line: 202
    local Attribute = p79:GetAttribute("BaseEmissive");
    local v81;

    if p80 then
        v81 = p80:GetAttribute("RuneCharge");
    else
        v81 = p80;
    end;

    local v82 = tonumber(string.match(p79.Name, "^Shard(%d)$"));

    if p80 then
        p80 = p80:GetAttribute("PrismRunes");
    end;

    if Attribute and (v82 and type(p80) == "string") then
        if string.sub(p80, v82, v82) == "" then
            return Attribute * 0.35;
        end;

        return Attribute * (#p80 >= 4 and 2.2 or 1.6);
    end;

    if not (Attribute and (type(v81) == "number" and v82)) then
        return Attribute;
    end;

    if v81 >= 3 then
        return Attribute * 2.2;
    end;

    return Attribute * (v82 <= v81 and 1.6 or 0.35);
end;

local function runeParts(p83) -- Line: 222
    -- upvalues: u3 (ref)
    local u84 = {};
    local u85 = {};

    local function scan(p86) -- Line: 225
        -- upvalues: u85 (copy), u84 (copy)
        if not p86 then
            return;
        end;

        for _, descendant in p86:GetDescendants() do
            if not (u85[descendant] or not (descendant:IsA("BasePart") and descendant:GetAttribute("RuneGlyph")) and descendant.Name ~= "OrbitGlow") then
                u85[descendant] = true;
                table.insert(u84, descendant);
            end;
        end;
    end;

    scan(p83);

    if not u3 then
        u3 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    scan(u3:RigOf(p83));

    return u84;
end;

local function overheadOffset(p87, p88, p89) -- Line: 241
    local v90, v91 = p87:OverheadCenter(p88);

    if not v91 then
        p89 = p89 * 0.5;
    end;

    return v90 + Vector3.new(0, p89, 0);
end;

function v2.RaceBurst(p92, p93, p94, p95) -- Line: 246
    -- upvalues: FX (copy)
    local Races = FX.Skills:FindFirstChild("Races");

    if Races then
        Races = Races:FindFirstChild(p93);
    end;

    if not Races then
        return nil;
    end;

    local v96 = p92:PlaceEffect(Races, workspace.Terrain, p94);
    p92:TriggerEmitters(v96);
    game.Debris:AddItem(v96, p95 or 3);

    return v96;
end;

function v2.RaceCallout(p97, p98, p99, p100, p101) -- Line: 257
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if p98 then
        p98 = p98:FindFirstChild("HumanoidRootPart") or p98.PrimaryPart;
    end;

    if not p98 then
        return;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "RaceCallout";
    BillboardGui.Size = UDim2.new(8, 0, 1.4, 0);
    local v102, v103 = p97:OverheadCenter(p98);
    BillboardGui.StudsOffsetWorldSpace = v102 + Vector3.new(0, v103 and 2.8 or 1.4, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 150;
    BillboardGui.Adornee = p98;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = UDim2.fromScale(0.5, 0.5);
    TextLabel.Size = UDim2.fromScale(0.25, 0.25);
    TextLabel.FontFace = Font.new("rbxassetid://12187606624", Enum.FontWeight.Bold);
    TextLabel.TextScaled = true;
    TextLabel.Text = p99;
    TextLabel.TextColor3 = p100;
    TextLabel.TextStrokeColor3 = p101;
    TextLabel.TextStrokeTransparency = 0.2;
    TextLabel.Parent = BillboardGui;
    BillboardGui.Parent = p98;
    TweenService:Create(TextLabel, GameSpeed.TweenInfo(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(0.62, 0.62)
    }):Play();
    GameSpeed.Delay(1.1, function() -- Line: 284
        -- upvalues: BillboardGui (copy), TweenService (ref), TextLabel (copy), GameSpeed (ref)
        if not BillboardGui.Parent then
            return;
        end;

        TweenService:Create(TextLabel, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            TextTransparency = 1,
            TextStrokeTransparency = 1,
            Position = UDim2.fromScale(0.5, 0.2)
        }):Play();
    end);
    game.Debris:AddItem(BillboardGui, 1.7);
end;

function v2.FamiliarCall(p104, p105, p106) -- Line: 293
    -- upvalues: Players (copy), FX (copy)
    if Players.LocalPlayer and Players.LocalPlayer:GetAttribute("SettingFlock") == "On" then
        return;
    end;

    local v107;

    if p105 then
        v107 = p105:GetAttribute("HonkLoud");
    else
        v107 = p105;
    end;

    local v108 = FX.Sounds:FindFirstChild(p106);

    if type(v107) ~= "number" or (v107 <= 1 or not (v108 and p105.PrimaryPart)) then
        if p105 then
            p105 = p105.PrimaryPart;
        end;

        p104:PlaySound(p106, p105);

        return;
    end;

    local v109 = p104:PrepareSound(v108, p105.PrimaryPart);
    local v110 = v109.Volume * (1 + math.random() * (v107 - 1));
    v109.Volume = math.min(10, v110);
    v109:Play();
    game.Debris:AddItem(v109, (math.max(3, v109.TimeLength / v109.PlaybackSpeed + 0.5)));
end;

function v2.CrowCaw(u111, u112, p113) -- Line: 309
    -- upvalues: GameSpeed (copy)
    local u114 = false;

    local function caw() -- Line: 311
        -- upvalues: u114 (ref), u112 (copy), u111 (copy)
        if u114 or not u112.Parent then
            return;
        end;

        u114 = true;
        u111:FamiliarCall(u112, u112:GetAttribute("CawSound") or "CorvinCaw");
    end;

    if not p113 then
        if not u114 and u112.Parent then
            u114 = true;
            u111:FamiliarCall(u112, u112:GetAttribute("CawSound") or "CorvinCaw");
        end;

        return;
    end;

    local u115 = p113:GetMarkerReachedSignal("Caw"):Connect(caw);
    GameSpeed.Delay(0.35, function() -- Line: 323
        -- upvalues: u115 (copy), u114 (ref), u112 (copy), u111 (copy)
        u115:Disconnect();

        if not u114 then
            if not u112.Parent then
                return;
            end;

            u114 = true;
            u111:FamiliarCall(u112, u112:GetAttribute("CawSound") or "CorvinCaw");
        end;
    end);
end;

local function carryFood(p116, p117) -- Line: 329
    -- upvalues: RunService (copy)
    local Food = p116:FindFirstChild("Food");

    if Food then
        Food = Food:FindFirstChild(p117);
    end;

    local v118;

    if Food then
        v118 = Food:FindFirstChild("Grip");
    else
        v118 = Food;
    end;

    local PrimaryPart = p116.PrimaryPart;

    if PrimaryPart then
        PrimaryPart = PrimaryPart:FindFirstChild("Root");
    end;

    if not (v118 and PrimaryPart) then
        return nil;
    end;

    for _, child in Food:GetChildren() do
        if child:IsA("WeldConstraint") then
            child:Destroy();
        end;
    end;

    Food.Anchored = true;
    Food.Transparency = 0;
    local u119 = v118.CFrame:Inverse();

    local function follow() -- Line: 346
        -- upvalues: Food (copy), PrimaryPart (copy), u119 (copy)
        if Food.Parent and PrimaryPart.Parent then
            Food.CFrame = PrimaryPart.TransformedWorldCFrame * u119;
        end;
    end;

    if Food.Parent and PrimaryPart.Parent then
        Food.CFrame = PrimaryPart.TransformedWorldCFrame * u119;
    end;

    return Food, RunService.RenderStepped:Connect(follow);
end;

local function eatFood(p120, p121) -- Line: 355
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if p121 then
        p121:Disconnect();
    end;

    if not (p120 and p120.Parent) then
        return;
    end;

    local CFrame2 = p120.CFrame;
    p120.Parent = workspace.Terrain;
    p120.CFrame = CFrame2;
    TweenService:Create(p120, GameSpeed.TweenInfo(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Transparency = 1,
        Size = p120.Size * 0.05
    }):Play();
    game.Debris:AddItem(p120, 0.4);
end;

function v2.CorvinDive(u122, u123, u124, p125, u126) -- Line: 369
    -- upvalues: u3 (ref), crowClone (copy), setHidden (copy), loadTracks (copy), CFrame_Angles_ret (copy), FX (copy), peckPoint (copy), flyTo (copy), GameSpeed (copy), hover (copy), carryFood (copy), eatFood (copy)
    local v127;

    if u123 == nil then
        v127 = false;
    else
        v127 = u123:IsDescendantOf(workspace);
    end;

    if v127 then
        local v128;

        if u124 == nil then
            v128 = false;
        else
            v128 = u124:IsDescendantOf(workspace);
        end;

        if v128 then
            if not u3 then
                u3 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
            end;

            local u129 = u3;
            local u130 = u129:RigOf(u123);

            if not (u130 and u130.PrimaryPart) then
                return;
            end;

            local u131 = crowClone(u130);

            if not u131 then
                return;
            end;

            local u132;

            if p125 then
                local v133 = workspace:GetServerTimeNow() - p125;
                u132 = math.clamp(v133, 0, 0.3);
            else
                u132 = 0;
            end;

            u122.CrowFlights = u122.CrowFlights or {};
            u122.CrowFlights[u130] = (u122.CrowFlights[u130] or 0) + 1;
            setHidden(u130, true);
            local u134 = loadTracks(u131, { "Fly", "Peck", "Idle", "Carry" });
            local u135;

            if u131:GetAttribute("FacesNegZ") then
                u135 = CFrame.identity;
            else
                u135 = CFrame_Angles_ret;
            end;

            local u136 = nil;
            local u137 = nil;
            local Races = FX.Skills:FindFirstChild("Races");
            local v138 = Races and Races:FindFirstChild("CrowTrail");

            if v138 then
                v138 = v138:Clone();
            end;

            local u139 = v138;

            if u139 then
                u139.Parent = u131.PrimaryPart;
            end;

            local Pivot = u130:GetPivot();
            u122:RaceBurst("CrowLaunch", Pivot, 3);
            u122:PlaySound("CorvinDive", u131.PrimaryPart);

            if u134.Fly then
                u134.Fly.Looped = true;
                u134.Fly:Play(0.08);
            end;

            local function homePoint() -- Line: 402
                -- upvalues: u130 (copy), u123 (copy), Pivot (ref)
                if u130.Parent then
                    local v140 = u123;
                    local v141;

                    if v140 == nil then
                        v141 = false;
                    else
                        v141 = v140:IsDescendantOf(workspace);
                    end;

                    if v141 then
                        Pivot = u130:GetPivot();
                    end;
                end;

                return Pivot.Position;
            end;

            local function run() -- Line: 409
                -- upvalues: u130 (copy), u123 (copy), Pivot (ref), peckPoint (ref), u124 (copy), flyTo (ref), u131 (copy), u132 (copy), GameSpeed (ref), u135 (copy), u134 (copy), u122 (copy), hover (ref), u126 (copy), u136 (ref), u137 (ref), carryFood (ref), homePoint (copy)
                if u130.Parent then
                    local v142 = u123;
                    local v143;

                    if v142 == nil then
                        v143 = false;
                    else
                        v143 = v142:IsDescendantOf(workspace);
                    end;

                    if v143 then
                        Pivot = u130:GetPivot();
                    end;
                end;

                local Position = Pivot.Position;
                local v144, u145 = peckPoint(u124, Position);
                local math_clamp_ret = math.clamp((v144 - Position).Magnitude * 0.15, 1.5, 4.5);
                local v146 = 0.6 - u132 * GameSpeed.Get();
                flyTo(u131, Position, math_clamp_ret, v144, math.max(0.15, v146), function(p147) -- Line: 413
                    return p147 ^ 1.5;
                end, u145);

                if not u131.Parent then
                    return;
                end;

                local Vector3_new_ret = Vector3.new(u145.X - v144.X, 0, u145.Z - v144.Z);
                local u148 = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret.Unit;
                u131:PivotTo(CFrame.lookAt(v144, v144 + u148) * u135);

                if u134.Peck then
                    u134.Peck:Play(0.06, 1, GameSpeed.Rate());
                end;

                GameSpeed.Delay(0.22, function() -- Line: 425
                    -- upvalues: u124 (ref), u122 (ref), u145 (copy), u148 (ref), u123 (ref)
                    local v149 = u124;
                    local v150;

                    if v149 == nil then
                        v150 = false;
                    else
                        v150 = v149:IsDescendantOf(workspace);
                    end;

                    if not v150 then
                        return;
                    end;

                    u122:RaceBurst("CrowImpact", CFrame.lookAt(u145, u145 - u148), 3);
                    u122:SlashHit(u124, false, false, u123);
                end);
                hover(u131, v144, u148, 0.52, 0.3, 0.18);

                if not u131.Parent then
                    return;
                end;

                local Fly = u134.Fly;

                if u126 then
                    local v151, v152 = carryFood(u131, u126);
                    u136 = v151;
                    u137 = v152;

                    if u136 and u134.Carry then
                        u134.Carry.Looped = true;
                        u134.Carry:Play(0.1);

                        if u134.Fly then
                            u134.Fly:Stop(0.1);
                        end;

                        Fly = u134.Carry;
                    end;
                end;

                GameSpeed.Delay(0.55, function() -- Line: 448
                    -- upvalues: u134 (ref), Fly (ref)
                    if u134.Idle then
                        u134.Idle.Looped = true;
                        u134.Idle:Play(0.2);
                    end;

                    if Fly then
                        Fly:Stop(0.2);
                    end;
                end);
                flyTo(u131, u131:GetPivot().Position, 2.2, homePoint, 0.75, function(p153) -- Line: 457
                    return 1 - (1 - p153) ^ 2;
                end);

                if u131.Parent then
                    u131:PivotTo(Pivot);
                end;
            end;

            task.spawn(function() -- Line: 465
                -- upvalues: run (copy), u139 (ref), eatFood (ref), u136 (ref), u137 (ref), u131 (copy), u122 (copy), u130 (copy), setHidden (ref), u129 (copy)
                local success, result = pcall(run);

                if not success then
                    warn(result);
                end;

                if u139 and u139.Parent then
                    local WorldCFrame = u139.WorldCFrame;
                    u139.Parent = workspace.Terrain;
                    u139.WorldCFrame = WorldCFrame;

                    for _, descendant in u139:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    game.Debris:AddItem(u139, 2.5);
                end;

                eatFood(u136, u137);
                u131:Destroy();
                local math_max_ret = math.max(0, (u122.CrowFlights[u130] or 1) - 1);
                local v154;

                if math_max_ret > 0 then
                    v154 = math_max_ret;
                else
                    v154 = nil;
                end;

                u122.CrowFlights[u130] = v154;

                if math_max_ret == 0 and u130.Parent then
                    setHidden(u130, false);
                    u122:CrowCaw(u130, u129:Play(u130, "Caw", 0.1));
                end;
            end);
        end;
    end;
end;

local function orbitPoint(p155, p156) -- Line: 491
    local BoundingBox, v157 = p155:GetBoundingBox();
    local Position = BoundingBox.Position;
    local v158 = math.max(v157.X, v157.Z) * 0.5 + 1;
    local v159 = Position.X + math.cos(p156) * v158;
    local v160 = Position.Y + v157.Y / 2 + 1.5 + math.sin(p156 * 2) * 0.15;
    local v161 = Position.Z + math.sin(p156) * v158;

    return Vector3.new(v159, v160, v161);
end;

local function standing(p162) -- Line: 499
    local v163;

    if p162 == nil then
        v163 = false;
    else
        v163 = p162:IsDescendantOf(workspace);
    end;

    if not v163 or p162:GetAttribute("Dead") then
        return false;
    end;

    local v164 = p162:FindFirstChildOfClass("Humanoid");

    return not v164 or v164.Health > 0;
end;

function v2.GooseReturn(p165, p166) -- Line: 508
    local GooseCircles = p165.GooseCircles;

    if GooseCircles then
        if p166 then
            p166 = p165.GooseCircles[p166];
        end;
    else
        p166 = GooseCircles;
    end;

    if p166 then
        p166.Done = true;
    end;
end;

function v2.GooseDistract(u167, u168, u169, p170) -- Line: 516
    -- upvalues: CollectionService (copy), GameSpeed (copy)
    local v171;

    if u168 == nil then
        v171 = false;
    else
        v171 = u168:IsDescendantOf(workspace);
    end;

    if v171 then
        local v172;

        if u169 == nil then
            v172 = false;
        else
            v172 = u169:IsDescendantOf(workspace);
        end;

        if v172 then
            local u173 = {};

            for _, child in u168:GetChildren() do
                if CollectionService:HasTag(child, "GWRaceRig") and child.PrimaryPart then
                    table.insert(u173, child);
                end;
            end;

            if #u173 == 0 then
                return;
            end;

            table.sort(u173, function(p174, p175) -- Line: 529
                return p174.Name < p175.Name;
            end);
            u167.GooseCircles = u167.GooseCircles or {};
            local u176 = {
                Done = false
            };
            u167.GooseCircles[u169] = u176;
            local u177 = p170 or workspace:GetServerTimeNow();

            for i, v in u173 do
                GameSpeed.Delay((i - 1) * 0.15, function() -- Line: 537
                    -- upvalues: u167 (copy), u168 (copy), u169 (copy), u177 (copy), i (copy), v (copy), u176 (copy), u173 (copy)
                    u167:GooseFly(u168, u169, u177 + (i - 1) * 0.15, v, u176, i, #u173);
                end);
            end;
        end;
    end;
end;

function v2.GooseFly(u178, u179, u180, p181, u182, u183, u184, u185) -- Line: 543
    -- upvalues: u3 (ref), crowClone (copy), CFrame_Angles_ret (copy), setHidden (copy), loadTracks (copy), FX (copy), peckPoint (copy), flyTo (copy), GameSpeed (copy), hover (copy), orbitPoint (copy), RunService (copy), steer (copy)
    local v186;

    if u179 == nil then
        v186 = false;
    else
        v186 = u179:IsDescendantOf(workspace);
    end;

    if v186 then
        local v187;

        if u180 == nil then
            v187 = false;
        else
            v187 = u180:IsDescendantOf(workspace);
        end;

        if v187 and u182.Parent then
            if not u3 then
                u3 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
            end;

            local u188 = u3;
            local u189 = crowClone(u182);

            if not u189 then
                return;
            end;

            u189.Name = "GooseFamiliar";
            local u190;

            if u189:GetAttribute("FacesNegZ") then
                u190 = CFrame.identity;
            else
                u190 = CFrame_Angles_ret;
            end;

            local u191;

            if p181 then
                local v192 = workspace:GetServerTimeNow() - p181;
                u191 = math.clamp(v192, 0, 0.3);
            else
                u191 = 0;
            end;

            u178.CrowFlights = u178.CrowFlights or {};
            u178.CrowFlights[u182] = (u178.CrowFlights[u182] or 0) + 1;
            setHidden(u182, true);
            local u193 = loadTracks(u189, { "Fly", "Peck", "Idle" });
            local Races = FX.Skills:FindFirstChild("Races");
            local v194 = Races and Races:FindFirstChild("CrowTrail");

            if v194 then
                v194 = v194:Clone();
            end;

            local u195 = v194;

            if u195 then
                u195.Parent = u189.PrimaryPart;
            end;

            local Pivot = u182:GetPivot();
            u178:RaceBurst("CrowLaunch", Pivot, 3);
            u178:FamiliarCall(u189, "GooseHonk");

            if u193.Fly then
                u193.Fly.Looped = true;
                u193.Fly:Play(0.08);
            end;

            local function u198() -- Line: 571
                -- upvalues: u182 (copy), u179 (copy), Pivot (ref)
                if u182.Parent then
                    local v196 = u179;
                    local v197;

                    if v196 == nil then
                        v197 = false;
                    else
                        v197 = v196:IsDescendantOf(workspace);
                    end;

                    if v197 then
                        Pivot = u182:GetPivot();
                    end;
                end;

                return Pivot.Position;
            end;

            local function u226() -- Line: 577
                -- upvalues: u182 (copy), u179 (copy), Pivot (ref), peckPoint (ref), u180 (copy), flyTo (ref), u189 (copy), u191 (copy), GameSpeed (ref), u190 (copy), u193 (copy), u178 (copy), hover (ref), u184 (copy), u185 (copy), u183 (copy), orbitPoint (ref), RunService (ref), steer (ref), u198 (copy)
                if u182.Parent then
                    local v199 = u179;
                    local v200;

                    if v199 == nil then
                        v200 = false;
                    else
                        v200 = v199:IsDescendantOf(workspace);
                    end;

                    if v200 then
                        Pivot = u182:GetPivot();
                    end;
                end;

                local Position = Pivot.Position;
                local v201, u202 = peckPoint(u180, Position);
                local math_clamp_ret = math.clamp((v201 - Position).Magnitude * 0.15, 1.5, 4.5);
                local v203 = 0.6 - u191 * GameSpeed.Get();
                flyTo(u189, Position, math_clamp_ret, v201, math.max(0.15, v203), function(p204) -- Line: 581
                    return p204 ^ 1.5;
                end, u202);

                if not u189.Parent then
                    return;
                end;

                local Vector3_new_ret = Vector3.new(u202.X - v201.X, 0, u202.Z - v201.Z);
                local u205 = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret.Unit;
                u189:PivotTo(CFrame.lookAt(v201, v201 + u205) * u190);

                if u193.Peck then
                    u193.Peck:Play(0.06, 1, GameSpeed.Rate());
                end;

                GameSpeed.Delay(0.22, function() -- Line: 593
                    -- upvalues: u180 (ref), u178 (ref), u202 (copy), u205 (ref), u179 (ref)
                    local v206 = u180;
                    local v207;

                    if v206 == nil then
                        v207 = false;
                    else
                        v207 = v206:IsDescendantOf(workspace);
                    end;

                    if not v207 then
                        return;
                    end;

                    u178:RaceBurst("CrowImpact", CFrame.lookAt(u202, u202 - u205), 3);
                    u178:SlashHit(u180, false, false, u179);
                end);
                hover(u189, v201, u205, 0.52, 0.3, 0.18);

                if not u189.Parent then
                    return;
                end;

                local u208 = math.atan2(v201.Z - u202.Z, v201.X - u202.X) + (u184 - 1) * 2 * 3.141592653589793 / u185;
                local v209 = u180;
                local v210;

                if v209 == nil then
                    v210 = false;
                else
                    v210 = v209:IsDescendantOf(workspace);
                end;

                local v211;

                if v210 and not v209:GetAttribute("Dead") then
                    local v212 = v209:FindFirstChildOfClass("Humanoid");
                    v211 = not v212 or v212.Health > 0;
                else
                    v211 = false;
                end;

                if v211 and not u183.Done then
                    flyTo(u189, u189:GetPivot().Position, 0.8, function() -- Line: 606
                        -- upvalues: u180 (ref), orbitPoint (ref), u208 (ref), u189 (ref)
                        local v213 = u180;
                        local v214;

                        if v213 == nil then
                            v214 = false;
                        else
                            v214 = v213:IsDescendantOf(workspace);
                        end;

                        if v214 then
                            return orbitPoint(u180, u208);
                        end;

                        return u189:GetPivot().Position;
                    end, 0.45, function(p215) -- Line: 608
                        return 1 - (1 - p215) ^ 2;
                    end);
                    local Position2 = u189:GetPivot().Position;
                    local v216 = 0;
                    local v217 = false;
                    local v218 = 0.5;

                    while u189.Parent and not u183.Done do
                        local v219 = u180;
                        local v220;

                        if v219 == nil then
                            v220 = false;
                        else
                            v220 = v219:IsDescendantOf(workspace);
                        end;

                        local v221;

                        if v220 and not v219:GetAttribute("Dead") then
                            local v222 = v219:FindFirstChildOfClass("Humanoid");
                            v221 = not v222 or v222.Health > 0;
                        else
                            v221 = false;
                        end;

                        if not v221 or v216 >= 45 then
                            break;
                        end;

                        local v223 = RunService.Heartbeat:Wait() * GameSpeed.Get();
                        v216 = v216 + v223;

                        if u180:GetAttribute("Distracted") then
                            v217 = true;
                        elseif v217 or v216 > 3 then
                            break;
                        end;

                        u208 = u208 + v223 * 1.7;
                        local v224 = orbitPoint(u180, u208);
                        steer(u189, v224, v224 - Position2, v223, 10);
                        v218 = v218 - v223;

                        if v218 <= 0 then
                            v218 = 1.6 + math.random() * 1.1;
                            u178:FamiliarCall(u189, "GooseHonk");
                        end;

                        Position2 = v224;
                    end;
                end;

                if not u189.Parent then
                    return;
                end;

                GameSpeed.Delay(0.55, function() -- Line: 635
                    -- upvalues: u193 (ref)
                    if u193.Idle then
                        u193.Idle.Looped = true;
                        u193.Idle:Play(0.2);
                    end;

                    if u193.Fly then
                        u193.Fly:Stop(0.2);
                    end;
                end);
                flyTo(u189, u189:GetPivot().Position, 2.2, u198, 0.75, function(p225) -- Line: 644
                    return 1 - (1 - p225) ^ 2;
                end);

                if u189.Parent then
                    u189:PivotTo(Pivot);
                end;
            end;

            task.spawn(function() -- Line: 651
                -- upvalues: u226 (copy), u178 (copy), u180 (copy), u183 (copy), u195 (ref), u189 (copy), u182 (copy), setHidden (ref), u188 (copy)
                local success, result = pcall(u226);

                if not success then
                    warn(result);
                end;

                if u178.GooseCircles[u180] == u183 then
                    u178.GooseCircles[u180] = nil;
                end;

                if u195 and u195.Parent then
                    local WorldCFrame = u195.WorldCFrame;
                    u195.Parent = workspace.Terrain;
                    u195.WorldCFrame = WorldCFrame;

                    for _, descendant in u195:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    game.Debris:AddItem(u195, 2.5);
                end;

                u189:Destroy();
                local math_max_ret = math.max(0, (u178.CrowFlights[u182] or 1) - 1);
                local v227;

                if math_max_ret > 0 then
                    v227 = math_max_ret;
                else
                    v227 = nil;
                end;

                u178.CrowFlights[u182] = v227;

                if math_max_ret == 0 and u182.Parent then
                    setHidden(u182, false);
                    u178:CrowCaw(u182, u188:Play(u182, "Caw", 0.1));
                end;
            end);
        end;
    end;
end;

function v2.RuneMarks(p228, p229, p230) -- Line: 681
    -- upvalues: TweenService (copy), GameSpeed (copy), FX (copy)
    if p229 then
        p229 = p229:FindFirstChild("HumanoidRootPart") or p229.PrimaryPart;
    end;

    if not p229 then
        return;
    end;

    local RuneMarks = p229:FindFirstChild("RuneMarks");

    if p230 <= 0 then
        if RuneMarks and not RuneMarks:GetAttribute("Closing") then
            RuneMarks:SetAttribute("Closing", true);

            for _, child in RuneMarks.Row:GetChildren() do
                if child:IsA("ImageLabel") then
                    TweenService:Create(child, GameSpeed.TweenInfo(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        ImageTransparency = 1
                    }):Play();
                    local v231 = child:FindFirstChildOfClass("UIScale");

                    if v231 then
                        TweenService:Create(v231, GameSpeed.TweenInfo(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                            Scale = 0.2
                        }):Play();
                    end;
                end;
            end;

            game.Debris:AddItem(RuneMarks, 0.3);
        end;

        return;
    end;

    if RuneMarks and RuneMarks:GetAttribute("Closing") then
        RuneMarks:Destroy();
        RuneMarks = nil;
    end;

    if not RuneMarks then
        local Races = FX.Skills:FindFirstChild("Races");

        if Races then
            Races = Races:FindFirstChild("RuneMarks");
        end;

        if not Races then
            return;
        end;

        RuneMarks = Races:Clone();
        local v232, v233 = p228:OverheadCenter(p229);
        RuneMarks.StudsOffsetWorldSpace = v232 + Vector3.new(0, v233 and 1.6 or 0.8, 0);
        RuneMarks.Adornee = p229;
        RuneMarks:SetAttribute("Seed", math.random(0, 15));
        RuneMarks.Parent = p229;
    end;

    local v234 = RuneMarks:GetAttribute("Seed") or 0;

    for i = 1, 3 do
        local v235 = RuneMarks.Row:FindFirstChild("Rune" .. i);
        local v236;

        if v235 then
            if i <= p230 and not v235.Visible then
                local v237 = (v234 + i * 5) % 16;
                v235.ImageRectOffset = Vector2.new(v237 % 4 * 256, math.floor(v237 / 4) * 256);
                v235.ImageTransparency = 1;
                v235.Visible = true;
                TweenService:Create(v235, GameSpeed.TweenInfo(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ImageTransparency = 0
                }):Play();
                local v238 = v235:FindFirstChildOfClass("UIScale");

                if v238 then
                    v238.Scale = 1.9;
                    TweenService:Create(v238, GameSpeed.TweenInfo(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Scale = 1
                    }):Play();
                    v236 = i;
                else
                    v236 = i;
                end;
            elseif p230 < i then
                v235.Visible = false;
                v236 = i;
            else
                v236 = i;
            end;
        else
            v236 = i;
        end;
    end;
end;

function v2.RuneGlow(p239, p240, p241) -- Line: 739
    -- upvalues: runeParts (copy), TweenService (copy), GameSpeed (copy), runeRest (copy)
    if not p240 then
        return;
    end;

    for _, v in runeParts(p240) do
        if v:IsA("BasePart") then
            local v242 = v:FindFirstChildOfClass("SurfaceAppearance");

            if v242 then
                local v243 = v:GetAttribute("BaseEmissive") or v242.EmissiveStrength;
                v:SetAttribute("BaseEmissive", v243);
                v242.EmissiveStrength = v243 * 3;
                TweenService:Create(v242, GameSpeed.TweenInfo(p241, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    EmissiveStrength = runeRest(v, p240)
                }):Play();
            else
                local v244 = v:GetAttribute("BaseColour") or v.Color;
                v:SetAttribute("BaseColour", v244);
                v.Color = v244:Lerp(Color3.new(1, 1, 1), 0.75);
                TweenService:Create(v, GameSpeed.TweenInfo(p241, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Color = v244
                }):Play();
            end;
        end;
    end;
end;

function v2.RuneLevels(p245, p246) -- Line: 761
    -- upvalues: runeParts (copy), u1 (copy), Color3_fromRGB_ret3 (copy), TweenService (copy), GameSpeed (copy), runeRest (copy)
    if not (p246 and p246.Parent) then
        return;
    end;

    local Attribute = p246:GetAttribute("RuneCharge");
    p245.RuneCharges = p245.RuneCharges or {};
    local v247 = p245.RuneCharges[p246] or 0;
    local RuneCharges = p245.RuneCharges;
    local v248;

    if type(Attribute) == "number" then
        v248 = Attribute;
    else
        v248 = nil;
    end;

    RuneCharges[p246] = v248;
    local Attribute2 = p246:GetAttribute("PrismRunes");
    local v249 = type(Attribute2) == "string" and 4 or 3;
    local v250;

    if type(Attribute) == "number" then
        v250 = v249 <= Attribute;
    else
        v250 = false;
    end;

    for _, v in runeParts(p246) do
        if v:IsA("BasePart") then
            local v251 = v:FindFirstChildOfClass("SurfaceAppearance");
            local v252 = tonumber(string.match(v.Name, "^Shard(%d)$"));

            if v251 and v252 then
                local v253 = v:GetAttribute("BaseEmissive") or v251.EmissiveStrength;
                v:SetAttribute("BaseEmissive", v253);
                local v254;

                if type(Attribute) == "number" and v252 <= Attribute then
                    v254 = v247 < v252;
                else
                    v254 = false;
                end;

                if type(Attribute2) == "string" then
                    v251.EmissiveTint = u1[string.sub(Attribute2, v252, v252)] or Color3_fromRGB_ret3;
                elseif typeof(v:GetAttribute("BaseTint")) == "Color3" then
                    v251.EmissiveTint = v:GetAttribute("BaseTint");
                end;

                if v254 then
                    v251.EmissiveStrength = v253 * 3.2;
                end;

                TweenService:Create(v251, GameSpeed.TweenInfo(v254 and 0.5 or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    EmissiveStrength = runeRest(v, p246)
                }):Play();
            end;
        elseif v:IsA("Attachment") then
            local v255 = v:FindFirstChildOfClass("PointLight");

            if v255 then
                local v256 = v:GetAttribute("BaseBrightness") or v255.Brightness;
                v:SetAttribute("BaseBrightness", v256);
                local v257 = GameSpeed.TweenInfo(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local v258 = {};

                if v250 then
                    v256 = v256 * 1.8;
                end;

                v258.Brightness = v256;
                TweenService:Create(v255, v257, v258):Play();
            end;
        end;
    end;

    if v250 and v247 < v249 then
        p245:RuneGlow(p246, 0.8);
    end;
end;

function v2.RuneWatch(u259) -- Line: 804
    -- upvalues: GameSpeed (copy)
    local Players2 = workspace:WaitForChild("Players");

    local function hook(u260) -- Line: 806
        -- upvalues: u259 (copy), GameSpeed (ref)
        u260:GetAttributeChangedSignal("RuneCharge"):Connect(function() -- Line: 807
            -- upvalues: u259 (ref), u260 (copy)
            u259:RuneLevels(u260);
        end);
        u260:GetAttributeChangedSignal("PrismRunes"):Connect(function() -- Line: 810
            -- upvalues: u259 (ref), u260 (copy)
            u259:RuneLevels(u260);
        end);
        u260.ChildAdded:Connect(function() -- Line: 813
            -- upvalues: u260 (copy), GameSpeed (ref), u259 (ref)
            if u260:GetAttribute("RuneCharge") ~= nil then
                GameSpeed.Delay(0.2, function() -- Line: 815
                    -- upvalues: u259 (ref), u260 (ref)
                    u259:RuneLevels(u260);
                end);
            end;
        end);
        u260.AncestryChanged:Connect(function() -- Line: 820
            -- upvalues: u260 (copy), u259 (ref)
            if not u260:IsDescendantOf(game) and u259.RuneCharges then
                u259.RuneCharges[u260] = nil;
            end;
        end);

        if u260:GetAttribute("RuneCharge") ~= nil then
            u259:RuneLevels(u260);
        end;
    end;

    for _, child in Players2:GetChildren() do
        hook(child);
    end;

    Players2.ChildAdded:Connect(hook);
end;

function v2.RuneRage(p261, p262) -- Line: 835
    p261:RuneWard(p262);
end;

function v2.RuneHaste(p263, p264) -- Line: 839
    p263:RuneWard(p264);
end;

function v2.RunePrism(p265, p266) -- Line: 843
    p265:RuneWard(p266);
end;

function v2.RuneRadiance(p267, p268) -- Line: 847
    p267:RuneWard(p268);
end;

function v2.RuneWard(p269, p270) -- Line: 851
    -- upvalues: u3 (ref), Players (copy)
    local v271;

    if p270 == nil then
        v271 = false;
    else
        v271 = p270:IsDescendantOf(workspace);
    end;

    if not v271 then
        return;
    end;

    p269:RuneGlow(p270, 1);

    if not u3 then
        u3 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    local v272 = u3:RigOf(p270);

    if v272 then
        if not u3 then
            u3 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
        end;

        u3:Play(v272, "Flare", 0.08);
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v273;

    if p270 == nil or LocalPlayer == nil then
        v273 = false;
    else
        v273 = LocalPlayer.Character == p270;
    end;

    if v273 then
        p269:CameraShake(0.15, 0.2);
    end;
end;

function v2.BoundAura(u274, u275) -- Line: 865
    -- upvalues: FX (copy), groundOffset (copy), GameSpeed (copy)
    local v276;

    if u275 then
        v276 = u275:FindFirstChild("HumanoidRootPart") or u275.PrimaryPart;
    else
        v276 = u275;
    end;

    local Races = FX.Skills:FindFirstChild("Races");

    if Races then
        Races = Races:FindFirstChild("BoundAura");
    end;

    if not (v276 and Races) then
        return;
    end;

    u274.BoundAuras = u274.BoundAuras or {};

    if u274.BoundAuras[u275] then
        return;
    end;

    local u277 = Races:Clone();
    local v278 = groundOffset(u275, v276) + 0.1;
    u277.Position = Vector3.new(0, v278, 0);
    u277.Parent = v276;
    u274.BoundAuras[u275] = u277;
    local u279 = {};

    local function stop() -- Line: 880
        -- upvalues: u274 (copy), u275 (copy), u277 (copy), u279 (copy)
        if u274.BoundAuras[u275] ~= u277 then
            return;
        end;

        u274.BoundAuras[u275] = nil;

        for _, v in u279 do
            v:Disconnect();
        end;

        for _, descendant in u277:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        game.Debris:AddItem(u277, 2.5);
    end;

    local AttributeChangedSignal = u275:GetAttributeChangedSignal("Bound");
    table.insert(u279, AttributeChangedSignal:Connect(function() -- Line: 895
        -- upvalues: u275 (copy), stop (copy)
        if not u275:GetAttribute("Bound") then
            stop();
        end;
    end));
    table.insert(u279, u275.AncestryChanged:Connect(function() -- Line: 900
        -- upvalues: u275 (copy), stop (copy)
        if not u275:IsDescendantOf(workspace) then
            stop();
        end;
    end));
    GameSpeed.Delay(1.5, function() -- Line: 905
        -- upvalues: u275 (copy), stop (copy)
        if not u275:GetAttribute("Bound") then
            stop();
        end;
    end);
end;

function v2.RuneCarve(p280, p281, p282, p283) -- Line: 912
    local v284;

    if p281 == nil then
        v284 = false;
    else
        v284 = p281:IsDescendantOf(workspace);
    end;

    if not v284 then
        return;
    end;

    p280:SkillEffect("RuneCarve", p283 or p281, p281);
    p280:RuneMarks(p281, p282 or 1);
    p280:RuneGlow(p283, 0.6);
end;

function v2.RuneBind(u285, u286, p287) -- Line: 921
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u3 (ref), Players (copy)
    local v288;

    if u286 == nil then
        v288 = false;
    else
        v288 = u286:IsDescendantOf(workspace);
    end;

    if not v288 then
        return;
    end;

    u285:SkillEffect("RuneBind", p287 or u286, u286);
    u285:RuneMarks(u286, 3);
    GameSpeed.Delay(0.3, function() -- Line: 927
        -- upvalues: u285 (copy), u286 (copy)
        u285:RuneMarks(u286, 0);
    end);
    u285:RaceCallout(u286, "BOUND", Color3_fromRGB_ret, Color3_fromRGB_ret2);
    u285:BoundAura(u286);
    u285:RuneGlow(p287, 1.2);
    local v289;

    if p287 then
        if not u3 then
            u3 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
        end;

        v289 = u3:RigOf(p287);
    else
        v289 = p287;
    end;

    if v289 then
        if not u3 then
            u3 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
        end;

        u3:Play(v289, "Flare", 0.08);
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v290;

    if p287 == nil or LocalPlayer == nil then
        v290 = false;
    else
        v290 = LocalPlayer.Character == p287;
    end;

    if v290 then
        u285:CameraShake(0.2, 0.25);
    end;
end;

function v2.FeyHex(p291, p292, p293) -- Line: 942
    local v294;

    if p292 == nil then
        v294 = false;
    else
        v294 = p292:IsDescendantOf(workspace);
    end;

    if not v294 then
        return;
    end;

    p291:SkillEffect("FeyHex", p293 or p292, p292);
end;

function v2.WellFedBurst(p295, p296) -- Line: 950
    local v297;

    if p296 then
        v297 = p296:FindFirstChild("HumanoidRootPart") or p296.PrimaryPart;
    else
        v297 = p296;
    end;

    if v297 then
        local v298;

        if p296 == nil then
            v298 = false;
        else
            v298 = p296:IsDescendantOf(workspace);
        end;

        if v298 then
            p295:RaceBurst("WellFedLeaves", v297.CFrame * CFrame.new(0, 0.4, 0), 2.5);
        end;
    end;
end;

return v2;
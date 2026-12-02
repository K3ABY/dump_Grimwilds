-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local RunService = game:GetService("RunService");
local CFrame_Angles_ret = CFrame.Angles(0, 0, -1.5707963267948966);
local v1 = {};
local u2 = {};
local u3 = false;

local function prime(p4) -- Line: 38
    local Attribute = p4:GetAttribute("Prime");

    if Attribute and (p4.Enabled and p4:IsDescendantOf(workspace)) then
        p4:Emit(Attribute);
    end;
end;

local function watchEmitter(p5, u6) -- Line: 45
    -- upvalues: prime (copy)
    if not u6:IsA("ParticleEmitter") or p5.Emitters[u6] then
        return;
    end;

    p5.Emitters[u6] = u6:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 49
        -- upvalues: u6 (copy)
        local v7 = u6;
        local Attribute = v7:GetAttribute("Prime");

        if Attribute and (v7.Enabled and v7:IsDescendantOf(workspace)) then
            v7:Emit(Attribute);
        end;
    end);
    task.defer(prime, u6);
end;

local function untrack(p8) -- Line: 55
    -- upvalues: u2 (copy)
    local v9 = u2[p8];

    if not v9 then
        return;
    end;

    u2[p8] = nil;

    for _, v in v9.Emitters do
        v:Disconnect();
    end;

    for _, v in v9.Connects do
        v:Disconnect();
    end;

    if v9.Tip then
        v9.Tip:Destroy();
        v9.Tip = nil;
    end;
end;

local function moveToTip(p10, p11) -- Line: 73
    -- upvalues: watchEmitter (copy)
    if not (p10.Tip and (p11:IsA("ParticleEmitter") and p11:GetAttribute("AtEnd"))) then
        return;
    end;

    local v12 = p11:Clone();
    v12.Parent = p10.Tip;
    p11.Enabled = false;
    watchEmitter(p10, v12);
end;

local function setupChain(p13, p14) -- Line: 83
    -- upvalues: watchEmitter (copy)
    if p13.Tip then
        return;
    end;

    local v15 = p14:FindFirstChildOfClass("Beam");

    if not v15 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "GWChainTip";
    Attachment.Parent = workspace.Terrain;
    p13.Tip = Attachment;
    p13.TipVelocity = Vector3.new(0, 0, 0);
    v15.Attachment0 = p14;
    v15.Attachment1 = Attachment;

    for _, child in p14:GetChildren() do
        if p13.Tip and child:IsA("ParticleEmitter") then
            if child:GetAttribute("AtEnd") then
                local v16 = child:Clone();
                v16.Parent = p13.Tip;
                child.Enabled = false;
                watchEmitter(p13, v16);
            end;
        end;
    end;
end;

local function chainTarget(p17, p18, p19) -- Line: 103
    local v20 = p17:FindFirstAncestorOfClass("Model");

    if v20 then
        v20 = v20:FindFirstChild("HumanoidRootPart") or v20.PrimaryPart;
    end;

    local v21 = v20 and v20.CFrame or p17.Parent.CFrame;
    local v22 = p17:GetAttribute("Side") or 1;
    local v23 = math.sin(p18 * 0.9 + p19.Phase) * 0.12;
    local v24 = math.sin(p18 * 1.3 + p19.Phase * 2) * 0.12 * 0.5;
    local WorldPosition = p17.WorldPosition;
    local v25 = -(p17:GetAttribute("Drop") or 1.6) + v24;

    return WorldPosition + Vector3.new(0, v25, 0) - v21.LookVector * ((p17:GetAttribute("Back") or 0.5) + v23 * 0.5) + v21.RightVector * v22 * ((p17:GetAttribute("Out") or 0.2) + v23);
end;

local function stepChain(p26, p27, p28, p29) -- Line: 116
    -- upvalues: chainTarget (copy), CFrame_Angles_ret (copy)
    local Tip = p27.Tip;

    if not p26:IsDescendantOf(workspace) then
        Tip.WorldCFrame = p26.WorldCFrame;
        p27.TipPosition = nil;

        return;
    end;

    local v30 = chainTarget(p26, p28, p27);
    local TipPosition = p27.TipPosition;

    if not TipPosition or (TipPosition - v30).Magnitude > 12 then
        p27.TipVelocity = Vector3.new(0, 0, 0);
        TipPosition = v30;
    end;

    local v31 = p27.TipVelocity + ((v30 - TipPosition) * 38 - p27.TipVelocity * 7) * p29;
    local v32 = TipPosition + v31 * p29;
    p27.TipVelocity = v31;
    p27.TipPosition = v32;
    Tip.WorldCFrame = CFrame.new(v32) * CFrame_Angles_ret;
end;

local function waveFrame(p33, p34) -- Line: 136
    local WaveAngle = p33.WaveAngle;
    local v35 = p33.Wave * p34 + p33.WaveSway * math.sin(p34 * p33.WaveSwayRate);
    local v36 = WaveAngle - math.rad(v35) - p33.WavePhase;
    local BaseCFrame = p33.BaseCFrame;
    local Unit = (BaseCFrame.XVector * p33.WaveSpan - Vector3.new(0, 1, 0) * p33.WaveHeight * math.sin(v36)).Unit;
    local Unit2 = (Vector3.new(0, 1, 0) - Unit * Unit.Y).Unit;

    return CFrame.fromMatrix(BaseCFrame.Position + Vector3.new(0, 1, 0) * p33.WaveHeight * math.cos(v36), Unit, Unit2);
end;

local function waveBeams(p37, p38) -- Line: 144
    if not p38.Beams and (p37.Parent and p37.Parent:FindFirstChildOfClass("Beam")) then
        p38.Beams = {};

        for _, child in p37.Parent:GetChildren() do
            if child:IsA("Beam") and (child.Attachment0 == p37 and child:GetAttribute("Links")) then
                table.insert(p38.Beams, child);
            end;
        end;
    end;

    return p38.Beams or {};
end;

local function beamLength(p39) -- Line: 156
    local Position = p39.Attachment0.Position;
    local Position2 = p39.Attachment1.Position;
    local v40 = Position + p39.Attachment0.Axis * p39.CurveSize0;
    local v41 = Position2 - p39.Attachment1.Axis * p39.CurveSize1;
    local v42 = Position;
    local v43 = 0;

    for i = 1, 10 do
        local v44 = i / 10;
        local v45 = 1 - v44;
        local v46 = Position * (v45 * v45 * v45) + v40 * (v45 * 3 * v45 * v44) + v41 * (v45 * 3 * v44 * v44) + Position2 * (v44 * v44 * v44);
        v43 = v43 + (v46 - v42).Magnitude;
        v42 = v46;
        local _ = i;
    end;

    return v43;
end;

local function setupDangle(p47, p48) -- Line: 173
    local Parent = p48.Parent;

    if not Parent then
        return false;
    end;

    local v49 = {};

    for i = 1, p48:GetAttribute("Links") or 0 do
        local v50 = Parent:FindFirstChild("Link" .. i);

        if v50 then
            v50 = v50:FindFirstChild("DangleWeld");
        end;

        if not v50 then
            return false;
        end;

        v49[i] = {
            Weld = v50,
            Rest = v50:GetAttribute("Rest") or v50.C0
        };
        local _ = i;
    end;

    p47.Dangle = {
        Links = v49,
        Length = p48:GetAttribute("LinkLength") or 0.2,
        Root = p48.Position,
        PushLimb = p48:GetAttribute("PushLimb") == true,
        NoPush = p48:GetAttribute("NoPush") == true,
        Swing = p48:GetAttribute("Swing") == true
    };

    return true;
end;

local function pushOut(p51, p52) -- Line: 192
    local v53 = p51.CFrame:PointToObjectSpace(p52);
    local v54 = p51.Size / 2 + Vector3.new(0.06, 0.06, 0.06);
    local v55 = v54.X - math.abs(v53.X);
    local v56 = v54.Y - math.abs(v53.Y);
    local v57 = v54.Z - math.abs(v53.Z);

    if v55 <= 0 or (v56 <= 0 or v57 <= 0) then
        return p52;
    end;

    local v58;

    if v55 <= v56 and v55 <= v57 then
        v58 = Vector3.new(v53.X >= 0 and v54.X or -v54.X, v53.Y, v53.Z);
    elseif v57 <= v56 then
        v58 = Vector3.new(v53.X, v53.Y, v53.Z >= 0 and v54.Z or -v54.Z);
    else
        v58 = Vector3.new(v53.X, v53.Y >= 0 and v54.Y or -v54.Y, v53.Z);
    end;

    return p51.CFrame:PointToWorldSpace(v58);
end;

local function placeLinks(p59, p60, p61, p62) -- Line: 209
    for i, v in p59.Links do
        local v63 = p60:PointToObjectSpace(p61[i - 1]);
        local v64 = p60:VectorToObjectSpace(p61[i - 1] - p61[i]);
        local CFrame_identity = CFrame.identity;

        if v64.Magnitude > 0.0001 then
            local Unit = v64.Unit;
            local v65 = (Vector3.new(0, 1, 0)):Cross(Unit);

            if v65.Magnitude > 0.00001 then
                local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
                local Unit2 = v65.Unit;
                local math_clamp_ret = math.clamp(Unit.Y, -1, 1);
                CFrame_identity = CFrame_fromAxisAngle(Unit2, (math.acos(math_clamp_ret)));
            elseif Unit.Y < 0 then
                CFrame_identity = CFrame.Angles(3.141592653589793, 0, 0);
            end;
        end;

        local v66 = p59.Root - Vector3.new(0, 1, 0) * p62 * (i - 1);
        v.Weld.C0 = CFrame.new(v63) * CFrame_identity * CFrame.new(-v66) * v.Rest;
    end;
end;

local function swingPoints(p67, p68, p69, p70, p71, p72) -- Line: 228
    local SwingState = p67.SwingState;

    if not SwingState or (SwingState.Root - p68).Magnitude > 8 then
        SwingState = {
            Vel = Vector3.new(0, 0, 0),
            Ang = Vector3.new(0, 0, 0),
            Spin = Vector3.new(0, 0, 0),
            Root = p68
        };
        p67.SwingState = SwingState;
    end;

    local v73 = (p68 - SwingState.Root) / math.max(p71, 0.004166666666666667);
    SwingState.Root = p68;
    local v74 = SwingState.Vel:Lerp(Vector3.new(v73.X, 0, v73.Z), (math.min(1, 18 * p71)));
    local v75 = v74 - SwingState.Vel;
    SwingState.Vel = v74;
    local math_sin_ret = math.sin(p70 * 1.1 + p72.Phase);
    local v76 = math.sin(p70 * 0.8 + p72.Phase * 1.7) * 0.6;
    local v77 = Vector3.new(math_sin_ret, 0, v76) * 0.05;
    SwingState.Spin = SwingState.Spin - v75 * 0.34;
    SwingState.Spin = SwingState.Spin + ((v77 - v74 * 0.03 - SwingState.Ang) * 55 - SwingState.Spin * 3.5) * p71;
    SwingState.Ang = SwingState.Ang + SwingState.Spin * p71;

    if SwingState.Ang.Magnitude > 1.2 then
        SwingState.Ang = SwingState.Ang.Unit * 1.2;
    end;

    local v78 = #p67.Links;
    local v79 = { p68 };

    for i = 1, v78 do
        v79[i] = v79[i - 1] + (Vector3.new(-0, -1, -0) + SwingState.Ang * (i * 0.45 / v78 + 0.55)).Unit * p69;
        local _ = i;
    end;

    return v79;
end;

local function stepDangle(p80, p81, p82, p83) -- Line: 255
    -- upvalues: setupDangle (copy), placeLinks (copy), swingPoints (copy), pushOut (copy)
    if not (p81.Dangle or setupDangle(p81, p80)) then
        return;
    end;

    local Dangle = p81.Dangle;
    local Parent = p80.Parent;

    if not (Parent and Parent:IsDescendantOf(workspace)) then
        Dangle.Points = nil;

        return;
    end;

    local CFrame2 = Parent.CFrame;
    local v84 = CFrame2:PointToWorldSpace(p80.Position);

    if Dangle.Swing then
        local v85 = p80:FindFirstAncestorOfClass("Model");
        local v86 = Dangle.Length * (v85 and v85:GetScale() or 1);
        placeLinks(Dangle, CFrame2, swingPoints(Dangle, v84, v86, p82, p83, p81), v86);

        return;
    end;

    local v87 = #Dangle.Links;
    local Points = Dangle.Points;
    local Previous = Dangle.Previous;

    if not Points or (Points[0] - v84).Magnitude > 8 then
        Points = {};
        Previous = {};

        for i = 0, v87 do
            local v88 = CFrame2:PointToWorldSpace(Dangle.Root - Vector3.new(0, 1, 0) * Dangle.Length * i);
            Points[i] = v88;
            Previous[i] = v88;
            local _ = i;
        end;

        Dangle.Points = Points;
        Dangle.Previous = Previous;
    end;

    Points[0] = v84;
    local v89 = CFrame2.RightVector * math.sin(p82 * 1.1 + p81.Phase) * 0.6 + CFrame2.LookVector * math.sin(p82 * 0.8 + p81.Phase * 1.7) * 0.6 * 0.6;
    local math_max_ret = math.max(0, 1 - 9 * p83);

    for i = 1, v87 do
        local v90 = Points[i];
        local v91 = (v90 - Previous[i]) * math_max_ret;
        Previous[i] = v90;
        Points[i] = v90 + v91 + (Vector3.new(0, -120, 0) + v89) * p83 * p83;
        local _ = i;
    end;

    local math_min_ret = math.min(1, 7 * p83);

    for i = 1, v87 do
        Points[i] = Points[i]:Lerp(v84 - Vector3.new(0, 1, 0) * Dangle.Length * i, math_min_ret);
        local _ = i;
    end;

    local AccessoryWeld = Parent:FindFirstChild("AccessoryWeld");
    local v92;

    if AccessoryWeld then
        v92 = AccessoryWeld.Part0;
    else
        v92 = AccessoryWeld;
    end;

    if Dangle.PushLimb and (AccessoryWeld and v92 == Parent) then
        v92 = AccessoryWeld.Part1;
    end;

    if Dangle.NoPush then
        v92 = nil;
    end;

    for i = 1, 2 do
        local _ = i;

        for i2 = 1, v87 do
            local v93 = Points[i2] - Points[i2 - 1];
            local Magnitude = v93.Magnitude;

            if Magnitude > 0.0001 then
                Points[i2] = Points[i2 - 1] + v93 * (Dangle.Length / Magnitude);
            else
                Points[i2] = Points[i2 - 1] - Vector3.new(0, 1, 0) * Dangle.Length;
            end;

            local v94;

            if v92 then
                Points[i2] = pushOut(v92, Points[i2]);
                v94 = i2;
            else
                v94 = i2;
            end;
        end;
    end;

    for i, v in Dangle.Links do
        local v95 = CFrame2:PointToObjectSpace(Points[i - 1]);
        local v96 = CFrame2:VectorToObjectSpace(Points[i - 1] - Points[i]);
        local CFrame_identity = CFrame.identity;

        if v96.Magnitude > 0.0001 then
            local Unit = v96.Unit;
            local v97 = (Vector3.new(0, 1, 0)):Cross(Unit);

            if v97.Magnitude > 0.00001 then
                local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
                local Unit2 = v97.Unit;
                local math_clamp_ret = math.clamp(Unit.Y, -1, 1);
                CFrame_identity = CFrame_fromAxisAngle(Unit2, (math.acos(math_clamp_ret)));
            elseif Unit.Y < 0 then
                CFrame_identity = CFrame.Angles(3.141592653589793, 0, 0);
            end;
        end;

        local v98 = Dangle.Root - Vector3.new(0, 1, 0) * Dangle.Length * (i - 1);
        v.Weld.C0 = CFrame.new(v95) * CFrame_identity * CFrame.new(-v98) * v.Rest;
    end;
end;

local function childBone(p99) -- Line: 337
    for _, child in p99:GetChildren() do
        if child:IsA("Bone") then
            return child;
        end;
    end;

    return nil;
end;

local function stepSpring(p100, p101, p102, p103) -- Line: 346
    local Parent = p100.Parent;
    local SpringState = p101.SpringState;

    if not (Parent and p100:IsDescendantOf(workspace)) then
        SpringState.Position = nil;

        return;
    end;

    local v104;

    if Parent:IsA("Bone") then
        v104 = Parent.TransformedWorldCFrame;
    else
        if not Parent:IsA("BasePart") then
            return;
        end;

        v104 = Parent.CFrame;
    end;

    local v105 = v104 * p101.SpringRest;
    local Position = v105.Position;

    if not SpringState.Position or (Position - SpringState.Position).Magnitude > 8 then
        SpringState.Position = Position;
        SpringState.Velocity = Vector3.new(0, 0, 0);
        SpringState.Angle = Vector3.new(0, 0, 0);
        SpringState.Spin = Vector3.new(0, 0, 0);

        return;
    end;

    local v106 = nil;

    for _, child in p100:GetChildren() do
        if child:IsA("Bone") then
            v106 = child;
            break;
        end;
    end;

    local v107 = v106 and (v105 * v106.CFrame).Position - Position or Position - v104.Position;

    if v107.Magnitude < 0.0001 then
        return;
    end;

    local Unit = v107.Unit;
    local v108 = (Position - SpringState.Position) / p103;
    local v109 = (v108 - SpringState.Velocity) / p103;
    SpringState.Position = Position;
    SpringState.Velocity = v108;
    local v110 = -v109 * 0.0045 * p101.Spring;
    local v111 = Unit:Cross(v110 - Unit * v110:Dot(Unit));

    if p101.Hang then
        local v112 = Unit:Cross(Vector3.new(-0, -1, -0));

        if v112.Magnitude > 0.0001 then
            local Unit2 = v112.Unit;
            local math_clamp_ret = math.clamp(-Unit.Y, -1, 1);
            v111 = v111 + Unit2 * math.acos(math_clamp_ret) * p101.Hang;
        end;
    end;

    local math_sin_ret = math.sin(p102 * 0.55 + p101.Phase);
    local v113 = math.max(0, math_sin_ret) ^ 16 * 0.08726646259971647 * p101.Spring;
    SpringState.Spin = SpringState.Spin + ((v111 + v105.RightVector * v113 - SpringState.Angle) * 120 - SpringState.Spin * 10) * p103;
    SpringState.Angle = SpringState.Angle + SpringState.Spin * p103;
    local v114 = p101.Hang and 0.8726646259971648 or 0.2792526803190927;

    if v114 < SpringState.Angle.Magnitude then
        SpringState.Angle = SpringState.Angle.Unit * v114;
    end;

    local v115 = SpringState.Angle.Magnitude > 0.00001 and CFrame.fromAxisAngle(SpringState.Angle.Unit, SpringState.Angle.Magnitude) or CFrame.identity;
    local Rotation = v105.Rotation;
    p100.CFrame = p101.SpringRest * (Rotation:Inverse() * v115 * Rotation);
end;

local function boneChain(p116, p117) -- Line: 402
    -- upvalues: u2 (copy)
    local CFrame_identity = CFrame.identity;

    while p116 and p116:IsA("Bone") do
        local v118;

        if p117 then
            v118 = u2[p116];
        else
            v118 = p117;
        end;

        CFrame_identity = (v118 and v118.SpringRest or p116.CFrame) * CFrame_identity;
        p116 = p116.Parent;
    end;

    return CFrame_identity, p116;
end;

local function setupFollowers(p119, p120) -- Line: 413
    -- upvalues: boneChain (copy)
    local v121, v122 = boneChain(p120, true);
    local v123 = {};
    local v124 = p120:FindFirstAncestorOfClass("Accessory") or v122;

    if v124 then
        for _, descendant in v124:GetDescendants() do
            if descendant:GetAttribute("FollowBone") == p120.Name then
                if descendant:IsA("JointInstance") then
                    table.insert(v123, {
                        Item = descendant,
                        Rest = descendant.C0
                    });
                elseif descendant:IsA("Attachment") then
                    table.insert(v123, {
                        Item = descendant,
                        Rest = descendant.CFrame
                    });
                end;
            end;
        end;
    end;

    p119.Followers = v123;
    p119.FollowRest = v121:Inverse();
end;

local function stepFollowers(p125, p126) -- Line: 432
    -- upvalues: setupFollowers (copy)
    if not p126.Followers then
        setupFollowers(p126, p125);
    end;

    if #p126.Followers == 0 or not p125:IsDescendantOf(workspace) then
        return;
    end;

    local CFrame_identity = CFrame.identity;

    while p125 and p125:IsA("Bone") do
        CFrame_identity = p125.CFrame * CFrame_identity;
        p125 = p125.Parent;
    end;

    local v127 = CFrame_identity * p126.FollowRest;

    for _, v in p126.Followers do
        if v.Item.Parent then
            if v.Item:IsA("JointInstance") then
                v.Item.C0 = v127 * v.Rest;
            else
                v.Item.CFrame = v127 * v.Rest;
            end;
        end;
    end;
end;

local function setupLich(p128, p129) -- Line: 451
    local v130 = p129:FindFirstAncestorOfClass("Accessory");
    local v131;

    if v130 then
        v131 = v130.Parent;
    else
        v131 = v130;
    end;

    if not (v131 and v131:IsA("Model")) then
        return false;
    end;

    local v132 = {};
    local v133 = {};

    for _, child in v131:GetChildren() do
        if child:IsA("Accessory") then
            local Handle = child:FindFirstChild("Handle");
            local v134;

            if Handle then
                v134 = Handle:FindFirstChild("AccessoryWeld");
            else
                v134 = Handle;
            end;

            if v134 and child:GetAttribute("LichFollow") then
                local v135 = v134.Part0 == Handle and "C1" or "C0";
                table.insert(v133, {
                    Weld = v134,
                    Side = v135,
                    Rest = v134[v135]
                });
            end;

            if child:GetAttribute("LichPulse") then
                for _, descendant in child:GetDescendants() do
                    if descendant:IsA("SurfaceAppearance") then
                        table.insert(v132, {
                            Look = descendant,
                            Base = descendant.EmissiveStrength
                        });
                    end;
                end;
            end;
        end;
    end;

    if #v133 < (p129:GetAttribute("LichFollowCount") or 1) then
        return false;
    end;

    local v136 = nil;

    for _, descendant in v130:GetDescendants() do
        if descendant:IsA("Weld") and descendant.Name == "LichJaw" then
            v136 = {
                Weld = descendant,
                Rest = descendant.C0
            };
        end;
    end;

    local os_clock_ret = os.clock();
    p128.Lich = {
        PulseAt = -10,
        Model = v131,
        Follow = v133,
        Jaw = v136,
        Glows = v132,
        Start = os_clock_ret,
        NextPulse = os_clock_ret + 2 + math.random() * 2
    };

    return true;
end;

local function stepLich(p137, p138, p139) -- Line: 489
    -- upvalues: setupLich (copy)
    if not (p138.Lich or setupLich(p138, p137)) then
        return;
    end;

    if not p137:IsDescendantOf(workspace) then
        return;
    end;

    local Lich = p138.Lich;
    local Scale = Lich.Model:GetScale();
    local v140 = (p137:GetAttribute("Lift") or 0.5) * Scale;
    local v141 = p137:GetAttribute("Pitch") or 0;
    local math_rad_ret = math.rad(v141);
    local v142 = (p137:GetAttribute("Forward") or 0) * Scale;
    local v143 = (p137:GetAttribute("Hover") or 0) * Scale;
    local v144 = p139 - Lich.Start;
    local v145 = CFrame.Angles(-math_rad_ret, 0, 0) * CFrame.new(0, -v140, v142);
    local v146 = CFrame.new(0, v143 + v140 + 0.05 * Scale * math.sin(v144 * 1.7), -v142) * CFrame.Angles(math_rad_ret + math.sin(v144 * 1.1) * 0.04, math.sin(v144 * 0.7) * 0.05, math.sin(v144 * 0.9 + 1) * 0.03) * v145;

    for _, v in Lich.Follow do
        if v.Weld.Parent then
            v.Weld[v.Side] = v146 * v.Rest;
        end;
    end;

    if Lich.Jaw and Lich.Jaw.Weld.Parent then
        local v147 = p137:GetAttribute("JawOpen") or 14;
        local math_rad_ret2 = math.rad(v147);
        local v148 = p137:GetAttribute("JawPeriod") or 10;
        local CFrame_new_ret = CFrame.new((p137:GetAttribute("JawHinge") or Vector3.new(0, 0, 0)) * Scale);
        local v149 = 0.5 - math.cos(v144 * 2 * 3.141592653589793 / v148) * 0.5;
        Lich.Jaw.Weld.C0 = CFrame_new_ret * CFrame.Angles(-math_rad_ret2 * (v149 * v149 * (3 - v149 * 2)), 0, 0) * CFrame_new_ret:Inverse() * Lich.Jaw.Rest;
    end;

    if Lich.NextPulse <= p139 then
        Lich.PulseAt = p139;
        Lich.NextPulse = p139 + 2.5 + math.random() * 2;
    end;

    local v150 = p139 - Lich.PulseAt;
    local v151;

    if v150 < 0.12 then
        v151 = v150 / 0.12;
    else
        v151 = v150 < 0.3 and 1 or math.max(0, 1 - (v150 - 0.3) / 0.7);
    end;

    for _, v in Lich.Glows do
        if v.Look.Parent then
            v.Look.EmissiveStrength = v.Base * (v151 * 1.2 + 1);
        end;
    end;
end;

local function setupLichTail(p152, p153) -- Line: 539
    local v154 = p153:FindFirstAncestorOfClass("Accessory");

    if not v154 then
        return false;
    end;

    local v155 = {};

    for _, descendant in v154:GetDescendants() do
        if descendant:IsA("Weld") and descendant.Name == "TailJoint" then
            local v156 = {
                Weld = descendant,
                Rest = descendant.C0,
                Order = descendant:GetAttribute("Order") or 0
            };
            table.insert(v155, v156);
        end;
    end;

    if #v155 == 0 then
        return false;
    end;

    table.sort(v155, function(p157, p158) -- Line: 553
        return p157.Order < p158.Order;
    end);
    p152.LichTail = {
        Joints = v155,
        Start = os.clock()
    };

    return true;
end;

local function stepLichTail(p159, p160, p161, p162) -- Line: 561
    -- upvalues: setupLichTail (copy)
    if not (p160.LichTail or setupLichTail(p160, p159)) then
        return;
    end;

    if not p159:IsDescendantOf(workspace) then
        return;
    end;

    local LichTail = p160.LichTail;
    local v163 = p159:FindFirstAncestorOfClass("Model");

    if v163 then
        v163 = v163:FindFirstChild("HumanoidRootPart");
    end;

    local v164, v165;

    if v163 then
        local AssemblyLinearVelocity = v163.AssemblyLinearVelocity;
        local v166 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude / 16;
        v164 = math.clamp(v166, 0, 1);
        v165 = math.clamp(v163.AssemblyAngularVelocity.Y, -4, 4);
    else
        v164 = 0;
        v165 = 0;
    end;

    local math_min_ret = math.min(1, p162 * 4);
    LichTail.Speed = (LichTail.Speed or 0) + (v164 - (LichTail.Speed or 0)) * math_min_ret;
    LichTail.Turn = (LichTail.Turn or 0) + (v165 - (LichTail.Turn or 0)) * math_min_ret;
    local v167 = p159:GetAttribute("SwayDeg") or 4;
    local v168 = math.rad(v167) * (1 + 0.35 * LichTail.Speed);
    local v169 = p159:GetAttribute("CurlDeg") or 1.6;
    local math_rad_ret = math.rad(v169);
    local v170 = p159:GetAttribute("FlickDeg") or 6;
    local math_rad_ret2 = math.rad(v170);
    local v171 = 6.283185307179586 / (p159:GetAttribute("SwayPeriod") or 3.3);
    LichTail.Phase = (LichTail.Phase or 0) + p162 * v171 * (1 + 0.7 * LichTail.Speed);
    local Phase = LichTail.Phase;

    if not LichTail.NextFlick then
        LichTail.NextFlick = p161 + 3 + math.random() * 3;
    end;

    if LichTail.NextFlick <= p161 then
        LichTail.FlickAt = p161;
        LichTail.FlickSide = math.random() < 0.5 and -1 or 1;
        LichTail.NextFlick = p161 + 6 + math.random() * 5;
    end;

    local v172 = LichTail.FlickAt and (p161 - LichTail.FlickAt or 99) or 99;
    local v173 = v172 < 1.2 and (math.sin(3.141592653589793 * v172 / 1.2) or 0) or 0;
    local v174 = #LichTail.Joints;

    for i, v in LichTail.Joints do
        if v.Weld.Parent then
            local v175 = (i - 1) / math.max(1, v174 - 1);
            local v176 = v168 * (0.3 + 0.7 * v175) * math.sin(Phase - i * 0.22) + v168 * 0.35 * v175 * math.sin(Phase * 1.9 - i * 0.4 + 1.3) + LichTail.Turn * 0.008726646259971648 * (0.4 + 0.6 * v175);
            local v177 = math_rad_ret * math.sin(Phase * 0.7 - i * 0.35 + 0.8) - 0.019198621771937627 * LichTail.Speed * (1 - v175);

            if v173 > 0 then
                v176 = v176 + math_rad_ret2 * LichTail.FlickSide * v173 * v175 * math.sin(v172 * 11 - i * 0.3);
                v177 = v177 - math_rad_ret2 * 0.5 * v173 * v175 * v175;
            end;

            v.Weld.C0 = v.Rest * CFrame.Angles(v177, v176, 0);
        end;
    end;
end;

local function scanLichWing(p178, p179) -- Line: 617
    local v180 = {};

    for i = #p178.Wings, 1, -1 do
        local v181 = p178.Wings[i];
        local v182;

        if v181.Weld.Parent and v181.Weld:IsDescendantOf(p179) then
            v180[v181.Weld] = true;
            v182 = i;
        else
            table.remove(p178.Wings, i);
            v182 = i;
        end;
    end;

    for _, descendant in p179:GetDescendants() do
        if descendant:IsA("Weld") and (descendant.Name == "WingWeld" and not v180[descendant]) then
            table.insert(p178.Wings, {
                Weld = descendant,
                Rest = descendant.C0,
                Side = descendant.C0.Position.X >= 0 and 1 or -1
            });
        end;
    end;

    p178.Scanned = os.clock();
end;

local function setupLichWing(p183, p184) -- Line: 635
    -- upvalues: scanLichWing (copy)
    local v185 = p184:FindFirstAncestorOfClass("Accessory");

    if not v185 then
        return false;
    end;

    local v186 = {
        Wings = {},
        Start = os.clock(),
        Accessory = v185
    };
    scanLichWing(v186, v185);

    if #v186.Wings == 0 then
        return false;
    end;

    p183.LichWing = v186;

    return true;
end;

local function stepLichWing(p187, p188, p189) -- Line: 650
    -- upvalues: setupLichWing (copy), scanLichWing (copy)
    if not p187:IsDescendantOf(workspace) then
        return;
    end;

    if not (p188.LichWing or setupLichWing(p188, p187)) then
        return;
    end;

    local LichWing = p188.LichWing;

    if p189 - (LichWing.Scanned or 0) > 1 then
        scanLichWing(LichWing, LichWing.Accessory);
    end;

    local v190 = p187:FindFirstAncestorOfClass("Model");
    local v191 = v190 and v190:GetScale() or 1;
    local v192 = p187:GetAttribute("FlapDeg") or 9;
    local math_rad_ret = math.rad(v192);
    local v193 = p187:GetAttribute("FoldDeg") or 6;
    local math_rad_ret2 = math.rad(v193);
    local v194 = 6.283185307179586 / (p187:GetAttribute("FlapPeriod") or 3.4);
    local v195 = (p187:GetAttribute("Hinge") or Vector3.new(0, 0, 0)) * v191;
    local v196 = p189 - LichWing.Start;
    local math_sin_ret = math.sin(v196 * v194);
    local v197 = math.sin(v196 * v194 - 0.9) * 0.5 + 0.5;

    for _, v in LichWing.Wings do
        if v.Weld.Parent then
            local CFrame_new_ret = CFrame.new(v195.X * v.Side, v195.Y, v195.Z);
            v.Weld.C0 = CFrame_new_ret * CFrame.Angles(0, -math_rad_ret2 * v197 * v.Side, math_rad_ret * math_sin_ret * v.Side) * CFrame_new_ret:Inverse() * v.Rest;
        end;
    end;
end;

local function track(u198) -- Line: 678
    -- upvalues: u2 (copy), watchEmitter (copy), setupChain (copy), untrack (copy)
    if u2[u198] or not u198:IsA("Attachment") then
        return;
    end;

    local u199 = {
        Base = u198.Position,
        BaseCFrame = u198.CFrame,
        Wave = u198:GetAttribute("Wave"),
        WaveHeight = u198:GetAttribute("WaveHeight") or 0
    };
    local v200 = u198:GetAttribute("WaveAngle") or 0;
    u199.WaveAngle = math.rad(v200);
    local v201 = u198:GetAttribute("WavePhase") or 0;
    u199.WavePhase = math.rad(v201);
    u199.WaveSpan = u198:GetAttribute("WaveSpan") or 1;
    u199.WaveSway = u198:GetAttribute("WaveSway") or 0;
    u199.WaveSwayRate = u198:GetAttribute("WaveSwayRate") or 0;
    u199.Phase = math.random() * 3.141592653589793 * 2;
    u199.Bob = u198:GetAttribute("Bob") == true;
    u199.Dangling = u198:GetAttribute("Dangle") == true;
    u199.Liching = u198:GetAttribute("Lich") == true;
    u199.Tailing = u198:GetAttribute("LichTail") == true;
    u199.Winging = u198:GetAttribute("LichWing") == true;
    local v202;

    if u198:IsA("Bone") then
        v202 = u198:GetAttribute("Spring") or nil;
    else
        v202 = nil;
    end;

    u199.Spring = v202;
    local v203;

    if u198:IsA("Bone") then
        v203 = u198:GetAttribute("Hang") or nil;
    else
        v203 = nil;
    end;

    u199.Hang = v203;
    u199.SpringState = {};
    u199.SpringRest = u198.CFrame;
    u199.Emitters = {};
    u199.Connects = {};
    u2[u198] = u199;

    for _, child in u198:GetChildren() do
        watchEmitter(u199, child);
    end;

    local u204 = u198:GetAttribute("Chain") == true;
    table.insert(u199.Connects, u198.ChildAdded:Connect(function(p205) -- Line: 710
        -- upvalues: u204 (copy), setupChain (ref), u199 (copy), u198 (copy), watchEmitter (ref)
        if u204 then
            if p205:IsA("Beam") then
                setupChain(u199, u198);
            else
                local v206 = u199;

                if v206.Tip and (p205:IsA("ParticleEmitter") and p205:GetAttribute("AtEnd")) then
                    local v207 = p205:Clone();
                    v207.Parent = v206.Tip;
                    p205.Enabled = false;
                    watchEmitter(v206, v207);
                end;
            end;
        end;

        watchEmitter(u199, p205);
    end));

    if u204 then
        setupChain(u199, u198);
    end;

    table.insert(u199.Connects, u198.AncestryChanged:Connect(function() -- Line: 723
        -- upvalues: u198 (copy), untrack (ref), u199 (copy)
        if u198:IsDescendantOf(game) then
            if u198:IsDescendantOf(workspace) then
                for i in u199.Emitters do
                    local Attribute = i:GetAttribute("Prime");

                    if Attribute and (i.Enabled and i:IsDescendantOf(workspace)) then
                        i:Emit(Attribute);
                    end;
                end;
            end;

            return;
        end;

        untrack(u198);
    end));
end;

local u208 = 0;

local function near(p209, p210) -- Line: 738
    if not p210 then
        return true;
    end;

    local v211;

    if p209:IsA("Attachment") then
        v211 = p209.WorldPosition;
    else
        if not p209:IsA("BasePart") then
            return true;
        end;

        v211 = p209.Position;
    end;

    local v212 = v211 - p210.CFrame.Position;

    if v212.Magnitude > 150 then
        return false;
    end;

    return v212:Dot(p210.CFrame.LookVector) > -8;
end;

function v1.Start() -- Line: 753
    -- upvalues: u3 (ref), CollectionService (copy), track (copy), untrack (copy), RunService (copy), u208 (ref), u2 (copy), near (copy), stepChain (copy), stepLich (copy), stepLichTail (copy), stepLichWing (copy), stepDangle (copy), stepSpring (copy), waveFrame (copy), stepFollowers (copy), waveBeams (copy), beamLength (copy)
    if u3 then
        return;
    end;

    u3 = true;
    CollectionService:GetInstanceAddedSignal("GWRaceAura"):Connect(track);
    CollectionService:GetInstanceRemovedSignal("GWRaceAura"):Connect(untrack);

    for _, v in CollectionService:GetTagged("GWRaceAura") do
        track(v);
    end;

    RunService.Heartbeat:Connect(function(p213) -- Line: 763
        -- upvalues: u208 (ref), u2 (ref), near (ref), stepChain (ref), stepLich (ref), stepLichTail (ref), stepLichWing (ref), stepDangle (ref), stepSpring (ref), waveFrame (ref), stepFollowers (ref), waveBeams (ref), beamLength (ref)
        local os_clock_ret = os.clock();
        local math_min_ret = math.min(p213, 0.05);
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v214 = u208 <= os_clock_ret;

        if v214 then
            u208 = os_clock_ret + 0.25;
        end;

        for i, v in u2 do
            if v214 or v.Near == nil then
                v.Near = near(i, workspace_CurrentCamera);
            end;

            if v.Near then
                if v.Tip then
                    stepChain(i, v, os_clock_ret, math_min_ret);
                end;

                if v.Liching then
                    stepLich(i, v, os_clock_ret);
                end;

                if v.Tailing then
                    stepLichTail(i, v, os_clock_ret, math_min_ret);
                end;

                if v.Winging then
                    stepLichWing(i, v, os_clock_ret);
                end;

                if v.Dangling then
                    stepDangle(i, v, os_clock_ret, math_min_ret);
                end;

                if v.Spring then
                    stepSpring(i, v, os_clock_ret, math_min_ret);
                end;

                if v.Wave then
                    i.CFrame = waveFrame(v, os_clock_ret);
                end;

                if v.Bob then
                    local v215 = math.sin(os_clock_ret * 1.6 + v.Phase) * 0.08;
                    local v216 = math.sin(os_clock_ret * 1.6 * 0.6 + v.Phase * 1.7) * 0.08 * 0.5;
                    i.Position = v.Base + Vector3.new(v216, v215, 0);
                end;
            end;
        end;

        for i, v in u2 do
            if v.Near then
                if v.Spring then
                    stepFollowers(i, v);
                end;

                if v.Wave then
                    for _, v2 in waveBeams(i, v) do
                        v2.TextureLength = beamLength(v2) / v2:GetAttribute("Links");
                    end;
                end;
            end;
        end;
    end);
end;

return v1;
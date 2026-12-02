-- Decompiled with Potassium's decompiler.

local u1 = {
    FieldOfView = 70,
    Aspect = 1.7777777777777777,
    Pitch = -24,
    Yaw = -6,
    Frame = {
        Left = -0.86,
        Right = 0.86,
        Bottom = -0.55,
        Top = 0.5
    },
    Occlusion = 0.15,
    MinLateral = 4,
    MaxLateralShift = 12,
    MaxDepthShift = 12,
    OpenNearShift = 6,
    MaxStep = 2.5,
    Gap = 0.5
};

function u1.Settings(p2) -- Line: 16
    -- upvalues: u1 (copy)
    return {
        Pitch = p2 and p2:GetAttribute("StagePitch") or u1.Pitch,
        Yaw = p2 and p2:GetAttribute("StageYaw") or u1.Yaw
    };
end;

function u1.Rotation(p3, p4) -- Line: 23
    -- upvalues: u1 (copy)
    local v5 = p4 or u1.Settings(p3);
    local LookVector = p3.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
    local v6 = Vector3_new_ret.Magnitude > 0.0001 and Vector3_new_ret.Unit or Vector3.new(0, 0, -1);
    local v7 = CFrame.Angles(0, math.rad(v5.Yaw), 0):VectorToWorldSpace(v6);

    return CFrame.lookAt(Vector3.new(0, 0, 0), v7) * CFrame.Angles(math.rad(v5.Pitch), 0, 0);
end;

function u1.Origin(p8) -- Line: 32
    return p8.PrimaryPart and p8.PrimaryPart.CFrame or p8:GetPivot();
end;

local function stageIgnored(p9, p10) -- Line: 36
    local Parent = p10.Parent;

    while Parent and Parent ~= p9 do
        if Parent:GetAttribute("StageIgnore") then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function hasStageIgnore(p11) -- Line: 47
    for _, child in ipairs(p11:GetChildren()) do
        if child:GetAttribute("StageIgnore") then
            return true;
        end;
    end;

    return false;
end;

function u1.ModelBox(p12, p13) -- Line: 56
    -- upvalues: u1 (copy), hasStageIgnore (copy), stageIgnored (copy)
    local v14 = p13 or u1.Origin(p12);

    if hasStageIgnore(p12) then
        local v15 = nil;
        local v16 = nil;

        for _, descendant in ipairs(p12:GetDescendants()) do
            if descendant:IsA("BasePart") and not stageIgnored(p12, descendant) then
                local v17 = v14:ToObjectSpace(descendant.CFrame);
                local v18 = descendant.Size / 2;

                for _, v in ipairs({ -1, 1 }) do
                    local v19 = v;

                    for _, v2 in ipairs({ -1, 1 }) do
                        local v20 = v2;

                        for _, v3 in ipairs({ -1, 1 }) do
                            local v21 = v17:PointToWorldSpace((Vector3.new(v19 * v18.X, v20 * v18.Y, v3 * v18.Z)));

                            if v15 then
                                v15 = v15:Min(v21) or v21;
                            else
                                v15 = v21;
                            end;

                            if v16 then
                                v16 = v16:Max(v21) or v21;
                            else
                                v16 = v21;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if v15 then
            return {
                Offset = CFrame.new((v15 + v16) / 2),
                Size = v16 - v15
            };
        end;
    end;

    local BoundingBox, v22 = p12:GetBoundingBox();

    return {
        Offset = v14:ToObjectSpace(BoundingBox),
        Size = v22
    };
end;

function u1.Corners(p23, p24, p25) -- Line: 83
    local v26 = p23 * p24.Offset;
    local v27 = p24.Size / 2;
    local v28 = p25 or {};

    for _, v in ipairs({ -1, 1 }) do
        local v29 = v;

        for _, v2 in ipairs({ -1, 1 }) do
            local v30 = v2;

            for _, v3 in ipairs({ -1, 1 }) do
                local Vector3_new_ret = Vector3.new(v29 * v27.X, v30 * v27.Y, v3 * v27.Z);
                table.insert(v28, v26:PointToWorldSpace(Vector3_new_ret));
            end;
        end;
    end;

    return v28;
end;

function u1.Flatten(p31, p32) -- Line: 97
    local LookVector = p32.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
    local v33 = Vector3_new_ret.Magnitude > 0.0001 and Vector3_new_ret.Unit or Vector3.new(0, 0, -1);
    local table_create_ret = table.create(#p31);

    for i = 1, #p31, 8 do
        local math_min_ret = math.min(i + 7, #p31);
        local v34 = i;
        local v35 = Vector3.new(0, 0, 0);

        for i2 = i, math_min_ret do
            v35 = v35 + p31[i2];
            local _ = i2;
        end;

        local v36 = v35 / (math_min_ret - v34 + 1);

        for i2 = v34, math_min_ret do
            local v37 = p31[i2];
            table_create_ret[i2] = v37 - v33 * (v37 - v36):Dot(v33);
            local _ = i2;
        end;
    end;

    return table_create_ret;
end;

function u1.Fit(p38, p39, p40, p41, p42, p43) -- Line: 117
    -- upvalues: u1 (copy)
    local v44 = p42 or u1.Frame;
    local RightVector = p38.RightVector;
    local UpVector = p38.UpVector;
    local LookVector = p38.LookVector;
    local v45 = math.rad(p40 or u1.FieldOfView) / 2;
    local math_tan_ret = math.tan(v45);
    local v46 = math_tan_ret * (p41 or u1.Aspect);
    local v47 = v44.Left * v46;
    local v48 = v44.Right * v46;
    local v49 = v44.Bottom * math_tan_ret;
    local v50 = v44.Top * math_tan_ret;
    local v51 = (1 / 0);
    local v52 = (1 / 0);
    local v53 = (1 / 0);
    local v54 = (1 / 0);

    for _, v in ipairs(p39) do
        local v55 = RightVector:Dot(v);
        local v56 = LookVector:Dot(v);
        v51 = math.min(v51, v48 * v56 - v55);
        v52 = math.min(v52, v55 - v47 * v56);
    end;

    for _, v in ipairs(p43 or p39) do
        local v57 = UpVector:Dot(v);
        local v58 = LookVector:Dot(v);
        v53 = math.min(v53, v50 * v58 - v57);
        v54 = math.min(v54, v57 - v49 * v58);
    end;

    local math_min_ret = math.min((v51 + v52) / (v48 - v47), (v53 + v54) / (v50 - v49));

    return CFrame.new(RightVector * ((v48 * math_min_ret - v51 + (v52 + v47 * math_min_ret)) / 2) + UpVector * ((v50 * math_min_ret - v53 + (v54 + v49 * math_min_ret)) / 2) + LookVector * math_min_ret) * p38;
end;

function u1.Project(p59, p60, p61) -- Line: 141
    -- upvalues: u1 (copy)
    local v62 = (1 / 0);
    local v63 = (-1 / 0);
    local v64 = (1 / 0);
    local v65 = (-1 / 0);

    for _, v in ipairs(u1.Corners(p60, p61)) do
        local v66 = p59:PointToObjectSpace(v);
        local math_max_ret = math.max(-v66.Z, 0.5);
        local v67 = v66.X / math_max_ret;
        local v68 = v66.Y / math_max_ret;
        v62 = math.min(v62, v67);
        v63 = math.max(v63, v67);
        v64 = math.min(v64, v68);
        v65 = math.max(v65, v68);
    end;

    return {
        X0 = v62,
        X1 = v63,
        Y0 = v64,
        Y1 = v65,
        Depth = -p59:PointToObjectSpace((p60 * p61.Offset).Position).Z
    };
end;

function u1.Covered(p69, p70) -- Line: 154
    local v71 = (p69.X1 - p69.X0) * (p69.Y1 - p69.Y0);

    if v71 <= 0 then
        return 0;
    end;

    local v72 = 0;

    for _, v in ipairs(p70) do
        if v.Depth < p69.Depth then
            local v73 = math.min(p69.X1, v.X1) - math.max(p69.X0, v.X0);
            local v74 = math.min(p69.Y1, v.Y1) - math.max(p69.Y0, v.Y0);

            if v73 > 0 and v74 > 0 then
                v72 = v72 + v73 * v74;
            end;
        end;
    end;

    return math.min(v72 / v71, 1);
end;

local function flatAxis(p75, p76) -- Line: 172
    local Vector2_new_ret = Vector2.new(p75.X, p75.Z);

    if Vector2_new_ret.Magnitude > 0.001 then
        p76 = Vector2_new_ret.Unit or p76;
    end;

    return p76;
end;

local function footprint(p77, p78) -- Line: 177
    local v79 = p77 * p78.Offset;
    local v80 = {
        Centre = Vector2.new(v79.Position.X, v79.Position.Z)
    };
    local v81 = {};
    local RightVector = v79.RightVector;
    local Vector2_new_ret = Vector2.new(1, 0);
    local Vector2_new_ret2 = Vector2.new(RightVector.X, RightVector.Z);

    if Vector2_new_ret2.Magnitude > 0.001 then
        Vector2_new_ret = Vector2_new_ret2.Unit or Vector2_new_ret;
    end;

    local LookVector = v79.LookVector;
    local Vector2_new_ret3 = Vector2.new(0, 1);
    local Vector2_new_ret4 = Vector2.new(LookVector.X, LookVector.Z);

    if Vector2_new_ret4.Magnitude > 0.001 then
        Vector2_new_ret3 = Vector2_new_ret4.Unit or Vector2_new_ret3;
    end;

    v81[1], v81[2] = Vector2_new_ret, Vector2_new_ret3;
    v80.Axes = v81;
    v80.Half = { p78.Size.X / 2, p78.Size.Z / 2 };

    return v80;
end;

local function reach(p82, p83) -- Line: 186
    local v84 = p83:Dot(p82.Axes[1]);
    local v85 = math.abs(v84) * p82.Half[1];
    local v86 = p83:Dot(p82.Axes[2]);

    return v85 + math.abs(v86) * p82.Half[2];
end;

local function clear(p87, p88, p89) -- Line: 190
    local v90 = p88.Centre - p87.Centre;

    for _, v in ipairs({ p87, p88 }) do
        for _, v2 in ipairs(v.Axes) do
            local v91 = v2:Dot(v90);
            local math_abs_ret = math.abs(v91);
            local v92 = v2:Dot(p87.Axes[1]);
            local v93 = math.abs(v92) * p87.Half[1];
            local v94 = v2:Dot(p87.Axes[2]);
            local v95 = v93 + math.abs(v94) * p87.Half[2];
            local v96 = v2:Dot(p88.Axes[1]);
            local v97 = math.abs(v96) * p88.Half[1];
            local v98 = v2:Dot(p88.Axes[2]);

            if v95 + (v97 + math.abs(v98) * p88.Half[2]) + p89 <= math_abs_ret then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1.Overlaps(p99, p100, p101, p102, p103) -- Line: 202
    -- upvalues: clear (copy), footprint (copy)
    return not clear(footprint(p99, p100), footprint(p101, p102), p103 or 0);
end;

local function lateralSteps() -- Line: 206
    -- upvalues: u1 (copy)
    local v104 = { 0 };

    for i = 1, math.floor(u1.MaxLateralShift / 0.75) do
        table.insert(v104, i * 0.75);
        table.insert(v104, -i * 0.75);
        local _ = i;
    end;

    return v104;
end;

function u1.Arrange(p105) -- Line: 217
    -- upvalues: lateralSteps (copy), u1 (copy), footprint (copy), clear (copy)
    local Rotation = p105.Rotation;
    local Entries = p105.Entries;
    local Ground = p105.Ground;
    local Open = p105.Open;
    local Unit = Vector3.new(Rotation.RightVector.X, 0, Rotation.RightVector.Z).Unit;
    local Unit2 = Vector3.new(Rotation.LookVector.X, 0, Rotation.LookVector.Z).Unit;
    local v106 = {};

    for _, v in ipairs(Entries) do
        v106[v.Key] = v.Home;
    end;

    local v107 = lateralSteps();

    for i = 1, 2 do
        local _ = i;
        local v108 = {};

        for _, v in ipairs(Entries) do
            u1.Corners(v106[v.Key], v.Box, v108);
        end;

        local v109 = u1.Fit(Rotation, v108, p105.FieldOfView, p105.Aspect, p105.Frame);
        local Position = v109.Position;
        local table_clone_ret = table.clone(Entries);
        table.sort(table_clone_ret, function(p110, p111) -- Line: 237
            -- upvalues: Unit2 (copy), Position (copy)
            return Unit2:Dot(p110.Home.Position - Position) < Unit2:Dot(p111.Home.Position - Position);
        end);

        for _, v in ipairs(table_clone_ret) do
            if not v.Fixed then
                local v112 = v;
                local v113 = {};
                local v114 = {};

                for _, v2 in ipairs(Entries) do
                    if v2 ~= v112 then
                        local v115 = v106[v2.Key];
                        local v116 = u1.Project(v109, v115, v2.Box);
                        local v117 = {
                            Shape = footprint(v115, v2.Box),
                            Rect = v116
                        };
                        table.insert(v113, v117);
                        table.insert(v114, v116);
                    end;
                end;

                local Home = v112.Home;
                local v118 = Unit:Dot(Home.Position - Position);
                local math_sign_ret = math.sign(v118);
                local v119 = Ground(Home.Position);
                local v120 = v119 and (Home.Position.Y - v119.Y or 0) or 0;
                local v121 = Home;
                local v122 = (1 / 0);

                for i2 = Open and -u1.OpenNearShift or 0, u1.MaxDepthShift do
                    local v123 = i2;

                    for _, v2 in ipairs(v107) do
                        local v124 = Home.Position + Unit * v2 + Unit2 * v123;
                        local v125 = Unit:Dot(v124 - Position);

                        if math.sign(v125) == math_sign_ret and math.abs(v125) >= u1.MinLateral then
                            local v126 = Ground(v124);

                            if v126 and (not v119 or math.abs(v126.Y - v119.Y) <= u1.MaxStep) then
                                local v127 = CFrame.new((Vector3.new(v124.X, v126.Y + v120, v124.Z))) * Home.Rotation;
                                local v128 = footprint(v127, v112.Box);
                                local v129 = v2;
                                local v130 = false;

                                for _, v3 in ipairs(v113) do
                                    if not clear(v128, v3.Shape, u1.Gap) then
                                        v130 = true;
                                        break;
                                    end;
                                end;

                                if not v130 then
                                    local v131 = u1.Project(v109, v127, v112.Box);
                                    local v132 = u1.Covered(v131, v114);
                                    local v133 = 0;

                                    for _, v3 in ipairs(v113) do
                                        v133 = math.max(v133, u1.Covered(v3.Rect, { v131 }));
                                    end;

                                    local v134 = math.abs(v129) + math.abs(v123) * 0.7;

                                    if u1.Occlusion < v132 then
                                        v134 = v134 + (40 + v132 * 100);
                                    end;

                                    if u1.Occlusion < v133 then
                                        v134 = v134 + (v133 * 100 + 40);
                                    end;

                                    if v134 < v122 and (not Open or Open(v127, v112.Box)) then
                                        v121 = v127;
                                        v122 = v134;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;

                v106[v112.Key] = v121;
            end;
        end;
    end;

    return v106;
end;

u1.OutlineFolders = {
    Enemies = true
};
u1.OutlineDirections = {};

for i = -1, 1 do
    local v135 = i;

    for i2 = -1, 1 do
        local v136 = i2;

        for i3 = -1, 1 do
            local v137;

            if v135 == 0 and (v136 == 0 and i3 == 0) then
                v137 = i3;
            else
                local OutlineDirections = u1.OutlineDirections;
                local Unit = Vector3.new(v135, v136, i3).Unit;
                table.insert(OutlineDirections, Unit);
                v137 = i3;
            end;
        end;
    end;
end;

local u138 = setmetatable({}, {
    __mode = "k"
});

function u1.MeasureOutline(p139) -- Line: 317
    -- upvalues: u1 (copy), stageIgnored (copy)
    local v140 = u1.Origin(p139);
    local v141 = {};
    local v142 = {};

    for _, descendant in ipairs(p139:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant ~= p139.PrimaryPart and (descendant.Transparency < 0.95 and not stageIgnored(p139, descendant))) then
            local v143 = v140:ToObjectSpace(descendant.CFrame);
            local v144 = descendant.Size / 2;

            for _, v in ipairs({ -1, 1 }) do
                local v145 = v;

                for _, v2 in ipairs({ -1, 1 }) do
                    local v146 = v2;

                    for _, v3 in ipairs({ -1, 1 }) do
                        local v147 = v143:PointToWorldSpace((Vector3.new(v145 * v144.X, v146 * v144.Y, v3 * v144.Z)));

                        for i, v4 in ipairs(u1.OutlineDirections) do
                            local v148 = v147:Dot(v4);

                            if not v142[i] or v142[i] < v148 then
                                v142[i] = v148;
                                v141[i] = v147;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if next(v141) == nil then
        return nil;
    end;

    local Attribute = p139:GetAttribute("StageTop");
    local v149 = {};

    for _, v in pairs(v141) do
        local v150;

        if type(Attribute) == "number" and Attribute < v.Y then
            v150 = Vector3.new(v.X, Attribute, v.Z);
        else
            v150 = v;
        end;

        table.insert(v149, v150);
    end;

    return v149;
end;

function u1.EncodeOutline(p151) -- Line: 353
    local table_create_ret = table.create(#p151);

    for i, v in ipairs(p151) do
        table_create_ret[i] = string.format("%.2f,%.2f,%.2f", v.X, v.Y, v.Z);
    end;

    return table.concat(table_create_ret, ";");
end;

function u1.Outline(p152) -- Line: 361
    -- upvalues: u138 (copy)
    local Attribute = p152:GetAttribute("StageOutline");

    if type(Attribute) ~= "string" or Attribute == "" then
        return nil;
    end;

    local v153 = u138[p152];

    if v153 and v153.Raw == Attribute then
        return v153.Points;
    end;

    local v154 = {};

    for i, v, v2 in string.gmatch(Attribute, "([%-%d%.]+),([%-%d%.]+),([%-%d%.]+)") do
        local v155 = tonumber(i);
        local v156 = tonumber(v);
        local v157 = tonumber(v2);
        local Vector3_new_ret = Vector3.new(v155, v156, v157);
        table.insert(v154, Vector3_new_ret);
    end;

    if #v154 == 0 then
        return nil;
    end;

    u138[p152] = {
        Raw = Attribute,
        Points = v154
    };

    return v154;
end;

function u1.FighterPoints(p158) -- Line: 381
    -- upvalues: u1 (copy)
    local v159 = {};

    for _, v in ipairs(p158) do
        if v.PrimaryPart then
            local Attribute = v:GetAttribute("StageHome");
            local v160 = typeof(Attribute) == "CFrame" and Attribute and Attribute or u1.Origin(v);
            local v161 = u1.OutlineFolders[v.Parent and (v.Parent.Name or "") or ""] and u1.Outline(v);

            if v161 then
                for _, v2 in ipairs(v161) do
                    table.insert(v159, v160:PointToWorldSpace(v2));
                end;
            else
                u1.Corners(v160, u1.StableBox(v), v159);
            end;
        end;
    end;

    return v159;
end;

function u1.Inside(p162, p163, p164, p165, p166, p167) -- Line: 400
    -- upvalues: u1 (copy)
    local v168 = p166 or u1.Frame;
    local v169 = math.rad(p164 or u1.FieldOfView) / 2;
    local math_tan_ret = math.tan(v169);
    local v170 = math_tan_ret * (p165 or u1.Aspect);

    for _, v in ipairs(p163) do
        local v171 = p162:PointToObjectSpace(v);
        local v172 = -v171.Z;

        if v172 <= 0.1 then
            return false;
        end;

        local v173 = v171.X / (v172 * v170);

        if v173 < v168.Left or v168.Right < v173 then
            return false;
        end;
    end;

    for _, v in ipairs(p167 or p163) do
        local v174 = p162:PointToObjectSpace(v);
        local v175 = -v174.Z;

        if v175 <= 0.1 then
            return false;
        end;

        local v176 = v174.Y / (v175 * math_tan_ret);

        if v176 < v168.Bottom or v168.Top < v176 then
            return false;
        end;
    end;

    return true;
end;

u1.PartyFolders = {
    Players = true,
    Allies = true
};
u1.FavorEnemies = 0.05;
u1.MaxFavor = 0.2;
u1.FavorStep = 0.05;
u1.FavorGain = 1;

local function average(p177) -- Line: 435
    local v178 = Vector3.new(0, 0, 0);

    for _, v in ipairs(p177) do
        v178 = v178 + v;
    end;

    return v178 / #p177;
end;

function u1.FitAround(p179, p180, p181, p182, p183, p184, p185) -- Line: 443
    -- upvalues: u1 (copy)
    local v186 = p185 or u1.Frame;
    local RightVector = p179.RightVector;
    local UpVector = p179.UpVector;
    local LookVector = p179.LookVector;
    local v187 = math.rad(p183 or u1.FieldOfView) / 2;
    local math_tan_ret = math.tan(v187);
    local v188 = math_tan_ret * (p184 or u1.Aspect);
    local v189 = v186.Left * v188;
    local v190 = v186.Right * v188;
    local v191 = v186.Bottom * math_tan_ret;
    local v192 = v186.Top * math_tan_ret;
    local v193 = RightVector:Dot(p180);
    local v194 = LookVector:Dot(p180);
    local v195 = p181 * v188;
    local v196 = (1 / 0);
    local v197 = (1 / 0);
    local v198 = (1 / 0);

    for _, v in ipairs(p182) do
        local v199 = RightVector:Dot(v);
        local v200 = UpVector:Dot(v);
        local v201 = LookVector:Dot(v);
        local v202 = v199 - v193 + v195 * v194;
        v196 = math.min(v196, (v202 - v190 * v201) / (v195 - v190), (v189 * v201 - v202) / (v189 - v195));
        v198 = math.min(v198, v192 * v201 - v200);
        v197 = math.min(v197, v200 - v191 * v201);
    end;

    local math_min_ret = math.min(v196, (v198 + v197) / (v192 - v191));

    return CFrame.new(RightVector * (v193 - v195 * (v194 - math_min_ret)) + UpVector * ((v192 * math_min_ret - v198 + (v197 + v191 * math_min_ret)) / 2) + LookVector * math_min_ret) * p179;
end;

function u1.LiftFrame(p203, p204) -- Line: 467
    -- upvalues: u1 (copy)
    if not p203 or p203 == 0 then
        return u1.Frame;
    end;

    local v205 = math.rad(p204 or u1.FieldOfView) / 2;
    local math_tan_ret = math.tan(v205);
    local table_clone_ret = table.clone(u1.Frame);
    table_clone_ret.Bottom = math.min(table_clone_ret.Bottom + p203 / math_tan_ret, table_clone_ret.Top - 0.3);

    return table_clone_ret;
end;

function u1.Camera(p206, p207, p208, p209, p210) -- Line: 477
    -- upvalues: u1 (copy)
    local v211 = u1.Rotation(p206);
    local v212 = u1.ReferencePoints(p206);

    for _, v in ipairs(u1.FighterPoints(p207)) do
        table.insert(v212, v);
    end;

    if #v212 == 0 then
        return p206.CFrame;
    end;

    local v213 = {};
    local v214 = {};

    for _, v in ipairs(p207) do
        if v.PrimaryPart then
            local Attribute = v:GetAttribute("StageHome");
            local Position = (typeof(Attribute) == "CFrame" and Attribute and Attribute or u1.Origin(v)).Position;
            local v215 = v.Parent and v.Parent.Name;

            if v215 == "Enemies" then
                table.insert(v214, Position);
            elseif u1.PartyFolders[v215] then
                table.insert(v213, Position);
            end;
        end;
    end;

    if #v213 == 0 or #v214 == 0 then
        return u1.Fit(v211, v212, p208, p209, p210);
    end;

    local v216 = Vector3.new(0, 0, 0);

    for _, v in ipairs(v213) do
        v216 = v216 + v;
    end;

    local v217 = v216 / #v213;
    local v218 = Vector3.new(0, 0, 0);

    for _, v in ipairs(v214) do
        v218 = v218 + v;
    end;

    local v219 = v218 / #v214;
    local v220 = v211.RightVector:Dot(v219 - v217) >= 0 and -1 or 1;
    local v221 = (v217 + v219) / 2;
    local v222 = {};
    local v223 = (-1 / 0);

    for i = u1.FavorEnemies, u1.MaxFavor + 1e-6, u1.FavorStep do
        local v224 = u1.FitAround(v211, v221, v220 * i, v212, p208, p209, p210);
        local v225 = v224.Position:Dot(v211.LookVector);
        table.insert(v222, {
            Camera = v224,
            Depth = v225
        });
        v223 = math.max(v223, v225);
        local _ = i;
    end;

    for _, v in ipairs(v222) do
        if v.Depth >= v223 - u1.FavorGain then
            return v.Camera;
        end;
    end;

    return v222[1].Camera;
end;

u1.PlayerBox = {
    Size = Vector3.new(4.2, 5.5, 2),
    Offset = CFrame.new(0, -0.25, 0)
};
u1.ReferenceBox = {
    Size = Vector3.new(4.5, 6, 9.5),
    Offset = CFrame.new(0, -0.5, -1)
};
u1.FrontInset = 3;
u1.SideGap = 3;
u1.RowGap = 1.5;
u1.RoomMargin = 8;
u1.RowWidth = 28;
u1.EnemyLateral = 4.5;
u1.EnemyRow = 9;
u1.StageCapacity = 8;
u1.MirrorRow = 7.5;
u1.MirrorFront = 3.75;
u1.PartyGap = 28;
u1.MirrorPair = 8.5;
u1.MirrorSlots = { { -4.25, 0 }, { 4.25, 0 }, { -9, 1 }, { 9, 1 }, { 0, 1 }, { -4.25, 2 }, { 4.25, 2 }, { 0, 2 } };
u1.MirrorLayouts = { { { 0, 0 } }, { { -4.25, 0 }, { 4.25, 0 } }, { { -4.25, 0 }, { 4.25, 0 }, { 0, 1 } } };
u1.MaxBackPush = 2;
u1.BackOcclusion = 0.5;
u1.ClearDepth = 10;
u1.ClearLateral = 3;
u1.ClearRadius = 30;
u1.EnemySlots = { { 0 }, { -1, 1 }, { -1, 0, 1 }, { -1.5, -0.5, 0.5, 1.5 } };

function u1.StableBox(p226) -- Line: 552
    -- upvalues: u1 (copy)
    local Attribute = p226:GetAttribute("StageBoxSize");
    local Attribute2 = p226:GetAttribute("StageBoxOffset");

    if typeof(Attribute) == "Vector3" and typeof(Attribute2) == "CFrame" then
        return {
            Offset = Attribute2,
            Size = Attribute
        };
    end;

    if p226.Parent and p226.Parent.Name == "Players" then
        return u1.PlayerBox;
    end;

    return u1.ModelBox(p226);
end;

function u1.MarkBox(p227, p228) -- Line: 563
    -- upvalues: u1 (copy)
    local v229 = p228 or u1.ModelBox(p227);
    p227:SetAttribute("StageBoxSize", v229.Size);
    p227:SetAttribute("StageBoxOffset", v229.Offset);
    local v230 = u1.MeasureOutline(p227);
    p227:SetAttribute("StageOutline", v230 and u1.EncodeOutline(v230) or nil);

    return v229;
end;

local function footprintArea(p231) -- Line: 572
    return p231.Size.X * p231.Size.Z;
end;

local function extent(p232, p233, p234) -- Line: 576
    local v235 = p233 * p234.Offset.Rotation;
    local v236 = p232:Dot(v235.RightVector);
    local v237 = math.abs(v236) * p234.Size.X;
    local v238 = p232:Dot(v235.LookVector);

    return v237 + math.abs(v238) * p234.Size.Z;
end;

function u1.EnemyAnchor(p239, p240, p241, p242) -- Line: 581
    -- upvalues: u1 (copy)
    local Vector3_new_ret = Vector3.new(p239.RightVector.X, 0, p239.RightVector.Z);
    local Vector3_new_ret2 = Vector3.new(p239.LookVector.X, 0, p239.LookVector.Z);
    local v243 = (p240 - p241) * Vector3.new(1, 0, 1);

    if Vector3_new_ret.Magnitude < 0.001 or (Vector3_new_ret2.Magnitude < 0.001 or v243.Magnitude < 1) then
        return nil;
    end;

    local Unit = Vector3_new_ret.Unit;
    local Unit2 = Vector3_new_ret2.Unit;
    local Unit3 = v243.Unit;

    if u1.PartyGap then
        p241 = Vector3.new(p240.X, p241.Y, p240.Z) - Unit3 * u1.PartyGap;
    end;

    local v244 = Unit:Dot(v243);
    local math_sign_ret = math.sign(v244);
    local v245 = math_sign_ret == 0 and -1 or math_sign_ret;
    local v246 = Unit * -v245;
    local v247 = (1 / 0);
    local v248 = (1 / 0);
    local v249 = (-1 / 0);

    for _, v in ipairs(p242) do
        local v250 = v246:Dot(v - p241);
        v247 = math.min(v247, v250);
        v248 = math.min(v248, v250);
        v249 = math.max(v249, v250);
    end;

    if v247 == (1 / 0) then
        v248 = 0;
        v247 = 0;
        v249 = 0;
    end;

    return {
        Centre = p241,
        Right = Unit,
        Depth = Unit2,
        Inner = v245,
        Toward = Unit2,
        Across = v246,
        Start = v247 - u1.FrontInset,
        Room = v249 - v248 + u1.RoomMargin,
        Facing = CFrame.lookAt(Vector3.new(0, 0, 0), Unit3)
    };
end;

function u1.ReadSign(p251) -- Line: 621
    return 1;
end;

function u1.RowSpot(p252, p253, p254) -- Line: 625
    return p252.Centre + p252.Across * p254 + p252.Toward * p253;
end;

local function pitch(p255, p256) -- Line: 629
    -- upvalues: u1 (copy)
    return math.max(p255.Width / 2 + u1.SideGap + p256.Width / 2, u1.EnemyLateral);
end;

local function staggerX(p257, p258, p259) -- Line: 633
    -- upvalues: u1 (copy)
    local v260 = p257[p258];
    local v261 = p257[p258 + 1];

    if v260 and v261 then
        return (v260.X + v261.X) / 2;
    end;

    if v260 then
        return v260.X + math.max(v260.Width / 2 + u1.SideGap + p259.Width / 2, u1.EnemyLateral) / 2;
    end;

    local v262 = p257[#p257];

    return v262.X + math.max(v262.Width / 2 + u1.SideGap + p259.Width / 2, u1.EnemyLateral) * (p258 - #p257 + 0.5);
end;

function u1.EnemyHomes(p263) -- Line: 645
    -- upvalues: u1 (copy)
    local Anchor = p263.Anchor;
    local Ground = p263.Ground;
    local Facing = Anchor.Facing;
    local table_clone_ret = table.clone(p263.Entries);
    table.sort(table_clone_ret, function(p264, p265) -- Line: 650
        return (p264.Order or 0) < (p265.Order or 0);
    end);
    local v266 = {};

    for _, v in ipairs(table_clone_ret) do
        local v267 = {
            Entry = v
        };
        local Across = Anchor.Across;
        local Box = v.Box;
        local v268 = Facing * Box.Offset.Rotation;
        local v269 = Across:Dot(v268.RightVector);
        local v270 = math.abs(v269) * Box.Size.X;
        local v271 = Across:Dot(v268.LookVector);
        v267.Width = v270 + math.abs(v271) * Box.Size.Z;
        local Toward = Anchor.Toward;
        local Box2 = v.Box;
        local v272 = Facing * Box2.Offset.Rotation;
        local v273 = Toward:Dot(v272.RightVector);
        local v274 = math.abs(v273) * Box2.Size.X;
        local v275 = Toward:Dot(v272.LookVector);
        v267.Length = v274 + math.abs(v275) * Box2.Size.Z;
        table.insert(v266, v267);
    end;

    local LookVector = Facing.LookVector;
    local v276 = LookVector:Cross(Vector3.new(0, 1, 0));
    local v277 = {};
    local v278 = {};

    for _, v in ipairs(v266) do
        local Box = v.Entry.Box;
        local v279 = Facing * Box.Offset.Rotation;
        local v280 = LookVector:Dot(v279.RightVector);
        local v281 = math.abs(v280) * Box.Size.X;
        local v282 = LookVector:Dot(v279.LookVector);
        v.Along = v281 + math.abs(v282) * Box.Size.Z;
        local Box2 = v.Entry.Box;
        local v283 = Facing * Box2.Offset.Rotation;
        local v284 = v276:Dot(v283.RightVector);
        local v285 = math.abs(v284) * Box2.Size.X;
        local v286 = v276:Dot(v283.LookVector);
        v.Across = v285 + math.abs(v286) * Box2.Size.Z;
        table.insert(v.Entry.Boss == true and v278 and v278 or v277, v);
    end;

    if #v277 == 0 and #v278 > 0 then
        table.insert(v277, table.remove(v278, 1));
    end;

    local v287 = 0;
    local v288 = 0;

    for _, v in ipairs(v277) do
        v287 = math.max(v287, v.Along);
        v288 = math.max(v288, v.Across);
    end;

    local math_max_ret = math.max(u1.MirrorRow, v287 + u1.RowGap);
    local math_max_ret2 = math.max(1, (v288 + u1.SideGap) / u1.MirrorPair);
    local v289 = u1.MirrorLayouts[#v277] or u1.MirrorSlots;
    local v290 = 0;

    for i, v in ipairs(v277) do
        local v291 = v289[i] or u1.MirrorSlots[math.min(i, #u1.MirrorSlots)];
        v.Row = v291[2] + 1;
        v290 = math.max(v290, v291[2]);
        v.Wanted = Anchor.Centre + LookVector * (u1.MirrorFront - v291[2] * math_max_ret) + v276 * (v291[1] * math_max_ret2);
    end;

    if #v278 > 0 then
        local v292 = 0;
        local v293 = 0;

        for _, v in ipairs(v278) do
            v292 = v292 + v.Across;
            v293 = math.max(v293, v.Along);
        end;

        local v294 = u1.MirrorFront - v290 * math_max_ret - (v287 / 2 + u1.RowGap + v293 / 2);
        local v295 = -(v292 + u1.SideGap * (#v278 - 1)) / 2;

        for _, v in ipairs(v278) do
            v.Row = v290 + 2;
            v.Wanted = Anchor.Centre + LookVector * v294 + v276 * (v295 + v.Across / 2);
            v295 = v295 + (v.Across + u1.SideGap);
        end;
    end;

    local v296 = Ground(Anchor.Centre);
    local v297 = v296 and v296.Y or Anchor.Centre.Y;
    local table_clone_ret2 = table.clone(p263.Obstacles or {});
    local v298 = {};
    local v299 = {};

    for _, v in ipairs(v266) do
        local Entry = v.Entry;
        local Wanted = v.Wanted;

        if p263.Obstacles then
            Wanted = u1.ClearSpot(Wanted, Facing, Entry.Box, Anchor, table_clone_ret2);
        end;

        local v300 = Wanted - Anchor.Centre;
        local v301 = nil;
        local v302 = nil;

        for _, v2 in ipairs({ 1, 0.85, 0.7, 0.55 }) do
            local v303 = Anchor.Centre + v300 * v2;
            local v304 = Ground(v303);

            if v304 and math.abs(v304.Y - v297) <= u1.MaxStep * 2 then
                v302 = v303;
                v301 = v304;
                break;
            end;
        end;

        if v301 then
            Wanted = v302;
        else
            v301 = Vector3.new(Wanted.X, v297, Wanted.Z);
        end;

        local Footprint = u1.Footprint;
        local v305 = CFrame.new(Wanted) * Facing * Entry.Box.Offset.Rotation;
        table.insert(table_clone_ret2, Footprint(v305, Entry.Box.Size));
        local v306 = Facing:VectorToWorldSpace(Entry.Box.Offset.Position);
        local v307 = Wanted - Vector3.new(v306.X, 0, v306.Z);
        v299[Entry.Key] = CFrame.new(v307.X, v301.Y + (Entry.Lift or 0), v307.Z) * Facing;
        v298[Entry.Key] = CFrame.new(Wanted.X, v301.Y, Wanted.Z) * Facing;
    end;

    return v299, v298;
end;

function u1.Extent(p308, p309, p310) -- Line: 731
    local v311 = p309 * p310.Offset.Rotation;
    local v312 = p308:Dot(v311.RightVector);
    local v313 = math.abs(v312) * p310.Size.X;
    local v314 = p308:Dot(v311.LookVector);

    return v313 + math.abs(v314) * p310.Size.Z;
end;

function u1.Footprint(p315, p316) -- Line: 735
    -- upvalues: footprint (copy)
    return footprint(p315, {
        Offset = CFrame.identity,
        Size = p316
    });
end;

function u1.ClearSpot(p317, u318, u319, p320, p321) -- Line: 739
    -- upvalues: u1 (copy), footprint (copy), clear (copy)
    local Vector2_new_ret = Vector2.new(p317.X, p317.Z);
    local u322 = {};

    for _, v in ipairs(p321) do
        if (v.Centre - Vector2_new_ret).Magnitude < u1.ClearRadius then
            table.insert(u322, v);
        end;
    end;

    local function free(p323) -- Line: 747
        -- upvalues: footprint (ref), u318 (copy), u319 (copy), u322 (copy), clear (ref), u1 (ref)
        local v324 = footprint(CFrame.new(p323) * u318 * u319.Offset.Rotation, {
            Offset = CFrame.identity,
            Size = u319.Size
        });

        for _, v in ipairs(u322) do
            if not clear(v324, v, u1.Gap) then
                return false;
            end;
        end;

        return true;
    end;

    if free(p317) then
        return p317, true;
    end;

    local v325 = p320.Right * -p320.Inner;
    local v326 = nil;
    local v327 = nil;

    for i = -u1.ClearDepth, u1.ClearDepth do
        local v328 = i;

        for i2 = -u1.ClearLateral, u1.ClearLateral do
            local v329 = math.abs(v328) * 0.6 + math.abs(i2);
            local v330;

            if v326 and v329 >= v326 then
                v330 = i2;
            else
                local v331 = p317 + p320.Depth * v328 + v325 * i2;

                if free(v331) then
                    v327 = v331;
                    v326 = v329;
                    v330 = i2;
                else
                    v330 = i2;
                end;
            end;
        end;
    end;

    return v327 or p317, v327 ~= nil;
end;

function u1.ReferenceHomes(p332, p333, p334, p335, p336) -- Line: 775
    -- upvalues: u1 (copy)
    local ReferenceBox = u1.ReferenceBox;
    local v337 = {};

    for i = 1, p334 or #u1.EnemySlots do
        table.insert(v337, {
            Key = i,
            Box = ReferenceBox,
            Lift = ReferenceBox.Size.Y / 2 - ReferenceBox.Offset.Y,
            Order = i
        });
        local _ = i;
    end;

    return u1.EnemyHomes({
        Anchor = p332,
        Entries = v337,
        Ground = p333,
        Rotation = p335,
        Points = p336
    });
end;

function u1.Mirror(p338, p339, p340) -- Line: 784
    local v341 = (p340 - p339) * Vector3.new(1, 0, 1);

    if v341.Magnitude < 0.001 then
        return p338;
    end;

    local Unit = v341.Unit;
    local Position = p338.Position;
    local v342 = Position - Unit * 2 * (Position - (p339 + p340) / 2):Dot(Unit);
    local v343 = p338.LookVector - Unit * 2 * p338.LookVector:Dot(Unit);

    return CFrame.lookAt(v342, v342 + v343);
end;

function u1.SetReference(p344, p345) -- Line: 797
    local v346 = 0;

    for _, v in ipairs(p345) do
        v346 = v346 + 1;
        p344:SetAttribute("StageRef" .. v346, v.Pivot * v.Box.Offset);
        p344:SetAttribute("StageRefSize" .. v346, v.Box.Size);
    end;

    local v347 = v346 + 1;

    while p344:GetAttribute("StageRef" .. v347) ~= nil do
        p344:SetAttribute("StageRef" .. v347, nil);
        p344:SetAttribute("StageRefSize" .. v347, nil);
        v347 = v347 + 1;
    end;
end;

function u1.ReferencePoints(p348, p349) -- Line: 812
    -- upvalues: u1 (copy)
    local v350 = 1;
    local v351 = p349 or {};

    while true do
        local Attribute = p348:GetAttribute("StageRef" .. v350);
        local Attribute2 = p348:GetAttribute("StageRefSize" .. v350);

        if typeof(Attribute) ~= "CFrame" or typeof(Attribute2) ~= "Vector3" then
            break;
        end;

        u1.Corners(Attribute, {
            Offset = CFrame.identity,
            Size = Attribute2
        }, v351);
        v350 = v350 + 1;
    end;

    return v351;
end;

return u1;
-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

local function wedge(p2, p3, p4) -- Line: 6
    local WedgePart = Instance.new("WedgePart");
    WedgePart.Name = "Tell";
    WedgePart.Anchored = true;
    WedgePart.CanCollide = false;
    WedgePart.CanQuery = false;
    WedgePart.CanTouch = false;
    WedgePart.CastShadow = false;
    WedgePart.Material = Enum.Material.Neon;
    WedgePart.Color = p3;
    WedgePart.Transparency = p4;
    WedgePart.TopSurface = Enum.SurfaceType.Smooth;
    WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
    WedgePart.Parent = p2;

    return WedgePart;
end;

local function block(p5, p6, p7, p8, p9, p10) -- Line: 23
    local Part = Instance.new("Part");
    Part.Name = "Tell";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p8;
    Part.Transparency = p9;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;

    if p10 then
        Part.Shape = p10;
    end;

    Part.Size = p6;
    Part.CFrame = p7;
    Part.Parent = p5;

    return Part;
end;

function u1.Ease(p11) -- Line: 45
    local math_clamp_ret = math.clamp(p11, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

function u1.DirOf(p12) -- Line: 50
    local math_cos_ret = math.cos(p12);
    local math_sin_ret = math.sin(p12);

    return Vector3.new(math_cos_ret, 0, math_sin_ret);
end;

function u1.new(p13, p14, p15) -- Line: 57
    -- upvalues: u1 (copy)
    local v16 = setmetatable({}, u1);
    v16.Folder = p13;
    v16.Origin = p14;
    v16.Lift = p15 or 0.14;

    return v16;
end;

function u1.World(p17, p18) -- Line: 65
    return p17.Origin:PointToWorldSpace(p18);
end;

function u1.Flat(p19, p20, p21) -- Line: 69
    return p19.Origin * CFrame.new((Vector3.new(p20.X, (p21 or 0) + p19.Lift, p20.Z)));
end;

function u1.Triangle(p22, p23, p24, p25, p26, p27, p28) -- Line: 73
    local v29 = p25 - p24;
    local v30 = p26 - p24;
    local v31 = p26 - p25;
    local v32 = v29:Dot(v29);
    local v33 = v30:Dot(v30);
    local v34 = v31:Dot(v31);

    if v33 < v32 and v34 < v32 then
        local v35 = p26;
        p26 = p24;
        p24 = p25;
        p25 = v35;
    elseif v34 < v33 then
        if v32 >= v33 then
            local v36 = p25;
            p25 = p24;
            p24 = v36;
        end;
    else
        local v37 = p25;
        p25 = p24;
        p24 = v37;
    end;

    local v38 = p24 - p25;
    local v39 = p26 - p25;
    local v40 = p26 - p24;
    local v41 = v39:Cross(v38);

    if v41.Magnitude < 1e-6 then
        return;
    end;

    local Unit = v41.Unit;
    local Unit2 = v40:Cross(Unit).Unit;
    local Unit3 = v40.Unit;
    local v42 = v38:Dot(Unit2);
    local math_abs_ret = math.abs(v42);
    local Folder = p22.Folder;
    local WedgePart = Instance.new("WedgePart");
    WedgePart.Name = "Tell";
    WedgePart.Anchored = true;
    WedgePart.CanCollide = false;
    WedgePart.CanQuery = false;
    WedgePart.CanTouch = false;
    WedgePart.CastShadow = false;
    WedgePart.Material = Enum.Material.Neon;
    WedgePart.Color = p27;
    WedgePart.Transparency = p28;
    WedgePart.TopSurface = Enum.SurfaceType.Smooth;
    WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
    WedgePart.Parent = Folder;
    local v43 = v38:Dot(Unit3);
    local math_abs_ret2 = math.abs(v43);
    WedgePart.Size = Vector3.new(0.05, math_abs_ret, math_abs_ret2);
    WedgePart.CFrame = CFrame.fromMatrix((p25 + p24) / 2, Unit, Unit2, Unit3);
    local Folder2 = p22.Folder;
    local WedgePart2 = Instance.new("WedgePart");
    WedgePart2.Name = "Tell";
    WedgePart2.Anchored = true;
    WedgePart2.CanCollide = false;
    WedgePart2.CanQuery = false;
    WedgePart2.CanTouch = false;
    WedgePart2.CastShadow = false;
    WedgePart2.Material = Enum.Material.Neon;
    WedgePart2.Color = p27;
    WedgePart2.Transparency = p28;
    WedgePart2.TopSurface = Enum.SurfaceType.Smooth;
    WedgePart2.BottomSurface = Enum.SurfaceType.Smooth;
    WedgePart2.Parent = Folder2;
    local v44 = v39:Dot(Unit3);
    local math_abs_ret3 = math.abs(v44);
    WedgePart2.Size = Vector3.new(0.05, math_abs_ret, math_abs_ret3);
    WedgePart2.CFrame = CFrame.fromMatrix((p25 + p26) / 2, -Unit, Unit2, -Unit3);
    table.insert(p23, WedgePart);
    table.insert(p23, WedgePart2);
end;

function u1.Sector(u45, u46, p47, p48, p49, p50, p51, p52, p53) -- Line: 100
    local v54 = p50 - p49;
    local math_abs_ret = math.abs(v54);
    local v55 = math.abs(v54) > 3.141592653589793 and 12 or 9;
    local v56 = math_abs_ret / math.rad(v55);
    local math_ceil_ret = math.ceil(v56);
    local math_max_ret = math.max(1, math_ceil_ret);
    local v57 = v54 / math_max_ret;
    local u58 = (p53 or 0) + u45.Lift;
    local v59 = {};

    for i = 0, math_max_ret - 1 do
        local v60 = p49 + v57 * i;
        local v61 = p49 + v57 * (i + 1);

        local function at(p62, p63) -- Line: 108
            -- upvalues: u45 (copy), u46 (copy), u58 (copy)
            local math_cos_ret = math.cos(p62);
            local math_sin_ret = math.sin(p62);

            return u45:World(u46 + Vector3.new(math_cos_ret, 0, math_sin_ret) * p63 + Vector3.new(0, u58, 0));
        end;

        local v64;

        if p47 <= 0.01 then
            local math_cos_ret = math.cos(v60);
            local math_sin_ret = math.sin(v60);
            local v65 = u45:World(u46 + Vector3.new(math_cos_ret, 0, math_sin_ret) * 0 + Vector3.new(0, u58, 0));
            local math_cos_ret2 = math.cos(v60);
            local math_sin_ret2 = math.sin(v60);
            local v66 = u45:World(u46 + Vector3.new(math_cos_ret2, 0, math_sin_ret2) * p48 + Vector3.new(0, u58, 0));
            local math_cos_ret3 = math.cos(v61);
            local math_sin_ret3 = math.sin(v61);
            u45:Triangle(v59, v65, v66, u45:World(u46 + Vector3.new(math_cos_ret3, 0, math_sin_ret3) * p48 + Vector3.new(0, u58, 0)), p51, p52);
            v64 = i;
        else
            local math_cos_ret = math.cos(v60);
            local math_sin_ret = math.sin(v60);
            local v67 = u45:World(u46 + Vector3.new(math_cos_ret, 0, math_sin_ret) * p47 + Vector3.new(0, u58, 0));
            local math_cos_ret2 = math.cos(v60);
            local math_sin_ret2 = math.sin(v60);
            local v68 = u45:World(u46 + Vector3.new(math_cos_ret2, 0, math_sin_ret2) * p48 + Vector3.new(0, u58, 0));
            local math_cos_ret3 = math.cos(v61);
            local math_sin_ret3 = math.sin(v61);
            u45:Triangle(v59, v67, v68, u45:World(u46 + Vector3.new(math_cos_ret3, 0, math_sin_ret3) * p48 + Vector3.new(0, u58, 0)), p51, p52);
            local math_cos_ret4 = math.cos(v60);
            local math_sin_ret4 = math.sin(v60);
            local v69 = u45:World(u46 + Vector3.new(math_cos_ret4, 0, math_sin_ret4) * p47 + Vector3.new(0, u58, 0));
            local math_cos_ret5 = math.cos(v61);
            local math_sin_ret5 = math.sin(v61);
            local v70 = u45:World(u46 + Vector3.new(math_cos_ret5, 0, math_sin_ret5) * p48 + Vector3.new(0, u58, 0));
            local math_cos_ret6 = math.cos(v61);
            local math_sin_ret6 = math.sin(v61);
            u45:Triangle(v59, v69, v70, u45:World(u46 + Vector3.new(math_cos_ret6, 0, math_sin_ret6) * p47 + Vector3.new(0, u58, 0)), p51, p52);
            v64 = i;
        end;
    end;

    return v59;
end;

function u1.Arc(p71, p72, p73, p74, p75, p76, p77, p78, p79) -- Line: 121
    local v80 = p75 - p74;
    local v81 = math.abs(v80) * p73 / 2.4;
    local math_ceil_ret = math.ceil(v81);
    local math_clamp_ret = math.clamp(math_ceil_ret, 6, 40);
    local v82 = (p79 or 0) + p71.Lift;
    local v83 = {};

    for i = 0, math_clamp_ret - 1 do
        local v84 = p74 + v80 * i / math_clamp_ret;
        local math_cos_ret = math.cos(v84);
        local math_sin_ret = math.sin(v84);
        local v85 = p71:World(p72 + Vector3.new(math_cos_ret, 0, math_sin_ret) * p73 + Vector3.new(0, v82, 0));
        local v86 = p74 + v80 * (i + 1) / math_clamp_ret;
        local math_cos_ret2 = math.cos(v86);
        local math_sin_ret2 = math.sin(v86);
        local v87 = p71:World(p72 + Vector3.new(math_cos_ret2, 0, math_sin_ret2) * p73 + Vector3.new(0, v82, 0));
        local Folder = p71.Folder;
        local Vector3_new_ret = Vector3.new(p76, 0.06, (v87 - v85).Magnitude + p76 * 0.5);
        local CFrame_lookAt_ret = CFrame.lookAt((v85 + v87) / 2, v87);
        local Part = Instance.new("Part");
        Part.Name = "Tell";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = p77;
        Part.Transparency = p78;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Size = Vector3_new_ret;
        Part.CFrame = CFrame_lookAt_ret;
        Part.Parent = Folder;
        table.insert(v83, Part);
        local _ = i;
    end;

    return v83;
end;

function u1.Ring(p88, p89, p90, p91, p92, p93, p94) -- Line: 135
    return p88:Arc(p89, p90, 0, 6.283185307179586, p91, p92, p93, p94);
end;

function u1.Disc(p95, p96, p97, p98, p99, p100) -- Line: 139
    -- upvalues: block (copy)
    return block(p95.Folder, Vector3.new(0.06, p97 * 2, p97 * 2), p95:Flat(p96, p100) * CFrame.Angles(0, 0, 1.5707963267948966), p98, p99, Enum.PartType.Cylinder);
end;

function u1.Strip(p101, p102, p103, p104, p105, p106, p107) -- Line: 143
    local v108 = p101:World((Vector3.new(p102.X, (p107 or 0) + p101.Lift, p102.Z)));
    local v109 = p101:World((Vector3.new(p103.X, (p107 or 0) + p101.Lift, p103.Z)));
    local Magnitude = (v109 - v108).Magnitude;

    if Magnitude < 0.05 then
        v109 = v108 + p101.Origin.LookVector * 0.05;
        Magnitude = 0.05;
    end;

    local Folder = p101.Folder;
    local Vector3_new_ret = Vector3.new(p104, 0.06, Magnitude);
    local CFrame_lookAt_ret = CFrame.lookAt((v108 + v109) / 2, v109);
    local Part = Instance.new("Part");
    Part.Name = "Tell";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p105;
    Part.Transparency = p106;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Size = Vector3_new_ret;
    Part.CFrame = CFrame_lookAt_ret;
    Part.Parent = Folder;

    return Part;
end;

function u1.Chevron(p110, p111, p112, p113, p114, p115, p116) -- Line: 154
    local Vector3_new_ret = Vector3.new(p112.X, 0, p112.Z);
    local v117 = Vector3_new_ret.Magnitude > 0.0001 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
    local Vector3_new_ret2 = Vector3.new(-v117.Z, 0, v117.X);
    local v118 = p111 + v117 * p113 * 0.5;
    local v119 = p113 * 0.22;

    return { p110:Strip(p111 - v117 * p113 * 0.5 + Vector3_new_ret2 * p113 * 0.6, v118, v119, p114, p115, p116), p110:Strip(p111 - v117 * p113 * 0.5 - Vector3_new_ret2 * p113 * 0.6, v118, v119, p114, p115, p116) };
end;

function u1.SetAlpha(p120, p121) -- Line: 165
    for _, v in ipairs(p120) do
        if v.Parent then
            v.Transparency = p121;
        end;
    end;
end;

function u1.SetColour(p122, p123) -- Line: 173
    for _, v in ipairs(p122) do
        if v.Parent then
            v.Color = p123;
        end;
    end;
end;

function u1.Clear(p124) -- Line: 181
    for _, v in ipairs(p124) do
        v:Destroy();
    end;

    table.clear(p124);
end;

function u1.Shock(p125, p126, u127, u128, p129, u130, p131) -- Line: 188
    -- upvalues: block (copy)
    local u132 = block(p125.Folder, Vector3.new(0.06, u127 * 2, u127 * 2), p125:Flat(p126, (p131 or 0) + 0.05) * CFrame.Angles(0, 0, 1.5707963267948966), p129, 0.2, Enum.PartType.Cylinder);
    task.spawn(function() -- Line: 190
        -- upvalues: u132 (copy), u130 (copy), u127 (copy), u128 (copy)
        local os_clock_ret = os.clock();

        while u132.Parent and os.clock() - os_clock_ret < u130 do
            local v133 = (os.clock() - os_clock_ret) / u130;
            local v134 = u127 + (u128 - u127) * (1 - (1 - v133) ^ 3);
            u132.Size = Vector3.new(0.06, v134 * 2, v134 * 2);
            u132.Transparency = 0.2 + 0.8 * v133;
            task.wait();
        end;

        u132:Destroy();
    end);
end;

function u1.Circle(u135, u136) -- Line: 203
    -- upvalues: u1 (copy)
    local Centre = u136.Centre;
    local Radius = u136.Radius;
    local u137 = u136.Edge or u136.Colour;
    local u138 = u136.Y or 0;
    local u139 = u135:Disc(Centre, Radius, u136.Colour, 0.86, u138);
    local u140 = u135:Disc(Centre, 0.05, u136.Fill or u136.Colour, 0.55, u138 + 0.02);
    local u141 = u135:Ring(Centre, Radius, u136.Thick or 0.4, u137, 0.12, u138 + 0.04);
    local u142 = {};
    local u143 = u136.Linger or 0.35;
    local u144 = false;
    local u145 = true;

    return function(p146) -- Line: 221
        -- upvalues: u145 (ref), u136 (copy), Radius (copy), u140 (copy), u139 (copy), u1 (ref), u141 (copy), u142 (copy), u144 (ref), u137 (copy), u135 (copy), Centre (copy), u138 (copy), u143 (copy)
        if not u145 then
            return true;
        end;

        if p146 >= u136.HitAt then
            if not u144 then
                u144 = true;
                u140.Size = Vector3.new(0.06, Radius * 2, Radius * 2);
                u140.Color = u136.Hot or u137;

                if u136.Shock ~= false then
                    u135:Shock(Centre, Radius * 0.9, Radius * 1.45, u136.Hot or u137, 0.45, u138);
                end;

                if u136.OnHit then
                    task.spawn(u136.OnHit);
                end;
            end;

            local v147 = (p146 - u136.HitAt) / u143;

            if v147 < 1 then
                u140.Transparency = 0.15 + 0.85 * v147;
                u139.Transparency = 0.86 + 0.14 * v147;
                u1.SetAlpha(u141, 0.12 + 0.88 * v147);
                u1.SetAlpha(u142, 1);

                return false;
            end;

            u145 = false;
            u139:Destroy();
            u140:Destroy();
            u1.Clear(u141);
            u1.Clear(u142);

            return true;
        end;

        local v148 = (p146 - u136.At) / math.max(u136.HitAt - u136.At, 0.01);
        local math_clamp_ret = math.clamp(v148, 0, 1);
        local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
        local math_max_ret = math.max(0.05, Radius * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)));
        u140.Size = Vector3.new(0.06, math_max_ret * 2, math_max_ret * 2);
        u140.Transparency = 0.62 - math_clamp_ret * 0.22;
        u139.Transparency = 0.86 - math_clamp_ret * 0.08;
        local v149 = math_clamp_ret > 0.65 and math.sin(p146 * 34) * 0.12 or 0;
        u1.SetAlpha(u141, 0.12 + v149);
        u1.SetAlpha(u142, 0.72 - math_clamp_ret * 0.3);

        return false;
    end, function() -- Line: 214, Name: destroy
        -- upvalues: u145 (ref), u139 (copy), u140 (copy), u1 (ref), u141 (copy), u142 (copy)
        u145 = false;
        u139:Destroy();
        u140:Destroy();
        u1.Clear(u141);
        u1.Clear(u142);
    end;
end;

function u1.Area(p150, u151) -- Line: 260
    -- upvalues: u1 (copy)
    local v152 = u151.Centre or Vector3.new(0, 0, 0);
    local v153 = u151.Y or 0;
    local u154 = u151.Edge or u151.Colour;
    local A0 = u151.A0;
    local A1 = u151.A1;
    local u155 = p150:Sector(v152, u151.Inner, u151.Outer, A0, A1, u151.Fill or u151.Colour, 0.84, v153);
    local u156 = {};

    for _, v in ipairs(p150:Arc(v152, u151.Outer, A0, A1, 0.4, u154, 0.12, v153 + 0.04)) do
        table.insert(u156, v);
    end;

    if u151.Inner > 0.5 then
        for _, v in ipairs(p150:Arc(v152, u151.Inner, A0, A1, 0.3, u154, 0.12, v153 + 0.04)) do
            table.insert(u156, v);
        end;
    end;

    if math.abs(A1 - A0) < 6.2731853071795864 then
        for _, v in ipairs({ A0, A1 }) do
            local math_cos_ret = math.cos(v);
            local math_sin_ret = math.sin(v);
            local v157 = v152 + Vector3.new(math_cos_ret, 0, math_sin_ret) * u151.Inner;
            local math_cos_ret2 = math.cos(v);
            local math_sin_ret2 = math.sin(v);
            local v158 = v152 + Vector3.new(math_cos_ret2, 0, math_sin_ret2) * u151.Outer;
            table.insert(u156, p150:Strip(v157, v158, 0.4, u154, 0.12, v153 + 0.04));
        end;
    end;

    local u159 = true;

    local function destroy() -- Line: 281
        -- upvalues: u159 (ref), u1 (ref), u155 (copy), u156 (copy)
        u159 = false;
        u1.Clear(u155);
        u1.Clear(u156);
    end;

    local u160 = u151.Linger or 0.3;
    local u161 = false;

    return function(p162) -- Line: 288
        -- upvalues: u159 (ref), u151 (copy), u1 (ref), u155 (copy), u156 (copy), u161 (ref), u154 (copy), u160 (copy)
        if not u159 then
            return true;
        end;

        if p162 >= u151.HitAt then
            if not u161 then
                u161 = true;
                u1.SetColour(u155, u151.Hot or u154);

                if u151.OnHit then
                    task.spawn(u151.OnHit);
                end;
            end;

            local v163 = (p162 - u151.HitAt) / u160;

            if v163 < 1 then
                u1.SetAlpha(u155, 0.25 + 0.75 * v163);
                u1.SetAlpha(u156, 0.12 + 0.88 * v163);

                return false;
            end;

            u159 = false;
            u1.Clear(u155);
            u1.Clear(u156);

            return true;
        end;

        local v164 = (p162 - u151.At) / math.max(u151.HitAt - u151.At, 0.01);
        local math_clamp_ret = math.clamp(v164, 0, 1);
        local SetAlpha = u1.SetAlpha;
        local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
        SetAlpha(u155, 0.84 - 0.3 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)));
        local v165 = math_clamp_ret > 0.65 and math.sin(p162 * 34) * 0.12 or 0;
        u1.SetAlpha(u156, 0.12 + v165);

        return false;
    end, destroy;
end;

function u1.Orb(p166, p167) -- Line: 317
    -- upvalues: block (copy)
    local v168 = p167.Size or 1.6;
    local v169 = {
        Parts = {},
        Shards = {},
        Size = v168,
        Spin = p167.Spin or 5,
        Rings = p167.Rings or 1,
        Pulse = p167.Pulse ~= false,
        Core = block(p166.Folder, Vector3.new(1, 1, 1) * v168 * 0.5, CFrame.new(), p167.Core, 1, Enum.PartType.Ball),
        Glow = block(p166.Folder, Vector3.new(1, 1, 1) * v168 * 1.05, CFrame.new(), p167.Glow, 1, Enum.PartType.Ball)
    };
    table.insert(v169.Parts, v169.Core);
    table.insert(v169.Parts, v169.Glow);

    if p167.Shell ~= false then
        v169.Shell = block(p166.Folder, Vector3.new(1, 1, 1) * v168 * 1.45, CFrame.new(), p167.Glow, 1, Enum.PartType.Ball);
        v169.Shell.Material = Enum.Material.ForceField;
        table.insert(v169.Parts, v169.Shell);
    end;

    for i = 1, p167.Shards or 3 do
        local Folder = p166.Folder;
        local Vector3_new_ret = Vector3.new(v168 * 0.12, v168 * 0.12, v168 * 0.42);
        local CFrame_new_ret = CFrame.new();
        local Core = p167.Core;
        local Part = Instance.new("Part");
        Part.Name = "Tell";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Core;
        Part.Transparency = 1;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Size = Vector3_new_ret;
        Part.CFrame = CFrame_new_ret;
        Part.Parent = Folder;
        table.insert(v169.Shards, Part);
        table.insert(v169.Parts, Part);
        local _ = i;
    end;

    if p167.Light ~= false then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = p167.Glow;
        PointLight.Range = p167.Light or v168 * 5;
        PointLight.Brightness = 0;
        PointLight.Parent = v169.Core;
        v169.Light = PointLight;
    end;

    if p167.Trail then
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new(0, v168 * 0.42, 0);
        Attachment.Parent = v169.Core;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Position = Vector3.new(0, -v168 * 0.42, 0);
        Attachment2.Parent = v169.Core;
        local Trail = Instance.new("Trail");
        Trail.Attachment0 = Attachment;
        Trail.Attachment1 = Attachment2;
        Trail.Color = ColorSequence.new(p167.Core, p167.Glow);
        Trail.LightEmission = 1;
        Trail.Lifetime = 0.25;
        Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) });
        Trail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.1) });
        Trail.FaceCamera = true;
        Trail.Enabled = false;
        Trail.Parent = v169.Core;
        v169.Trail = Trail;
    end;

    if p167.Emitter then
        local v170 = p167.Emitter:Clone();
        v170.Color = ColorSequence.new(p167.Glow);
        v170.Rate = p167.Rate or 10;
        v170.Enabled = false;
        v170.Parent = v169.Core;
        v169.Emitter = v170;
    end;

    v169.Phase = math.random() * 6.28;

    function v169.Place(p171, p172, p173, p174, p175) -- Line: 371
        local v176 = p175 or 1;
        local v177 = p174 or 0;
        local v178 = p171.Pulse and (math.sin(p173 * 9 + p171.Phase) * 0.08 + 1 or 1) or 1;

        if p171.Pulse or v176 ~= p171.LastScale then
            p171.LastScale = v176;
            p171.Core.Size = Vector3.new(1, 1, 1) * p171.Size * 0.5 * v176 * v178;
            p171.Glow.Size = Vector3.new(1, 1, 1) * p171.Size * 1.05 * v176;

            if p171.Shell then
                p171.Shell.Size = Vector3.new(1, 1, 1) * p171.Size * 1.45 * v176 * (2 - v178);
            end;

            for _, v in ipairs(p171.Shards) do
                v.Size = Vector3.new(p171.Size * 0.12 * v176, p171.Size * 0.12 * v176, p171.Size * 0.42 * v176);
            end;
        end;

        p171.Core.CFrame = p172;
        p171.Glow.CFrame = p172;

        if v177 ~= p171.LastAlpha then
            p171.LastAlpha = v177;
            p171.Core.Transparency = v177;
            p171.Glow.Transparency = 0.45 + 0.55 * v177;

            if p171.Shell then
                p171.Shell.Transparency = 0.25 + 0.75 * v177;
            end;

            for _, v in ipairs(p171.Shards) do
                v.Transparency = 0.1 + 0.9 * v177;
            end;

            if p171.Light then
                p171.Light.Brightness = (1 - v177) * 2;
            end;

            if p171.Trail then
                p171.Trail.Enabled = v177 < 0.5;
            end;

            if p171.Emitter then
                p171.Emitter.Enabled = v177 < 0.5;
            end;
        end;

        if p171.Shell then
            p171.Shell.CFrame = p172 * CFrame.Angles(p173 * 1.3, p173 * 0.9, 0);
        end;

        local v179 = #p171.Shards;
        local v180 = p171.Size * 0.95 * v176;

        for i, v in ipairs(p171.Shards) do
            local v181 = p171.Rings > 1 and (i % 2 or 0) or 0;
            local v182 = (i - 1) / v179 * 2 * 3.141592653589793 + p173 * p171.Spin * (v181 == 0 and 1 or -1);
            v.CFrame = p172 * (v181 == 0 and CFrame.Angles(1.22, 0, 0) or CFrame.Angles(-0.35, 1.05, 0)) * CFrame.Angles(0, v182, 0) * CFrame.new(v180, 0, 0);
        end;
    end;

    function v169.Colour(p183, p184, p185) -- Line: 420
        if p183.CoreColour == p184 and p183.GlowColour == p185 then
            return;
        end;

        p183.CoreColour = p184;
        p183.GlowColour = p185;
        p183.Core.Color = p184;
        p183.Glow.Color = p185;

        if p183.Shell then
            p183.Shell.Color = p185;
        end;

        if p183.Light then
            p183.Light.Color = p185;
        end;

        for _, v in ipairs(p183.Shards) do
            v.Color = p184;
        end;
    end;

    function v169.Destroy(p186) -- Line: 437
        for _, v in ipairs(p186.Parts) do
            v:Destroy();
        end;
    end;

    return v169;
end;

return u1;
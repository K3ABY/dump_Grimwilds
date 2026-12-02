-- Decompiled with Potassium's decompiler.

local u1 = {};

local function flat(p2) -- Line: 3
    return Vector3.new(p2.X, 0, p2.Z);
end;

local function angleOf(p3) -- Line: 7
    return math.atan2(p3.Z, p3.X);
end;

local function wrap(p4) -- Line: 11
    return (p4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
end;

local function segmentDistance(p5, p6, p7) -- Line: 15
    local v8 = p7 - p6;
    local v9 = (p5 - p6):Dot(v8);
    local v10 = v8:Dot(v8);
    local v11 = v9 / math.max(v10, 1e-6);

    return (p5 - (p6 + v8 * math.clamp(v11, 0, 1))).Magnitude;
end;

local function within(p12, p13, p14, p15) -- Line: 21
    local v16 = p13 - p14;

    if p15 then
        v16 = math.max(v16 - p15.Margin, v16 * p15.Floor);
    end;

    return p12 <= v16;
end;

function u1.BoltAt(p17, p18, p19) -- Line: 29
    local Origin = p17.Origin;

    if p18.Curve == 0 then
        local v20 = Origin.X + math.cos(p18.Heading) * p17.Speed * p19;
        local v21 = Origin.Z + math.sin(p18.Heading) * p17.Speed * p19;

        return Vector3.new(v20, 0, v21);
    end;

    local v22 = p17.Speed / p18.Curve;
    local v23 = Origin.X + v22 * (math.sin(p18.Heading + p18.Curve * p19) - math.sin(p18.Heading));
    local v24 = Origin.Z - v22 * (math.cos(p18.Heading + p18.Curve * p19) - math.cos(p18.Heading));

    return Vector3.new(v23, 0, v24);
end;

local function bolts(p25, p26, p27, p28, p29, p30) -- Line: 38
    -- upvalues: u1 (copy)
    local v31 = p26 - p25.HitAt;

    if p25.Life < v31 then
        p28.Done = true;

        return false;
    end;

    local v32 = p25.Size + 1 - (p25.BoltInset or 0);

    if p29 then
        v32 = math.max(v32 - p29.Margin, v32 * p29.Floor);
    end;

    local v33 = p29 and 2 or 2.5;

    for i, v in ipairs(p25.Shots) do
        if not (p30 and p30[i] or p28[i]) then
            local v34 = u1.BoltAt(p25, v, v31);
            local v35;

            if v34.Magnitude > (p25.ArenaRadius or 46) + 1 then
                v35 = v31 > 0.5;
            else
                v35 = false;
            end;

            if not (v35 or ((Vector3.new(p27.X, 0, p27.Z) - v34).Magnitude > v32 or math.abs(p27.Y - p25.Origin.Y) >= v33)) then
                p28[i] = true;

                return true, i;
            end;
        end;
    end;

    return false;
end;

function u1.EndOf(p36) -- Line: 62
    local Kind = p36.Kind;

    if Kind == "Tail" then
        return p36.HitAt + p36.Duration;
    end;

    if Kind == "Rain" then
        return p36.HitAt + (p36.Pool or 0);
    end;

    if Kind == "Bolts" then
        return p36.HitAt + p36.Life;
    end;

    if Kind == "Gaze" then
        return p36.EndAt or p36.HitAt;
    end;

    if Kind == "Sweep" and p36.Travel then
        return p36.HitAt + p36.Travel;
    end;

    return p36.HitAt;
end;

function u1.Crown(p37, p38, p39, p40, p41, p42, p43) -- Line: 78
    -- upvalues: bolts (copy)
    local v44 = p41 and (p41.Slack or 0) or 0;
    local v45 = p41 and (p41.Margin or 0) or 0;
    local v46 = p37.Inset or 0;
    local Kind = p37.Kind;

    if p40.Done or p38 < p37.HitAt then
        return false;
    end;

    if Kind == "Fang" then
        if p38 < p37.HitAt + v44 then
            return false;
        end;

        p40.Done = true;
        local v47 = p39 - p37.Origin;
        local Vector3_new_ret = Vector3.new(v47.X, 0, v47.Z);
        local Magnitude = Vector3_new_ret.Magnitude;

        if p37.Length - v46 - v45 < Magnitude then
            return false;
        end;

        if Magnitude < 1 then
            return true;
        end;

        local v48 = math.rad(p37.Angle) - v45 / math.max(Magnitude, 1);
        local v49;

        if v48 > 0 then
            v49 = Vector3_new_ret.Unit:Dot(p37.Dir) >= math.cos(v48);
        else
            v49 = false;
        end;

        return v49;
    end;

    if Kind == "Tail" then
        local v50 = p37.HitAt + p37.Duration + v44 < p38;

        if Vector3.new(p39.X, 0, p39.Z).Magnitude <= (p37.ArenaRadius or 46) + 1 then
            local math_clamp_ret = math.clamp((p38 - p37.HitAt) / p37.Duration, 0, 1);
            local v51 = ((math.atan2(p39.Z, p39.X) - p37.StartAngle + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * p37.Sweep;

            if v51 < 0 then
                v51 = v51 + 6.283185307179586;
            end;

            local v52 = v51 / p37.Span;

            if v52 <= 1 and v52 + v44 / p37.Duration <= math_clamp_ret then
                p40.Done = true;

                return p39.Y - 3 < p37.Clear - (p41 and p41.Lift or 0);
            end;
        end;

        if v50 then
            p40.Done = true;
        end;

        return false;
    end;

    if Kind == "Rain" then
        if not p40.Landed then
            if p38 < p37.HitAt + v44 then
                return false;
            end;

            p40.Landed = true;

            for _, v in ipairs(p37.Circles) do
                local Magnitude = (Vector3.new(p39.X, 0, p39.Z) - v).Magnitude;
                local v53 = p37.Size - v46;

                if p41 then
                    v53 = math.max(v53 - p41.Margin, v53 * p41.Floor);
                end;

                if Magnitude <= v53 then
                    return true;
                end;
            end;
        end;

        if p37.HitAt + (p37.Pool or 0) < p38 then
            p40.Done = true;

            return false;
        end;

        if p39.Y - 3 >= 1.5 or p38 < (p40.PoolNext or 0) then
            return false;
        end;

        for _, v in ipairs(p37.Circles) do
            local Magnitude = (Vector3.new(p39.X, 0, p39.Z) - v).Magnitude;
            local v54 = p37.Size - v46;

            if p41 then
                v54 = math.max(v54 - p41.Margin, v54 * p41.Floor);
            end;

            if Magnitude <= v54 then
                p40.PoolNext = p38 + (p37.PoolTick or 0.5);

                return true, 0;
            end;
        end;

        return false;
    end;

    if Kind == "Tighten" then
        if p38 < p37.HitAt + v44 then
            return false;
        end;

        p40.Done = true;

        return Vector3.new(p39.X, 0, p39.Z).Magnitude >= (p37.ArenaRadius or 46) - p37.Band + v46 + v45;
    end;

    if Kind == "Bolts" then
        return bolts(p37, p38, p39, p40, p41, p42);
    end;

    if Kind == "Gaze" then
        if not p43 then
            p40.Done = true;

            return false;
        end;

        if p38 < p37.HitAt + v44 then
            return false;
        end;

        if not p40.Mark then
            p40.Mark = p39;

            return false;
        end;

        if (p39 - p40.Mark).Magnitude > p37.Move + (p41 and p41.GazeMargin or 0) then
            p40.Done = true;

            return true;
        end;

        if p37.EndAt <= p38 then
            p40.Done = true;
        end;

        return false;
    end;

    if Kind ~= "Lunge" then
        p40.Done = true;

        return false;
    end;

    if p38 < p37.HitAt + v44 then
        return false;
    end;

    p40.Done = true;
    local Vector3_new_ret = Vector3.new(p39.X, 0, p39.Z);
    local Origin = p37.Origin;
    local v55 = p37.Finish - Origin;
    local v56 = (Vector3_new_ret - Origin):Dot(v55);
    local v57 = v55:Dot(v55);
    local v58 = v56 / math.max(v57, 1e-6);
    local Magnitude = (Vector3_new_ret - (Origin + v55 * math.clamp(v58, 0, 1))).Magnitude;
    local v59 = p37.Width / 2 - v46;

    if p41 then
        v59 = math.max(v59 - p41.Margin, v59 * p41.Floor);
    end;

    return Magnitude <= v59;
end;

function u1.Light(p60, p61, p62, p63, p64, p65, p66) -- Line: 184
    -- upvalues: bolts (copy)
    local v67 = p64 and (p64.Slack or 0) or 0;
    local v68 = p60.Inset or 0;
    local Kind = p60.Kind;

    if p63.Done or p61 < p60.HitAt then
        return false;
    end;

    if Kind == "Sweep" then
        local math_min_ret = math.min((p61 - p60.HitAt) / p60.Travel, 1);
        local v69 = -p60.Reach + 2 * p60.Reach * math_min_ret;
        local v70 = Vector3.new(p62.X, 0, p62.Z):Dot(p60.Normal) - v69;
        local v71;

        if math.abs(v70) <= p60.Width / 2 - v68 then
            v71 = true;
        elseif p63.Side == nil then
            v71 = false;
        else
            v71 = p63.Side > 0 ~= (v70 > 0);
        end;

        p63.Side = v70;

        if v71 then
            p63.Done = true;

            return p62.Y - 3 < p60.Clear - (p64 and p64.Lift or 0);
        end;

        if p60.HitAt + p60.Travel + v67 < p61 then
            p63.Done = true;
        end;

        return false;
    end;

    if Kind == "Flare" then
        if p61 < p60.HitAt + v67 then
            return false;
        end;

        p63.Done = true;
        local Magnitude = (Vector3.new(p62.X, 0, p62.Z) - p60.Centre).Magnitude;
        local v72 = p60.Radius - v68;

        if p64 then
            v72 = math.max(v72 - p64.Margin, v72 * p64.Floor);
        end;

        return Magnitude <= v72;
    end;

    if Kind ~= "Chains" then
        if Kind == "Bolts" then
            return bolts(p60, p61, p62, p63, p64, p65);
        end;

        p63.Done = true;

        return false;
    end;

    if not p66 then
        p63.Done = true;

        return false;
    end;

    if p61 < p60.HitAt + v67 then
        return false;
    end;

    p63.Done = true;
    local Magnitude = (Vector3.new(p62.X, 0, p62.Z) - p60.Centre).Magnitude;
    local v73 = p60.Radius - v68;

    if p64 then
        v73 = math.max(v73 - p64.Margin, v73 * p64.Floor);
    end;

    return Magnitude <= v73;
end;

return u1;
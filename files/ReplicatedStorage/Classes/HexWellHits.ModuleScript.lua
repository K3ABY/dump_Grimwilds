-- Decompiled with Potassium's decompiler.

local v1 = {};

local function flat(p2) -- Line: 3
    return Vector3.new(p2.X, 0, p2.Z);
end;

local function angleOf(p3) -- Line: 7
    return math.atan2(p3.X, -p3.Z);
end;

local function wrap(p4) -- Line: 11
    return (p4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
end;

function v1.EndOf(p5) -- Line: 15
    if p5.Kind == "Flame" then
        return p5.EndAt or p5.HitAt;
    end;

    if p5.Kind == "Sweep" or p5.Kind == "Lash" then
        return p5.HitAt + (p5.Duration or 0);
    end;

    return p5.HitAt;
end;

function v1.Test(p6, p7, p8, p9, p10, p11) -- Line: 24
    local v12 = p11 and (p11.Margin or 0) or 0;
    local v13 = p11 and (p11.Slack or 0) or 0;
    local Kind = p6.Kind;

    if p7 < p6.HitAt or p10.Done then
        return false;
    end;

    local Magnitude = Vector3.new(p8.X, 0, p8.Z).Magnitude;

    if Kind == "Flame" then
        if p6.EndAt < p7 then
            p10.Done = true;

            return false;
        end;

        local v14 = p6.Start + p6.Turn * p6.Speed * (p7 - p6.HitAt);
        local v15 = (math.atan2(p8.X, -p8.Z) - v14 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
        local math_abs_ret = math.abs(v15);
        local v16 = p6.Width + (1.2 - v12) / math.max(Magnitude, 1);
        local math_max_ret = math.max(v16, 0.02);

        if p6.Inner + v12 > Magnitude or (Magnitude > p6.Outer - v12 or (math_abs_ret > math_max_ret or (p10.Next or 0) > p7)) then
            return false;
        end;

        p10.Next = p7 + p6.Cool;

        return true;
    end;

    if Kind == "Sweep" then
        local math_clamp_ret = math.clamp((p7 - p6.HitAt) / p6.Duration, 0, 1);
        local v17 = (math.atan2(p8.X, -p8.Z) - p6.Facing + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
        local v18 = (p6.From - v17) / (p6.From - p6.To);

        if v18 < -0.02 or (v18 > 1.02 or v18 + v13 / p6.Duration > math_clamp_ret) then
            if p6.HitAt + p6.Duration + v13 < p7 then
                p10.Done = true;
            end;

            return false;
        end;

        p10.Done = true;
        local v19 = p8.Y - 3 < p6.Clear - (p11 and p11.Lift or 0);

        if p6.Inner + v12 <= Magnitude then
            if Magnitude > p6.Outer + 1 - v12 then
                v19 = false;
            end;
        else
            v19 = false;
        end;

        return v19;
    end;

    if Kind ~= "Lash" then
        if Kind == "Slam" then
            if p7 < p6.HitAt + v13 then
                return false;
            end;

            p10.Done = true;

            return (Vector3.new(p8.X, 0, p8.Z) - p6.Spot).Magnitude <= p6.Radius + 0.5 - v12;
        end;

        if Kind ~= "Rain" then
            p10.Done = true;

            return false;
        end;

        if p7 < p6.HitAt + v13 then
            return false;
        end;

        p10.Done = true;

        for _, v in ipairs(p6.Circles) do
            if (Vector3.new(p8.X, 0, p8.Z) - v).Magnitude <= p6.Size + 0.5 - v12 then
                return true;
            end;
        end;

        return false;
    end;

    local math_clamp_ret = math.clamp((p7 - p6.HitAt) / p6.Duration, 0, 1);
    local v20 = p6.Facing + p6.Turn * p6.Arm;
    local v21 = ((math.atan2(p8.X, -p8.Z) - v20 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * p6.Turn;

    if v21 < 0 then
        v21 = v21 + 6.283185307179586;
    end;

    if v21 + 6.283185307179586 * v13 / p6.Duration > 6.283185307179586 * math_clamp_ret then
        if p6.HitAt + p6.Duration + v13 < p7 then
            p10.Done = true;
        end;

        return false;
    end;

    p10.Done = true;

    if p9 then
        p9 = p8.Y - 3 < 1.5;
    end;

    local v22;

    if p6.Inner + v12 <= Magnitude and Magnitude <= p6.Outer + 1 - v12 then
        v22 = not p9;
    else
        v22 = false;
    end;

    return v22;
end;

return v1;
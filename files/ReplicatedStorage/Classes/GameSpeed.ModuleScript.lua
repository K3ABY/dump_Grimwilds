-- Decompiled with Potassium's decompiler.

local u1 = {
    Options = { 1, 1.5 },
    Default = 1,
    ImpactCap = 1.5,
    Attribute = "GameSpeed",
    Unlocks = {
        [1] = 0,
        [1.5] = 8
    }
};
local Default = u1.Default;

function u1.Clamp(p2) -- Line: 11
    -- upvalues: u1 (copy)
    local v3 = tonumber(p2);

    if not v3 then
        return u1.Default;
    end;

    local Default2 = u1.Default;

    for _, v in ipairs(u1.Options) do
        if math.abs(v - v3) < math.abs(Default2 - v3) then
            Default2 = v;
        end;
    end;

    return Default2;
end;

function u1.Label(p4) -- Line: 25
    -- upvalues: u1 (copy)
    local v5 = u1.Clamp(p4);

    return (v5 % 1 == 0 and string.format("%d", v5) or string.format("%.1f", v5)) .. "x";
end;

function u1.RequiredSeal(p6) -- Line: 30
    -- upvalues: u1 (copy)
    return u1.Unlocks[u1.Clamp(p6)] or 0;
end;

function u1.IsUnlocked(p7, p8) -- Line: 34
    -- upvalues: u1 (copy)
    return (tonumber(p8) or 0) >= u1.RequiredSeal(p7);
end;

function u1.Allowed(p9, p10) -- Line: 38
    -- upvalues: u1 (copy)
    local v11 = u1.Clamp(p9);
    local Default2 = u1.Default;

    for _, v in ipairs(u1.Options) do
        if v <= v11 and (Default2 < v and u1.IsUnlocked(v, p10)) then
            Default2 = v;
        end;
    end;

    return Default2;
end;

local function refresh() -- Line: 49
    -- upvalues: Default (ref), u1 (copy)
    Default = u1.Clamp(workspace:GetAttribute(u1.Attribute));
end;

Default = u1.Clamp(workspace:GetAttribute(u1.Attribute));
workspace:GetAttributeChangedSignal(u1.Attribute):Connect(refresh);

function u1.Get() -- Line: 56
    -- upvalues: Default (ref)
    return Default;
end;

function u1.Set(p12) -- Line: 60
    -- upvalues: u1 (copy), Default (ref)
    workspace:SetAttribute(u1.Attribute, u1.Clamp(p12));
    Default = u1.Clamp(workspace:GetAttribute(u1.Attribute));
end;

function u1.Time(p13) -- Line: 65
    -- upvalues: Default (ref)
    if type(p13) == "number" then
        return p13 / Default;
    end;

    return p13;
end;

function u1.Impact(p14) -- Line: 72
    -- upvalues: Default (ref), u1 (copy)
    if type(p14) == "number" then
        return p14 / math.min(Default, u1.ImpactCap);
    end;

    return p14;
end;

function u1.Rate(p15) -- Line: 79
    -- upvalues: Default (ref)
    return (p15 or 1) * Default;
end;

function u1.TrackRate(p16, p17, p18) -- Line: 83
    -- upvalues: u1 (copy)
    return (p17 and p17.Looped or type(p16) == "string" and (string.find(p16, "Idle") or string.find(p16, "Pose"))) and (p18 or 1) or u1.Rate(p18);
end;

function u1.Wait(p19) -- Line: 90
    -- upvalues: Default (ref)
    if type(p19) == "number" then
        return task.wait(p19 / Default);
    end;

    return task.wait();
end;

function u1.Delay(p20, p21, ...) -- Line: 97
    -- upvalues: u1 (copy)
    return task.delay(u1.Time(p20 or 0), p21, ...);
end;

function u1.TweenInfo(p22, p23, p24, p25, p26, p27) -- Line: 101
    -- upvalues: u1 (copy)
    return TweenInfo.new(u1.Time(p22 or 1), p23 or Enum.EasingStyle.Quad, p24 or Enum.EasingDirection.Out, p25 or 0, p26 or false, u1.Time(p27 or 0));
end;

function u1.Clock() -- Line: 105
    -- upvalues: Default (ref)
    return os.clock() * Default;
end;

return u1;
-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {
    WaysideShrine = true,
    WishingWell = true,
    WanderingPeddler = true,
    PeddlerReturns = true,
    TippedCaravan = true
};

local function liveServer() -- Line: 24
    -- upvalues: RunService (copy)
    return not RunService:IsStudio() and true or workspace:GetAttribute("StudioLiveEvents") == true;
end;

return function(p2, p3) -- Line: 31
    -- upvalues: RunService (copy), u1 (copy)
    if not (p2 and p2.Pending and (not RunService:IsStudio() or workspace:GetAttribute("StudioLiveEvents") == true)) then
        return p2;
    end;

    if u1[p3] or type(p2.Live) ~= "table" then
        return p2;
    end;

    for i, v in pairs(p2.Live) do
        p2[i] = v;
    end;

    p2.Pending = nil;
    p2.KeepLive = nil;
    p2.Live = nil;
    p2.OldVersion = true;

    return p2;
end;
-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");

return {
    SecondsToTimeFormat = function(p1, p2, p3) -- Line: 5, Name: SecondsToTimeFormat
        local v4 = p3 <= 0 and 0 or p3;
        local string_format_ret = string.format("%02.f", (math.floor(v4 % 31536000 / 86400)));
        local string_format_ret2 = string.format("%02.f", (math.floor(v4 % 31536000 % 86400 / 3600)));
        local string_format_ret3 = string.format("%02.f", (math.floor(v4 % 604800 % 86400 % 3600 / 60)));
        local string_format_ret4 = string.format("%02.f", (math.floor(v4 % 604800 % 86400 % 3600 % 60)));

        return p2 == "dhms" and string_format_ret .. "d " .. string_format_ret2 .. "h " .. string_format_ret3 .. "m " .. string_format_ret4 .. "s" or p2 == "hms" and string_format_ret2 .. "h " .. string_format_ret3 .. "m " .. string_format_ret4 .. "s" or (p2 == "ms" and string_format_ret3 .. "m " .. string_format_ret4 .. "s" or string_format_ret4 .. "s");
    end,

    PcallAttempts = function(p5, p6, p7) -- Line: 25, Name: PcallAttempts
        local v8 = false;
        local v9 = nil;
        local v10 = 0;

        while not v8 and v10 <= p6 do
            if v10 >= 1 then
                task.wait(5);
            end;

            v8, v9 = pcall(p7);
            v10 = v10 + 1;
        end;

        return v8, v9;
    end,

    SetupConnect = function(p11, p12, p13, p14) -- Line: 43, Name: SetupConnect
        if not p13 then
            warn("Name argument is missing for SetupConnect");

            return;
        end;

        if not p12.Connects then
            p12.Connects = {};
        end;

        if p12.Connects[p13] then
            p12.Connects[p13]:Disconnect();
            p12.Connects[p13] = nil;
        end;

        p12.Connects[p13] = p14;
    end,

    PlayTween = function(p15, p16, p17, p18) -- Line: 58, Name: PlayTween
        -- upvalues: TweenService (copy)
        local v19 = TweenService:CreateTween(p16, p17, p18);
        v19:Play();

        return v19;
    end,

    CheckBounds = function(p20, p21, p22, p23) -- Line: 66, Name: CheckBounds
        local AbsolutePosition = p21.AbsolutePosition;
        local AbsoluteSize = p21.AbsoluteSize;
        local v24;

        if AbsolutePosition.X < p22 and (p22 <= AbsolutePosition.X + AbsoluteSize.X and AbsolutePosition.Y < p23) then
            v24 = p23 <= AbsolutePosition.Y + AbsoluteSize.Y;
        else
            v24 = false;
        end;

        return v24;
    end,

    StringPascalCase = function(p25, p26) -- Line: 73, Name: StringPascalCase
        return p26:sub(1, 1) .. string.lower(p26):sub(2, p26:len());
    end
};
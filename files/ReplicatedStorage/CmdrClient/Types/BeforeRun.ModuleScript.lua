-- Decompiled with Potassium's decompiler.

local u1 = {
    Player1 = true,
    Player2 = true
};
local u2 = {
    [495907932] = {
        freecam = true
    }
};
local u3 = {
    Help = 0,
    UserAlias = 0,
    Mod = 200,
    Admin = 200,
    DefaultUtil = 200,
    DefaultDebug = 200,
    Dev = 200,
    DefaultAdmin = 200,
    ["Head Admin"] = 255
};

return function(p4) -- Line: 49
    -- upvalues: u3 (copy), u1 (copy), u2 (copy)
    p4:RegisterHook("BeforeRun", function(u5) -- Line: 50
        -- upvalues: u3 (ref), u1 (ref), u2 (ref)
        local Group = u5.Group;
        local v6 = u3[Group];

        if v6 == nil then
            return string.format("Command group %q is not configured for permissions", (tostring(Group)));
        end;

        if v6 == 0 then
            return;
        end;

        if u1[u5.Executor.Name] and game:GetService("RunService"):IsStudio() then
            return;
        end;

        local v7 = u2[u5.Executor.UserId];

        if v7 and v7[u5.Name] then
            return;
        end;

        local success, result = pcall(function() -- Line: 65
            -- upvalues: u5 (copy)
            return u5.Executor:GetRankInGroup(16762062);
        end);

        if not success then
            return "Could not verify your group rank, try again in a moment";
        end;

        if result < v6 then
            return "You don\'t have permission to run this command";
        end;
    end);
end;
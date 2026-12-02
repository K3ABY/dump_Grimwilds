-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
local script_Parent = require(script.Parent);
local u1 = setmetatable({}, script_Parent);
u1.__index = u1;

function u1.new(p2) -- Line: 8
    -- upvalues: script_Parent (copy), u1 (copy)
    local v3 = script_Parent.new(p2);
    local u4 = setmetatable(v3, u1);
    u4.Name = "CampStation";
    u4.InteractSound = false;
    u4.Prompt.RequiresLineOfSight = false;
    u4:Refresh();
    u4.Connects.ReadyChanged = p2:GetAttributeChangedSignal("Ready"):Connect(function() -- Line: 14
        -- upvalues: u4 (copy)
        u4:Refresh();
    end);

    return u4;
end;

function u1.Refresh(p5) -- Line: 20
    -- upvalues: LocalPlayer (copy)
    local string_split_ret = string.split(p5.Model:GetAttribute("Ready") or "", ",");
    p5.Prompt.Enabled = table.find(string_split_ret, (tostring(LocalPlayer.UserId))) ~= nil;
end;

return u1;
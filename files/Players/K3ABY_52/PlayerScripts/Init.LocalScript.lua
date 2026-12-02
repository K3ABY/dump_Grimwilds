-- Decompiled with Potassium's decompiler.

local Systems = script.Parent:WaitForChild("Systems");
local Handlers = script.Parent:WaitForChild("Handlers");
local u1 = {};

for _, child in Systems:GetChildren() do
    if child:IsA("ModuleScript") then
        task.spawn(function() -- Line: 7
            -- upvalues: u1 (copy), child (copy)
            u1[child.Name] = require(child);
        end);
    end;
end;

for _, child in ipairs(Handlers:GetChildren()) do
    if child:IsA("ModuleScript") then
        u1[child.Name] = require(child);
    end;
end;

for _, v in u1 do
    if type(v) == "table" and v.OnInitialize then
        v.OnInitialize:Fire();
    end;
end;
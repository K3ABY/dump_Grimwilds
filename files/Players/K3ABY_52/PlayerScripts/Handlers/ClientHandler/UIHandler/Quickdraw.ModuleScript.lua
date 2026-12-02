-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
u1.__index = u1;
local u2 = { 18, 19, 20 };
local u3 = { 16, 17 };
local Color3_fromRGB_ret = Color3.fromRGB(150, 146, 140);

function u1.new(p4) -- Line: 19
    -- upvalues: u1 (copy), RunService (copy)
    local u5 = setmetatable({}, u1);
    u5.Root = p4.MainUI.UI.Game:WaitForChild("Quickdraw");
    u5.Image = u5.Root:WaitForChild("Cylinder");
    u5.Folder = game.ReplicatedStorage:WaitForChild("GameFolder");
    RunService.RenderStepped:Connect(function() -- Line: 24
        -- upvalues: u5 (copy)
        u5:Step();
    end);

    return u5;
end;

function u1.Step(p6) -- Line: 30
    -- upvalues: u2 (copy), u3 (copy), Color3_fromRGB_ret (copy)
    local Folder = p6.Folder;
    local Attribute = Folder:GetAttribute("SlingerState");
    local v7;

    if Attribute == nil then
        v7 = false;
    else
        v7 = Attribute ~= "Idle";
    end;

    if p6.Root.Visible ~= v7 then
        p6.Root.Visible = v7;
    end;

    if not v7 then
        return;
    end;

    local v8 = Folder:GetAttribute("SlingerStorm") == true and "rbxassetid://76489954205195" or "rbxassetid://110459925162967";

    if p6.Image.Image ~= v8 then
        p6.Image.Image = v8;
    end;

    local os_clock_ret = os.clock();
    local v9;

    if Attribute == "Firing" then
        v9 = u2[math.floor(os_clock_ret * 14) % #u2 + 1];
    else
        local v10 = Folder:GetAttribute("SlingerStart") or 0;
        local v11 = Folder:GetAttribute("SlingerLength") or 1;
        local math_max_ret = math.max(v11, 0.1);
        local v12;

        if Attribute == "Paused" then
            v12 = (Folder:GetAttribute("SlingerPausedAt") or 0) * math_max_ret;
        else
            local v13 = workspace:GetServerTimeNow() - v10;
            v12 = math.clamp(v13, 0, math_max_ret);
        end;

        local v14 = math.min(1, math_max_ret * 1.3 / 1.56) / 1.3;
        local v15 = v14 * 0.18;
        local v16 = v14 * 0.8;
        local v17 = v14 * 0.08;
        local v18 = v14 * 0.25;
        local v19 = math_max_ret - v18 - v14 * 0.25;

        if v12 < v15 then
            v9 = math.floor(v12 / v15 * 4);
        elseif v12 < v15 + v16 then
            v9 = math.floor((v12 - v15) / v16 * 8) + 4;
        elseif v12 < v15 + v16 + v17 then
            v9 = 12;
        elseif v12 < v19 then
            v9 = 13;
        elseif v12 < v19 + v18 then
            v9 = v12 < v19 + v18 / 2 and 14 or 15;
        else
            v9 = Attribute == "Paused" and 16 or u3[math.floor(os_clock_ret * 20 * 1.3) % #u3 + 1];
        end;
    end;

    local math_clamp_ret = math.clamp(v9, 0, 20);
    p6.Image.ImageRectOffset = Vector2.new(math_clamp_ret % 5 * 192, math.floor(math_clamp_ret / 5) * 192);
    local v20 = Attribute == "Paused";
    p6.Image.ImageColor3 = v20 and Color3_fromRGB_ret or Color3.new(1, 1, 1);
    p6.Image.ImageTransparency = v20 and 0.25 or 0;
end;

return u1;
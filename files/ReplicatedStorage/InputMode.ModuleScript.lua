-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local u1 = {};
local u2 = {};
local u3 = nil;
local u4 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true
};

local function preferred() -- Line: 21
    -- upvalues: UserInputService (copy), u4 (copy)
    local success, result = pcall(function() -- Line: 22
        -- upvalues: UserInputService (ref)
        return UserInputService.PreferredInput;
    end);

    if success and result ~= nil then
        return result == Enum.PreferredInput.Gamepad and "Gamepad" or (result == Enum.PreferredInput.Touch and "Touch" or "KeyboardMouse");
    end;

    local LastInputType = UserInputService:GetLastInputType();

    return u4[LastInputType] and "Gamepad" or (LastInputType == Enum.UserInputType.Touch and "Touch" or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and "Touch" or "KeyboardMouse"));
end;

local function forced() -- Line: 45
    -- upvalues: u1 (copy), Players (copy)
    if u1.Forced then
        return u1.Forced;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:GetAttribute("ForceInput");
    end;

    if type(LocalPlayer) == "string" and LocalPlayer ~= "" then
        return LocalPlayer;
    end;

    return nil;
end;

local function refresh() -- Line: 57
    -- upvalues: u1 (copy), Players (copy), preferred (copy), u3 (ref), u2 (copy)
    local v5;

    if u1.Forced then
        v5 = u1.Forced;
    else
        v5 = Players.LocalPlayer;

        if v5 then
            v5 = v5:GetAttribute("ForceInput");
        end;

        if type(v5) ~= "string" or v5 == "" then
            v5 = nil;
        end;
    end;

    local v6 = v5 or preferred();

    if v6 == u3 then
        return;
    end;

    u3 = v6;

    for _, v in u2 do
        task.spawn(v, v6);
    end;
end;

function u1.Get() -- Line: 68
    -- upvalues: u3 (ref), u1 (copy), Players (copy), preferred (copy)
    if not u3 then
        local v7;

        if u1.Forced then
            v7 = u1.Forced;
        else
            v7 = Players.LocalPlayer;

            if v7 then
                v7 = v7:GetAttribute("ForceInput");
            end;

            if type(v7) ~= "string" or v7 == "" then
                v7 = nil;
            end;
        end;

        u3 = v7 or preferred();
    end;

    return u3;
end;

function u1.IsGamepad() -- Line: 75
    -- upvalues: u1 (copy)
    return u1.Get() == "Gamepad";
end;

function u1.IsTouch() -- Line: 79
    -- upvalues: u1 (copy)
    return u1.Get() == "Touch";
end;

function u1.IsConsole() -- Line: 83
    -- upvalues: GuiService (copy)
    local success, result = pcall(function() -- Line: 84
        -- upvalues: GuiService (ref)
        return GuiService:IsTenFootInterface();
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

function u1.Force(p8) -- Line: 90
    -- upvalues: u1 (copy), refresh (copy)
    u1.Forced = p8;
    refresh();
end;

function u1.OnChanged(u9) -- Line: 95
    -- upvalues: u2 (copy)
    table.insert(u2, u9);

    return {
        Disconnect = function() -- Line: 98, Name: Disconnect
            -- upvalues: u2 (ref), u9 (copy)
            local table_find_ret = table.find(u2, u9);

            if table_find_ret then
                table.remove(u2, table_find_ret);
            end;
        end
    };
end;

function u1.Glyph(u10) -- Line: 107
    -- upvalues: UserInputService (copy)
    local success, result = pcall(function() -- Line: 108
        -- upvalues: UserInputService (ref), u10 (copy)
        return UserInputService:GetImageForKeyCode(u10);
    end);

    if success and (result and result ~= "") then
        return result;
    end;

    return nil;
end;

function u1.Label(u11) -- Line: 117
    -- upvalues: UserInputService (copy)
    local success, result = pcall(function() -- Line: 118
        -- upvalues: UserInputService (ref), u11 (copy)
        return UserInputService:GetStringForKeyCode(u11);
    end);

    if success and (result and result ~= "") then
        return result;
    end;

    return u11.Name;
end;

local u12 = {
    ButtonA = "A",
    ButtonB = "B",
    ButtonX = "X",
    ButtonY = "Y",
    ButtonL1 = "LB",
    ButtonR1 = "RB",
    ButtonL2 = "LT",
    ButtonR2 = "RT",
    ButtonL3 = "LS",
    ButtonR3 = "RS",
    ButtonSelect = "View",
    ButtonStart = "Menu"
};
local u13 = {
    ButtonA = "Cross",
    ButtonB = "Circle",
    ButtonX = "Square",
    ButtonY = "Triangle",
    ButtonL1 = "L1",
    ButtonR1 = "R1",
    ButtonL2 = "L2",
    ButtonR2 = "R2",
    ButtonL3 = "L3",
    ButtonR3 = "R3",
    ButtonSelect = "Share",
    ButtonStart = "Options"
};

function u1.IsPlayStation() -- Line: 138
    -- upvalues: u1 (copy)
    local v14 = u1.Glyph(Enum.KeyCode.ButtonA);
    local v15;

    if v14 == nil then
        v15 = false;
    else
        v15 = (v14:find("PlayStation") ~= nil or v14:find("PS4") ~= nil) and true or v14:find("PS5") ~= nil;
    end;

    return v15;
end;

function u1.ButtonName(p16) -- Line: 143
    -- upvalues: u1 (copy), u13 (copy), u12 (copy)
    return (u1.IsPlayStation() and u13 or u12)[p16.Name] or p16.Name;
end;

local success, result = pcall(function() -- Line: 148
    -- upvalues: UserInputService (copy)
    return UserInputService:GetPropertyChangedSignal("PreferredInput");
end);

if success and result then
    result:Connect(refresh);
end;

UserInputService.LastInputTypeChanged:Connect(refresh);
UserInputService.GamepadConnected:Connect(refresh);
UserInputService.GamepadDisconnected:Connect(refresh);

if Players.LocalPlayer then
    Players.LocalPlayer:GetAttributeChangedSignal("ForceInput"):Connect(refresh);
end;

return u1;
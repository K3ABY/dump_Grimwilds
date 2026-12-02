-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local ContextActionService = game:GetService("ContextActionService");
local InputMode = require(script.Parent.InputMode);
local PadNav = require(script.Parent.PadNav);
local v1 = {};
local u2 = false;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local Vector2_zero = Vector2.zero;
local u6 = false;
local u7 = nil;

local function setting() -- Line: 25
    -- upvalues: Players (copy)
    return Players.LocalPlayer:GetAttribute("SettingPadCursor") == "On";
end;

local function wanted() -- Line: 29
    -- upvalues: Players (copy), InputMode (copy), PadNav (copy)
    if Players.LocalPlayer:GetAttribute("SettingPadCursor") == "On" and InputMode.Get() == "Gamepad" then
        return PadNav.Covered() or (PadNav.Engaged() or not PadNav.Walking());
    end;

    return false;
end;

local function pickAt(p8) -- Line: 36
    -- upvalues: Players (copy), GuiService (copy), u3 (ref), PadNav (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui");

    if not PlayerGui then
        return nil;
    end;

    local GuiInset = GuiService:GetGuiInset();

    for _, v in PlayerGui:GetGuiObjectsAtPosition(p8.X - GuiInset.X, p8.Y - GuiInset.Y) do
        if not v:IsDescendantOf(u3) and (v.Selectable and (v.Active and PadNav.IsShown(v))) then
            return v;
        end;
    end;

    return nil;
end;

local function setShowing(p9) -- Line: 50
    -- upvalues: u6 (ref), u4 (ref), PadNav (copy), GuiService (copy), u5 (ref), Vector2_zero (ref), u7 (ref)
    if p9 == u6 then
        return;
    end;

    u6 = p9;
    u4.Visible = p9;
    PadNav.Suspend = p9;

    if p9 then
        local SelectedObject = GuiService.SelectedObject;
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if SelectedObject and SelectedObject.AbsoluteSize.X > 0 then
            u5 = SelectedObject.AbsolutePosition + SelectedObject.AbsoluteSize / 2 + GuiService:GetGuiInset();

            return;
        end;

        if not u5 and workspace_CurrentCamera then
            u5 = workspace_CurrentCamera.ViewportSize / 2;
        end;
    else
        Vector2_zero = Vector2.zero;

        if u7 and GuiService.SelectedObject == u7 then
            GuiService.SelectedObject = nil;
        end;

        u7 = nil;
        PadNav.Focus();
    end;
end;

local function onStick(p10, p11, p12) -- Line: 75
    -- upvalues: u6 (ref), Vector2_zero (ref)
    if not u6 then
        return Enum.ContextActionResult.Pass;
    end;

    local Vector2_new_ret = Vector2.new(p12.Position.X, -p12.Position.Y);
    Vector2_zero = Vector2_new_ret.Magnitude > 0.2 and Vector2_new_ret and Vector2_new_ret or Vector2.zero;

    return Enum.ContextActionResult.Sink;
end;

local function step(p13) -- Line: 84
    -- upvalues: setShowing (copy), Players (copy), InputMode (copy), PadNav (copy), u6 (ref), Vector2_zero (ref), GuiService (copy), u7 (ref), u5 (ref), u4 (ref), pickAt (copy)
    local v14;

    if Players.LocalPlayer:GetAttribute("SettingPadCursor") == "On" and InputMode.Get() == "Gamepad" then
        v14 = PadNav.Covered() or (PadNav.Engaged() or not PadNav.Walking());
    else
        v14 = false;
    end;

    setShowing(v14);

    if not u6 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v15 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local Magnitude = Vector2_zero.Magnitude;
    local SelectedObject = GuiService.SelectedObject;

    if Magnitude == 0 and (SelectedObject and (SelectedObject ~= u7 and (SelectedObject.AbsoluteSize.X > 0 and PadNav.IsShown(SelectedObject)))) then
        u5 = SelectedObject.AbsolutePosition + SelectedObject.AbsoluteSize / 2 + GuiService:GetGuiInset();
    end;

    if Magnitude > 0 then
        local v16 = (Magnitude - 0.2) / 0.8;
        u5 = u5 + Vector2_zero.Unit * v16 * v16 * 1100 * math.min(v15.Y / 1080, 1.5) * p13;
    end;

    u5 = Vector2.new(math.clamp(u5.X, 0, v15.X - 2), (math.clamp(u5.Y, 0, v15.Y - 2)));
    u4.Position = UDim2.fromOffset(u5.X, u5.Y);
    local v17 = pickAt(u5);

    if SelectedObject ~= v17 then
        GuiService.SelectedObject = v17;
    end;

    u7 = v17;
end;

function v1.Start() -- Line: 109
    -- upvalues: u2 (ref), Players (copy), u3 (ref), u4 (ref), ContextActionService (copy), onStick (copy), RunService (copy), step (copy)
    if u2 then
        return;
    end;

    u2 = true;
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    u3 = Instance.new("ScreenGui");
    u3.Name = "PadCursor";
    u3.IgnoreGuiInset = true;
    u3.ResetOnSpawn = false;
    u3.DisplayOrder = 2100;
    u3.ScreenInsets = Enum.ScreenInsets.None;
    u4 = Instance.new("ImageLabel");
    u4.Name = "Arrow";
    u4.BackgroundTransparency = 1;
    u4.Image = "rbxassetid://72362604211913";
    u4.ResampleMode = Enum.ResamplerMode.Pixelated;
    u4.Size = UDim2.fromOffset(40, 40);
    u4.Visible = false;
    u4.ZIndex = 10;
    u4.Parent = u3;
    u3.Parent = PlayerGui;
    ContextActionService:BindActionAtPriority("PadCursorStick", onStick, false, 3100, Enum.KeyCode.Thumbstick1);
    RunService.RenderStepped:Connect(step);
end;

return v1;
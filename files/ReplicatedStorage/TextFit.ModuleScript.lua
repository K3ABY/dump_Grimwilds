-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local ScreenScale = require(script.Parent.ScreenScale);
local InputMode = require(script.Parent.InputMode);
local v1 = {};
local u2 = {
    ChatUI = true,
    ChatOpener = true,
    PadHighlight = true
};
local u3 = {};
local u4 = nil;
local u5 = false;
local u6 = false;
local u7 = 0;
local u8 = false;

local function cap(u9) -- Line: 21
    if u9.TextScaled or u9:FindFirstChildWhichIsA("UITextSizeConstraint") then
        return;
    end;

    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.Name = "TextCap";
    local math_round_ret = math.round(u9.TextSize);
    UITextSizeConstraint.MaxTextSize = math.max(math_round_ret, 1);
    UITextSizeConstraint.Parent = u9;
    u9:GetPropertyChangedSignal("TextSize"):Connect(function() -- Line: 29
        -- upvalues: UITextSizeConstraint (copy), u9 (copy)
        local math_round_ret2 = math.round(u9.TextSize);
        UITextSizeConstraint.MaxTextSize = math.max(math_round_ret2, 1);
    end);
    u9:GetPropertyChangedSignal("TextScaled"):Connect(function() -- Line: 32
        -- upvalues: u9 (copy), UITextSizeConstraint (copy)
        if u9.TextScaled then
            UITextSizeConstraint:Destroy();
        end;
    end);
end;

local function consider(u10) -- Line: 39
    -- upvalues: cap (copy)
    if u10:IsA("TextLabel") or (u10:IsA("TextButton") or u10:IsA("TextBox")) then
        task.defer(function() -- Line: 41
            -- upvalues: u10 (copy), cap (ref)
            if u10.Parent then
                cap(u10);
            end;
        end);
    end;
end;

local function startCaps(p11) -- Line: 49
    -- upvalues: u8 (ref), GuiService (copy), consider (copy)
    if u8 or GuiService.PreferredTextSize == Enum.PreferredTextSize.Medium then
        return;
    end;

    u8 = true;

    for _, v in p11 do
        for _, descendant in v:GetDescendants() do
            consider(descendant);
        end;

        v.DescendantAdded:Connect(consider);
    end;
end;

local function restore() -- Line: 62
    -- upvalues: u3 (copy)
    for i in u3 do
        local Attribute = i:GetAttribute("FitBase");

        if Attribute and i.Parent then
            i.TextSize = Attribute;
        end;

        i:SetAttribute("FitBase", nil);
        i:SetAttribute("FitText", nil);
    end;
end;

local function fitOne(p12) -- Line: 73
    -- upvalues: u3 (copy)
    if p12.TextScaled or (p12:GetAttribute("NoFit") == true or (not p12.Visible or p12.Text == "")) then
        return;
    end;

    local AbsoluteSize = p12.AbsoluteSize;

    if AbsoluteSize.X < 2 or AbsoluteSize.Y < 2 then
        return;
    end;

    local Attribute = p12:GetAttribute("FitBase");

    if Attribute and p12:GetAttribute("FitText") ~= p12.Text then
        p12:SetAttribute("FitText", p12.Text);
        p12.TextSize = Attribute;

        return;
    end;

    if p12.TextFits then
        return;
    end;

    if not Attribute then
        Attribute = p12.TextSize;
        p12:SetAttribute("FitBase", Attribute);
        p12:SetAttribute("FitText", p12.Text);
        u3[p12] = true;
    end;

    if p12.TextSize > math.floor(Attribute * 0.7) then
        p12.TextSize = p12.TextSize - 1;
    end;
end;

local function sweep(p13) -- Line: 101
    -- upvalues: fitOne (copy), sweep (copy), u2 (copy)
    for _, child in p13:GetChildren() do
        if child:IsA("GuiObject") then
            if child.Visible then
                if child:IsA("TextLabel") or child:IsA("TextButton") then
                    fitOne(child);
                end;

                sweep(child);
            end;
        elseif child:IsA("LayerCollector") then
            if child.Enabled and not u2[child.Name] then
                sweep(child);
            end;
        elseif child:IsA("Folder") then
            sweep(child);
        end;
    end;
end;

local function step(p14) -- Line: 120
    -- upvalues: u6 (ref), u7 (ref), u3 (copy), sweep (copy), u4 (ref)
    if not u6 then
        return;
    end;

    u7 = u7 + p14;

    if u7 < 0.3 then
        return;
    end;

    u7 = 0;

    for i in u3 do
        if not i.Parent then
            u3[i] = nil;
        end;
    end;

    sweep(u4);
end;

local function refresh() -- Line: 137
    -- upvalues: ScreenScale (copy), InputMode (copy), u6 (ref), restore (copy)
    local v15 = ScreenScale.IsTouch() or InputMode.Get() == "Touch";

    if v15 == u6 then
        return;
    end;

    u6 = v15;

    if not v15 then
        restore();
    end;
end;

function v1.Start() -- Line: 148
    -- upvalues: u5 (ref), u4 (ref), Players (copy), startCaps (copy), GuiService (copy), ScreenScale (copy), refresh (copy), InputMode (copy), u6 (ref), restore (copy), RunService (copy), step (copy)
    if u5 then
        return;
    end;

    u5 = true;
    u4 = Players.LocalPlayer:WaitForChild("PlayerGui");
    local u16 = { u4, workspace };
    startCaps(u16);
    GuiService:GetPropertyChangedSignal("PreferredTextSize"):Connect(function() -- Line: 156
        -- upvalues: startCaps (ref), u16 (copy)
        startCaps(u16);
    end);
    ScreenScale.OnInputChanged(refresh);
    InputMode.OnChanged(refresh);
    local v17 = ScreenScale.IsTouch() or InputMode.Get() == "Touch";

    if v17 ~= u6 then
        u6 = v17;

        if not v17 then
            restore();
        end;
    end;

    RunService.Heartbeat:Connect(step);
end;

return v1;
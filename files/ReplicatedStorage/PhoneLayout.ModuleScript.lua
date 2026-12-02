-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {
    Threshold = 0.5
};
local u2 = { "PhonePosition", "PhoneSize", "PhoneAnchor", "PhoneVisible", "PhonePane", "PhoneScale", "PhoneTextSize" };

local function isText(p3) -- Line: 9
    return p3:IsA("TextLabel") or (p3:IsA("TextButton") or p3:IsA("TextBox"));
end;

local function pane(p4) -- Line: 13
    return p4:GetAttribute("Pane") or "List";
end;

local function get(p5, p6, p7) -- Line: 17
    local Attribute = p5:GetAttribute(p6 .. "_" .. (p7:GetAttribute("Pane") or "List"));

    if Attribute == nil then
        return p5:GetAttribute(p6);
    end;

    return Attribute;
end;

local function isManaged(p8) -- Line: 25
    -- upvalues: u2 (copy)
    for i in p8:GetAttributes() do
        local v9 = i;

        for _, v in u2 do
            if string.sub(v9, 1, #v) == v then
                return true;
            end;
        end;
    end;

    return false;
end;

local function remember(p10) -- Line: 36
    if p10:GetAttribute("DeskSaved") then
        return;
    end;

    p10:SetAttribute("DeskSaved", true);

    if p10:IsA("GuiObject") then
        p10:SetAttribute("DeskPosition", p10.Position);
        p10:SetAttribute("DeskSize", p10.Size);
        p10:SetAttribute("DeskAnchor", p10.AnchorPoint);
        p10:SetAttribute("DeskVisible", p10.Visible);
    end;

    if p10:IsA("TextLabel") or (p10:IsA("TextButton") or p10:IsA("TextBox")) then
        p10:SetAttribute("DeskTextSize", p10.TextSize);
    end;

    local Attribute = p10:GetAttribute("FitRect");

    if typeof(Attribute) == "Rect" then
        p10:SetAttribute("DeskFitRect", Attribute);
    end;
end;

local function phoneScale(p11, p12) -- Line: 54
    local PhoneScale = p11:FindFirstChild("PhoneScale");

    if not PhoneScale then
        if p12 == 1 then
            return;
        end;

        PhoneScale = Instance.new("UIScale");
        PhoneScale.Name = "PhoneScale";
        PhoneScale.Parent = p11;
    end;

    PhoneScale.Scale = p12;
end;

function u1.IsPhone(p13) -- Line: 65
    -- upvalues: RunService (copy), u1 (copy)
    if RunService:IsStudio() and workspace:GetAttribute("StudioPhoneLayout") == true then
        return true;
    end;

    local v14 = p13 or workspace.CurrentCamera.ViewportSize;

    if v14.X <= 0 or v14.Y <= 0 then
        return false;
    end;

    return math.min(v14.X / 1920, v14.Y / 1080) < u1.Threshold;
end;

local UDim2_fromOffset_ret = UDim2.fromOffset(-20000, -20000);

local function inPane(p15, p16) -- Line: 78
    local Attribute = p15:GetAttribute("PhonePane");

    if Attribute == nil then
        return true;
    end;

    local v17 = p16:GetAttribute("Pane") or "List";

    for i in string.gmatch(Attribute, "[^,%s]+") do
        if i == v17 then
            return true;
        end;
    end;

    return false;
end;

local function applyItem(p18, p19, p20) -- Line: 92
    -- upvalues: remember (copy), UDim2_fromOffset_ret (copy)
    if not p20 then
        if p18:GetAttribute("DeskSaved") then
            p18.Position = p18:GetAttribute("DeskPosition");
            p18.Size = p18:GetAttribute("DeskSize");
            p18.AnchorPoint = p18:GetAttribute("DeskAnchor");

            if (p18:IsA("TextLabel") or (p18:IsA("TextButton") or p18:IsA("TextBox"))) and p18:GetAttribute("DeskTextSize") then
                p18.TextSize = p18:GetAttribute("DeskTextSize");
            end;

            local PhoneScale = p18:FindFirstChild("PhoneScale");

            if PhoneScale then
                PhoneScale.Scale = 1;
            end;

            if p18:GetAttribute("PhoneVisible") ~= nil then
                p18.Visible = p18:GetAttribute("DeskVisible") ~= false;
            end;
        end;

        return;
    end;

    remember(p18);
    local Attribute = p18:GetAttribute("PhonePosition" .. "_" .. (p19:GetAttribute("Pane") or "List"));

    if Attribute == nil then
        Attribute = p18:GetAttribute("PhonePosition");
    end;

    p18.Position = typeof(Attribute) == "UDim2" and Attribute and Attribute or p18:GetAttribute("DeskPosition");
    local Attribute2 = p18:GetAttribute("PhoneSize" .. "_" .. (p19:GetAttribute("Pane") or "List"));

    if Attribute2 == nil then
        Attribute2 = p18:GetAttribute("PhoneSize");
    end;

    p18.Size = typeof(Attribute2) == "UDim2" and Attribute2 and Attribute2 or p18:GetAttribute("DeskSize");
    local Attribute3 = p18:GetAttribute("PhoneAnchor" .. "_" .. (p19:GetAttribute("Pane") or "List"));

    if Attribute3 == nil then
        Attribute3 = p18:GetAttribute("PhoneAnchor");
    end;

    p18.AnchorPoint = typeof(Attribute3) == "Vector2" and Attribute3 and Attribute3 or p18:GetAttribute("DeskAnchor");
    local Attribute4 = p18:GetAttribute("PhoneTextSize" .. "_" .. (p19:GetAttribute("Pane") or "List"));

    if Attribute4 == nil then
        Attribute4 = p18:GetAttribute("PhoneTextSize");
    end;

    if type(Attribute4) == "number" and (p18:IsA("TextLabel") or (p18:IsA("TextButton") or p18:IsA("TextBox"))) then
        p18.TextSize = Attribute4;
    end;

    local Attribute5 = p18:GetAttribute("PhoneScale" .. "_" .. (p19:GetAttribute("Pane") or "List"));

    if Attribute5 == nil then
        Attribute5 = p18:GetAttribute("PhoneScale");
    end;

    local v21 = type(Attribute5) == "number" and Attribute5 and Attribute5 or 1;
    local PhoneScale = p18:FindFirstChild("PhoneScale");
    local v22, v23, v24, v25;

    if not PhoneScale then
        if v21 == 1 then
            v22 = p18:GetAttribute("PhoneVisible" .. "_" .. (p19:GetAttribute("Pane") or "List"));

            if v22 == nil then
                v22 = p18:GetAttribute("PhoneVisible");
            end;

            if v22 ~= nil then
                p18.Visible = v22;
            end;

            v23 = p18:GetAttribute("PhonePane");

            if v23 == nil then
                v24 = true;
            else
                v25 = p19:GetAttribute("Pane") or "List";
                v24 = false;

                for i in string.gmatch(v23, "[^,%s]+") do
                    if i == v25 then
                        v24 = true;
                        break;
                    end;
                end;
            end;

            if not v24 then
                p18.Position = UDim2_fromOffset_ret;

                return;
            end;

            return;
        end;

        PhoneScale = Instance.new("UIScale");
        PhoneScale.Name = "PhoneScale";
        PhoneScale.Parent = p18;
    end;

    PhoneScale.Scale = v21;
    v22 = p18:GetAttribute("PhoneVisible" .. "_" .. (p19:GetAttribute("Pane") or "List"));

    if v22 == nil then
        v22 = p18:GetAttribute("PhoneVisible");
    end;

    if v22 ~= nil then
        p18.Visible = v22;
    end;

    v23 = p18:GetAttribute("PhonePane");

    if v23 == nil then
        v24 = true;
    else
        v25 = p19:GetAttribute("Pane") or "List";
        v24 = false;

        for i in string.gmatch(v23, "[^,%s]+") do
            if i == v25 then
                v24 = true;
                break;
            end;
        end;
    end;

    if not v24 then
        p18.Position = UDim2_fromOffset_ret;
    end;
end;

local function floorText(p26, p27, p28) -- Line: 128
    if p28 then
        if p26:GetAttribute("DeskTextSize") == nil then
            p26:SetAttribute("DeskTextSize", p26.TextSize);
        end;

        local Attribute = p26:GetAttribute("DeskTextSize");
        local Attribute2 = p26:GetAttribute("PhoneTextSize");

        if type(Attribute2) ~= "number" then
            p26.TextSize = math.max(Attribute, p27);
        end;
    elseif p26:GetAttribute("DeskTextSize") ~= nil then
        p26.TextSize = p26:GetAttribute("DeskTextSize");
    end;
end;

function u1.Apply(p29, p30) -- Line: 143
    -- upvalues: remember (copy), isManaged (copy), applyItem (copy), floorText (copy)
    local Attribute = p29:GetAttribute("PhoneCanvas");

    if typeof(Attribute) ~= "Vector2" then
        return;
    end;

    if p30 then
        remember(p29);
        p29.Size = UDim2.fromOffset(Attribute.X, Attribute.Y);
        p29:SetAttribute("FitRect", Rect.new(0, 0, Attribute.X, Attribute.Y));
    elseif p29:GetAttribute("DeskSaved") then
        p29.Size = p29:GetAttribute("DeskSize");
        local Attribute2 = p29:GetAttribute("DeskFitRect");

        if typeof(Attribute2) == "Rect" then
            p29:SetAttribute("FitRect", Attribute2);
        end;
    end;

    p29:SetAttribute("PhoneActive", p30);
    local Attribute2 = p29:GetAttribute("PhoneMinText");

    for _, descendant in p29:GetDescendants() do
        if descendant:IsA("GuiObject") then
            if isManaged(descendant) then
                applyItem(descendant, p29, p30);
            end;

            if type(Attribute2) == "number" and ((descendant:IsA("TextLabel") or (descendant:IsA("TextButton") or descendant:IsA("TextBox"))) and (not descendant.TextScaled and descendant:GetAttribute("PhoneTextFloor") ~= false)) then
                floorText(descendant, Attribute2, p30);
            end;
        end;
    end;
end;

function u1.Refresh(p31, p32) -- Line: 171
    -- upvalues: u1 (copy)
    local v33 = u1.IsPhone(p32);

    for _, descendant in p31:GetDescendants() do
        if descendant:IsA("GuiObject") and (typeof(descendant:GetAttribute("PhoneCanvas")) == "Vector2" and descendant:GetAttribute("PhoneActive") ~= v33) then
            u1.Apply(descendant, v33);
        end;
    end;

    return v33;
end;

function u1.Active(p34) -- Line: 183
    return p34:GetAttribute("PhoneActive") == true;
end;

function u1.Pane(p35) -- Line: 187
    return p35:GetAttribute("Pane") or "List";
end;

function u1.SetPane(p36, p37) -- Line: 191
    -- upvalues: u1 (copy)
    p36:SetAttribute("Pane", p37);

    if u1.Active(p36) then
        u1.Apply(p36, true);
    end;
end;

return u1;
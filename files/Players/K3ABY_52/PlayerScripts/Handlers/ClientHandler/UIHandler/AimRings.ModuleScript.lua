-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local AmbienceHandler = require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
local u1 = {};
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret2 = Color3.fromRGB(110, 230, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(196, 255, 236);
local Color3_fromRGB_ret4 = Color3.fromRGB(46, 52, 58);
local Color3_fromRGB_ret5 = Color3.fromRGB(236, 230, 214);
local TweenInfo_new_ret = TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function partList(p2) -- Line: 22
    local Attribute = p2:GetAttribute("AimParts");
    local v3 = {};

    if type(Attribute) == "string" then
        for i in string.gmatch(Attribute, "[^,]+") do
            table.insert(v3, i);
        end;
    end;

    return v3;
end;

local function alive(p4) -- Line: 33
    local v5 = p4:FindFirstChildOfClass("Humanoid");
    local v6;

    if p4.Parent == nil then
        v6 = false;
    else
        v6 = not p4:GetAttribute("Burrowed") and (not v5 or v5.Health > 0);
    end;

    return v6;
end;

function u1.new(p7) -- Line: 38
    -- upvalues: u1 (copy)
    local v8 = setmetatable({}, u1);
    v8.Handler = p7;
    v8.Rings = {};
    v8.Watched = {};
    v8.Pulse = nil;

    return v8;
end;

function u1.Holder(p9) -- Line: 47
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:WaitForChild("PlayerGui");
end;

function u1.Anchor(p10, p11, p12) -- Line: 51
    local v13 = p11:FindFirstChild("Aim" .. p12, true);

    if v13 and v13:IsA("Attachment") then
        return v13, nil;
    end;

    local Attribute = p11:GetAttribute("AimPoint" .. p12);

    if typeof(Attribute) == "Vector3" then
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "AimRingAnchor";
        Attachment.WorldPosition = Attribute;
        Attachment.Parent = workspace.Terrain;

        return Attachment, Attachment;
    end;

    local v14 = p12 == "Body" and (p11:FindFirstChild("HumanoidRootPart") or p11.PrimaryPart);

    if not v14 then
        return nil, nil;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "AimRingAnchor";
    local v15 = p11:GetExtentsSize().Y * 0.2;
    Attachment.Position = Vector3.new(0, v15, 0);
    Attachment.Parent = v14;

    return Attachment, Attachment;
end;

function u1.Wanted(p16) -- Line: 77
    -- upvalues: partList (copy)
    local Handler = p16.Handler;
    local v17 = {};
    local v18 = Handler:CanPick();

    if v18 then
        if Handler.Selected.Selection == nil then
            v18 = false;
        else
            v18 = not Handler:SelectedTargetsAllies();
        end;
    end;

    if not v18 then
        return v17;
    end;

    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return v17;
    end;

    for _, child in Enemies:GetChildren() do
        local Attribute = child:GetAttribute("Order");
        local v19 = partList(child);

        if Attribute and #v19 > 0 then
            local v20 = child:FindFirstChildOfClass("Humanoid");
            local v21;

            if child.Parent == nil then
                v21 = false;
            else
                v21 = not child:GetAttribute("Burrowed") and (not v20 or v20.Health > 0);
            end;

            if v21 then
                if not child:GetAttribute("AimNoBody") then
                    v17[Attribute .. ":" .. child.Name .. ":Body"] = {
                        Part = "Body",
                        Model = child,
                        Order = Attribute
                    };
                end;

                local v22 = child;

                for _, v in v19 do
                    v17[Attribute .. ":" .. v22.Name .. ":" .. v] = {
                        Model = v22,
                        Part = v,
                        Order = Attribute
                    };
                end;
            end;
        end;
    end;

    return v17;
end;

function u1.Paint(p23, p24) -- Line: 103
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local Attribute = p24.Model:GetAttribute("AimRing" .. p24.Part);
    local v25;

    if type(Attribute) == "number" then
        local v26 = math.clamp(Attribute, 0, 1) * 12 - 0.001;
        v25 = math.ceil(v26) or 0;
    else
        v25 = 0;
    end;

    for i = 1, 12 do
        local v27 = p24.Pips[i];
        local v28 = i <= v25;
        v27.ImageColor3 = v28 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
        v27.ImageTransparency = v28 and 0 or 0.25;
        local _ = i;
    end;
end;

function u1.Build(u29, p30, p31) -- Line: 114
    -- upvalues: ReplicatedStorage (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret5 (copy), AmbienceHandler (copy), TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret (copy)
    local AimRingTemplate = ReplicatedStorage.Storage.UI:FindFirstChild("AimRingTemplate");
    local v32, v33 = u29:Anchor(p31.Model, p31.Part);

    if not (AimRingTemplate and v32) then
        if v33 then
            v33:Destroy();
        end;

        return;
    end;

    local v34 = p31.Part == "Body";
    local Attribute = p31.Model:GetAttribute("AimTint" .. p31.Part);
    local v35 = v34 and Color3_fromRGB_ret or (typeof(Attribute) == "Color3" and Attribute and Attribute or Color3_fromRGB_ret2);
    local v36 = p31.Model:GetAttribute("AimSnap" .. p31.Part) == true;
    local v37 = AimRingTemplate:Clone();
    v37.Name = "AimRing_" .. p31.Part;
    v37.Adornee = v32;
    local Button = v37.Button;
    Button.Ring.ImageColor3 = v35;
    Button.Glow.ImageColor3 = v35;
    Button.Pips.Visible = not v34 and not v36;
    v37.Plaque.ImageColor3 = v35;
    v37.Plaque.Label.Text = v34 and "Body" or (p31.Model:GetAttribute("AimLabel" .. p31.Part) or p31.Part);
    v37.Plaque.Label.TextColor3 = Color3_fromRGB_ret5;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = 0.2;
    UIScale.Parent = Button;
    local u38 = {
        Hovered = false,
        Gui = v37,
        Model = p31.Model,
        Part = p31.Part,
        Order = p31.Order,
        Owned = v33,
        Scale = UIScale,
        Tint = v35,
        Pips = {},
        Connections = {}
    };

    for i = 1, 12 do
        u38.Pips[i] = Button.Pips:FindFirstChild("Pip" .. i);
        local _ = i;
    end;

    if not (v34 or v36) then
        u29:Paint(u38);
        local Connections = u38.Connections;
        local AttributeChangedSignal = p31.Model:GetAttributeChangedSignal("AimRing" .. p31.Part);
        table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 155
            -- upvalues: u29 (copy), u38 (copy)
            u29:Paint(u38);
        end));
    end;

    table.insert(u38.Connections, Button.MouseEnter:Connect(function() -- Line: 159
        -- upvalues: u38 (copy), AmbienceHandler (ref), TweenService (ref), UIScale (copy), TweenInfo_new_ret2 (ref)
        u38.Hovered = true;
        AmbienceHandler:PlaySound("PreviewItem", true);
        TweenService:Create(UIScale, TweenInfo_new_ret2, {
            Scale = 1.12
        }):Play();
    end));
    table.insert(u38.Connections, Button.MouseLeave:Connect(function() -- Line: 164
        -- upvalues: u38 (copy), TweenService (ref), UIScale (copy), TweenInfo_new_ret2 (ref)
        u38.Hovered = false;
        TweenService:Create(UIScale, TweenInfo_new_ret2, {
            Scale = 1
        }):Play();
    end));
    table.insert(u38.Connections, Button.Activated:Connect(function() -- Line: 168
        -- upvalues: u29 (copy), u38 (copy)
        u29:Pick(u38);
    end));
    v37.Parent = u29:Holder();
    TweenService:Create(UIScale, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    u29.Rings[p30] = u38;
end;

function u1.Drop(p39, p40) -- Line: 176
    local v41 = p39.Rings[p40];

    if not v41 then
        return;
    end;

    p39.Rings[p40] = nil;

    for _, v in v41.Connections do
        v:Disconnect();
    end;

    v41.Gui:Destroy();

    if v41.Owned then
        v41.Owned:Destroy();
    end;
end;

function u1.Pick(p42, p43) -- Line: 189
    -- upvalues: AmbienceHandler (copy), TweenService (copy)
    local Handler = p42.Handler;

    if not (Handler:CanPick() and (Handler.Selected.Selection and not Handler:SelectedTargetsAllies())) then
        return;
    end;

    AmbienceHandler:PlaySound("ButtonPress", true);
    TweenService:Create(p43.Scale, TweenInfo.new(0.06), {
        Scale = 0.9
    }):Play();
    local v44 = {
        User = "Player",
        SelectionType = Handler.Selected.SelectionType,
        Selection = Handler.Selected.Selection,
        Target = p43.Order
    };
    local v45;

    if p43.Part == "Body" then
        v45 = nil;
    else
        v45 = p43.Part or nil;
    end;

    v44.Part = v45;
    Handler:SubmitSelection(v44);
    p42:Refresh();
end;

function u1.Watch(u46) -- Line: 204
    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return;
    end;

    for _, child in Enemies:GetChildren() do
        if not u46.Watched[child] then
            u46.Watched[child] = child:GetAttributeChangedSignal("AimParts"):Connect(function() -- Line: 209
                -- upvalues: u46 (copy)
                u46:Refresh();
            end);
        end;
    end;

    for i, v in u46.Watched do
        if i.Parent ~= Enemies then
            v:Disconnect();
            u46.Watched[i] = nil;
        end;
    end;
end;

function u1.Spread(p47, p48) -- Line: 222
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local v49 = {};

    for _, v in p47.Rings do
        local Adornee = v.Gui.Adornee;

        if Adornee then
            local v50 = workspace_CurrentCamera:WorldToViewportPoint(Adornee.WorldPosition);
            v49[v] = Vector2.new(v50.X, v50.Y);
        end;
    end;

    local math_clamp_ret = math.clamp(p48 * 12, 0, 1);

    for _, v in p47.Rings do
        if v.Part == "Body" and v49[v] then
            local Vector2_zero = Vector2.zero;
            local v51 = v;

            for _, v2 in p47.Rings do
                if v2 ~= v51 and (v2.Model == v51.Model and v49[v2]) then
                    local v52 = v49[v51] - v49[v2];
                    local Magnitude = v52.Magnitude;

                    if Magnitude < 128 then
                        Vector2_zero = Vector2_zero + (Magnitude > 1 and v52.Unit or Vector2.new(1, 0)) * (128 - Magnitude);
                    end;
                end;
            end;

            local AbsoluteSize = v51.Gui.AbsoluteSize;
            local Vector2_new_ret = Vector2.new(Vector2_zero.X / math.max(AbsoluteSize.X, 1), -Vector2_zero.Y / math.max(AbsoluteSize.Y, 1));
            v51.Gui.SizeOffset = v51.Gui.SizeOffset:Lerp(Vector2_new_ret, math_clamp_ret);
        end;
    end;
end;

function u1.Refresh(u53) -- Line: 254
    -- upvalues: RunService (copy)
    u53:Watch();
    local v54 = u53:Wanted();

    for i in u53.Rings do
        if not v54[i] then
            u53:Drop(i);
        end;
    end;

    for i, v in v54 do
        if not u53.Rings[i] then
            u53:Build(i, v);
        end;
    end;

    if next(u53.Rings) and not u53.Pulse then
        u53.Pulse = RunService.Heartbeat:Connect(function(p55) -- Line: 268
            -- upvalues: u53 (copy)
            local v56 = os.clock() * 3.2;
            local v57 = (math.sin(v56) + 1) / 2;

            for _, v in u53.Rings do
                local Model = v.Model;
                local v58 = Model:FindFirstChildOfClass("Humanoid");
                local v59;

                if Model.Parent == nil then
                    v59 = false;
                else
                    v59 = not Model:GetAttribute("Burrowed") and (not v58 or v58.Health > 0);
                end;

                if not v59 then
                    task.defer(function() -- Line: 272
                        -- upvalues: u53 (ref)
                        u53:Refresh();
                    end);

                    return;
                end;

                v.Gui.Button.Glow.ImageTransparency = v.Hovered and 0.35 or v57 * 0.18 + 0.66;
                v.Gui.Button.Ring.ImageColor3 = v.Hovered and Color3.new(1, 1, 1) or v.Tint;
            end;

            u53:Spread(p55);
        end);

        return;
    end;

    if not next(u53.Rings) and u53.Pulse then
        u53.Pulse:Disconnect();
        u53.Pulse = nil;
    end;
end;

function u1.Clear(p60) -- Line: 289
    for i in p60.Rings do
        p60:Drop(i);
    end;

    if p60.Pulse then
        p60.Pulse:Disconnect();
        p60.Pulse = nil;
    end;
end;

return u1;